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

import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.interpreter.sql.SqlManager
import com.smeup.rpgparser.parsing.ast.ArrayAccessExpr
import com.smeup.rpgparser.parsing.ast.BlanksRefExpr
import com.smeup.rpgparser.parsing.ast.CallStmt
import com.smeup.rpgparser.parsing.ast.CompilationUnit
import com.smeup.rpgparser.parsing.ast.Expression
import com.smeup.rpgparser.parsing.ast.IndicatorKey
import com.smeup.rpgparser.parsing.ast.IntLiteral
import com.smeup.rpgparser.parsing.ast.PlistParam
import com.smeup.rpgparser.utils.getRootCause
import com.strumenta.kolasu.model.Position
import com.strumenta.kolasu.model.ancestor
import kotlin.time.Duration.Companion.nanoseconds

/**
 * What a CALL ([ProgramCall]) reads and writes of the program which makes it: every access to its variables, its
 * indicators and its status goes through here, so that the call itself does not depend on the runtime of the caller.
 */
internal interface CallerData {
    val systemInterface: SystemInterface

    /** The value of factor 2 of the CALL. */
    fun programName(expression: Expression): String

    /** Sets on or off the error indicator of the CALL. */
    fun setIndicator(
        indicator: IndicatorKey,
        on: Boolean,
    )

    /** What %ERROR gives, for a CALL(E). */
    fun setError(on: Boolean)

    /** The array element which is the result of [param], its index evaluated now; null when the result is a variable. */
    fun chooseElement(param: PlistParam): ArrayAccessExpr?

    /** Moves factor 2 of [param] to its result, creating the variable which only the PARM defines. */
    fun moveFactor2(param: PlistParam)

    /**
     * The value to pass for [param]: [element], or its result field when null. It must be the instance the caller
     * holds, not a copy: a data structure is passed as it is (coerce copies the strings), so the caller sees what the
     * program called changes in it in place, even when the call gives nothing back.
     */
    fun valueToPass(
        param: PlistParam,
        element: ArrayAccessExpr?,
    ): Value

    /** The value the variable of [param] ([element], or its result field when null) has after the call. */
    fun currentValue(
        param: PlistParam,
        element: ArrayAccessExpr?,
    ): Value

    /** Assigns to the variable of [param] ([element], or its result field when null) the [value] given back. */
    fun giveBack(
        param: PlistParam,
        element: ArrayAccessExpr?,
        value: Value,
    )

    /** Moves the [value] given back to factor 1 of [param], if it has one. */
    fun moveToFactor1(
        param: PlistParam,
        value: Value,
    )

    /** Reports an [error] raised outside jariko, at the [position] of the CALL. */
    fun fireErrorEvent(
        error: Throwable,
        position: Position?,
    )
}

/** The caller as the old runtime holds it: its variables are in the symbol table of [interpreter]. */
internal class SymbolTableCaller(
    private val interpreter: InterpreterCore,
) : CallerData {
    override val systemInterface: SystemInterface get() = interpreter.getSystemInterface()

    override fun programName(expression: Expression): String =
        interpreter
            .eval(expression)
            .asString()
            .value
            .trim()

    override fun setIndicator(
        indicator: IndicatorKey,
        on: Boolean,
    ) {
        interpreter.getIndicators()[indicator] = if (on) BooleanValue.TRUE else BooleanValue.FALSE
    }

    override fun setError(on: Boolean) {
        interpreter.getStatus().lastError.set(on)
    }

    override fun chooseElement(param: PlistParam): ArrayAccessExpr? =
        (param.resultExpression as? ArrayAccessExpr)?.let {
            it.copy(index = IntLiteral(interpreter.eval(it.index).asInt().value, it.index.position))
        }

    override fun moveFactor2(param: PlistParam) {
        val element = chooseElement(param)
        val defined = param.dataDefinition
        if (element != null) {
            param.initializationValue?.let { interpreter.assign(element, interpreter.eval(it)) }
        } else if (defined != null) {
            // handle declaration of new variable
            if (defined.initializationValue != null) {
                if (!interpreter.exists(param.result.name)) {
                    interpreter.assign(defined, interpreter.eval(defined.initializationValue))
                } else {
                    interpreter.assign(resultDefinition(param), interpreter.eval(defined.initializationValue))
                }
            } else if (!interpreter.exists(param.result.name)) {
                interpreter.assign(defined, interpreter.eval(BlanksRefExpr(param.position)))
            }
        } else if (param.initializationValue != null) {
            // handle initialization value without declaration of new variables; a data structure is not copied, the two
            // then share their storage (issue #1049)
            // change the value of parameter with initialization value
            interpreter.assign(resultDefinition(param), interpreter.eval(param.initializationValue))
        }
    }

    private fun resultDefinition(param: PlistParam): AbstractDataDefinition =
        interpreter.dataDefinitionByName(param.result.name) ?: param.result.referred!!

    override fun valueToPass(
        param: PlistParam,
        element: ArrayAccessExpr?,
    ): Value =
        if (element != null) {
            interpreter.eval(element)
        } else {
            // The result field without the data structure which qualifies it: another variable of that name is passed
            // instead (issue #1047); a field of a structure with occurrences fails (issue #1048)
            interpreter[param.result.name.substring(param.result.name.indexOf(".") + 1)]
        }

    override fun currentValue(
        param: PlistParam,
        element: ArrayAccessExpr?,
    ): Value = if (element != null) interpreter.eval(element) else interpreter[param.result.referred!!]

    override fun giveBack(
        param: PlistParam,
        element: ArrayAccessExpr?,
        value: Value,
    ) {
        if (element != null) interpreter.assign(element, value) else interpreter.assign(param.result.referred!!, value)
    }

    override fun moveToFactor1(
        param: PlistParam,
        value: Value,
    ) {
        // a data structure is not shared between the two
        param.factor1?.let { interpreter.assign(it, forFactor1(value, it.type())) }
    }

    /** A data structure is not shared with factor 1, which keeps its own length: cut or padded, as on IBM i. */
    private fun forFactor1(
        value: Value,
        type: Type,
    ): Value {
        if (value !is DataStructValue || type !is DataStructureType) return value
        // copyAs cuts or pads, and keeps the unlimited strings
        return value.copyAs(type)
    }

    override fun fireErrorEvent(
        error: Throwable,
        position: Position?,
    ) = interpreter.fireErrorEvent(error, position)
}

/**
 * The CALL of a program, the same for both runtimes: it finds the program, passes the parameters, runs it and gives
 * the values back. It reaches the caller only through [CallerData]. The order of its steps can be seen from outside
 * (callbacks, program stack, name of the program in execution): do not change it.
 *
 * It keeps no state of a run: one instance serves every execution of [stmt], also a recursive one.
 */
internal class ProgramCall(
    private val stmt: CallStmt,
) {
    private val errorIndicator = stmt.errorIndicator

    private val hasErrorExtender = stmt.operationExtender != null

    /** The parameters of the PLIST the CALL names (null when there is no such PLIST), or the PARM which follow it. */
    val declaredParams: List<PlistParam>? by lazy {
        val name = stmt.plistName
        if (name == null) stmt.params else stmt.ancestor(CompilationUnit::class.java)?.namedPlist(name)?.params
    }

    private val calledParams: List<PlistParam>
        get() = requireNotNull(declaredParams) { "PLIST ${stmt.plistName} not found" }

    private val hasElementResults: Boolean by lazy { calledParams.any { it.resultExpression != null } }

    fun execute(caller: CallerData) {
        val callerProgramName = MainExecutionContext.getExecutionProgramName()
        val programToCall = caller.programName(stmt.expression)
        MainExecutionContext.setExecutionProgramName(programToCall)

        val start = System.nanoTime()
        try {
            val program = findProgram(caller, programToCall) ?: return

            // Ignore exceeding params
            val targetProgramParams = program.params()
            val passedParams = calledParams.take(targetProgramParams.size)

            // As on IBM i, first every factor 2 is moved to its result, in parameter order
            passedParams.forEach { caller.moveFactor2(it) }

            // Then the elements to pass are chosen: they are passed by reference, so a later change of an index does
            // not change them
            val resultElements = if (hasElementResults) passedParams.map { caller.chooseElement(it) } else emptyList()
            val params = valuesToPass(caller, passedParams, resultElements, targetProgramParams)

            // Pushed only now, right before the callee actually runs: everything above this point (resolving the
            // program, binding its PARM literals into the caller's own variables) still executes as the caller, so
            // pushing earlier would make the callee appear as the active program - e.g. in MainExecutionContext-stack
            // -driven logging (see LogSourceData.fromNode) - for statements that are still logically the caller's.
            // RpgProgram.execute() requires the stack's top to be this program by the time it runs (see its own
            // doc comment), which this still satisfies.
            if (program is RpgProgram) {
                MainExecutionContext.getProgramStack().push(program)
            }

            // Also after an Error: the callers find themselves on top of the stack while they are ended
            try {
                run(caller, program, programToCall, params, resultElements, targetProgramParams)
            } finally {
                if (program is RpgProgram) {
                    MainExecutionContext.getProgramStack().pop()
                    SqlManager.programEnded(program.name)
                }
            }
        } finally {
            MainExecutionContext.setExecutionProgramName(callerProgramName)
            MainExecutionContext.getAnalyticsLoggingContext()?.let {
                val elapsed = System.nanoTime() - start
                it.recordCall(programToCall, elapsed.nanoseconds)
            }
        }
    }

    /** The program to call; null when it is not found and the CALL handles the error. */
    private fun findProgram(
        caller: CallerData,
        programToCall: String,
    ): Program? {
        if (hasErrorExtender) caller.setError(false)
        val program =
            try {
                caller.systemInterface.findProgram(programToCall).also {
                    if (errorIndicator != null) caller.setIndicator(errorIndicator, false)
                }
            } catch (e: Exception) {
                if (errorIndicator == null && !hasErrorExtender) throw buildProgramNotFoundException(programToCall)
                if (errorIndicator != null) caller.setIndicator(errorIndicator, true)
                if (hasErrorExtender) caller.setError(true)
                return null
            }
        return program ?: throw buildProgramNotFoundException(programToCall)
    }

    private fun valuesToPass(
        caller: CallerData,
        passedParams: List<PlistParam>,
        resultElements: List<ArrayAccessExpr?>,
        targetProgramParams: List<ProgramParam>,
    ): LinkedHashMap<String, Value> {
        val params = LinkedHashMap<String, Value>()
        passedParams.forEachIndexed { index, param ->
            val name = param.result.name
            if (name.indexOf('.') != name.lastIndexOf('.')) {
                throw NotImplementedError("Is not implemented a DS access with more of one dot, like $name.")
            }
            val target = targetProgramParams[index]
            params[target.name] = coerce(caller.valueToPass(param, resultElements.getOrNull(index)), target.type)
        }
        return params
    }

    /** Runs [program], already on the program stack, then gives the values back unless it failed. */
    private fun run(
        caller: CallerData,
        program: Program,
        programToCall: String,
        params: LinkedHashMap<String, Value>,
        resultElements: List<ArrayAccessExpr?>,
        targetProgramParams: List<ProgramParam>,
    ) {
        val systemInterface = caller.systemInterface
        // Only an RPG program changes exactly the bytes of the parameters it declares: a Java one, or a call handler,
        // may give back more
        var ranAsRpg = false
        val returnedValues =
            try {
                systemInterface.registerProgramExecutionStart(program, params)
                val callProgramHandler = MainExecutionContext.getConfiguration().options.callProgramHandler
                // call program.execute only if callProgramHandler.handleCall do nothing
                val returned =
                    callProgramHandler?.handleCall?.invoke(programToCall, systemInterface, params)
                        ?: program.execute(systemInterface, params).also { ranAsRpg = program is RpgProgram }
                if (errorIndicator != null) caller.setIndicator(errorIndicator, false)
                returned
            } catch (e: Exception) {
                afterFailure(caller, program, programToCall, e)
                null
            }
        // Null after a failure, and also when a program written in Java gives back null
        returnedValues?.forEachIndexed { index, returned ->
            if (calledParams.size > index) {
                val param = calledParams[index]
                val element = resultElements.getOrNull(index)
                val resultType = param.result.referred!!.type
                val type = if (element != null) (resultType as ArrayType).element else resultType
                val value =
                    keepBytesAfterParameter(
                        returned,
                        targetProgramParams[index].type,
                        ranAsRpg,
                        { caller.currentValue(param, element) },
                        type,
                    )
                caller.giveBack(param, element, coerce(value, type))
                // If we also have a result field, assign to it
                caller.moveToFactor1(param, value)
            }
        }
    }

    /** After the program called failed with [e]: throws it again, unless the CALL handles the error. */
    private fun afterFailure(
        caller: CallerData,
        program: Program,
        programToCall: String,
        e: Exception,
    ) {
        // Not for a recursive call: the slice is the one of the outer call, which goes on
        if (program is RpgProgram &&
            program.isInitialized &&
            MainExecutionContext.getProgramStack().count { it == program } <= 1
        ) {
            MainExecutionContext
                .getMemorySliceMgr()
                ?.remove(MemorySliceId(program.activationGroup.assignedName, programToCall))
        }

        // TODO Catch a more specific exception?
        if (errorIndicator == null && !hasErrorExtender) {
            throw e
        }

        // another thread probably invoked thread cancel, so it should not be ignored!
        val rootCause = getRootCause(e)
        if (rootCause is InterruptedException) {
            // re-throw original exception to preserve information
            throw e
        }

        if (errorIndicator != null) caller.setIndicator(errorIndicator, true)
        if (hasErrorExtender) caller.setError(true)

        // If event is not in jariko runtime error stack it means the error originated externally
        // In this case we need to report it first.
        val errorEvent =
            popRuntimeErrorIfMatches(e) ?: run {
                caller.fireErrorEvent(e, stmt.position)
                popRuntimeErrorEvent()
            }

        MainExecutionContext
            .getConfiguration()
            .jarikoCallback.onCallPgmError
            .invoke(errorEvent)
    }

    /**
     * Build a program not found exception for a called program.
     * @param programName The name of the program we are attempting to call.
     */
    private fun buildProgramNotFoundException(programName: String) =
        ProgramStatusCode.ERROR_CALLING_PROGRAM.toThrowable(
            additionalInformation = "Could not find program $programName",
            statement = stmt,
            position = stmt.position,
        )
}
