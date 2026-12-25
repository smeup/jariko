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

import com.smeup.dbnative.file.DBFile
import com.smeup.dbnative.file.Record
import com.smeup.dbnative.file.Result
import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.parsing.ast.CompilationUnit
import com.smeup.rpgparser.parsing.ast.Expression
import com.smeup.rpgparser.parsing.parsetreetoast.error
import com.smeup.rpgparser.parsing.parsetreetoast.require
import java.util.TreeMap
import java.util.TreeSet

/** [FileDefinition.infdsName] resolves to a [DataDefinition] whose only declared field(s), if
 *  any, must sit at this exact byte range - the well-known IBM i INFDS Relative Record Number
 *  subfield offset (1-based 397-400, so 0-based [INFDS_RRN_START_OFFSET, INFDS_RRN_END_OFFSET)).
 *  This plan wires up only that one subfield, not full INFDS - see [resolveInfdsDataDefinition]. */
internal const val INFDS_RRN_START_OFFSET = 396
internal const val INFDS_RRN_END_OFFSET = 400

class DBFileMap {
    private val byFileName =
        TreeMap<String, EnrichedDBFile>(String.CASE_INSENSITIVE_ORDER)

    /**
     * Alias registry for a file's record-format name(s). A RENAME'd F-spec's internal format
     * name and the record's native format name (jarikoMetadata.recordFormat) are both aliases of
     * the same "format name" concept, and multiple F-specs legitimately share one alias (e.g. an
     * arrival-sequence F-spec plus several RENAME'd keyed F-specs over the same physical format).
     * Resolution is first-registration-wins: whichever F-spec is registered first for a given
     * alias keeps it; later F-specs sharing that alias never steal it. This makes format-name
     * CHAIN/READ/SETLL resolution deterministic and declaration-order-driven, instead of
     * accidental last-write-wins split across two separately-prioritized maps.
     *
     * One exception: a RENAME'd F-spec only gets the record's native format name as a fallback
     * (on IBM i that name no longer designates its format), so an F-spec that really declares
     * that name - i.e. is not renamed - takes it over, see [nativeAliasOfRenamedFile].
     */
    private val byFormatName =
        TreeMap<String, EnrichedDBFile>(String.CASE_INSENSITIVE_ORDER)

    /** Aliases in [byFormatName] currently held by a RENAME'd F-spec through the native format name only. */
    private val nativeAliasOfRenamedFile = TreeSet<String>(String.CASE_INSENSITIVE_ORDER)

    /**
     * Register a FileDefinition and create relative DBFile object for access to database with Reload library
     */
    fun add(
        fileDefinition: FileDefinition,
        compilationUnit: CompilationUnit,
    ) {
        if (!byFileName.containsKey(fileDefinition.name)) {
            // Resolved per-F-spec (fileDefinition.infdsName), never via the shared byFormatName
            // alias registry below: RENAME lets several F-specs share one record format while
            // each still declares (and needs) its own independent INFDS. Resolved before opening
            // any DB connection, so a bad INFDS(dsName) fails fast without touching reload at all.
            val infdsDataDefinition =
                fileDefinition.infdsName?.let { infdsName ->
                    resolveInfdsDataDefinition(infdsName, fileDefinition, compilationUnit)
                }
            val jarikoMetadata =
                MainExecutionContext
                    .getConfiguration()
                    .reloadConfig
                    ?.metadataProducer
                    ?.invoke(fileDefinition.name)
            require(jarikoMetadata != null)
            val dbFile =
                MainExecutionContext.getDBFileFactory()?.open(
                    fileName = fileDefinition.name,
                    fileMetadata = jarikoMetadata.toReloadMetadata(),
                )

            dbFile?.let {
                val enrichedDBFile = EnrichedDBFile(it, fileDefinition, jarikoMetadata, infdsDataDefinition)
                // dbFile not null
                // fileDefinition.name is unique per F-spec (guarded above); fileDefinition.internalFormatName
                // and jarikoMetadata.recordFormat are format-name aliases that MAY be shared across F-specs
                // (RENAME) - first registration wins, see byFormatName kdoc.
                byFileName[fileDefinition.name] = enrichedDBFile
                val internalFormatName = fileDefinition.internalFormatName
                internalFormatName?.let { registerFormatName(it, enrichedDBFile) }
                val renamed = internalFormatName != null && !internalFormatName.equals(jarikoMetadata.recordFormat, ignoreCase = true)
                if (renamed) {
                    if (!byFormatName.containsKey(jarikoMetadata.recordFormat)) {
                        byFormatName[jarikoMetadata.recordFormat] = enrichedDBFile
                        nativeAliasOfRenamedFile.add(jarikoMetadata.recordFormat)
                    }
                } else {
                    registerFormatName(jarikoMetadata.recordFormat, enrichedDBFile)
                }
            }
        }
    }

    /** First registration wins, unless the current holder only has [alias] as a renamed file's native name. */
    private fun registerFormatName(
        alias: String,
        enrichedDBFile: EnrichedDBFile,
    ) {
        if (nativeAliasOfRenamedFile.remove(alias)) {
            byFormatName[alias] = enrichedDBFile
        } else {
            byFormatName.putIfAbsent(alias, enrichedDBFile)
        }
    }

    operator fun get(nameOrFormat: String): EnrichedDBFile? = byFileName[nameOrFormat] ?: byFormatName[nameOrFormat]

    /**
     * The program is exiting without keeping its state (LR on, or not in RT mode): on IBM i its files are closed, so
     * the next activation finds them open at their first record. The interpreter instance (and so this map) outlives
     * the activation, so the files are put back to that state here.
     */
    fun resetForNewActivation() {
        byFileName.values.forEach { it.resetForNewActivation() }
    }
}

/**
 * Resolves [infdsName] (an F-spec's `INFDS(dsName)` argument) to the [DataDefinition] it names,
 * failing fast - at file-open time, not on first read - when: the name doesn't resolve to any
 * declared data definition, it doesn't resolve to a data structure, or that data structure
 * declares any field outside the one subfield this plan supports (the Relative Record Number,
 * at the fixed byte offset [INFDS_RRN_START_OFFSET]-[INFDS_RRN_END_OFFSET]). This plan wires up
 * only that one INFDS subfield, not the full standard layout - see [INFDS_RRN_START_OFFSET]'s kdoc.
 */
private fun resolveInfdsDataDefinition(
    infdsName: String,
    fileDefinition: FileDefinition,
    compilationUnit: CompilationUnit,
): DataDefinition {
    val resolved =
        compilationUnit.allDataDefinitions.firstOrNull { it.name.equals(infdsName, ignoreCase = true) }
            ?: fileDefinition.error(
                "File ${fileDefinition.name}: INFDS($infdsName) does not resolve to any declared data definition",
            )
    fileDefinition.require(resolved is DataDefinition && resolved.type is DataStructureType) {
        "File ${fileDefinition.name}: INFDS($infdsName) must name a data structure (DS), found $resolved"
    }
    val dataDefinition = resolved as DataDefinition
    dataDefinition.fields.forEach { field ->
        val start = field.explicitStartOffset ?: field.calculatedStartOffset
        val end = field.explicitEndOffset ?: field.calculatedEndOffset
        require(start == INFDS_RRN_START_OFFSET && end == INFDS_RRN_END_OFFSET) {
            "File ${fileDefinition.name}: INFDS($infdsName) declares field '${field.name}' at byte offset " +
                "${start?.plus(1)}-$end, but only the Relative Record Number subfield (byte offset " +
                "${INFDS_RRN_START_OFFSET + 1}-$INFDS_RRN_END_OFFSET) is supported - this is a partial " +
                "INFDS implementation, not the full standard layout"
        }
    }
    return dataDefinition
}

/**
 * DBFile wrapper needed to add further information to DBFile
 * */
data class EnrichedDBFile(
    private val dbFile: DBFile,
    private val fileDefinition: FileDefinition,
    val jarikoMetadata: FileMetadata,
    /** Resolved target of this F-spec's `INFDS(dsName)` keyword, or null when not declared - see
     *  [resolveInfdsDataDefinition]. Read-execution statements write the current row's Relative
     *  Record Number into this DS after a successful read (see [InterpreterCore.writeInfdsRrn]). */
    val infdsDataDefinition: DataDefinition? = null,
) : DBFile {
    // All files are opened by default when defined in F specs.
    var open = true

    // %FOUND(file): the outcome of the last CHAIN, SETLL or SETGT on this file (verified on IBM i, jariko issue 918),
    // for SETLL/SETGT computed only when it is read (jariko issue 859)
    private val foundIndicator = FoundIndicator()
    var found: Boolean
        get() = foundIndicator.get()
        set(value) = foundIndicator.set(value)

    fun setFoundLazily(probe: FoundProbe) = foundIndicator.setLazily(probe)

    private val cacheEnabled = MainExecutionContext.getSystemInterface()?.getFeaturesFactory()?.isChainCacheEnabled() ?: false
    private val cacheKey: MutableMap<String, Result>? = if (cacheEnabled) mutableMapOf() else null
    private val cacheKeys: MutableMap<List<String>, Result>? = if (cacheEnabled) mutableMapOf() else null

    override var fileMetadata = dbFile.fileMetadata

    override var name = dbFile.name

    override var logger = dbFile.logger

    /**
     * A CHAIN answered by the cache does not reach reload, which then does not know the file is positioned on the
     * chained record: the CHAIN is replayed (once) if a sequential read follows, see [syncChain].
     */
    private var pendingChain: (() -> Unit)? = null

    override fun chain(key: String): Result {
        val op = { checkOpened().chain(key).validate() }
        val cached = cacheKey?.get(key)
        if (cached != null) {
            pendingChain = { checkOpened().chain(key) }
            return cached
        }
        pendingChain = null
        return op.invoke().also { cacheKey?.put(key, it) }
    }

    override fun chain(keys: List<String>): Result {
        val op = { checkOpened().chain(keys).validate() }
        val cached = cacheKeys?.get(keys)
        if (cached != null) {
            pendingChain = { checkOpened().chain(keys) }
            return cached
        }
        pendingChain = null
        return op.invoke().also { cacheKeys?.put(keys, it) }
    }

    private fun syncChain(): DBFile {
        val dbFile = checkOpened()
        pendingChain?.let {
            pendingChain = null
            it.invoke()
        }
        return dbFile
    }

    /** CLOSE: the file can't be accessed until the next OPEN, which finds it at its first record. */
    fun closeFile() {
        open = false
        resetPosition()
    }

    fun resetForNewActivation() {
        open = true
        resetPosition()
    }

    override fun resetPosition() {
        pendingChain = null
        dbFile.resetPosition()
    }

    override fun delete(record: Record): Result = checkOpened().delete(record).validate().apply { deleteCache() }

    override fun eof() = checkOpened().eof()

    override fun equal() = checkOpened().equal()

    override fun read() = syncChain().read().validate()

    override fun readEqual() = syncChain().readEqual().validate()

    override fun readEqual(key: String) = syncChain().readEqual(key).validate()

    override fun readEqual(keys: List<String>) = syncChain().readEqual(keys).validate()

    override fun readPrevious() = syncChain().readPrevious().validate()

    override fun readPreviousEqual() = syncChain().readPreviousEqual().validate()

    override fun readPreviousEqual(key: String) = syncChain().readPreviousEqual(key).validate()

    override fun readPreviousEqual(keys: List<String>) = syncChain().readPreviousEqual(keys).validate()

    override fun setgt(key: String) = checkOpened().setgt(key)

    override fun setgt(keys: List<String>) = checkOpened().setgt(keys)

    override fun setll(key: String) = checkOpened().setll(key)

    override fun setll(keys: List<String>) = checkOpened().setll(keys)

    override fun setllFound(keys: List<String>) = checkOpened().setllFound(keys)

    override fun setgtFound(keys: List<String>) = checkOpened().setgtFound(keys)

    override fun update(record: Record): Result = checkOpened().update(record).validate().apply { deleteCache() }

    override fun write(record: Record): Result = checkOpened().write(record).validate().apply { deleteCache() }

    fun getDataDefinitionName(dbFieldName: String) = fileDefinition.getDataDefinitionName(dbFieldName)

    private fun checkOpened(): DBFile {
        require(open) {
            "Cannot access to closed file $name"
        }
        return dbFile
    }

    private fun deleteCache() {
        cacheKey?.clear()
        cacheKeys?.clear()
    }
}

/**
 * Converts a value in string as required by reload, type currently is used in HyVal LowVal conversion
 * */
fun Value.asString(type: Type): String {
    val string =
        if (this is HiValValue || this is LowValValue) {
            coerce(this, type).asString().value
        } else {
            this.asString().value
        }
    return string.forDatabase()
}

/**
 * *LOVAL in a character field is x'00' (jariko issue 959), a character a database cannot store in a text (PostgreSQL
 * rejects it): in a key or in a record it is the blank it has always been (not verified on a database).
 */
fun String.forDatabase(): String = if (indexOf('\u0000') >= 0) replace('\u0000', ' ') else this

/**
 * Creates a keyList as required by reload
 * */
fun Expression.createKList(
    fileMetadata: FileMetadata,
    interpreter: InterpreterCore,
): List<String> =
    if (type() is KListType) {
        interpreter.toSearchValues(this, fileMetadata)
    } else {
        searchValuesOf(interpreter.eval(this), fileMetadata)
    }

/** The keyList of a search argument that is not a KLIST, whose value is [value] (see [createKList]). */
fun searchValuesOf(
    value: Value,
    fileMetadata: FileMetadata,
): List<String> =
    when (value) {
        is StartValValue, is EndValValue -> throw NotImplementedError("$value constant not yet supported.")
        else -> {
            val accessFieldType = fileMetadata.accessFieldsType.firstOrNull()
            listOf(
                if (accessFieldType != null) {
                    value.asString(accessFieldType)
                } else {
                    // Unkeyed (arrival-sequence) file: this is a CHAIN/READE/READPE/SETLL/SETGT
                    // by Relative Record Number, not by key - there is no field type to coerce
                    // against, so stringify the raw value directly (RRN is always numeric).
                    // *HIVAL has no string form: as an RRN it means "past the last record", so it
                    // becomes the highest RRN (HiValValue.asInt()). Verified on IBM i for SETGT/SETLL.
                    // *LOVAL is not valid as factor 1 on an unkeyed file (RNF7055): not handled.
                    if (value is HiValValue) value.asInt().value.toString() else value.asString().value
                },
            )
        }
    }

/**
 * The keyList of a KLIST whose fields are [names]: the value of each field, [valueOf] its name, as the type of the key
 * field of the file at its position (see [InterpreterCore.toSearchValues]).
 */
inline fun kListSearchValues(
    names: List<String>,
    fileMetadata: FileMetadata,
    valueOf: (String) -> Value,
): List<String> =
    names.mapIndexed { index, name ->
        valueOf(name).asString(fileMetadata.accessFieldsType[index])
    }

/**
 * How a file statement builds its key, reads the fields it stores and moves a record it read into the program, in
 * place of the old runtime (the symbol table, see AbstractReadEqualStmt.executeRead): the native runtime holds some of
 * those variables itself, and gives them with the conversions of the old runtime (see NativeRuntime, FileStmt).
 */
interface FileFields {
    /** The keyList of [searchArg], as [createKList] gives it. */
    fun keyOf(
        searchArg: Expression,
        fileMetadata: FileMetadata,
        interpreter: InterpreterCore,
    ): List<String>

    /** [record] moved into the program, as [InterpreterCore.fillDataFrom] does. */
    fun fill(
        dbFile: EnrichedDBFile,
        record: Record,
        interpreter: InterpreterCore,
    )

    /** The value of [data], as `interpreter[data]` gives it. */
    fun valueOf(
        data: AbstractDataDefinition,
        interpreter: InterpreterCore,
    ): Value
}

/**
 * Validate the result. For now do nothing
 * */
fun Result.validate(): Result =
    apply {
//        if (record.isEmpty()) {
//            require(indicatorEQ || indicatorHI || indicatorLO) {
//                "record is empty bot no flag is on"
//            }
//        }
    }
