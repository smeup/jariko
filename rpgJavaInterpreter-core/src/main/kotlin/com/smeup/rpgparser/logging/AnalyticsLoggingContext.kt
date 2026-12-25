package com.smeup.rpgparser.logging

import com.smeup.rpgparser.interpreter.LazyLogEntry
import com.smeup.rpgparser.interpreter.LogEntry
import com.smeup.rpgparser.interpreter.LogSourceData
import com.smeup.rpgparser.interpreter.SymbolTableAction
import kotlin.collections.getOrPut
import kotlin.collections.set
import kotlin.time.Duration
import kotlin.time.Duration.Companion.nanoseconds

/**
 * Object used to store metadata for ANALYTICS log channel.
 * @see LogChannel.ANALYTICS
 */
class AnalyticsLoggingContext {
    private val programUsageTable = ProgramUsageTable()
    private val programCalls = mutableMapOf<String, UsageMeasurement>()
    private val subroutineCalls = mutableMapOf<String, SubroutineUsage>()
    private var renderingTimeMeasurement = UsageMeasurement.new()
    private var interpretationTimeMeasurement = UsageMeasurement.new()

//    private val statementScope = Stack<String>()
//    private val expressionScope = Stack<String>()

    /**
     * Checks whether we are in a CompositeStatement scope or not.
     */
//    val isExecutingCompositeStatement get() = statementScope.isNotEmpty()

    /**
     * Checks whether we are executing an expression or not.
     */
//    val isExecutingExpression get() = expressionScope.isNotEmpty()

    /**
     * Records the beginning of the execution of a CompositeStatement.
     */
//    fun enterCompositeStatement(entity: String) { statementScope.push(entity) }

    /**
     * Records the end of the execution of a CompositeStatement.
     */
//    fun exitCompositeStatement() { statementScope.pop() }

    /**
     * Records the beginning of the execution of an expression.
     */
//    fun enterExpression(entity: String) { expressionScope.push(entity) }

    /**
     * Records the end of the execution of an expression.
     */
//    fun exitExpression() { expressionScope.pop() }

    /**
     * Records log rendering duration.
     */
    fun recordRenderingDuration(time: Duration) {
        renderingTimeMeasurement = renderingTimeMeasurement.hit(time)
    }

    /**
     * Records interpretation duration.
     */
    fun recordInterpretationDuration(time: Duration) {
        interpretationTimeMeasurement = interpretationTimeMeasurement.hit(time)
    }

    /**
     * Records the execution of an expression.
     * @see ILoggableExpression
     */
    fun recordExpressionExecution(
        program: String,
        entity: String,
        time: Duration,
    ) = programUsageTable.recordExpression(program, entity, time)

    /**
     * Records an interaction with the symbol table.
     * @see SymbolTableAction
     */
    fun recordSymbolTableAccess(
        program: String,
        action: SymbolTableAction,
        time: Duration,
    ) = programUsageTable.recordSymbolTableAction(program, action, time)

    /**
     * Records a parsing step.
     */
    fun recordParsing(
        program: String,
        step: String,
        time: Duration,
    ) = programUsageTable.recordParsing(program, step, time)

    fun recordUsage(
        program: String,
        type: ProgramUsageType,
        entity: String,
        time: Duration,
    ) = when (type) {
        ProgramUsageType.Parsing -> recordParsing(program, entity, time)
        ProgramUsageType.Statement -> recordStatementExecution(program, entity, time)
        ProgramUsageType.Expression -> recordExpressionExecution(program, entity, time)
        ProgramUsageType.SymbolTable -> recordSymbolTableAccess(program, SymbolTableAction.valueOf(entity), time)
        ProgramUsageType.LogRendering -> recordRenderingDuration(time)
        ProgramUsageType.Interpretation -> recordInterpretationDuration(time)
    }

    /**
     * Records the execution of a statement.
     * @see ILoggableStatement
     */
    fun recordStatementExecution(
        program: String,
        entity: String,
        time: Duration,
    ) = programUsageTable.recordStatement(program, entity, time)

    /**
     * Records the execution of a nested statement.
     * @see ILoggableStatement
     */
//    fun recordNestedStatementExecution(program: String, entity: String, time: Duration) =
//        programUsageTable.recordNestedStatement(program, statementScope, entity, time)

    /**
     * Records the execution of a nested expression from the current expression scope state.
     * @see ILoggableExpression
     */
//    fun recordNestedExpressionExecutionFromScope(program: String, time: Duration) =
//        programUsageTable.recordNestedExpression(program, expressionScope, time)

    /**
     * Records the execution of a call
     */
    fun recordCall(
        program: String,
        time: Duration,
    ) {
        val measurement = programCalls.getOrPut(program) { UsageMeasurement.new() }
        programCalls[program] = measurement.hit(time)
    }

    /**
     * Records the execution of a subroutine
     */
    fun recordSubroutine(
        subroutine: String,
        time: Duration,
    ) {
        subroutineUsage(subroutine).add(time.inWholeNanoseconds)
    }

    /**
     * What [recordSubroutine] adds to for [subroutine]: the native runtime keeps it, and adds to it at every run of the
     * subroutine without looking it up again.
     */
    internal fun subroutineUsage(subroutine: String): SubroutineUsage = subroutineCalls.getOrPut(subroutine) { SubroutineUsage() }

    /**
     * Generate an ANALYTICS report based on currently collected metadata in the form
     * of a list of LazyLogEntry.
     * @see LazyLogEntry
     */
    fun generateCompleteReport(): List<LazyLogEntry> {
        val statementEntries = mutableListOf<LazyLogEntry>()
        val expressionEntries = mutableListOf<LazyLogEntry>()
        val symbolTableEntries = mutableListOf<LazyLogEntry>()
        val parsingEntries = mutableListOf<LazyLogEntry>()

        programUsageTable.asSequence().forEach {
            val program = it.key
            val statement = programUsageTable.generateStatementLogEntries(program)
            val expression = programUsageTable.generateExpressionLogEntries(program)
            val symTable = programUsageTable.generateSymbolTableLogEntries(program)
            val parsing = programUsageTable.generateParsingLogEntries(program)

            statementEntries.addAll(statement)
            expressionEntries.addAll(expression)
            symbolTableEntries.addAll(symTable)
            parsingEntries.addAll(parsing)
        }

        val programCallEntries = generateProgramCallLogEntries()
        val subroutineCallEntries = generateSubroutineCallLogEntries()
        val logTimeEntry = generateLogTimeReportEntry()
        val interpretationTimeEntry = generateInterpretationReportEntry()

        return statementEntries + expressionEntries + symbolTableEntries + parsingEntries + programCallEntries + subroutineCallEntries +
            logTimeEntry +
            interpretationTimeEntry
    }

    private fun generateLogTimeReportEntry(): LazyLogEntry {
        val duration = renderingTimeMeasurement.duration
        val hit = renderingTimeMeasurement.hit

        val entry = LogEntry({ LogSourceData.UNKNOWN }, LogChannel.ANALYTICS.getPropertyName(), "LOG TIME")
        return LazyLogEntry(entry) { sep ->
            "$sep${duration.inWholeMicroseconds}$sep$hit"
        }
    }

    private fun generateInterpretationReportEntry(): LazyLogEntry {
        val duration = interpretationTimeMeasurement.duration
        val hit = interpretationTimeMeasurement.hit

        val entry = LogEntry({ LogSourceData.UNKNOWN }, LogChannel.ANALYTICS.getPropertyName(), "INTERPRETATION TIME")
        return LazyLogEntry(entry) { sep ->
            "$sep${duration.inWholeMicroseconds}$sep$hit"
        }
    }

    private fun generateProgramCallLogEntries(): Sequence<LazyLogEntry> =
        programCalls.asSequence().map {
            val programName = it.key
            val duration = it.value.duration
            val hit = it.value.hit

            val entry = LogEntry({ LogSourceData.UNKNOWN }, LogChannel.ANALYTICS.getPropertyName(), "PGM CALL")
            LazyLogEntry(entry) { sep ->
                "$programName$sep${duration.inWholeMicroseconds}${sep}$hit"
            }
        }

    private fun generateSubroutineCallLogEntries(): Sequence<LazyLogEntry> =
        subroutineCalls.asSequence().map {
            val subroutineName = it.key
            val duration = it.value.nanos.nanoseconds
            val hit = it.value.hit

            val entry = LogEntry({ LogSourceData.UNKNOWN }, LogChannel.ANALYTICS.getPropertyName(), "EXSR CALL")
            LazyLogEntry(entry) { sep ->
                "$subroutineName$sep${duration.inWholeMicroseconds}${sep}$hit"
            }
        }
}

/** The runs of a subroutine: how many, and their time added up (as the sum of their Durations, in nanoseconds). */
internal class SubroutineUsage {
    var hit = 0L
        private set
    var nanos = 0L
        private set

    /** One more run, of [nanos] nanoseconds. */
    fun add(nanos: Long) {
        hit++
        this.nanos += nanos
    }
}
