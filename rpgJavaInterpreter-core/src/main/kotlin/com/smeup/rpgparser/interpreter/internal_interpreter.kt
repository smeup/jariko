/*
 * Copyright 2019 Sme.UP S.p.A.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      https://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 */

package com.smeup.rpgparser.interpreter

import com.smeup.dbnative.file.Record
import com.smeup.rpgparser.execution.ErrorEvent
import com.smeup.rpgparser.execution.ErrorEventSource
import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.logging.ProgramUsageType
import com.smeup.rpgparser.parsing.ast.*
import com.smeup.rpgparser.parsing.ast.AssignmentOperator.*
import com.smeup.rpgparser.parsing.facade.dumpSource
import com.smeup.rpgparser.parsing.parsetreetoast.RpgType
import com.smeup.rpgparser.parsing.parsetreetoast.error
import com.smeup.rpgparser.parsing.parsetreetoast.resolveAndValidate
import com.smeup.rpgparser.parsing.parsetreetoast.todo
import com.smeup.rpgparser.utils.ComparisonOperator.*
import com.smeup.rpgparser.utils.chunkAs
import com.smeup.rpgparser.utils.getContainingCompilationUnit
import com.smeup.rpgparser.utils.resizeTo
import com.strumenta.kolasu.model.Position
import com.strumenta.kolasu.model.ReferenceByName
import com.strumenta.kolasu.model.ancestor
import java.util.*
import kotlin.math.min
import kotlin.system.measureNanoTime
import kotlin.time.Duration.Companion.nanoseconds

object InterpreterConfiguration {
    /**
     * Enable runtime checks during assignments
     */
    var enableRuntimeChecksOnAssignement = false
}

val ALL_PREDEFINED_INDEXES = IndicatorType.Predefined.range

private const val PREV_STMT_EXEC_LINE_ATTRIBUTE = "com.smeup.rpgparser.interpreter.prevStmtExecLine"

/** The initial value of a data definition that is the same at every run, with the type it was computed for. */
internal class InitialValue(
    val type: Type,
    val value: Value,
)

open class InternalInterpreter(
    private val systemInterface: SystemInterface,
    private val localizationContext: LocalizationContext = LocalizationContext(),
) : InterpreterCore {
    private val configuration = MainExecutionContext.getConfiguration()

    override fun getConfiguration() = configuration

    override fun getSystemInterface(): SystemInterface = systemInterface

    override fun getLocalizationContext(): LocalizationContext = localizationContext

    private val globalSymbolTable = systemInterface.getFeaturesFactory().createSymbolTable()

    override fun getGlobalSymbolTable(): ISymbolTable = globalSymbolTable

    override fun getIndicators(): HashMap<IndicatorKey, BooleanValue> = getStatus().indicators

    /**
     * NOTE: This should never be accessed as is. Is [getInterpretationContext] to get its value.
     */
    private var _interpretationContext: InterpretationContext = DummyInterpretationContext

    override fun getInterpretationContext(): InterpretationContext = _interpretationContext

    fun setInterpretationContext(interpretationContext: InterpretationContext) {
        this._interpretationContext = interpretationContext
    }

    private val status = InterpreterStatus(globalSymbolTable, IndicatorMap(), mapOf())

    override fun getStatus(): InterpreterStatus = status

    private val loggingContext = InterpreterLoggingContext()

    private val expressionEvaluation = ExpressionEvaluation(systemInterface, localizationContext, status)

    override fun renderLog(producer: () -> LazyLogEntry?) = loggingContext.renderLog(producer)

    override fun exists(dataName: String) = globalSymbolTable.contains(dataName)

    override fun dataDefinitionByName(name: String) = globalSymbolTable.dataDefinitionByName(name)

    override fun dataDefinitionInScope(name: String) =
        (globalSymbolTable as? SymbolTable)?.dataDefinitionInScope(name) ?: globalSymbolTable.dataDefinitionByName(name)

    override operator fun get(data: AbstractDataDefinition) = globalSymbolTable[data]

    override operator fun get(dataName: String) = globalSymbolTable[dataName]

    open operator fun set(
        data: AbstractDataDefinition,
        value: Value,
    ) {
        if (!data.canBeAssigned(value)) {
            throw notAssignable(data.name, data.type, value)
        }

        renderLog {
            val logSource = { LogSourceData.fromNode(data) }
            val previous =
                if (data in globalSymbolTable) {
                    globalSymbolTable[data]
                } else {
                    null
                }
            LazyLogEntry.produceData(logSource, data, value, previous)
        }

        when (data) {
            // Field are stored within the Data Structure definition
            is FieldDefinition -> {
                // The data structure by its definition: by its name, a variable of a procedure with the same name
                // would hide it, and the name lookup costs a case conversion for every assignment
                val ds = data.parent as DataDefinition
                if (data.declaredArrayInLine != null) {
                    val dataStructValue: DataStructValue =
                        get(ds).let {
                            if (it is OccurableDataStructValue) {
                                return@let it.get(it.occurrence)
                            }

                            return@let it as DataStructValue
                        }
                    var startOffset = data.startOffset
                    val size = data.endOffset - data.startOffset

                    fun assignValueToArray(
                        value: Value,
                        data: FieldDefinition,
                    ) {
                        // Added coerce
                        val valueToAssign = coerce(value, data.type.asArray().element)
                        dataStructValue.setSubstring(
                            startOffset,
                            startOffset + data.type.elementSize(),
                            data.type
                                .asArray()
                                .element
                                .toDataStructureValue(valueToAssign),
                        )
                        startOffset += data.stepSize
                    }

                    if (value is ArrayValue) {
                        // If the size of the arrays are different
                        for (i in 1..min(value.asArray().arrayLength(), data.declaredArrayInLine!!)) {
                            assignValueToArray(value.asArray().getElement(i), data)
                        }
                    } else {
                        for (i in 1..data.declaredArrayInLine!!) {
                            assignValueToArray(value, data)
                        }
                    }
                } else {
                    when (val containerValue = get(ds)) {
                        is ArrayValue -> {
                            val valuesToAssign = value as ArrayValue
                            require(containerValue.arrayLength() == valuesToAssign.arrayLength())
                            // The container value is an array of datastructurevalues
                            // we assign to each data structure the corresponding field value
                            for (i in 1..containerValue.arrayLength()) {
                                val dataStructValue = containerValue.getElement(i) as DataStructValue
                                dataStructValue.setSingleField(data, valuesToAssign.getElement(i))
                            }
                        }
                        is DataStructValue -> {
                            containerValue.set(data, value)
                        }
                        is OccurableDataStructValue -> {
                            containerValue.value().set(data, value)
                        }
                        else -> TODO()
                    }
                }
            }
            else -> {
                renderLog {
                    val logSource = { LogSourceData.fromNode(data) }
                    LazyLogEntry.produceAssignment(logSource, data, value)
                }
                // deny reassignment if data is a constant
                globalSymbolTable.set(data, coerceForStore(value, data.type))?.let {
                    if (data.const) error("${data.name} is a const and cannot be assigned")
                }
            }
        }
    }

    /**
     * [coerce] of a value before storing it. An assignment has already coerced it: an integer coerced to a number
     * type without decimal digits is given back as it is (see [coerce]), so it is not coerced a second time. Every
     * other value is coerced again, because a second coercion can change it (an integer coerced to a decimal type
     * gets its decimal digits only then) or must copy it (a string value can be changed in place).
     */
    private fun coerceForStore(
        value: Value,
        type: Type,
    ): Value = if (value is IntValue && type is NumberType && type.decimalDigits == 0) value else coerce(value, type)

    private fun initialize(
        compilationUnit: CompilationUnit,
        initialValues: Map<String, Value>,
        reinitialization: Boolean = true,
    ) {
        val callback = configuration.jarikoCallback
        val initTrace = JarikoTrace(JarikoTraceKind.SymbolTable, "INIT")
        val logSourceProducer = { LogSourceData.fromNode(compilationUnit) }

        // Captured once, before globalSymbolTable is possibly populated below, so the LOAD block further down
        // can reuse the same decision: a program re-entered with reinitialization == false and a non-empty
        // table already holds authoritative in-memory state, so reloading from storage would overwrite it with
        // stale data (nothing can have been persisted mid-request, since store() only runs once at request end).
        val needsReinitialization = reinitialization || globalSymbolTable.isEmpty()

        callback.traceBlock(initTrace) {
            val start = System.nanoTime()

            renderLog { LazyLogEntry.produceInformational(logSourceProducer, "SYMTBLINI", "START") }
            renderLog { LazyLogEntry.produceStatement(logSourceProducer, "SYMTBLINI", "START") }

            // TODO verify if these values should be reinitialised or not
            compilationUnit.fileDefinitions.filter { it.fileType == FileType.DB }.forEach {
                status.dbFileMap.add(it, compilationUnit)
            }

            var index = 0
            // Assigning initial values received from outside and consider INZ clauses
            if (needsReinitialization) {
                beforeInitialization()
                // Logging must see every assignment: the template, which skips them, is only used when it is off
                val symbolTable = globalSymbolTable as? SymbolTable
                val template =
                    if (symbolTable == null || loggingContext.logsEnabled || MainExecutionContext.isLoggingEnabled) {
                        null
                    } else {
                        compilationUnit.initialValuesTemplate
                    }
                val recording =
                    if (compilationUnit.initialValuesTemplate == null && compilationUnit.compileTimeArrays.isEmpty()) {
                        arrayOfNulls<InitialValue>(compilationUnit.allDataDefinitions.size)
                    } else {
                        null
                    }
                // The passed values are looked up by name once, instead of once per data definition: the template is
                // not used for them. A comparison ignoring case can only send more definitions to the full path
                val passedNames =
                    if (template == null || initialValues.isEmpty()) emptyList() else initialValues.keys.map { it.uppercase() }
                compilationUnit.allDataDefinitions.forEachIndexed { position, it ->
                    if (template != null) {
                        val initial = template[position]
                        // The type is compared because %LEN can change it, together with the INZ value, at run time
                        if (initial != null && initial.type === it.type && (passedNames.isEmpty() || it.upperCaseName !in passedNames)) {
                            val value = initial.value.independentCopy(it.type)!!
                            symbolTable!!.putInitial(it, value)
                            if (it is DataDefinition) it.defaultValue = value.copy()
                            return@forEachIndexed
                        }
                    }
                    var value: Value? = null
                    when (it) {
                        is DataDefinition -> {
                            // A single lookup in the case-insensitive map: this runs for every data definition at
                            // every call of a program or procedure
                            val passedValue = initialValues[it.name]
                            value =
                                when {
                                    passedValue != null -> {
                                        val initialValue = passedValue
                                        if (InterpreterConfiguration.enableRuntimeChecksOnAssignement) {
                                            require(initialValue.assignableTo(it.type)) {
                                                "Initial value for ${it.name} is not compatible. Passed $initialValue, type: ${it.type}"
                                            }
                                        }
                                        initialValue
                                    }
                                /*
                                 * In accord to documentation (see https://www.ibm.com/docs/en/i/7.5?topic=codes-plist-identify-parameter-list):
                                 *  when control transfers to called program, at the beginning, the contents of the Result field is placed in
                                 *  the Factor 1 field.
                                 */
                                    it.isInPlist(compilationUnit) -> {
                                        val resultName = it.getResultNameByFactor1(compilationUnit)
                                        if (resultName == null || initialValues[resultName] is NullValue) {
                                            blankValue(it)
                                        } else {
                                            initialValues[resultName]
                                        }
                                    }

                                    it.initializationValue != null -> eval(it.initializationValue)
                                    it.isCompileTimeArray() ->
                                        toArrayValue(
                                            compilationUnit.compileTimeArray(index++),
                                            (it.type as ArrayType),
                                        )

                                    else -> blankValue(it)
                                }
                            if (passedValue == null && !it.ignoreFieldValues) {
                                it.fields.forEach { field ->
                                    if (field.initializationValue != null) {
                                        val fieldValue = initialFieldValue(eval(field.initializationValue), field.type)
                                        when (value) {
                                            is DataStructValue -> value.set(field, fieldValue)
                                            is OccurableDataStructValue -> value.initializeField(field, fieldValue)
                                            else ->
                                                // an array of data structures: its array subfields are left as they are
                                                if (value !is ArrayValue || field.type !is ArrayType) {
                                                    throw RuntimeException("Expected value to be a DataStructure")
                                                }
                                        }
                                    }
                                }
                            }
                        }
                        is FieldDefinition -> {
                            if (it.isCompileTimeArray()) {
                                value =
                                    toArrayValue(
                                        compilationUnit.compileTimeArray(index++),
                                        (it.type as ArrayType),
                                    )
                            }
                        }
                        is InStatementDataDefinition -> {
                            value =
                                if (it.parent is PlistParam) {
                                    when (it.name) {
                                        in initialValues ->
                                            initialValues[it.name]
                                                ?: throw RuntimeException("Initial values for ${it.name} not found")

                                        else ->
                                            if ((it.parent as PlistParam).dataDefinition().isNotEmpty()) {
                                                it.type.blank()
                                            } else {
                                                null
                                            }
                                    }
                                } else {
                                    // TODO check this during the process of revision of DB access
                                    if (it.type is KListType) null else it.type.blank()
                                }
                        }
                    }
                    // Fix issue on CTDATA (without compile-time arrays the lookup can never match: skip it)
                    val ctdata =
                        if (compilationUnit.compileTimeArrays.isEmpty()) null else compilationUnit.compileTimeArray(it.name)
                    if (ctdata != null && ctdata.name == it.name) {
                        value =
                            toArrayValue(
                                compilationUnit.compileTimeArray(it.name),
                                (it.type as ArrayType),
                            )
                        set(it, value)
                    }

                    if (value != null) {
                        set(it, coerce(value, it.type))
                        if (it is DataDefinition) {
                            try {
                                val tmpValue = globalSymbolTable[it]
                                if (tmpValue !is NullValue) {
                                    it.defaultValue = tmpValue.copy()
                                }
                            } catch (exc: IllegalArgumentException) {
                                it.defaultValue = null
                            }
                        }
                        executeMutes(it.muteAnnotations, compilationUnit, "(data definition)")
                        if (recording != null && hasConstantInitialValue(it, compilationUnit, initialValues)) {
                            try {
                                val initial = globalSymbolTable[it].independentCopy(it.type)
                                if (initial != null) recording[position] = InitialValue(it.type, initial)
                            } catch (exc: IllegalArgumentException) {
                                // Not readable back: it keeps being initialized as above
                            }
                        }
                    }
                }
                if (recording != null) compilationUnit.initialValuesTemplate = recording
            } else {
                initialValues.forEach { iv ->
                    val def = compilationUnit.allDataDefinitions.find { it.name.equals(iv.key, ignoreCase = true) }!!
                    set(def, coerce(iv.value, def.type))
                }
            }

            val initElapsed = (System.nanoTime() - start).nanoseconds

            renderLog { LazyLogEntry.produceInformational(logSourceProducer, "SYMTBLINI", "END") }
            renderLog { LazyLogEntry.produceStatement(logSourceProducer, "SYMTBLINI", "END") }
            renderLog {
                LazyLogEntry.producePerformanceAndUpdateAnalytics(
                    logSourceProducer,
                    ProgramUsageType.SymbolTable,
                    SymbolTableAction.INIT.name,
                    initElapsed,
                )
            }
        }

        // The memory slice is always (re-)associated with this request's MemorySliceMgr, whether or not the
        // physical storage load runs - association is what makes doSomethingAfterExecution find the slice
        // again and mark it persist-worthy for the batched store() at the end of the request. Only the
        // physical load+overwrite (load = needsReinitialization) is skipped when the table already holds
        // this program's authoritative in-memory state (re-entered within the same request, not cleared).
        val loadTrace = JarikoTrace(JarikoTraceKind.SymbolTable, "LOAD")
        callback.traceBlock(loadTrace) {
            renderLog { LazyLogEntry.produceInformational(logSourceProducer, "SYMTBLLOAD", "START") }
            renderLog { LazyLogEntry.produceStatement(logSourceProducer, "SYMTBLLOAD", "START") }

            val loadElapsed =
                measureNanoTime {
                    afterInitialization(initialValues = initialValues, load = needsReinitialization)
                }.nanoseconds

            renderLog { LazyLogEntry.produceInformational(logSourceProducer, "SYMTBLLOAD", "END") }
            renderLog { LazyLogEntry.produceStatement(logSourceProducer, "SYMTBLLOAD", "END") }
            renderLog {
                LazyLogEntry.producePerformanceAndUpdateAnalytics(
                    logSourceProducer,
                    ProgramUsageType.SymbolTable,
                    SymbolTableAction.LOAD.name,
                    loadElapsed,
                )
            }
        }

        // *PARMS must always reflect the current invocation's parameter list, whether or not the LOAD
        // step above physically reloaded this call (e.g. it may carry a stale count from the previous call
        // otherwise).
        refreshParmsKeywordFields(compilationUnit)

        // *ENTRY PLIST parameters must likewise reflect the current invocation's arguments: the LOAD
        // step above may have restored them from the previous call within the same activation group.
        refreshEntryPlistParams(compilationUnit, initialValues)
        assignEntryPlistElements(compilationUnit, initialValues)
    }

    /**
     * Moves the parameters to the array elements used as factor 1, before `*INZSR`, as on IBM i: an index may be
     * received by a previous parameter. The plain fields are all moved before: an index received by a following
     * parameter is already the new one, while on IBM i it is still the old one.
     */
    private fun assignEntryPlistElements(
        compilationUnit: CompilationUnit,
        initialValues: Map<String, Value>,
    ) {
        compilationUnit.entryPlistParamsWithElementAsFactor1.forEach { param ->
            val received = initialValues[param.result.name]
            if (received != null && received !is NullValue) {
                assign(param.factor1!!, get(param.result.name))
            }
        }
    }

    /**
     * Re-evaluates DS fields initialized with the `*PARMS` keyword, overriding any stale value
     * that activation-group memory-slice restoration may have just applied to them.
     */
    private fun refreshParmsKeywordFields(compilationUnit: CompilationUnit) {
        compilationUnit.parmsKeywordFields.forEach { (ds, field) ->
            val fieldValue = coerce(eval(field.initializationValue as ParmsExpr), field.type)
            when (val value = get(ds.name)) {
                is DataStructValue -> value.set(field, fieldValue)
                is OccurableDataStructValue -> value.initializeField(field, fieldValue)
                else -> Unit
            }
        }
    }

    /**
     * Re-applies the current invocation's argument values to the data definitions listed in the
     * program's `*ENTRY` PLIST, overriding any stale value that activation-group memory-slice
     * restoration ([afterInitialization]) may have just applied to them.
     *
     * Counterpart of [refreshParmsKeywordFields]: the assignment of `initialValues` to `*ENTRY`
     * PLIST parameters in [initialize] only runs on a full reinitialization, so when the program
     * is re-entered within the same request the parameters would otherwise keep the previous
     * call's values. Parameters absent from the current call are intentionally left untouched
     * (an unpassed `*ENTRY` parameter retains its value).
     */
    private fun refreshEntryPlistParams(
        compilationUnit: CompilationUnit,
        initialValues: Map<String, Value>,
    ) {
        if (compilationUnit.entryPlist == null) return
        compilationUnit.allDataDefinitions
            .filter { it.isInPlist(compilationUnit) }
            .forEach { dataDefinition ->
                val value =
                    when {
                        dataDefinition.name in initialValues -> initialValues[dataDefinition.name]
                        else -> {
                            val resultName = dataDefinition.getResultNameByFactor1(compilationUnit)
                            if (resultName != null) initialValues[resultName] else null
                        }
                    }
                if (value != null && value !is NullValue) {
                    set(dataDefinition, coerce(value, dataDefinition.type))
                }
            }
    }

    /**
     * Retrieves the result name associated with the current `AbstractDataDefinition` instance
     * from the parameter list (PList) of the specified `CompilationUnit`.
     *
     * This function searches the PList for the first parameter where `factor1` is of type `DataRefExpr`
     * and its variable name matches the name of the current `AbstractDataDefinition` (case-insensitively).
     * If such a parameter is found, its associated result name is returned.
     *
     * @param compilationUnit the compilation unit whose entry PList is to be checked
     * @return the result name associated with the matching parameter, or `null` if no match is found
     */
    private fun AbstractDataDefinition.getResultNameByFactor1(compilationUnit: CompilationUnit): String? {
        val resultName =
            compilationUnit.entryPlistResultNameByFactor1[this.name.uppercase()]
        return resultName
    }

    /**
     * True if [data] gets the same initial value at every run: it is not static, not a parameter, not a
     * compile-time array, has no MUTE annotation, and its INZ values (its own and its fields') are literals.
     */
    private fun hasConstantInitialValue(
        data: AbstractDataDefinition,
        compilationUnit: CompilationUnit,
        initialValues: Map<String, Value>,
    ): Boolean {
        if (data.static || data.basedOn != null || data.muteAnnotations.isNotEmpty() || initialValues[data.name] != null) return false
        return when (data) {
            is DataDefinition ->
                !data.isCompileTimeArray() &&
                    !data.isInPlist(compilationUnit) &&
                    data.initializationValue.isLiteral() &&
                    data.fields.all { it.initializationValue.isLiteral() }
            is InStatementDataDefinition -> data.parent !is PlistParam
            else -> false
        }
    }

    private fun Expression?.isLiteral() =
        this == null ||
            this is IntLiteral ||
            this is RealLiteral ||
            this is StringLiteral ||
            this is BlanksRefExpr ||
            this is ZeroExpr ||
            this is HiValExpr ||
            this is LowValExpr

    /**
     * A copy that shares nothing mutable with this value (a [StringValue] can be changed in place, and its
     * [Value.copy] returns it as it is), or null if this kind of value has no such copy. [type] is the type of the
     * data definition holding the value.
     */
    private fun Value.independentCopy(type: Type): Value? =
        when (this) {
            is StringValue -> StringValue(value, varying)
            is IntValue, is DecimalValue, is BooleanValue -> this
            is DataStructValue -> dataStructureCopy(type)
            is ConcreteArrayValue -> {
                val elementType = (type as? ArrayType)?.element ?: return null
                ConcreteArrayValue(
                    MutableList(elements.size) { elements[it].independentCopy(elementType) ?: return null },
                    this.elementType,
                )
            }
            else -> null
        }

    /**
     * A copy of this data structure built as [DataStructValue.blank] builds it, through the value builder the
     * configuration chooses for [type], or null when the copy would differ from this value: its content, its
     * length or its external length (which the copy does not keep).
     */
    private fun DataStructValue.dataStructureCopy(type: Type): DataStructValue? {
        if (type !is DataStructureType) return null
        val content = value.toString()
        val copy = DataStructValue(content, type).also { it.takeUnlimitedFields(this) }
        // equals does not compare the content of the two structures: it is compared here
        return copy.takeIf { it == this && it.value.toString() == content }
    }

    /**
     * Checks if the current `AbstractDataDefinition` instance is present in the parameter list (PList)
     * of the specified `CompilationUnit`.
     *
     * This function evaluates whether the `AbstractDataDefinition` matches any parameter in the PList
     * by comparing their names (case-insensitively). Parameters in the PList are filtered to include
     * only those with a `factor1` of type `DataRefExpr`.
     *
     * @param compilationUnit the compilation unit whose entry PList is to be checked
     * @return `true` if the `AbstractDataDefinition` is present in the PList, otherwise `false`
     */
    private fun AbstractDataDefinition.isInPlist(compilationUnit: CompilationUnit) =
        compilationUnit.entryPlistResultNameByFactor1.let { it.isNotEmpty() && it.containsKey(this.name.uppercase()) }

    private fun toArrayValue(
        compileTimeArray: CompileTimeArray,
        arrayType: ArrayType,
    ): Value {
        // It is not clear why the compileTimeRecordsPerLine on the array type is null
        // probably it is an error during the ast processing.
        // as workaround, if null assumes the number of lines in the compile compileTimeArray
        // as value for compileTimeRecordsPerLine
        val lines = arrayType.compileTimeRecordsPerLine ?: compileTimeArray.lines.size
        val l: MutableList<Value> =
            compileTimeArray.lines
                .chunkAs(lines, arrayType.element.size)
                .map {
                    // force rpgle to zoned if is number type
                    val elementType =
                        if (arrayType.element is NumberType) {
                            arrayType.element.copy(rpgType = RpgType.ZONED.rpgType)
                        } else {
                            arrayType.element
                        }
                    coerce(StringValue(it), elementType)
                }.resizeTo(arrayType.nElements, arrayType.element.blank())
                .toMutableList()

        return ConcreteArrayValue(l, arrayType.element)
    }

    fun simplyInitialize(
        compilationUnit: CompilationUnit,
        initialValues: Map<String, Value>,
    ) {
        initialize(compilationUnit, initialValues)
    }

    private fun configureLogHandlers() {
        // The handlers are stateless and already built once per execution context: rebuilding them at every
        // program/function call (configureLog + log4j channel setup) is pure overhead on the hot path.
        loggingContext.logHandlers =
            if (MainExecutionContext.isCreated()) {
                MainExecutionContext.logHandlers
            } else {
                systemInterface.getAllLogHandlers()
            }
    }

    /**
     * Execute a [MainBody]
     * @param main The [MainBody]
     */
    private fun execute(main: MainBody) {
        // Execute the main body
        var throwable =
            kotlin
                .runCatching {
                    if (!com.smeup.rpgparser.runtime.NativeRuntime
                            .executeMain(this, main)
                    ) {
                        execute(main.stmts)
                    }
                }.exceptionOrNull()

        val unwrappedStatement = main.stmts.unwrap()

        // Recursive deal with top level goto flow
        while (throwable is GotoTopLevelException || throwable is GotoException) {
            // We need to know the statement unwrapped in order to jump directly into a nested tag
            val (offset, tag) =
                when (throwable) {
                    is GotoException -> Pair(throwable.indexOfTaggedStatement(unwrappedStatement), throwable.tag)
                    is GotoTopLevelException -> Pair(throwable.indexOfTaggedStatement(unwrappedStatement), throwable.tag)
                    else -> Pair(-1, "")
                }
            if (unwrappedStatement.size <= offset || offset < 0) {
                main.error("GOTO offset $offset is not valid. Cannot find TAG '$tag'")
            }
            throwable =
                kotlin
                    .runCatching {
                        executeUnwrappedAt(unwrappedStatement, offset)
                    }.exceptionOrNull()
        }

        // Deal with non GOTO exceptions
        throwable?.let {
            when (it) {
                // If we got a non-caught interpreter error (missing MONITOR), convert it to a RuntimeException
                is InterpreterProgramStatusErrorException ->
                    throw RuntimeException(it.statement!!.errorDescription(it), it).fireErrorEvent(it.position)
                // If the GOTO-flow threw a different exception, dispatch it to the parent flow
                else -> throw it
            }
        }
    }

    fun execute(
        compilationUnit: CompilationUnit,
        initialValues: Map<String, Value>,
        reinitialization: Boolean = true,
        callerParams: Map<String, Value> = initialValues,
    ) {
        kotlin
            .runCatching {
                configureLogHandlers()

                status.dataAreas = compilationUnit.getRelevantDataAreas()
                status.displayFiles = compilationUnit.displayFiles
                status.callerParams = callerParams.size
                status.params = initialValues.size
                if (resetIndicators) {
                    getIndicators().keys.removeIf { it in IndicatorType.Predefined.range }
                    resetIndicators = false
                }
                initialize(compilationUnit, caseInsensitiveMap(initialValues), reinitialization)
                execINZSR(compilationUnit)
                if (compilationUnit.minTimeOut == null) {
                    execute(compilationUnit.main)
                } else {
                    val elapsed =
                        measureNanoTime {
                            execute(compilationUnit.main)
                        }.nanoseconds

                    if (elapsed.inWholeMilliseconds > compilationUnit.minTimeOut!!) {
                        throw InterpreterTimeoutException(
                            getInterpretationContext().currentProgramName,
                            elapsed.inWholeMilliseconds,
                            compilationUnit.minTimeOut!!,
                        )
                    }
                }
            }.onFailure {
                if (it is ReturnException) {
                    status.returnValue = it.returnValue
                } else {
                    if (!MainExecutionContext.getProgramStack().isEmpty()) {
                        MainExecutionContext.getProgramStack().peek().cu.source?.apply {
                            System.err.println(it.message)
                            System.err.println(this.dumpSource())
                        }
                    }
                    throw it
                }
            }
    }

    private fun caseInsensitiveMap(aMap: Map<String, Value>): Map<String, Value> {
        val result = TreeMap<String, Value>(String.CASE_INSENSITIVE_ORDER)
        result.putAll(aMap)
        return result
    }

    override fun execute(statements: List<Statement>) = executeAt(statements, 0)

    /**
     * Execute a list of statements starting for an arbitrary offset.
     * @param statements The list of statements to execute.
     * @param offset The starting offset.
     */
    private fun executeAt(
        statements: List<Statement>,
        offset: Int,
    ) {
        /*
         * FIXME:
         * This method has a lot of code duplicated with [executeUnwrappedAt] because it can be called
         * passing only a part of statement to execute (like when executing statement bodies).
         * if you manage to refactor this, please also remove this comment.
         */

        var i = offset
        try {
            while (i < statements.size) {
                if (Thread.currentThread().isInterrupted) {
                    throw InterruptedException()
                }
                executeWithMute(statements[i++])
            }
        } catch (e: InterpreterProgramStatusErrorException) {
            /**
             * Program status error not caught from MONITOR statements should end up here
             * We should treat these cases as common Jariko runtime errors
             */
            throw e
        }
    }

    /**
     * Execute an unwrapped list of statement.
     * @param unwrappedStatements The unwrapped list of statements. It is up to the caller to ensure statements are unwrapped.
     * @param offset Offset to start the execution from.
     */
    override fun executeUnwrappedAt(
        unwrappedStatements: List<UnwrappedStatementData>,
        offset: Int,
    ) {
        var index = offset
        while (index < unwrappedStatements.size) {
            val data = unwrappedStatements[index]
            executeWithMute(data.statement)
            index += data.nextOperationOffset + 1
        }
    }

    override fun fireErrorEvent(
        throwable: Throwable,
        position: Position?,
    ) {
        throwable.fireErrorEvent(position)
    }

    @Deprecated(message = "No longer used")
    open fun fireOnEnterPgmCallBackFunction() {
    }

    private fun executeWithMute(statement: Statement) {
        renderLog {
            val logSource = { LogSourceData.fromNode(statement) }
            LazyLogEntry.produceLine(logSource)
        }

        try {
            if (statement.isExecutable()) {
                statement.position?.let { fireCopyObservingCallback(it.start.line) }
                if (configuration.options.mustInvokeOnStatementCallback()) {
                    statement.position?.relative()?.let {
                        configuration.jarikoCallback.onEnterStatement(it.first, it.second)
                    }
                }

                if (statement is MockStatement) {
                    if (statement.isMock()) configuration.jarikoCallback.onMockStatement(statement)
                    execute(statement)
                } else {
                    execute(statement)
                }
            }
        } catch (t: Throwable) {
            throw statementError(statement, t)
        } finally {
            if (statement.muteAnnotations.isNotEmpty()) {
                executeMutes(
                    statement.muteAnnotations,
                    statement.ancestor(CompilationUnit::class.java)!!,
                    statement.position.line(),
                )
            }
        }
    }

    /** What a failure of [statement] is reported as: control flow passes through, errors get the statement position. */
    internal fun statementError(
        statement: Statement,
        t: Throwable,
        /** The program the error names: the one running, or the procedure the native runtime runs. */
        programName: String = getInterpretationContext().currentProgramName,
    ): Throwable =
        when (t) {
            is ControlFlowException -> t
            is InterpreterProgramStatusErrorException -> {
                // If statement information are unknown, inject them here
                if (t.statement == null) t.statement = statement
                if (t.position == null) t.position = statement.position
                t
            }
            is IllegalArgumentException ->
                if (!t.toString().contains(statement.position.line())) {
                    IllegalArgumentException(statement.errorDescription(t, programName), t).fireErrorEvent(statement.position)
                } else {
                    t
                }
            else -> RuntimeException(statement.errorDescription(t, programName), t).fireErrorEvent(statement.position)
        }

    /**
     * What a procedure the native runtime runs gives its caller when [t] ends it, as when it runs on a
     * FunctionInterpreter named [programName]: a status error no MONITOR caught becomes a RuntimeException at the end of
     * its main body, and the failure is reported on the standard error.
     */
    internal fun procedureFailure(
        t: Throwable,
        programName: String,
    ): Throwable {
        val failure =
            if (t is InterpreterProgramStatusErrorException) {
                RuntimeException(t.statement!!.errorDescription(t, programName), t).fireErrorEvent(t.position)
            } else {
                t
            }
        if (!MainExecutionContext.getProgramStack().isEmpty()) {
            MainExecutionContext.getProgramStack().peek().cu.source?.apply {
                System.err.println(failure.message)
                System.err.println(this.dumpSource())
            }
        }
        return failure
    }

    /**
     * Whether the native runtime may run statements: only when nothing has to observe each statement (logging,
     * statement callbacks, copy blocks, profiling).
     */
    internal fun nativeRuntimeAllowed(): Boolean =
        !loggingContext.logsEnabled &&
            !configuration.options.mustInvokeOnStatementCallback() &&
            !configuration.options.mustCreateCopyBlocks() &&
            FeatureFlag.NativeRuntimeFlag.isOn()

    private fun Throwable.fireErrorEvent(position: Position?): Throwable {
        val errorEvent =
            ErrorEvent(this, ErrorEventSource.Interpreter, position?.start?.line, position?.relative()?.second)
        errorEvent.pushRuntimeErrorEvent()
        configuration.jarikoCallback.onError.invoke(errorEvent)
        return this
    }

    // I use a chain of names, so I am sure that this attribute name depends on program stack too
    private fun prevStmtAttributeMame(): String =
        "$PREV_STMT_EXEC_LINE_ATTRIBUTE${
            MainExecutionContext.getProgramStack().joinToString(separator = "->") { it.name }
        }"

    private fun fireCopyObservingCallback(currentStatementLine: Int) {
        // Called for every statement: test the option first, the program stack is behind a ThreadLocal
        if (configuration.options.mustCreateCopyBlocks() &&
            !MainExecutionContext
                .getProgramStack()
                .empty()
        ) {
            val copyBlocks =
                MainExecutionContext
                    .getProgramStack()
                    .peek()
                    .cu.copyBlocks!!
            val previousStatementLine = (MainExecutionContext.getAttributes()[prevStmtAttributeMame()] ?: 0) as Int
            copyBlocks.observeTransitions(
                from = previousStatementLine + if (currentStatementLine > previousStatementLine) 1 else -1,
                to = currentStatementLine,
                onEnter = { copyBlock ->
                    configuration.jarikoCallback.onEnterCopy.invoke(
                        copyBlock.copyId,
                    )
                },
                onExit = { copyBlock ->
                    configuration.jarikoCallback.onExitCopy.invoke(
                        copyBlock.copyId,
                    )
                },
            )
            MainExecutionContext.getAttributes()[prevStmtAttributeMame()] = currentStatementLine
        }
    }

    private fun executeMutes(
        muteAnnotations: MutableList<MuteAnnotation>,
        compilationUnit: CompilationUnit,
        line: String,
    ) {
        muteAnnotations.forEach {
            it.resolveAndValidate(compilationUnit)
            when (it) {
                is MuteComparisonAnnotation -> {
                    val exp: Expression =
                        when (it.comparison) {
                            EQ -> EqualityExpr(it.val1, it.val2, it.position)
                            NE -> DifferentThanExpr(it.val1, it.val2, it.position)
                            GT -> GreaterThanExpr(it.val1, it.val2, it.position)
                            GE -> GreaterEqualThanExpr(it.val1, it.val2, it.position)
                            LT -> LessThanExpr(it.val1, it.val2, it.position)
                            LE -> LessEqualThanExpr(it.val1, it.val2, it.position)
                        }
                    val value1 = it.val1.evalWith(expressionEvaluation)
                    val value2 = it.val2.evalWith(expressionEvaluation)
                    // TODO use value1 and value2 without re-evaluate them as they could have side-effects
                    val value = exp.evalWith(expressionEvaluation)
                    require(value is BooleanValue) {
                        "Expected BooleanValue, but found $value"
                    }

                    renderLog {
                        val logSource = { LogSourceData.fromNode(it) }
                        LazyLogEntry.produceMute(it, logSource, value)
                    }

                    systemInterface.addExecutedAnnotation(
                        it.position!!.start.line,
                        MuteComparisonAnnotationExecuted(
                            this.getInterpretationContext().currentProgramName,
                            exp,
                            it.val1,
                            it.val2,
                            value,
                            value1,
                            value2,
                            line,
                        ),
                    )
                }

                is MuteTypeAnnotation -> {
                    // Skip
                }

                is MuteTimeoutAnnotation -> {
                    systemInterface.addExecutedAnnotation(
                        it.position!!.start.line,
                        MuteTimeoutAnnotationExecuted(
                            this.getInterpretationContext().currentProgramName,
                            it.timeout,
                            line,
                        ),
                    )
                }

                is MuteFailAnnotation -> {
                    val message = it.message.evalWith(expressionEvaluation)
                    renderLog {
                        val logSource = { LogSourceData.fromNode(it) }
                        LazyLogEntry.produceMute(it, logSource, message)
                    }
                    systemInterface.addExecutedAnnotation(
                        it.position!!.start.line,
                        MuteFailAnnotationExecuted(
                            this.getInterpretationContext().currentProgramName,
                            message,
                            line,
                        ),
                    )
                }
                else -> throw UnsupportedOperationException("Unknown type of annotation: $it")
            }
        }
    }

    private fun IndicatorCondition?.shouldExecuteStatement(): Boolean {
        if (this == null) return true
        val indicator = status.indicator(key).value
        return if (negate) !indicator else indicator
    }

    private fun Statement.shouldBeExecuted(): Boolean = this.indicatorCondition.shouldExecuteStatement()

    /**
     * Whether the conditioning indicators of this statement let it run: the continued indicators (AND/OR lines)
     * when there are any, the indicator condition otherwise.
     */
    private fun Statement.isExecutable(): Boolean =
        if (this.continuedIndicators.isEmpty()) {
            this.shouldBeExecuted()
        } else {
            this.continuedIndicatorsAllowExecution()
        }

    /**
     * Evaluated without allocations: this runs for every execution of the statement.
     * Read from the last indicator to the first, the indicators form groups: an indicator joins the group of the one
     * read before it when that one has level AND, and starts a new group otherwise. The statement runs when all the
     * conditions of at least one group are true.
     */
    private fun Statement.continuedIndicatorsAllowExecution(): Boolean {
        val indicators = this.continuedIndicators
        var groupIsTrue = true
        var groupIsOpen = false
        for (i in indicators.size - 1 downTo 0) {
            val continuedIndicator = indicators[i]
            val indicator = status.indicator(continuedIndicator.key).value
            val condition = if (continuedIndicator.negate) !indicator else indicator
            groupIsTrue = groupIsTrue && condition
            groupIsOpen = true
            if (continuedIndicator.level != "AND") {
                if (groupIsTrue) return true
                groupIsTrue = true
                groupIsOpen = false
            }
        }
        return groupIsOpen && groupIsTrue
    }

    override fun optimizedIntExpression(expression: Expression): () -> Long =
        if (expression is IntLiteral || expression is FigurativeConstantRef) {
            val constValue = eval(expression).asInt().value
            { constValue }
        } else {
            { eval(expression).asInt().value }
        }

    override fun setIndicators(
        statement: WithRightIndicators,
        hi: BooleanValue,
        lo: BooleanValue,
        eq: BooleanValue,
    ) {
        statement.hi?.let {
            getIndicators()[it] = hi
        }
        statement.lo?.let {
            getIndicators()[it] = lo
        }
        statement.eq?.let {
            getIndicators()[it] = eq
        }
    }

    override fun fillDataFrom(
        dbFile: EnrichedDBFile,
        record: Record,
    ) {
        if (!record.isEmpty()) {
            status.lastFound.set(true)
            record.forEach { field -> fillField(dbFile, field.key, field.value) }
        } else {
            status.lastFound.set(false)
        }
    }

    /** The variable [fillDataFrom] fills with the database field [dbFieldName], null when there is none. */
    fun dataDefinitionOfField(
        dbFile: EnrichedDBFile,
        dbFieldName: String,
    ): AbstractDataDefinition? =
        // dbFieldName could be different by dataDefinition name if file definition has a prefix property
        dbFile
            .getDataDefinitionName(dbFieldName)
            ?.let { name ->
                dataDefinitionByName(name)
            }

    /** The database field [dbFieldName] of a record read, [text], moved into its variable (see [fillDataFrom]). */
    fun fillField(
        dbFile: EnrichedDBFile,
        dbFieldName: String,
        text: String,
    ) {
        dataDefinitionOfField(dbFile, dbFieldName)
            ?.apply {
                assign(this, StringValue(text))
            }
            ?: System.err.println(
                "Field: $dbFieldName not found in Symbol Table. Probably reload returns more fields than required",
            )
    }

    /**
     * The value [assign] stores in [data] for [value], without storing it: [data] is a standalone variable, neither an
     * array, a data structure nor a constant (the native runtime moves a record read into its own variables with it,
     * see FileStmt). It fails as [assign] does when [data] cannot hold the value.
     */
    fun assignedValue(
        data: AbstractDataDefinition,
        value: Value,
    ): Value {
        val coerced = coerce(currentOccurrenceFor(value, data.type), data.type)
        if (!data.canBeAssigned(coerced)) throw notAssignable(data.name, data.type, coerced)
        return coerceForStore(coerced, data.type)
    }

    override fun writeInfdsRrn(
        infdsDataDefinition: DataDefinition,
        rrn: Long?,
    ) {
        rrn ?: return
        val rrnField =
            infdsDataDefinition.fields.firstOrNull {
                it.explicitStartOffset == INFDS_RRN_START_OFFSET && it.explicitEndOffset == INFDS_RRN_END_OFFSET
            } ?: return
        // IntValue, not StringValue: assign()'s coerce() step treats a StringValue target for a
        // NumberType as already-encoded storage bytes (the fillDataFrom convention for raw DB
        // column text), not decimal text - passing "1" that way mis-decodes into a wrong binary
        // value. IntValue coerces straight through, and DataStructValue.set() (via
        // FieldDefinition.toDataStructureValue) then encodes it correctly for the field's type
        // (binary(4) here, but this works for whatever numeric type the subfield actually has).
        assign(rrnField, IntValue(rrn))
    }

    override fun dbFile(
        name: String,
        statement: Statement,
    ): EnrichedDBFile {
        // Name could be file name or format name
        val dbFile = status.dbFileMap[name]
        require(dbFile != null) {
            "Line: ${statement.position.line()} - File definition $name not found"
        }

        status.lastDBFile.set(dbFile)
        return dbFile
    }

    override fun toSearchValues(
        searchArgExpression: Expression,
        fileMetadata: FileMetadata,
    ): List<String> {
        val kListName = searchArgExpression.render().uppercase(Locale.getDefault())
        return kListSearchValues(getStatus().klists[kListName]!!, fileMetadata) { get(it) }
    }

    override fun enterCondition(
        index: Value,
        end: Value,
        downward: Boolean,
    ): Boolean =
        if (downward) {
            isEqualOrGreater(index, end, localizationContext.charset)
        } else {
            isEqualOrSmaller(index, end, localizationContext.charset)
        }

    override fun increment(
        dataDefinition: AbstractDataDefinition,
        amount: Long,
    ): Value {
        val value = this[dataDefinition]
        if (value is NumberValue) {
            val newValue = value.increment(amount)
            renderLog {
                val logSource = { LogSourceData.fromNode(dataDefinition) }
                LazyLogEntry.produceData(logSource, dataDefinition, newValue, value)
            }
            set(data = dataDefinition, value = newValue)
            return newValue
        } else {
            TODO("Incrementing of ${value.javaClass}")
        }
    }

    override fun rawRender(values: List<Value>) = values.joinToString("") { rawRender(it) }

    private fun rawRender(value: Value): String =
        when (value) {
            is NumberValue -> if (value.isNegative()) "${value.abs().render()}-" else value.render()
            else -> value.stringRepresentation()
        }

    override fun eval(expression: Expression): Value {
        val value =
            when (expression) {
                is AssignmentExpr -> {
                    assign(expression.target, expression.value)
                }
                else -> expression.evalWith(expressionEvaluation)
            }

        val sourceProvider = { LogSourceData.fromNode(expression) }
        renderLog { LazyLogEntry.produceExpression(sourceProvider, expression, value) }

        return value
    }

    override fun assign(
        dataDefinition: AbstractDataDefinition,
        value: Value,
    ): Value {
        // if I am working with a record format
        if (dataDefinition.type is RecordFormatType) {
            // currently the only assignable value for a record format type is blank
            if (value is BlanksValue) {
                // I iterate over all the fields of the record format and assign them the blank value
                (dataDefinition as DataDefinition).fields.forEach { field ->
                    assign(globalSymbolTable.dataDefinitionByName(field.name)!!, value)
                }
                return value
            } else {
                error("Cannot assign $value to $dataDefinition")
            }
        } else if (dataDefinition.type is OccurableDataStructureType && value is StringValue) {
            // a string goes into the current occurrence
            val occurrenceType = (dataDefinition.type as OccurableDataStructureType).dataStructureType
            val occurrence = coerce(value, occurrenceType) as DataStructValue
            val occurrences = get(dataDefinition) as OccurableDataStructValue
            occurrences.replaceCurrent(occurrence)
            set(dataDefinition, occurrences)
            return occurrence
        } else {
            // EVAL: the name of a multiple-occurrence data structure refers to its current occurrence. Not a CALL
            // parameter, for which IBM i passes the first one
            val source = currentOccurrenceFor(value, dataDefinition.type)
            val coercedValue = coerce(source, dataDefinition.type)
            /*
             * If the source (from `value`) and target (from `dataDefinition`) are two arrays with size of source smaller than target,
             *  copies the last missed values from target to new `coercedValue`.
             */
            if (value is ArrayValue && coercedValue is ArrayValue && dataDefinition.type is ArrayType) {
                if (value.arrayLength() < dataDefinition.type.numberOfElements()) {
                    val targetValue = (globalSymbolTable[dataDefinition] as ArrayValue)
                    for (i in (value.arrayLength() + 1)..targetValue.arrayLength()) {
                        coercedValue.setElement(i, targetValue.getElement(i))
                    }
                }
            }
            set(dataDefinition, coercedValue)
            return coercedValue
        }
    }

    override fun assignEachElement(
        target: AssignableExpression,
        value: Value,
    ): Value {
        // a compound operator with a scalar (A += 1) gives an array, assigned as it is
        if (value is ArrayValue) return assign(target, value)
        val arrayType = target.type().asArray()
        return assign(target, value.toArray(arrayType.nElements, arrayType.element))
    }

    /** The name of a multiple-occurrence data structure assigned to a string refers to its current occurrence. */
    private fun currentOccurrenceFor(
        value: Value,
        type: Type,
    ): Value {
        val elementType = if (type is ArrayType) type.element else type
        if (value !is OccurableDataStructValue || elementType !is StringType) return value
        if (type !is ArrayType) return value.value()
        // every element of a whole array gets the string, cut or padded as for its own type
        val string = value.value().asString()
        return createArrayValue(elementType, type.nElements) { coerce(string, elementType) }
    }

    override fun assign(
        target: AssignableExpression,
        value: Value,
    ): Value {
        when (target) {
            is DataRefExpr -> {
                return assign(target.variable.referred!!, value)
            }
            is ArrayAccessExpr -> {
                val arrayValue = eval(target.array) as ArrayValue
                val targetType = target.array.type()
                // Before assigning the single element we do a sanity check:
                // is the value we have for the array compatible with the type
                // we expect for such array?
                if (InterpreterConfiguration.enableRuntimeChecksOnAssignement) {
                    require(arrayValue.assignableTo(targetType)) {
                        "The value $arrayValue is not assignable to $targetType"
                    }
                }
                val indexValue = eval(target.index)
                val elementType = (targetType as ArrayType).element
                val evaluatedValue = coerce(currentOccurrenceFor(value, elementType), elementType)
                val index = indexValue.asInt().value.toInt()

                renderLog {
                    val logSource = { LogSourceData.fromNode(target.array) }
                    LazyLogEntry.produceAssignmentOfElement(logSource, target.array, index, value)
                }

                arrayValue.setElement(index, evaluatedValue)
                return evaluatedValue
            }
            is SubstExpr -> {
                val oldValue = eval(target.string).asString().value
                val length = target.length?.let { eval(it).asInt().value.toInt() }
                val start = eval(target.start).asInt().value.toInt() - 1

                val newValue =
                    if (length == null) {
                        StringValue(oldValue.replaceRange(start, oldValue.length, value.asString().value))
                    } else {
                        val paddedValue = value.asString().value.padEnd(length)
                        StringValue(oldValue.replaceRange(start, start + length, paddedValue))
                    }

                return assign(target.string as AssignableExpression, newValue)
            }
            is SubarrExpr -> {
                // replace portion of array with another array or with a scalar value (e.g. *BLANKS, *ZEROS),
                // which is assigned to every element of the portion
                val start: Int = eval(target.start).asInt().value.toInt()
                val numberOfElement: Int? =
                    if (target.numberOfElements != null) eval(target.numberOfElements).asInt().value.toInt() else null
                val array: ArrayValue = eval(target.array).asArray().copy()
                // without the number of elements the portion goes up to the last element
                val to: Int = if (numberOfElement == null) array.arrayLength() else start + numberOfElement - 1
                // replace elements
                val elementType = target.type().asArray().element
                var j = 1
                for (i in start..to) {
                    val element =
                        when {
                            value is ArrayValue -> value.getElement(j)
                            else -> value
                        }
                    array.setElement(i, coerce(currentOccurrenceFor(element, elementType), elementType))
                    j++
                }
                return assign(target.array as AssignableExpression, array)
            }
            is LenExpr -> {
                require((target.value as? DataRefExpr)?.variable?.referred is DataDefinition)
                val dataDefinition: DataDefinition = (target.value as DataRefExpr).variable.referred!! as DataDefinition

                when {
                    dataDefinition.type is StringType -> dataDefinition.resizeStringSize(value.asInt().value.toInt())
                    else -> target.todo("Implements redefinition of ${dataDefinition.type.javaClass.name}")
                }
                return value
            }
            is QualifiedAccessExpr -> {
                when (val container = eval(target.container)) {
                    is DataStructValue -> {
                        container.set(
                            target.field.referred!!,
                            coerce(currentOccurrenceFor(value, target.field.referred!!.type), target.field.referred!!.type),
                        )
                    }

                    is OccurableDataStructValue -> {
                        container.value()[target.field.referred!!]
                        container.value().set(
                            target.field.referred!!,
                            coerce(currentOccurrenceFor(value, target.field.referred!!.type), target.field.referred!!.type),
                        )
                    }
                }
                return value
            }
            is IndicatorExpr -> {
                val index = target.indexExpression?.let { eval(it).asInt().value.toInt() } ?: target.index
                val coercedValue = coerce(value, BooleanType)
                getIndicators()[index] = coercedValue.asBoolean()
                return coercedValue
            }
            is GlobalIndicatorExpr -> {
                return if (value.assignableTo(BooleanType)) {
                    val coercedValue = coerce(value, BooleanType)
                    for (index in ALL_PREDEFINED_INDEXES) {
                        getIndicators()[index] = coercedValue.asBoolean()
                    }
                    coercedValue
                } else {
                    val coercedValue = coerce(value, ArrayType(BooleanType, 100)).asArray()
                    for (index in ALL_PREDEFINED_INDEXES) {
                        getIndicators()[index] = coercedValue.getElement(index).asBoolean()
                    }
                    coercedValue
                }
            }
            else -> TODO(target.toString())
        }
    }

    override fun assign(
        target: AssignableExpression,
        value: Expression,
        operator: AssignmentOperator,
        halfAdjust: Boolean,
    ): Value =
        when (operator) {
            NORMAL_ASSIGNMENT -> {
                // the increment shortcut is for scalars: an array is incremented element by element (jariko issue 928)
                if (target is DataRefExpr &&
                    value is PlusExpr &&
                    value.right is IntLiteral &&
                    target.variable.referred!!.type !is ArrayType &&
                    value.left.render() == target.render()
                ) {
                    val amount = (value.right as IntLiteral).value
                    increment(target.variable.referred!!, amount)
                } else {
                    val newValue = eval(value).halfAdjusted(target, halfAdjust)
                    copyDataStructure(target, newValue) ?: assign(target, newValue)
                }
            }
            PLUS_ASSIGNMENT ->
                if (target is DataRefExpr && value is IntLiteral && target.variable.referred!!.type !is ArrayType) {
                    increment(target.variable.referred!!, value.value)
                } else {
                    assign(target, eval(PlusExpr(target, value, target.position)).halfAdjusted(target, halfAdjust))
                }
            MINUS_ASSIGNMENT -> assign(target, eval(MinusExpr(target, value, target.position)).halfAdjusted(target, halfAdjust))
            MULT_ASSIGNMENT -> assign(target, eval(MultExpr(target, value, target.position)).halfAdjusted(target, halfAdjust))
            // /= and **= with (H): not verified on IBM i, not rounded
            DIVIDE_ASSIGNMENT -> assign(target, eval(DivExpr(target, value, target.position)))
            EXP_ASSIGNMENT -> assign(target, eval(ExpExpr(target, value, target.position)))
        }

    /**
     * EVAL of a data structure to another one copies its content into the storage of the target, as a character string
     * cut or padded with blanks to the length of the target. Of a multiple occurrence data structure only the current
     * occurrence is read or written (verified on IBM i, jariko issue 978).
     *
     * @return null if [value] and [target] are not data structures, so the assignment is done in the usual way
     */
    private fun copyDataStructure(
        target: AssignableExpression,
        value: Value,
    ): Value? {
        val source =
            when (value) {
                is DataStructValue -> value
                is OccurableDataStructValue -> value.value()
                else -> return null
            }
        val dataDefinition = (target as? DataRefExpr)?.variable?.referred ?: return null
        val type =
            when (val targetType = dataDefinition.type) {
                is DataStructureType -> targetType
                is OccurableDataStructureType -> targetType.dataStructureType
                else -> return null
            }
        // a new instance: the former one may be shared (a parameter, an element of a data structure array), so it
        // must not be written into
        val copy = source.copyAs(type)
        val targetValue = globalSymbolTable[dataDefinition]
        val newValue =
            if (targetValue is OccurableDataStructValue) {
                targetValue.apply { replaceCurrent(copy) }
            } else {
                copy
            }
        set(dataDefinition, newValue)
        return newValue
    }

    /**
     * EVAL(H): a decimal result is rounded half up (away from zero) to the decimals of a numeric target, whatever the
     * expression (verified on IBM i, jariko issue 934). Array targets are not verified and keep the truncation.
     */
    private fun Value.halfAdjusted(
        target: AssignableExpression,
        halfAdjust: Boolean,
    ): Value {
        if (!halfAdjust || this !is DecimalValue) return this
        val type = target.type() as? NumberType ?: return this
        return DecimalValue(value.setScale(type.decimalDigits, java.math.RoundingMode.HALF_UP))
    }

    override fun assignEachElement(
        target: AssignableExpression,
        value: Expression,
        operator: AssignmentOperator,
    ): Value =
        when (operator) {
            NORMAL_ASSIGNMENT -> assignEachElement(target, eval(value))
            PLUS_ASSIGNMENT -> assignEachElement(target, eval(PlusExpr(target, value, target.position)))
            MINUS_ASSIGNMENT -> assignEachElement(target, eval(MinusExpr(target, value, target.position)))
            MULT_ASSIGNMENT -> assignEachElement(target, eval(MultExpr(target, value, target.position)))
            DIVIDE_ASSIGNMENT -> assignEachElement(target, eval(DivExpr(target, value, target.position)))
            EXP_ASSIGNMENT -> assignEachElement(target, eval(ExpExpr(target, value, target.position)))
        }

    private fun blankValue(
        dataDefinition: DataDefinition,
        forceElement: Boolean = false,
    ): Value {
        if (forceElement) TODO()
        return when (dataDefinition.type) {
            is DataStructureType -> createBlankFor(dataDefinition)
            is OccurableDataStructureType ->
                if (dataDefinition is DataDefinition && dataDefinition.inz) createBlankFor(dataDefinition) else dataDefinition.type.blank()
            else -> dataDefinition.type.blank()
        }
    }

    private fun getActivationGroupAssignedName(): String? {
        // for some reason, the run with mute annotation do not use RpgProgram.execute then, for now,
        // i need test whether programstack is empty or not
        return when {
            MainExecutionContext.getProgramStack().isEmpty() -> null
            else -> {
                val associatedActivationGroup = MainExecutionContext.getProgramStack().peek()?.activationGroup
                val activationGroup = associatedActivationGroup?.assignedName
                return configuration.jarikoCallback.getActivationGroup
                    .invoke(
                        getInterpretationContext().currentProgramName,
                        associatedActivationGroup,
                    )?.assignedName ?: activationGroup
            }
        }
    }

    open fun getMemorySliceId(): MemorySliceId? =
        getActivationGroupAssignedName()?.let {
            MemorySliceId(activationGroup = it, getInterpretationContext().currentProgramName)
        }

    /**
     * @return an instance of MemorySliceMgr, return null to disable serialization/deserialization
     * of symboltable
     * */
    open fun getMemorySliceMgr(): MemorySliceMgr? = MainExecutionContext.getMemorySliceMgr()

    /**
     * This function is called before the initialization of the interpreter.
     * */
    open fun beforeInitialization() {}

    /**
     * This function is called after the initialization of the interpreter.
     * @param load whether to also perform the physical storage load, see [MemorySliceMgr.associate].
     * */
    open fun afterInitialization(
        initialValues: Map<String, Value>,
        load: Boolean = true,
    ) {
        val slice = globalSymbolTable.restoreFromMemorySlice(getMemorySliceId(), getMemorySliceMgr(), initialValues, load)
        slice?.let {
            if (it.inzsrExecuted) status.inzsrExecuted.set(true)
            it.indicators.forEach { key -> getIndicators()[key] = BooleanValue.TRUE }
            status.klists.putAll(it.klists)
        }
    }

    private fun isExitingInRTMode(): Boolean {
        // LR indicator 'ON' means stateless, doesn't matter if RT is 'ON' too, LR wins!
        // RT indicator 'ON' means statefull (ONLY if LR indicator is 'OFF', as described above)

        val isLROn = getIndicators()[IndicatorType.LR.name.toIndicatorKey()]?.value
        val isRTOn = getIndicators()[IndicatorType.RT.name.toIndicatorKey()]?.value ?: false

        val exitRT = isRTOn && (isLROn == null || !isLROn)

        return configuration.jarikoCallback.exitInRT.invoke(
            getInterpretationContext().currentProgramName,
        ) ?: exitRT
    }

    /**
     * Called when the program exits without keeping its state: puts its files back to what the next activation expects.
     * Procedures don't own the files (they share the ones of the program that called them), so they override it.
     */
    protected open fun releaseFiles() {
        status.dbFileMap.resetForNewActivation()
    }

    // Set when the program ends without keeping its state: its numbered indicators are off at the next activation.
    // They are not removed at once, as the caller of the interpreter may still read them.
    private var resetIndicators = false

    /** Procedures share the indicators of the program that called them, so they override it. */
    protected open fun releaseIndicators() {
        resetIndicators = true
    }

    // I had to introduce this function, which will be called from external, because symbol table cleaning before exits
    // could make failing RpgProgram.execute.
    // The failure depends on whether that the initialvalues are searched in symboltable
    open fun doSomethingAfterExecution() {
        endExecution(exitingRT = isExitingInRTMode())
    }

    /** The program failed: it is ended whatever its indicators say, so that its next call starts it again. */
    fun endAfterFailure() {
        endExecution(exitingRT = false)
    }

    private fun endExecution(exitingRT: Boolean) {
        MainExecutionContext.getAttributes()[getMemorySliceId()?.getAttributeKey()]?.let {
            val slice = it as MemorySlice
            slice.persist = exitingRT
            slice.inzsrExecuted = status.inzsrExecuted.get()
            slice.indicators =
                getIndicators().filter { (key, value) -> key in IndicatorType.Predefined.range && value.value }.keys.toList()
            slice.klists = HashMap(status.klists)
            if (!exitingRT) {
                getMemorySliceMgr()?.discardState(slice.memorySliceId)
            }
        }
        if (!exitingRT) {
            globalSymbolTable.clear()
            // files are closed at exit: the next activation of this program finds them at their first record
            releaseFiles()
            releaseIndicators()
            // if I exit in LR have to mark inzsrExecuted to false
            status.inzsrExecuted.set(false)
        }
        clearStatelessIndicators()
    }

    /**
     * Called when the interpreter has run: the indicators above 99 are not carried to the next activation. Procedures
     * share the indicators of the program that called them, so they override it.
     */
    protected open fun clearStatelessIndicators() {
        getIndicators().clearStatelessIndicators()
    }

    /** RETURN ends a program as RT does, unless LR is on. */
    override fun onReturnStatement() {
        getIndicators()[IndicatorType.RT.name.toIndicatorKey()] = BooleanValue.TRUE
    }

    private fun execINZSR(compilationUnit: CompilationUnit) {
        if (!status.inzsrExecuted.get()) {
            val name = "*INZSR"
            status.inzsrExecuted.set(true)
            compilationUnit.subroutines
                .firstOrNull { subroutine ->
                    subroutine.name.equals(other = name, ignoreCase = true)
                }?.let { subroutine ->
                    ExecuteSubroutine(
                        subroutine = ReferenceByName(name, subroutine),
                        position = subroutine.position,
                    ).execute(this)
                }
        }
    }

    /**
     * Execute a statement keeping track of its state for observability purposes
     */
    private inline fun execute(statement: Statement) {
        val callback = configuration.jarikoCallback
        val trace = toTracePoint(statement)

        val internalExecute = {
            val sourceProducer =
                if (loggingContext.logsEnabled) {
                    { LogSourceData.fromNode(statement) }
                } else {
                    null
                }
            sourceProducer?.let { loggingContext.openLoggingScope(statement, it) }
            val attachBeforeProfilingAnnotations = statement.getProfilingAnnotations(ProfilingAnnotationAttachStrategy.AttachToNext)
            val attachAfterProfilingAnnotations = statement.getProfilingAnnotations(ProfilingAnnotationAttachStrategy.AttachToPrevious)

            executeProfiling(attachBeforeProfilingAnnotations)
            if (sourceProducer != null) {
                // Only the logging needs the program name: a procedure builds it at every request
                val programName = this.getInterpretationContext().currentProgramName
                val executionTime = measureNanoTime { statement.execute(this) }.nanoseconds
                loggingContext.closeLoggingScope(statement, programName, sourceProducer, executionTime)
            } else {
                // Nobody will read the elapsed time: avoid reading the clock twice for every statement
                statement.execute(this)
            }
            executeProfiling(attachAfterProfilingAnnotations)
        }

        trace?.let { callback.traceBlock(it) { internalExecute() } } ?: internalExecute()
    }

    /**
     * Produce the error description associated to this statement
     */
    private fun Statement.errorDescription(
        throwable: Throwable,
        programName: String = getInterpretationContext().currentProgramName,
    ): String {
        val source = this.position!!.relative().second
        return "Program $programName - " +
            "Issue executing ${this.javaClass.simpleName} at absolute line ${this.position!!.start.line} " +
            "of $source.\n${throwable.message}"
    }

    private fun CompilationUnit.getRelevantDataAreas(): Map<String, String> {
        if (this.isProcedure) return this.getContainingCompilationUnit()!!.getRelevantDataAreas()
        return this.dataAreas
    }

    override fun onInterpretationEnd() {
        loggingContext.emitAnalyticsReport()
    }
}

// Each element of a varying array gets the value as it is: coercing the string to the array would pad them
internal fun initialFieldValue(
    value: Value,
    type: Type,
): Value =
    if (value is StringValue && type is ArrayType && type.element is StringType && type.element.hasLengthPrefix()) {
        createArrayValue(type.element, type.nElements) {
            StringValue(value.value.take(type.element.length), varying = true)
        }
    } else {
        coerce(value, type)
    }
