package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.logging.ProgramUsageType
import com.smeup.rpgparser.parsing.ast.IndicatorKey
import kotlin.system.measureNanoTime
import kotlin.time.Duration.Companion.nanoseconds

interface IMemorySliceStorage : AutoCloseable {
    /**
     * Open the storage
     * */
    fun open()

    /**
     * Load memory associated to memorySliceId
     * */
    fun load(memorySliceId: MemorySliceId): Map<String, Value>

    /**
     * Notify transaction start. Is called before all memory slices storing
     * */
    fun beginTrans()

    /**
     * Store map associated to memory slices
     * */
    fun store(
        memorySliceId: MemorySliceId,
        values: Map<String, Value>,
    )

    /**
     * Called if all memory slices storing process is succesfully completed
     * */
    fun commitTrans()

    /**
     * Called in case of failure
     * */
    fun rollbackTrans()

    /**
     * Close the storage. If do not has been called commitTrans, it could be needed to implement rollback mechanisms
     * */
    override fun close()

    companion object {
        /**
         * Creates (just for tests) an instance of storage wrapped in a map
         * */
        fun createMemoryStorage(map: MutableMap<MemorySliceId, Map<String, Value>>): IMemorySliceStorage =
            object : IMemorySliceStorage {
                override fun open() {
                }

                override fun load(memorySliceId: MemorySliceId) = map.getOrDefault(memorySliceId, mutableMapOf())

                override fun beginTrans() {
                }

                override fun store(
                    memorySliceId: MemorySliceId,
                    values: Map<String, Value>,
                ) {
                    map[memorySliceId] = values
                }

                override fun commitTrans() {
                }

                override fun rollbackTrans() {
                }

                override fun close() {
                }
            }
    }
}

/**
 * Memory slice identifier.
 * */
data class MemorySliceId(
    val activationGroup: String,
    val programName: String,
)

/**
 * Memory slice is that portion of program memory associated to the SymbolTable
 * */
data class MemorySlice(
    val memorySliceId: MemorySliceId,
    val symbolTable: ISymbolTable,
) {
    /**
     * Flag to indicate that memory slice has to be persisted.
     * This property is optional because, if for some reason is not set, the serializer will throw an exception as warranty
     * that something has been wrong, and it needs insights.
     * */
    var persist: Boolean? = null

    /**
     * Whether `*INZSR` of the program has already been executed: it is part of the state, so a program restored from
     * this slice does not run it again.
     */
    var inzsrExecuted: Boolean = false

    /** The numbered indicators which are on. */
    var indicators: List<IndicatorKey> = emptyList()

    /** Key fields of the KLISTs, by name: the statement which declares one in `*INZSR` does not run again. */
    var klists: Map<String, List<String>> = emptyMap()

    /** The entries of the stored state which are not variables: '*' cannot start a variable name. */
    fun programStateEntries(): Map<String, Value> {
        val entries = mutableMapOf<String, Value>()
        if (inzsrExecuted) entries[INZSR_EXECUTED_ENTRY] = BooleanValue.TRUE
        if (indicators.isNotEmpty()) entries[INDICATORS_ENTRY] = StringValue(indicators.joinToString(","))
        klists.forEach { (name, fields) -> entries[KLIST_ENTRY_PREFIX + name] = StringValue(fields.joinToString(",")) }
        return entries
    }

    fun restoreProgramState(entries: Map<String, Value>) {
        inzsrExecuted = INZSR_EXECUTED_ENTRY in entries
        indicators = entries[INDICATORS_ENTRY]
            ?.asString()
            ?.value
            ?.split(",")
            ?.map { it.toInt() } ?: emptyList()
        klists =
            entries
                .filterKeys { it.startsWith(KLIST_ENTRY_PREFIX) }
                .map { (key, value) -> key.removePrefix(KLIST_ENTRY_PREFIX) to value.asString().value.split(",") }
                .toMap()
    }
}

private const val INZSR_EXECUTED_ENTRY = "*INZSR"
private const val INDICATORS_ENTRY = "*IN"
private const val KLIST_ENTRY_PREFIX = "*KLIST "

/**
 * Create a memory slice manager
 * */
class MemorySliceMgr(
    private val storage: IMemorySliceStorage,
) {
    private var memorySlices = mutableMapOf<MemorySliceId, MemorySlice>()

    // storage.store() only ever runs once, at the end of the whole request (afterMainProgramInterpretation),
    // so nothing in the backing storage can change between two loads of the same slice within one request.
    // Caching here means repeat/nested calls to the same program reuse the first load instead of re-hitting
    // storage each time.
    private val loadedValues = mutableMapOf<MemorySliceId, Map<String, Value>>()

    // Slices whose program ended without keeping its state: what the storage holds for them must be dropped
    private val discardedStates = mutableSetOf<MemorySliceId>()

    init {
        storage.open()
    }

    fun getSize() = memorySlices.size

    fun remove(memorySliceId: MemorySliceId) = memorySlices.remove(memorySliceId)

    /**
     * To be called when the program ends without keeping its state (LR): a later call in this request starts from
     * scratch and, at the end of the request, a state saved by an earlier one is dropped from the storage.
     */
    fun discardState(memorySliceId: MemorySliceId) {
        // Nothing to drop if the storage is known to hold nothing: do not write it for every program ending with LR
        if (loadedValues[memorySliceId]?.isEmpty() != true) {
            discardedStates.add(memorySliceId)
        }
        loadedValues[memorySliceId] = emptyMap()
    }

    private fun getDataDefinition(
        name: String,
        symbolTable: ISymbolTable,
    ): AbstractDataDefinition? = symbolTable.dataDefinitionByName(name)

    private fun encodeDataDefinition(dataDefinition: AbstractDataDefinition): String = dataDefinition.name

    /**
     * Saves the programs which stayed active and drops what belongs to the ended ones. Also when the request failed
     * ([ok] false): as on IBM i, only the programs which did not complete are lost.
     */
    fun afterMainProgramInterpretation(ok: Boolean = true) {
        storage.use {
            store(ok)
        }
    }

    /**
     * Associates a symbol table to a memory slice. This registration always happens, regardless of [load]:
     * it is what makes the slice eligible for the batched store() at the end of the request, and what lets
     * doSomethingAfterExecution find it again to mark it persist-worthy.
     * When [load] is true, the association is additionally followed by a storage load - but the physical load
     * only happens once per memorySliceId per MemorySliceMgr instance (i.e. once per request); subsequent
     * associations for the same id reuse the first load's result. Callers pass load=false when the symbol
     * table already holds this program's authoritative in-memory state (e.g. a program re-entered within the
     * same request without having cleared its table), so a reload would overwrite it with stale data.
     * @param memorySliceId memory identifier
     * @param symbolTable Symbol table associated to the memory slice
     * @param load whether to also perform (or reuse the cached result of) the physical storage load
     * @param initSymbolTableEntry Contains initialization logic for a single symbol table entry
     * */
    fun associate(
        memorySliceId: MemorySliceId,
        symbolTable: ISymbolTable,
        load: Boolean = true,
        initSymbolTableEntry: (dataDefinition: AbstractDataDefinition, storedValue: Value) -> Unit = { dataDefinition, storedValue ->
            symbolTable[dataDefinition] = storedValue
        },
    ): MemorySlice {
        val memorySlice = MemorySlice(memorySliceId = memorySliceId, symbolTable = symbolTable)
        memorySlices[memorySliceId] = memorySlice
        if (load) {
            val values = loadedValues.getOrPut(memorySliceId) { storage.load(memorySliceId) }
            try {
                memorySlice.restoreProgramState(values)
                values.forEach { nameToValue ->
                    if (nameToValue.key.startsWith('*')) return@forEach
                    getDataDefinition(nameToValue.key, symbolTable).let { dataDef ->
                        initSymbolTableEntry.invoke(dataDef!!, nameToValue.value)
                    }
                }
            } catch (e: Throwable) {
                // E.g. the program was changed: drop the state, or every following call would fail on it
                memorySlices.remove(memorySliceId)
                discardState(memorySliceId)
                throw e
            }
        }
        return memorySlice
    }

    /** Empties the stored state of the programs which ended, unless a later call left one to be kept. */
    private fun dropDiscardedStates() {
        discardedStates
            .filter { memorySlices[it]?.persist != true }
            .forEach {
                val result = storage.runCatching { store(memorySliceId = it, values = emptyMap()) }
                if (result.isFailure) {
                    storage.rollbackTrans()
                    throw RuntimeException(result.exceptionOrNull())
                }
            }
    }

    /**
     * Store all memory slices. After a failure ([ok] false) a slice may not have been marked, it is not stored.
     * @throws RuntimeException if something go wrong
     * */
    private fun store(ok: Boolean) {
        val slicesNotConfigured =
            memorySlices.values.filter {
                it.persist == null
            }
        if (ok && slicesNotConfigured.isNotEmpty()) {
            throw RuntimeException("persist property not set for these slices: $slicesNotConfigured")
        }
        storage.beginTrans()
        memorySlices.values.forEach { slice ->
            val result =
                storage.runCatching {
                    if (slice.persist == true) {
                        val logSource = { LogSourceData(slice.memorySliceId.programName, "") }
                        MainExecutionContext.log(LazyLogEntry.produceStatement(logSource, "SYMTBLSTORE", "START"))
                        val values =
                            slice.symbolTable
                                .getValues()
                                .map {
                                    encodeDataDefinition(it.key) to it.value
                                }.toMap() + slice.programStateEntries()
                        val elapsed =
                            measureNanoTime {
                                storage.store(memorySliceId = slice.memorySliceId, values = values)
                            }.nanoseconds
                        MainExecutionContext.log(LazyLogEntry.produceStatement(logSource, "SYMTBLSTORE", "END"))
                        MainExecutionContext.log(
                            LazyLogEntry.producePerformanceAndUpdateAnalytics(
                                logSource,
                                ProgramUsageType.SymbolTable,
                                SymbolTableAction.STORE.name,
                                elapsed,
                            ),
                        )
                    }
                }
            if (result.isFailure) {
                storage.rollbackTrans()
                throw RuntimeException(result.exceptionOrNull())
            }
        }
        // Also the slices removed because a later call failed, but not those for which a later call left a state
        dropDiscardedStates()
        storage.commitTrans()
    }
}
