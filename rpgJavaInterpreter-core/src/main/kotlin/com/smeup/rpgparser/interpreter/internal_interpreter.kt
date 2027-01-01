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
import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.parsing.ast.*
import com.smeup.rpgparser.parsing.ast.AssignmentOperator.*
import com.smeup.rpgparser.parsing.parsetreetoast.error
import com.smeup.rpgparser.parsing.parsetreetoast.resolveAndValidate
import com.smeup.rpgparser.parsing.parsetreetoast.todo
import com.smeup.rpgparser.utils.ComparisonOperator.*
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

    /** What happens around the main body (see [ProgramActivation]): this interpreter runs its statements. */
    internal val activation =
        ProgramActivation(systemInterface, configuration, globalSymbolTable, status, loggingContext, RuntimeOfInterpreter())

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

    fun simplyInitialize(
        compilationUnit: CompilationUnit,
        initialValues: Map<String, Value>,
    ) {
        activation.initialize(compilationUnit, initialValues)
    }

    fun execute(
        compilationUnit: CompilationUnit,
        initialValues: Map<String, Value>,
        reinitialization: Boolean = true,
        callerParams: Map<String, Value> = initialValues,
    ) = activation.execute(compilationUnit, initialValues, reinitialization, callerParams)

    /**
     * Execute a [MainBody]
     * @param main The [MainBody]
     * @return what ended it before its last statement, a RETURN or a failure (see [ActivationRuntime.runMain])
     */
    private fun execute(main: MainBody): Throwable? {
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

        return throwable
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
        throwable.fireErrorEvent(position, configuration)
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
                    IllegalArgumentException(
                        statement.errorDescription(t, programName),
                        t,
                    ).fireErrorEvent(statement.position, configuration)
                } else {
                    t
                }
            else -> RuntimeException(statement.errorDescription(t, programName), t).fireErrorEvent(statement.position, configuration)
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
        val failure = if (t is InterpreterProgramStatusErrorException) uncaughtStatusError(t, programName, configuration) else t
        reportOnStandardError(failure)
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
        truncate: Boolean,
    ): Value {
        val value = this[dataDefinition]
        if (value is NumberValue) {
            val sum = value.increment(amount)
            val newValue = if (truncate) sum.truncatedToIntegerDigitsOf(dataDefinition.type) else sum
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
        } else if (dataDefinition.type is OccurableDataStructureType &&
            (
                value is StringValue ||
                    value is BlanksValue ||
                    value is ZeroValue ||
                    value is AllValue ||
                    value is HiValValue ||
                    value is LowValValue
            )
        ) {
            // a string or a figurative constant goes into the current occurrence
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

    /**
     * EVAL %LEN(field) = length: the current length of a VARYING field, which keeps its declaration. The characters
     * added by a longer length are blanks. The statuses are those of IBM i (verified, jariko issue 1041).
     */
    private fun setCurrentLength(
        field: AssignableExpression,
        length: Long,
    ) {
        val type = field.type()
        // IBM i does not compile it for a fixed-length field
        if (type !is StringType || !type.varying) field.todo("%LEN can be assigned only for a VARYING field")
        if (length < 0) {
            throw ProgramStatusCode.INTERMEDIATE_RESULT_TOO_SMALL.toThrowable("%LEN of ${field.render()} set to $length")
        }
        if (length > type.length) {
            throw ProgramStatusCode.VARIABLE_LENGTH_FIELD_INVALID.toThrowable("%LEN of ${field.render()} set to $length")
        }
        val current = eval(field).asString().value
        val characters = current.take(length.toInt()).padEnd(length.toInt())
        assign(field, StringValue(characters, varying = true))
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

                // only these characters change: the value is cut or completed to them (jariko issue 1026), except up to
                // the end of an unlimited string, which takes the whole value
                val openEnded = target.isOpenEnded()
                val replaced = substTargetLength(oldValue.length, start, length, openEnded)
                val newCharacters =
                    when {
                        openEnded && value is ZeroValue -> value.asString().value
                        // a figurative constant fills them all
                        value is BlanksValue || value is ZeroValue || value is AllValue || value is HiValValue || value is LowValValue ->
                            coerce(value, StringType(replaced)).asString().value
                        openEnded -> value.asString().value
                        else ->
                            value
                                .asString()
                                .value
                                .take(replaced)
                                .padEnd(replaced)
                    }
                val newValue = StringValue(oldValue.replaceRange(start, start + replaced, newCharacters))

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
                // an array shorter than the portion leaves the rest of it as it is
                val last = if (value is ArrayValue) minOf(to, start + value.arrayLength() - 1) else to
                for (i in start..last) {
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
                setCurrentLength(target.value as AssignableExpression, value.asInt().value)
                return value
            }
            is QualifiedAccessExpr -> {
                when (val container = eval(target.container)) {
                    is DataStructValue -> {
                        container.set(target.field.referred!!, coerceToSubfield(value, target.field.referred!!, container))
                    }

                    is OccurableDataStructValue -> {
                        container.value()[target.field.referred!!]
                        container.value().set(
                            target.field.referred!!,
                            coerceToSubfield(value, target.field.referred!!, container.value()),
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

    /** [value] as the subfield [field] of [structure] takes it: a shorter array leaves the other elements as they are. */
    private fun coerceToSubfield(
        value: Value,
        field: FieldDefinition,
        structure: DataStructValue,
    ): Value {
        val coerced = coerce(currentOccurrenceFor(value, field.type), field.type)
        if (value is ArrayValue && coerced is ArrayValue && value.arrayLength() < coerced.arrayLength()) {
            val current = structure[field] as ArrayValue
            for (i in (value.arrayLength() + 1)..coerced.arrayLength()) {
                coerced.setElement(i, current.getElement(i))
            }
        }
        return coerced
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
                    val newValue =
                        when {
                            // *ON and *OFF fill a %SUBST; an indicator variable, also a BooleanValue, is one character
                            target is SubstExpr && value is OnRefExpr && !target.isOpenEnded() -> AllValue("1")
                            target is SubstExpr && value is OffRefExpr && !target.isOpenEnded() -> AllValue("0")
                            else -> evalFor(target, value).halfAdjusted(target, halfAdjust)
                        }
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

    /** The value of [expression] assigned to [target]: *ON and *OFF fill it, whatever its type but an indicator. */
    private fun evalFor(
        target: AssignableExpression,
        expression: Expression,
    ): Value =
        // the type of the target is read only for these two constants: this is on the path of every EVAL
        if (expression is OnRefExpr || expression is OffRefExpr) {
            indicatorConstantFill(expression, target.type()) ?: eval(expression)
        } else {
            eval(expression)
        }

    /**
     * `%SUBST(S:start)` with S an unlimited string: as the target of an EVAL the value replaces the rest of S, which
     * grows or gets shorter. Unlimited strings are an extension of jariko, without an IBM i behaviour to follow.
     */
    private fun SubstExpr.isOpenEnded() = length == null && string.type() is UnlimitedStringType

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
            NORMAL_ASSIGNMENT -> assignEachElement(target, evalFor(target, value))
            PLUS_ASSIGNMENT -> assignEachElement(target, eval(PlusExpr(target, value, target.position)))
            MINUS_ASSIGNMENT -> assignEachElement(target, eval(MinusExpr(target, value, target.position)))
            MULT_ASSIGNMENT -> assignEachElement(target, eval(MultExpr(target, value, target.position)))
            DIVIDE_ASSIGNMENT -> assignEachElement(target, eval(DivExpr(target, value, target.position)))
            EXP_ASSIGNMENT -> assignEachElement(target, eval(ExpExpr(target, value, target.position)))
        }

    open fun getMemorySliceId(): MemorySliceId? = activation.memorySliceIdOfProgram()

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
        activation.restoreState(initialValues, load)
    }

    /**
     * Called when the program exits without keeping its state: puts its files back to what the next activation expects.
     * Procedures don't own the files (they share the ones of the program that called them), so they override it.
     */
    protected open fun releaseFiles() {
        status.dbFileMap.resetForNewActivation()
    }

    /** Procedures share the indicators of the program that called them, so they override it. */
    protected open fun releaseIndicators() {
        activation.resetIndicatorsAtNextRun()
    }

    /** To be called after [execute], once the parameters to give back are read (see [ProgramActivation.end]). */
    open fun doSomethingAfterExecution() = activation.end()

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

    override fun onInterpretationEnd() {
        loggingContext.emitAnalyticsReport()
    }

    /** This interpreter as its activation sees it, the methods a procedure overrides included. */
    private inner class RuntimeOfInterpreter : ActivationRuntime {
        override val programName: String get() = getInterpretationContext().currentProgramName

        override fun eval(expression: Expression): Value = this@InternalInterpreter.eval(expression)

        override fun store(
            data: AbstractDataDefinition,
            value: Value,
        ) = set(data, value)

        override fun assign(
            target: AssignableExpression,
            value: Value,
        ) {
            this@InternalInterpreter.assign(target, value)
        }

        override fun executeMutes(
            annotations: MutableList<MuteAnnotation>,
            compilationUnit: CompilationUnit,
            line: String,
        ) = this@InternalInterpreter.executeMutes(annotations, compilationUnit, line)

        override fun runInzsr(subroutine: Subroutine) =
            ExecuteSubroutine(
                subroutine = ReferenceByName("*INZSR", subroutine),
                position = subroutine.position,
            ).execute(this@InternalInterpreter)

        override fun runMain(main: MainBody): Throwable? = execute(main)

        override fun beforeInitialization() = this@InternalInterpreter.beforeInitialization()

        override fun afterInitialization(
            initialValues: Map<String, Value>,
            load: Boolean,
        ) = this@InternalInterpreter.afterInitialization(initialValues, load)

        override val memorySliceId: MemorySliceId? get() = getMemorySliceId()

        override val memorySliceMgr: MemorySliceMgr? get() = getMemorySliceMgr()

        override fun releaseFilesAndIndicators() {
            releaseFiles()
            releaseIndicators()
        }

        override fun clearStatelessIndicators() = this@InternalInterpreter.clearStatelessIndicators()
    }
}
