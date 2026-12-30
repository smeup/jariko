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

import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.execution.ErrorEvent
import com.smeup.rpgparser.execution.ErrorEventSource
import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.logging.ProgramUsageType
import com.smeup.rpgparser.parsing.ast.AssignableExpression
import com.smeup.rpgparser.parsing.ast.BlanksRefExpr
import com.smeup.rpgparser.parsing.ast.CompilationUnit
import com.smeup.rpgparser.parsing.ast.CompileTimeArray
import com.smeup.rpgparser.parsing.ast.Expression
import com.smeup.rpgparser.parsing.ast.HiValExpr
import com.smeup.rpgparser.parsing.ast.IndicatorType
import com.smeup.rpgparser.parsing.ast.IntLiteral
import com.smeup.rpgparser.parsing.ast.LowValExpr
import com.smeup.rpgparser.parsing.ast.MainBody
import com.smeup.rpgparser.parsing.ast.MuteAnnotation
import com.smeup.rpgparser.parsing.ast.ParmsExpr
import com.smeup.rpgparser.parsing.ast.PlistParam
import com.smeup.rpgparser.parsing.ast.RealLiteral
import com.smeup.rpgparser.parsing.ast.Statement
import com.smeup.rpgparser.parsing.ast.StringLiteral
import com.smeup.rpgparser.parsing.ast.Subroutine
import com.smeup.rpgparser.parsing.ast.ZeroExpr
import com.smeup.rpgparser.parsing.ast.toIndicatorKey
import com.smeup.rpgparser.parsing.facade.dumpSource
import com.smeup.rpgparser.parsing.parsetreetoast.RpgType
import com.smeup.rpgparser.utils.chunkAs
import com.smeup.rpgparser.utils.getContainingCompilationUnit
import com.smeup.rpgparser.utils.resizeTo
import com.strumenta.kolasu.model.Position
import java.util.TreeMap
import kotlin.system.measureNanoTime
import kotlin.time.Duration.Companion.nanoseconds

/**
 * What an activation ([ProgramActivation]) asks to the runtime of the program: to evaluate the expressions of its
 * declarations, to store its variables, to run its statements. Everything else an activation needs, the symbol table,
 * the status, the configuration and the logs, does not depend on the runtime.
 */
internal interface ActivationRuntime {
    /** The program, or the procedure, in execution. */
    val programName: String

    /** The value of an expression of the declarations: an INZ value, *PARMS. */
    fun eval(expression: Expression): Value

    /** Stores [value], already coerced, in the variable or subfield [data]. */
    fun store(
        data: AbstractDataDefinition,
        value: Value,
    )

    /** Assigns [value] to [target], an array element which is factor 1 of a PARM of the *ENTRY PLIST. */
    fun assign(
        target: AssignableExpression,
        value: Value,
    )

    /** Checks the MUTE annotations of a data definition. */
    fun executeMutes(
        annotations: MutableList<MuteAnnotation>,
        compilationUnit: CompilationUnit,
        line: String,
    )

    /** Runs the statements of *INZSR. */
    fun runInzsr(subroutine: Subroutine)

    /**
     * Runs the main body, its GOTOs included. What ended it before its last statement, a RETURN or a failure, is given
     * back and not thrown: every RETURN would be thrown and caught once more.
     */
    fun runMain(main: MainBody): Throwable?

    // What a procedure run by the old runtime does in its own way: it has no memory slice but the one of its STATIC
    // data, and the files and the indicators are the ones of the program

    /** Before the variables get their initial values. */
    fun beforeInitialization()

    /** After it: restores the memory slice, with [ProgramActivation.restoreState]. */
    fun afterInitialization(
        initialValues: Map<String, Value>,
        load: Boolean,
    )

    val memorySliceId: MemorySliceId?

    val memorySliceMgr: MemorySliceMgr?

    /** The program ends without keeping its state. */
    fun releaseFilesAndIndicators()

    /** The program has run: the indicators above 99 are not carried to its next activation. */
    fun clearStatelessIndicators()
}

/**
 * The activation of a program, the same for both runtimes: what happens around its main body. [execute] gives the
 * variables their initial values and the parameters, restores the memory slice, runs *INZSR and the main body; [end],
 * or [endAfterFailure], keeps or drops the state as RT and LR say. The caller, [RpgProgram], calls the host between the
 * two and reads the parameters to give back. The order of the steps can be seen from outside (callbacks, traces, logs,
 * storage of the memory slices): do not change it.
 *
 * One instance serves every run of a program, as its symbol table does. Also the procedures the old runtime runs go
 * through it, each call with an instance of its own.
 */
internal class ProgramActivation(
    private val systemInterface: SystemInterface,
    private val configuration: Configuration,
    private val symbolTable: ISymbolTable,
    private val status: InterpreterStatus,
    private val loggingContext: InterpreterLoggingContext,
    private val runtime: ActivationRuntime,
) {
    // Set when the program ends without keeping its state: its numbered indicators are off at the next activation.
    // They are not removed at once, as the caller of the interpreter may still read them.
    private var resetIndicators = false

    fun resetIndicatorsAtNextRun() {
        resetIndicators = true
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
                    status.indicators.keys.removeIf { it in IndicatorType.Predefined.range }
                    resetIndicators = false
                }
                initialize(compilationUnit, caseInsensitiveMap(initialValues), reinitialization)
                runInzsr(compilationUnit)
                if (compilationUnit.minTimeOut == null) {
                    runMainBody(compilationUnit.main)
                } else {
                    val elapsed =
                        measureNanoTime {
                            runMainBody(compilationUnit.main)
                        }.nanoseconds

                    if (elapsed.inWholeMilliseconds > compilationUnit.minTimeOut!!) {
                        throw InterpreterTimeoutException(
                            runtime.programName,
                            elapsed.inWholeMilliseconds,
                            compilationUnit.minTimeOut!!,
                        )
                    }
                }
            }.onFailure {
                if (it is ReturnException) {
                    status.returnValue = it.returnValue
                } else {
                    reportOnStandardError(it)
                    throw it
                }
            }
    }

    private fun caseInsensitiveMap(aMap: Map<String, Value>): Map<String, Value> {
        val result = TreeMap<String, Value>(String.CASE_INSENSITIVE_ORDER)
        result.putAll(aMap)
        return result
    }

    /** Runs the main body: a status error no MONITOR caught becomes a RuntimeException, reported to the host. */
    private fun runMainBody(main: MainBody) {
        val end = runtime.runMain(main) ?: return
        throw if (end is InterpreterProgramStatusErrorException) uncaughtStatusError(end, runtime.programName, configuration) else end
    }

    // InterpreterLoggingContext.renderLog is inline: it is not copied at every call
    private fun renderLog(producer: () -> LazyLogEntry?) = loggingContext.renderLog(producer)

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

    /** *INZSR runs once, until the program ends without keeping its state. */
    private fun runInzsr(compilationUnit: CompilationUnit) {
        if (!status.inzsrExecuted.get()) {
            status.inzsrExecuted.set(true)
            compilationUnit.subroutines
                .firstOrNull { it.name.equals("*INZSR", ignoreCase = true) }
                ?.let { runtime.runInzsr(it) }
        }
    }

    private fun CompilationUnit.getRelevantDataAreas(): Map<String, String> {
        if (this.isProcedure) return this.getContainingCompilationUnit()!!.getRelevantDataAreas()
        return this.dataAreas
    }

    fun initialize(
        compilationUnit: CompilationUnit,
        initialValues: Map<String, Value>,
        reinitialization: Boolean = true,
    ) {
        val callback = configuration.jarikoCallback
        val initTrace = JarikoTrace(JarikoTraceKind.SymbolTable, "INIT")
        val logSourceProducer = { LogSourceData.fromNode(compilationUnit) }

        // Captured once, before the symbol table is possibly populated below, so the LOAD block further down
        // can reuse the same decision: a program re-entered with reinitialization == false and a non-empty
        // table already holds authoritative in-memory state, so reloading from storage would overwrite it with
        // stale data (nothing can have been persisted mid-request, since store() only runs once at request end).
        val needsReinitialization = reinitialization || symbolTable.isEmpty()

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
                runtime.beforeInitialization()
                // Logging must see every assignment: the template, which skips them, is only used when it is off
                val concreteTable = symbolTable as? SymbolTable
                val template =
                    if (concreteTable == null || loggingContext.logsEnabled || MainExecutionContext.isLoggingEnabled) {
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
                            concreteTable!!.putInitial(it, value)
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

                                    it.initializationValue != null -> initialValueOf(it.initializationValue, it.type)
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
                                        val fieldValue =
                                            initialFieldValue(initialValueOf(field.initializationValue, field.type), field.type)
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
                                    // A parameter of the *ENTRY PLIST may be defined elsewhere, with *LIKE DEFINE
                                    val passedValue = initialValues[it.name]?.takeUnless { passed -> passed is NullValue }
                                    passedValue ?: if (it.type is KListType) null else it.type.blank()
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
                        runtime.store(it, value)
                    }

                    if (value != null) {
                        runtime.store(it, coerce(value, it.type))
                        if (it is DataDefinition) {
                            try {
                                val tmpValue = symbolTable[it]
                                if (tmpValue !is NullValue) {
                                    it.defaultValue = tmpValue.copy()
                                }
                            } catch (exc: IllegalArgumentException) {
                                it.defaultValue = null
                            }
                        }
                        runtime.executeMutes(it.muteAnnotations, compilationUnit, "(data definition)")
                        if (recording != null && hasConstantInitialValue(it, compilationUnit, initialValues)) {
                            try {
                                val initial = symbolTable[it].independentCopy(it.type)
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
                    runtime.store(def, coerce(iv.value, def.type))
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
        // physical storage load runs - association is what makes endExecution find the slice
        // again and mark it persist-worthy for the batched store() at the end of the request. Only the
        // physical load+overwrite (load = needsReinitialization) is skipped when the table already holds
        // this program's authoritative in-memory state (re-entered within the same request, not cleared).
        val loadTrace = JarikoTrace(JarikoTraceKind.SymbolTable, "LOAD")
        callback.traceBlock(loadTrace) {
            renderLog { LazyLogEntry.produceInformational(logSourceProducer, "SYMTBLLOAD", "START") }
            renderLog { LazyLogEntry.produceStatement(logSourceProducer, "SYMTBLLOAD", "START") }

            val loadElapsed =
                measureNanoTime {
                    runtime.afterInitialization(initialValues, load = needsReinitialization)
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
                runtime.assign(param.factor1!!, symbolTable[param.result.name])
            }
        }
    }

    /**
     * Re-evaluates DS fields initialized with the `*PARMS` keyword, overriding any stale value
     * that activation-group memory-slice restoration may have just applied to them.
     */
    private fun refreshParmsKeywordFields(compilationUnit: CompilationUnit) {
        compilationUnit.parmsKeywordFields.forEach { (ds, field) ->
            val fieldValue = coerce(runtime.eval(field.initializationValue as ParmsExpr), field.type)
            when (val value = symbolTable[ds.name]) {
                is DataStructValue -> value.set(field, fieldValue)
                is OccurableDataStructValue -> value.initializeField(field, fieldValue)
                else -> Unit
            }
        }
    }

    /**
     * Re-applies the current invocation's argument values to the data definitions listed in the
     * program's `*ENTRY` PLIST, overriding any stale value that activation-group memory-slice
     * restoration ([ActivationRuntime.afterInitialization]) may have just applied to them.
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
                    runtime.store(dataDefinition, coerce(value, dataDefinition.type))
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

    /** The value of an INZ: *ON and *OFF fill the field, as in an EVAL. */
    private fun initialValueOf(
        expression: Expression,
        type: Type,
    ): Value = indicatorConstantFill(expression, type) ?: runtime.eval(expression)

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

    /** The default of [ActivationRuntime.afterInitialization]: the state of the program saved by an earlier request. */
    fun restoreState(
        initialValues: Map<String, Value>,
        load: Boolean,
    ) {
        val slice = symbolTable.restoreFromMemorySlice(runtime.memorySliceId, runtime.memorySliceMgr, initialValues, load)
        slice?.let {
            if (it.inzsrExecuted) status.inzsrExecuted.set(true)
            it.indicators.forEach { key -> status.indicators[key] = BooleanValue.TRUE }
            status.klists.putAll(it.klists)
        }
    }

    /** The memory slice of the program running: its activation group, which the host can change, and its name. */
    fun memorySliceIdOfProgram(): MemorySliceId? =
        getActivationGroupAssignedName()?.let {
            MemorySliceId(activationGroup = it, runtime.programName)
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
                        runtime.programName,
                        associatedActivationGroup,
                    )?.assignedName ?: activationGroup
            }
        }
    }

    private fun isExitingInRTMode(): Boolean {
        // LR indicator 'ON' means stateless, doesn't matter if RT is 'ON' too, LR wins!
        // RT indicator 'ON' means statefull (ONLY if LR indicator is 'OFF', as described above)

        val isLROn = status.indicators[IndicatorType.LR.name.toIndicatorKey()]?.value
        val isRTOn = status.indicators[IndicatorType.RT.name.toIndicatorKey()]?.value ?: false

        val exitRT = isRTOn && (isLROn == null || !isLROn)

        return configuration.jarikoCallback.exitInRT.invoke(
            runtime.programName,
        ) ?: exitRT
    }

    /**
     * The program has run. Not part of [execute]: the symbol table is cleared here, and the parameters to give back are
     * read from it before.
     */
    fun end() {
        endExecution(exitingRT = isExitingInRTMode())
    }

    /** The program failed: it is ended whatever its indicators say, so that its next call starts it again. */
    fun endAfterFailure() {
        endExecution(exitingRT = false)
    }

    private fun endExecution(exitingRT: Boolean) {
        MainExecutionContext.getAttributes()[runtime.memorySliceId?.getAttributeKey()]?.let {
            val slice = it as MemorySlice
            slice.persist = exitingRT
            slice.inzsrExecuted = status.inzsrExecuted.get()
            slice.indicators =
                status.indicators
                    .filter { (key, value) -> key in IndicatorType.Predefined.range && value.value }
                    .keys
                    .toList()
            slice.klists = HashMap(status.klists)
            if (!exitingRT) {
                runtime.memorySliceMgr?.discardState(slice.memorySliceId)
            }
        }
        if (!exitingRT) {
            symbolTable.clear()
            // files are closed at exit: the next activation of this program finds them at their first record
            runtime.releaseFilesAndIndicators()
            // if I exit in LR have to mark inzsrExecuted to false
            status.inzsrExecuted.set(false)
        }
        runtime.clearStatelessIndicators()
    }
}

/** Reports this error, raised at [position], to the host, and gives it back. */
internal fun Throwable.fireErrorEvent(
    position: Position?,
    configuration: Configuration,
): Throwable {
    val errorEvent =
        ErrorEvent(this, ErrorEventSource.Interpreter, position?.start?.line, position?.relative()?.second)
    errorEvent.pushRuntimeErrorEvent()
    configuration.jarikoCallback.onError.invoke(errorEvent)
    return this
}

/** What an error raised by this statement of [programName] says. */
internal fun Statement.errorDescription(
    throwable: Throwable,
    programName: String,
): String {
    val source = this.position!!.relative().second
    return "Program $programName - " +
        "Issue executing ${this.javaClass.simpleName} at absolute line ${this.position!!.start.line} " +
        "of $source.\n${throwable.message}"
}

/** What a status error no MONITOR caught becomes at the end of the main body of [programName], reported to the host. */
internal fun uncaughtStatusError(
    error: InterpreterProgramStatusErrorException,
    programName: String,
    configuration: Configuration,
): Throwable = RuntimeException(error.statement!!.errorDescription(error, programName), error).fireErrorEvent(error.position, configuration)

/** The failure which ends a program or a procedure, with the source of the program when the host wants it. */
internal fun reportOnStandardError(failure: Throwable) {
    if (!MainExecutionContext.getProgramStack().isEmpty()) {
        MainExecutionContext.getProgramStack().peek().cu.source?.apply {
            System.err.println(failure.message)
            System.err.println(this.dumpSource())
        }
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
