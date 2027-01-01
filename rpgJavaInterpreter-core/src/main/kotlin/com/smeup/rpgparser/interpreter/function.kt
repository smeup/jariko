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
// todo in general all warning have to be resolved
package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.parsing.ast.CompilationUnit
import com.smeup.rpgparser.parsing.ast.DataWrapUpChoice
import com.smeup.rpgparser.parsing.parsetreetoast.error
import com.smeup.rpgparser.parsing.parsetreetoast.resolveAndValidate
import com.smeup.rpgparser.parsing.parsetreetoast.todo
import com.strumenta.kolasu.model.Node
import com.strumenta.kolasu.model.Position

enum class ParamPassedBy {
    // Reference: any value change of variable, is reflected to variable parent
    // Value: a 'copy' of value is created, so any value change will not be reflected to variable parent
    // Const: like 'Reference' but 'read-only', so any value change will not be reflected to variable parent
    Reference,
    Value,
    Const,
}

data class FunctionParam(
    val name: String,
    val type: Type,
    val paramPassedBy: ParamPassedBy = ParamPassedBy.Reference,
    val paramOptions: List<ParamOption> = emptyList(),
    override val position: Position? = null,
) : Node(position)

data class FunctionValue(
    val variableName: String? = null,
    var value: Value,
    override val position: Position? = null,
    /**
     * The variable passed, when its name is not enough to find it: a subfield of a data structure (with OCCURS), or
     * STATIC data of a procedure, which is not in the symbol table of the call
     */
    val definition: AbstractDataDefinition? = null,
    /** The data structure of a subfield passed as DS.SUBFIELD: with LIKEDS the subfield alone is the one of the model */
    val dataStructure: AbstractDataDefinition? = null,
) : Node(position = position)

interface Function {
    fun params(): List<FunctionParam>

    fun execute(
        systemInterface: SystemInterface,
        params: List<FunctionValue>,
        interpreterStatus: InterpreterStatus,
    ): Value
}

interface JavaFunction : Function {
    override fun params(): List<FunctionParam> {
        TODO("'JavaFunction.params' not yet implemented")
    }

    override fun execute(
        systemInterface: SystemInterface,
        params: List<FunctionValue>,
        interpreterStatus: InterpreterStatus,
    ): Value
}

/**
 * This class models a generic function, "generic" because could be a procedure if return a VoidValue else
 * a function if return something else.
 * */
open class RpgFunction(
    val compilationUnit: CompilationUnit,
) : Function {
    override fun params(): List<FunctionParam> = compilationUnit.getFunctionParams()

    override fun execute(
        systemInterface: SystemInterface,
        params: List<FunctionValue>,
        interpreterStatus: InterpreterStatus,
    ): Value {
        val interpreter = procedureInterpreter(systemInterface, compilationUnit.procedureName!!, interpreterStatus)

        // values passed to function in format argumentName to argumentValue
        // every argumentName will be a variable scoped function
        val functionParamNameToValue = mutableMapOf<String, Value>()

        // arguments are parameters expected by function
        val functionParams = this.params()

        functionParams.forEachIndexed { index, functionParam ->
            if (index < params.size) {
                functionParamNameToValue[functionParam.name] = params[index].value
            }
        }
        MainExecutionContext.getConfiguration().jarikoCallback.onEnterFunction(
            compilationUnit.procedureName!!,
            params,
            interpreter.getGlobalSymbolTable(),
        )
        interpreter.execute(this.compilationUnit, functionParamNameToValue, false)
        params.forEachIndexed { index, functionValue ->
            functionValue.variableName?.apply {
                val functionParam = functionParams[index]
                if (functionParam.paramPassedBy == ParamPassedBy.Reference) {
                    functionValue.value = interpreter[functionParam.name]
                }
            }
        }
        interpreter.doSomethingAfterExecution()
        return (interpreter.getStatus().returnValue ?: VoidValue).apply {
            MainExecutionContext.getConfiguration().jarikoCallback.onExitFunction(compilationUnit.procedureName, this)
        }
    }

    init {
        compilationUnit.resolveAndValidate()
    }

    companion object {
        /**
         * Create a RpgFunction instance achieved by current program
         * @param name Function name
         * */
        fun fromCurrentProgram(name: String): RpgFunction =
            RpgFunction(
                compilationUnit =
                    MainExecutionContext.getProgramStack().peek().cu.procedures!!.first {
                        it.procedureName.equals(name, ignoreCase = true)
                    },
            )
    }
}

class FunctionWrapper(
    private val function: Function,
    private val functionName: String,
    private val functionNode: Node,
) : Function {
    private val expectedParams: List<FunctionParam> by lazy {
        when (function) {
            is JavaFunction -> getProcedureUnit(functionName).getFunctionParams()
            else -> function.params()
        }
    }

    override fun params() = expectedParams

    private fun checkParamsSize(params: List<FunctionValue>) {
        if (params.size > expectedParams.size) {
            functionNode.error("You are passing to $functionName is ${params.size} but params expected is: $expectedParams")
        }
        if (params.size < expectedParams.size) {
            expectedParams.forEachIndexed { index, functionParam ->
                if (index >= params.size) {
                    // Any missing parm must be optional ('*NOPASS' keyword)
                    if (expectedParams[index].paramOptions.isEmpty() ||
                        !expectedParams[index].paramOptions.contains(ParamOption.NoPass)
                    ) {
                        functionParam.todo("Parameter '${expectedParams[index].name}' must be defined as optional (use '*NOPASS' keyword)")
                    }
                }
            }
        }
    }

    override fun execute(
        systemInterface: SystemInterface,
        params: List<FunctionValue>,
        interpreterStatus: InterpreterStatus,
    ): Value {
        checkParamsSize(params)
        params.forEachIndexed { index, functionValue ->
            val expectedType = expectedParams[index].type
            val value = coerce(functionValue.value, expectedType)
            if (!value.assignableTo(expectedType)) {
                functionValue.error("$functionValue is not assignable to parameter: ${expectedParams[index].name}")
            }
        }
        // an array subfield is a view on its data structure: keep what it was, the procedure can change it directly
        val previousValues = params.map { if (it.value is ProjectedArrayValue) it.value.copy() else it.value }
        // IBM i passes the address: the value goes back to the occurrence current at the call
        val occurrences = params.map { it.currentOccurrence(interpreterStatus.symbolTable) }
        return function.execute(systemInterface, params, interpreterStatus).apply {
            params.forEachIndexed { index, functionValue ->
                functionValue.variableName?.apply {
                    val functionParam = expectedParams[index]
                    if (functionParam.paramPassedBy == ParamPassedBy.Reference && functionValue.value != previousValues[index]) {
                        val field = functionValue.definition as? FieldDefinition
                        if (field != null) {
                            // written into the data structure, as EVAL does: the symbol table holds only the structure
                            giveBackToField(
                                interpreterStatus.symbolTable[functionValue.dataStructureOf(field)],
                                occurrences[index],
                                field,
                                functionValue.value,
                                functionParam.type,
                                function is RpgFunction,
                            )
                        } else {
                            val callerDefinition =
                                functionValue.definition ?: interpreterStatus.symbolTable.dataDefinitionByName(this)!!
                            // The caller variable and the prototype parameter may have different types
                            // (e.g. an unlimited string passed where the parameter is declared as a fixed
                            // VARYING string). Coerce the value back to the caller variable type so that
                            // writing it into the symbol table does not fail.
                            val returned =
                                keepBytesAfterParameter(
                                    functionValue.value,
                                    functionParam.type,
                                    function is RpgFunction,
                                    { interpreterStatus.symbolTable[callerDefinition] },
                                    callerDefinition.type,
                                )
                            interpreterStatus.symbolTable[callerDefinition] = coerce(returned, callerDefinition.type)
                        }
                    }
                }
            }
        }
    }
}

/**
 * Writes the [value] a parameter of [paramType] has at the end of a call into the [field] passed by reference, of the
 * data structure [container] or of its [occurrence] current at the call. [fromRpg]: the function called is an RPG one.
 */
internal fun giveBackToField(
    container: Value,
    occurrence: Int?,
    field: FieldDefinition,
    value: Value,
    paramType: Type,
    fromRpg: Boolean,
) {
    val target = if (container is OccurableDataStructValue) container[occurrence!!] else container as DataStructValue
    // the current value is read now: the procedure may have changed the field itself
    val returned = keepBytesAfterParameter(value, paramType, fromRpg, { target[field] }, field.type)
    target.set(field, coerce(returned, field.type))
}

private fun FunctionValue.dataStructureOf(field: FieldDefinition): AbstractDataDefinition = dataStructure ?: field.container

// The occurrence of the OCCURS data structure the subfield passed belongs to, if it is one of such a structure
private fun FunctionValue.currentOccurrence(symbolTable: ISymbolTable): Int? {
    val field = definition as? FieldDefinition ?: return null
    return (symbolTable[dataStructureOf(field)] as? OccurableDataStructValue)?.occurrence
}

/**
 * This variable, when a parameter passed by reference needs it to give its value back (see [FunctionValue.definition]);
 * null when the name is enough.
 */
internal fun AbstractDataDefinition.neededToGiveBack(): AbstractDataDefinition? = takeIf { it is FieldDefinition || it.static }

fun CompilationUnit.getFunctionParams(): List<FunctionParam> {
    val arguments = mutableListOf<FunctionParam>()
    this.proceduresParamsDataDefinitions!!.forEach {
        arguments.add(
            FunctionParam(
                name = it.name,
                type = it.type,
                paramPassedBy = it.paramPassedBy,
                paramOptions = it.paramOptions,
                it.position,
            ),
        )
    }
    return arguments
}

private fun getProcedureUnit(functionName: String): CompilationUnit =
    MainExecutionContext.getProgramStack().peek().cu.procedures!!.first {
        it.procedureName == functionName
    }

private val staticMemorySliceKeys = java.util.concurrent.ConcurrentHashMap<String, String>()

/** The context attribute of the memory slice of the static data of [storageName], built once per name. */
private fun staticMemorySliceKey(storageName: String): String =
    staticMemorySliceKeys.computeIfAbsent(storageName) {
        MemorySliceId(activationGroup = "*STATIC", programName = "FunctionInterpreter.$it.static").getAttributeKey()
    }

/**
 * What a call on FunctionInterpreter does to the static data of [procedureName] before running it, for a call the
 * native runtime makes: the data not stored yet gets [initialValues] (its INZ), then, at the first execution, the
 * memory slice of the static data is restored, to be persisted.
 */
internal fun prepareStaticData(
    procedureName: String,
    initialValues: Map<AbstractDataDefinition, Value>,
    globalSymbolTable: ISymbolTable,
) {
    val staticSymbolTable = globalSymbolTable.getStaticSymbolTable(procedureName)
    initialValues.forEach { (data, value) -> if (!staticSymbolTable.contains(data.name)) globalSymbolTable[data] = value }
    val storageName = staticStorageName(procedureName)
    if (MainExecutionContext.getAttributes()[staticMemorySliceKey(storageName)] == null) {
        val slice =
            staticSymbolTable.restoreFromMemorySlice(
                memorySliceMgr = MainExecutionContext.getMemorySliceMgr(),
                memorySliceId = MemorySliceId(activationGroup = "*STATIC", programName = "FunctionInterpreter.$storageName.static"),
            )
        // Static storage is kept whatever happens to the program, also when the procedure fails
        slice?.persist = true
    }
}

/**
 * An interpreter that runs the procedure [procedureName]: its symbol table has the data of the procedure only, and it
 * shares with the caller, whose status is [callerStatus], the indicators and the status of the files. Not %ERROR.
 */
internal fun procedureInterpreter(
    systemInterface: SystemInterface,
    procedureName: String,
    callerStatus: InterpreterStatus,
): InternalInterpreter =
    FunctionInterpreter(systemInterface = systemInterface, procedureName = procedureName).apply {
        val status = getStatus()
        status.indicators = callerStatus.indicators
        status.klists = callerStatus.klists
        status.dbFileMap = callerStatus.dbFileMap
        status.lastDBFile = callerStatus.lastDBFile
        status.displayFiles = callerStatus.displayFiles
        status.lastFound = callerStatus.lastFound
        getGlobalSymbolTable().parentSymbolTable = callerStatus.symbolTable
    }

private class FunctionInterpreter(
    systemInterface: SystemInterface,
    private val procedureName: String,
) : InternalInterpreter(systemInterface = systemInterface) {
    private var initializing = false

    // Set before anything reads the static data: here the program of the procedure is on top of the program stack
    init {
        (getGlobalSymbolTable() as SymbolTable).declaringProgram = currentProgramName()
    }

    private val staticSymbolTable = getGlobalSymbolTable().getStaticSymbolTable(procedureName)

    private val functionName: String get() = "FunctionInterpreter.$procedureName.static"

    private val storageName = staticStorageName(procedureName)

    /** The context attribute of the memory slice of the static variables */
    private val staticMemorySliceKey = staticMemorySliceKey(storageName)

    /**
     * No memory slice: [getMemorySliceMgr] is null, so the symbol table of a call is never stored or restored, and an
     * id would only be built, at every call, to look up an attribute that is never set
     * */
    override fun getMemorySliceId(): MemorySliceId? = null

    override fun getInterpretationContext(): InterpretationContext =
        object : InterpretationContext {
            private var iDataWrapUpChoice: DataWrapUpChoice? = null
            override val currentProgramName: String
                get() = functionName

            override fun shouldReinitialize() = false

            override var dataWrapUpChoice: DataWrapUpChoice?
                get() = iDataWrapUpChoice
                set(value) {
                    iDataWrapUpChoice = value
                }
        }

    /**
     * This way I can avoid to persist the memory slice of the function
     * */
    override fun getMemorySliceMgr(): MemorySliceMgr? = null

    override fun beforeInitialization() {
        initializing = true
        super.beforeInitialization()
    }

    override fun afterInitialization(
        initialValues: Map<String, Value>,
        load: Boolean,
    ) {
        super.afterInitialization(initialValues, load)
        // I restore static symbol table from memory slice only if it is the first execution.
        // This is because the current state of memory slice will be persisted at the end of execution of
        // the main program
        if (isFirstExecution()) {
            val slice =
                staticSymbolTable.restoreFromMemorySlice(
                    memorySliceMgr = MainExecutionContext.getMemorySliceMgr(),
                    memorySliceId =
                        MemorySliceId(activationGroup = "*STATIC", programName = "FunctionInterpreter.$storageName.static"),
                )
            // Static storage is kept whatever happens to the program, also when the procedure fails
            slice?.persist = true
        }
        initializing = false
    }

    override fun set(
        data: AbstractDataDefinition,
        value: Value,
    ) {
        // if jariko is initializing and data is static, I must check if data is already present in static symbol table
        // if not, I can set it else not because static data must be initialized only once
        if (initializing && data.static) {
            if (!staticSymbolTable.contains(data.name)) {
                super.set(data, value)
            }
        } else {
            super.set(data, value)
        }
    }

    /** The files belong to the program that called the procedure: they must stay as they are when it returns. */
    override fun releaseFiles() {}

    override fun releaseIndicators() {}

    /** The end of a procedure leaves the indicators of the program as they are. */
    override fun clearStatelessIndicators() {}

    /** RETURN only ends the procedure: it does not set RT. */
    override fun onReturnStatement() {}

    private fun isFirstExecution(): Boolean = MainExecutionContext.getAttributes()[staticMemorySliceKey] == null
}
