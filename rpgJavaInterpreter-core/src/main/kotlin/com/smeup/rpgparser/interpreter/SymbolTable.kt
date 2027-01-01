/*
 * Copyright 2019 Sme.UP S.p.A.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     https://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.logging.ProgramUsageType
import kotlin.time.Duration.Companion.nanoseconds

private const val INITIAL_CAPACITY = 64

class SymbolTable : ISymbolTable {
    // Sized for a procedure's variables: a table is created at every procedure call, and growing it from the default
    // capacity rehashes it twice before twenty variables are stored. The table array is only allocated at the first put
    private val values = LinkedHashMap<AbstractDataDefinition, Value>(INITIAL_CAPACITY)
    private val names = LinkedHashMap<String, AbstractDataDefinition>(INITIAL_CAPACITY)

    /**
     * Bumped at every change of the values of this table (a value stored, removed or cleared; not a field written in
     * the storage of its data structure): while it is unchanged, a value read before is still the one the table holds.
     * The native runtime keeps the data structures it reads this way, without looking them up again (see
     * Frame.structureOf in NativeRuntime.kt).
     */
    internal var version = 0L
        private set

    /** The program that declares the procedure this table belongs to, see [staticStorageName]. */
    internal var declaringProgram: String? = null

    override fun getStaticSymbolTable(procedureName: String): ISymbolTable =
        staticSymbolTableOf(staticStorageName(procedureName, declaringProgram))

    /**
     * The data stored in this table while a native frame watches it (see WriteLog), so that after a call the frame
     * reads again only what was stored; null while nothing watches, the old runtime's case: one test per store.
     */
    internal var writes: WriteLog? = null

    override operator fun contains(dataName: String): Boolean = dataDefinitionByName(dataName) != null

    override operator fun contains(data: AbstractDataDefinition): Boolean = data in values

    override var parentSymbolTable: ISymbolTable? = null

    override operator fun get(data: AbstractDataDefinition) =
        if (MainExecutionContext.isLoggingEnabled) getWithLogging(data) else getInternal(data)

    override operator fun get(dataName: String): Value =
        if (MainExecutionContext.isLoggingEnabled) getWithLogging(dataName) else getInternal(dataName)

    override fun dataDefinitionByName(dataName: String): AbstractDataDefinition? = dataDefinitionByName(dataName, searchCaller = true)

    /**
     * As [dataDefinitionByName], without the table of the caller: a procedure sees only its own data and the
     * program's (verified on IBM i for RESET, jariko issue 923).
     */
    fun dataDefinitionInScope(dataName: String): AbstractDataDefinition? = dataDefinitionByName(dataName, searchCaller = false)

    private fun dataDefinitionByName(
        dataName: String,
        searchCaller: Boolean,
    ): AbstractDataDefinition? {
        /*
         * Attempts to resolve a Data Definition by its name, searching in the following order:
         * 1. Root scope: Checks if a Data Definition with the given name exists directly within the current scope.
         * 2. Unqualified Data Structures: Searches within the fields of any *unqualified* Data Structures
         *    declared in the current scope. This handles cases where a field is accessed without dot notation.
         * 3. Parent Symbol Table: If not found in the current scope, delegates the search to the parent Symbol Table.
         */
        return names.compute(dataName.uppercase()) { key, value ->
            value ?: names
                .asSequence()
                .filter { name ->
                    name.value.type is DataStructureType &&
                        !(name.value.type as AbstractDataStructureType).isQualified &&
                        name.value is DataDefinition
                }.map { it.value }
                .flatMap { dataStructure -> (dataStructure as DataDefinition).fields }
                .firstOrNull { field -> field.name.equals(key, ignoreCase = true) } as AbstractDataDefinition?
        } ?: parentSymbolTable?.takeIf { searchCaller }?.let { (it as SymbolTable).names[dataName.uppercase()] }
            ?: programSymbolTable.let { (programSymbolTable as SymbolTable).names[dataName.uppercase()] }
    }

    override operator fun set(
        data: AbstractDataDefinition,
        value: Value,
    ): Value? {
        // Timing is only needed for the performance log: do not read the clock when logging is off
        val loggingEnabled = MainExecutionContext.isLoggingEnabled
        val start = if (loggingEnabled) System.nanoTime() else 0L

        val output =
            when (data.scope.visibility) {
                Visibility.Program -> (programSymbolTable as SymbolTable).setLocal(data, value)
                Visibility.Local -> setLocal(data, value)
                Visibility.Static -> (getStaticSymbolTable(data.scope.reference!!) as SymbolTable).setLocal(data, value)
            }

        if (loggingEnabled) {
            val elapsed = System.nanoTime() - start
            val programName = MainExecutionContext.getExecutionProgramName()
            MainExecutionContext.log(
                LazyLogEntry.producePerformanceAndUpdateAnalytics(
                    { LogSourceData.fromProgram(programName) },
                    ProgramUsageType.SymbolTable,
                    SymbolTableAction.SET.name,
                    elapsed.nanoseconds,
                ),
            )
        }
        return output
    }

    private fun setLocal(
        data: AbstractDataDefinition,
        value: Value,
    ): Value? {
        // replaced "data.name in this" with "data.name in names" because I must search for local name
        // whereas "data.name in this" search for name also in parent symbol table
        // remember that this function set a local scope variable
        if (!data.type.canBeAssigned(value)) {
            throw notAssignable(data.name, data.type, value)
        }

        if (data is FieldDefinition) {
            require(!(data !in this && data.name in names)) { conflictMessage(data) }
            val containerValue = get(data.container)
            if (data.container.isArray()) {
                throw IllegalStateException("We do not yet handle an array container")
            } else if (data.declaredArrayInLine != null) {
                ProjectedArrayValue.forData(containerValue as DataStructValue, data).container.set(data, value.forType(data.type))
                return ProjectedArrayValue.forData(containerValue as DataStructValue, data)
            } else {
                // Should be always a DataStructValue
                when (containerValue) {
                    is DataStructValue -> {
                        containerValue.set(data, value.forType(data.type))
                        return coerce(containerValue[data], data.type)
                    }
                    is OccurableDataStructValue -> {
                        containerValue.value().set(data, value.forType(data.type))
                        return coerce(containerValue.value()[data], data.type)
                    }
                    else -> {
                        throw IllegalStateException(
                            "The container value is expected to be a DataStructValue, instead it is $containerValue",
                        )
                    }
                }
            }
        } else {
            // An update finds the value already there: the name conflict check and the name registration are only
            // needed on the first assignment, so the common case does a single lookup
            val previous = values.put(data, value.forType(data.type))
            version++
            writes?.stored(data)
            if (previous == null) {
                if (data.name in names) {
                    values.remove(data)
                    throw IllegalArgumentException(conflictMessage(data))
                }
                names[data.upperCaseName] = data
            }
            return previous
        }
    }

    /**
     * Stores the initial value of [data], which is not static, without the checks of [set]: the caller guarantees
     * that [value] already has the form [set] would store.
     */
    internal fun putInitial(
        data: AbstractDataDefinition,
        value: Value,
    ) {
        val table = if (data.scope.visibility == Visibility.Program) programSymbolTable as SymbolTable else this
        val previous = table.values.put(data, value)
        table.version++
        table.writes?.stored(data)
        if (previous == null) {
            if (data.name in table.names) {
                table.values.remove(data)
                throw IllegalArgumentException(table.conflictMessage(data))
            }
            table.names[data.upperCaseName] = data
        }
    }

    private fun conflictMessage(data: AbstractDataDefinition) =
        "This data definition would conflict with an existing data definition with the same name. " +
            "This data definition: $data. Existing data definition: ${this[data.name]}"

    override fun getValues(): Map<AbstractDataDefinition, Value> = values

    /**
     * Clear symbol table
     * */
    override fun clear() {
        values.clear()
        names.clear()
        version++
        writes?.lose()
    }

    /**
     * @return if is empty
     * */
    override fun isEmpty() = values.isEmpty()

    private fun getInternal(data: AbstractDataDefinition): Value =
        when (data.scope.visibility) {
            Visibility.Program -> (programSymbolTable as SymbolTable).getLocal(data)
            Visibility.Local -> getLocal(data)
            Visibility.Static -> (getStaticSymbolTable(data.scope.reference!!) as SymbolTable).getLocal(data)
        }

    private fun getInternal(dataName: String): Value {
        val data = dataDefinitionByName(dataName)
        if (data != null) {
            return get(data)
        }
        // We did not find a top-level declaration with that name,
        // looking among fields
        return findInFields(dataName)
    }

    private fun getWithLogging(data: AbstractDataDefinition): Value {
        val start = System.nanoTime()
        val value = getInternal(data)
        val elapsed = System.nanoTime() - start

        val programName = MainExecutionContext.getExecutionProgramName()
        MainExecutionContext.log(
            LazyLogEntry.producePerformanceAndUpdateAnalytics(
                { LogSourceData.fromProgram(programName) },
                ProgramUsageType.SymbolTable,
                SymbolTableAction.GET.name,
                elapsed.nanoseconds,
            ),
        )

        return value
    }

    private fun getWithLogging(dataName: String): Value {
        val start = System.nanoTime()
        val value = getInternal(dataName)
        val elapsed = System.nanoTime() - start

        val programName = MainExecutionContext.getExecutionProgramName()
        MainExecutionContext.log(
            LazyLogEntry.producePerformanceAndUpdateAnalytics(
                { LogSourceData.fromProgram(programName) },
                ProgramUsageType.SymbolTable,
                SymbolTableAction.GET.name,
                elapsed.nanoseconds,
            ),
        )

        return value
    }

    private fun getLocal(data: AbstractDataDefinition): Value {
        if (data is FieldDefinition) {
            val containerValue = get(data.container)
            return when {
                data.container.isArray() -> TODO("We do not yet handle an array container")
                containerValue is OccurableDataStructValue -> return coerce(containerValue.value()[data], data.type)
                data.declaredArrayInLine != null -> ProjectedArrayValue.forData(containerValue as DataStructValue, data)
                else -> {
                    // Should be always a DataStructValue
                    when (containerValue) {
                        is DataStructValue -> return coerce(containerValue[data], data.type)
                        else -> {
                            throw IllegalStateException(
                                "The container value is expected to be a DataStructValue, instead it is $containerValue",
                            )
                        }
                    }
                }
            }
        }

        return values[data] ?: throw IllegalArgumentException("Cannot find searched value for $data")
    }

    private fun findInFields(dataName: String): Value {
        values
            .filterKeys { it is DataDefinition }
            .forEach {
                val field =
                    (it.key as DataDefinition).fields.firstOrNull { field ->
                        field.name.equals(dataName, ignoreCase = true) && field.canBeUsedUnqualified()
                    }
                if (field != null) {
                    return if (it.key.type is ArrayType) {
                        TODO("We do not yet handle top level values of array type")
                    } else {
                        (it.value as DataStructValue)[field]
                    }
                }
            }

        throw IllegalArgumentException("Cannot find searchedValued for $dataName")
    }
}

/**
 * The data stored in a [SymbolTable] since the last [reset], in the order of the stores: what a native frame must read
 * again after a statement or a call the old runtime runs (see Sync.loadChanged in NativeRuntime.kt). Only the values
 * the table holds are counted: a field written in the storage of its data structure, or a string value changed in
 * place, is not. When more data is stored than it keeps, or the table is cleared, it is [lost]: everything must be
 * read again.
 */
internal class WriteLog {
    private val data = arrayOfNulls<AbstractDataDefinition>(WRITE_LOG_CAPACITY)

    /** How many data it holds. */
    var size = 0
        private set

    /** True when some stores were not kept: what it holds is not all that changed. */
    var lost = false
        private set

    /** True while the frame writes its own values to the table: those are what the frame holds already. */
    var muted = false

    fun stored(data: AbstractDataDefinition) {
        if (muted || lost) return
        val size = size
        // A variable assigned again and again (a counter) is kept once
        if (size > 0 && this.data[size - 1] === data) return
        if (size == WRITE_LOG_CAPACITY) {
            lost = true
            return
        }
        this.data[size] = data
        this.size = size + 1
    }

    fun lose() {
        lost = true
    }

    operator fun get(index: Int): AbstractDataDefinition = data[index]!!

    fun reset() {
        java.util.Arrays.fill(data, 0, size, null)
        size = 0
        lost = false
    }
}

private const val WRITE_LOG_CAPACITY = 32
