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

package com.smeup.rpgparser.jvminterop

import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.interpreter.*
import com.smeup.rpgparser.interpreter.Function
import com.smeup.rpgparser.logging.defaultLoggingConfiguration
import com.smeup.rpgparser.logging.loadLogConfiguration
import com.smeup.rpgparser.parsing.ast.Api
import com.smeup.rpgparser.parsing.ast.ApiDescriptor
import com.smeup.rpgparser.parsing.ast.ApiId
import com.smeup.rpgparser.parsing.ast.CompilationUnit
import com.smeup.rpgparser.parsing.ast.MuteAnnotationExecuted
import com.smeup.rpgparser.parsing.facade.Copy
import com.smeup.rpgparser.parsing.facade.CopyId
import com.smeup.rpgparser.rpginterop.RpgSystem
import java.io.File
import java.io.PrintStream
import java.util.*
import kotlin.String
import kotlin.reflect.KFunction1
import kotlin.reflect.full.isSubclassOf

open class JavaSystemInterface(
    private val outputStream: PrintStream,
    private val programSource: KFunction1<
        @ParameterName(name = "programName")
        String,
        RpgProgram,
    >?,
    private val copySource: (copyId: CopyId) -> Copy? = { null },
    var loggingConfiguration: LoggingConfiguration? = null,
    val rpgSystem: RpgSystem = RpgSystem(),
    private val configuration: Configuration? = null,
) : SystemInterface {
    override var executedAnnotationInternal: LinkedHashMap<Int, MuteAnnotationExecuted> = LinkedHashMap<Int, MuteAnnotationExecuted>()
    override var extraLogHandlers: MutableList<InterpreterLogHandler> = mutableListOf()

    override fun loggingConfiguration(): LoggingConfiguration? = this.loggingConfiguration

    // For calls from Java programs
    private constructor (
        os: PrintStream,
        rpgSystem: RpgSystem,
        configuration: Configuration?,
    ) : this(os, rpgSystem::getProgram, { copyId -> rpgSystem.getCopy(copyId) }, rpgSystem = rpgSystem, configuration = configuration)

    /**
     * Creates an instance of JavaSystemInterface with default [RpgSystem]
     * */
    constructor (os: PrintStream, configuration: Configuration?) : this(os, RpgSystem(), configuration)

    /**
     * Creates an instance of JavaSystemInterface with default [RpgSystem]
     * */
    constructor (os: PrintStream) : this(os, RpgSystem(), null)

    /**
     * Creates an instance of JavaSystemInterface with default [RpgSystem] and os param set to [System.out]
     * */
    constructor(configuration: Configuration) : this(System.out, configuration)

    /**
     * Creates an instance of JavaSystemInterface with default [RpgSystem] and os param set to [System.out]
     * */
    constructor() : this(System.out)

    private val consoleOutputList = LinkedList<String>()

    val consoleOutput: List<String>
        get() = consoleOutputList.map(String::trimEnd)

    /**
     * Captures messages displayed through DSPLY bif.
     * The default implementation accumulates the messages in `consoleOutput` property and
     * print them in the standard output.
     * I suggest to reimplement this behaviour to avoid memory drain caused by displayed messages accumulation
     * */
    var onDisplay: (message: String, outputStream: PrintStream) -> Unit = { message, outputStream ->
        consoleOutputList.add(message)
        outputStream.println(message)
    }

    fun clearConsole() {
        consoleOutputList.clear()
    }

    private val javaInteropPackages = LinkedList<String>()
    private val programs = HashMap<String, Program?>()
    private val copies = HashMap<CopyId, Copy?>()
    private val apiDescriptors = HashMap<ApiId, ApiDescriptor>()
    private val apis = HashMap<ApiId, Api>()
    private val javaFunctions = HashMap<String, Optional<Function>>()

    // A procedure name belongs to its module: two programs can have different procedures with the same name.
    // By identity, because hashing a CompilationUnit means hashing its whole tree.
    private val rpgFunctions = IdentityHashMap<CompilationUnit, HashMap<String, Function>>()

    fun addJavaInteropPackage(packageName: String) {
        javaInteropPackages.add(packageName)
    }

    override fun display(value: String) {
        onDisplay.invoke(value, outputStream)
    }

    override fun findProgram(name: String): Program? =
        programs.computeIfAbsent(name) {
            findInPackages(name) ?: findInFileSystem(name)
        }

    override fun findCopy(copyId: CopyId): Copy? =
        copies.computeIfAbsent(copyId) {
            copySource.invoke(copyId)
        }

    private fun findInFileSystem(programName: String): Program? = programSource?.invoke(programName)

    private fun findInPackages(programName: String): Program? =
        javaInteropPackages
            .asSequence()
            .map { packageName ->
                try {
                    val javaClass = this.javaClass.classLoader.loadClass("$packageName.$programName")
                    instantiateProgram(javaClass)
                } catch (e: Throwable) {
                    null
                }
            }.filter { it != null }
            .firstOrNull()

    open fun instantiateProgram(javaClass: Class<*>): Program? =
        if (javaClass.kotlin.isSubclassOf(Program::class)) {
            javaClass.kotlin.constructors
                .filter { it.parameters.isEmpty() }
                .first()
                .call() as Program
        } else {
            null
        }

    override fun findFunction(
        globalSymbolTable: ISymbolTable,
        name: String,
    ): Function? {
        val javaFunction = javaFunctions.getOrPut(name) { Optional.ofNullable(findFunctionInPackages(name)) }
        if (javaFunction.isPresent) return javaFunction.get()
        val cu = MainExecutionContext.getProgramStack().peek().cu
        return rpgFunctions.getOrPut(cu) { HashMap() }.getOrPut(name) { RpgFunction.fromCurrentProgram(name) }
    }

    private fun findFunctionInPackages(functionName: String): Function? =
        javaInteropPackages
            .asSequence()
            .map { packageName ->
                try {
                    val javaClass = this.javaClass.classLoader.loadClass("$packageName.$functionName")
                    instantiateFunction(javaClass)
                } catch (e: Throwable) {
                    null
                }
            }.filter { it != null }
            .firstOrNull()

    open fun instantiateFunction(javaClass: Class<*>): Function? =
        if (javaClass.kotlin.isSubclassOf(Function::class)) {
            javaClass.kotlin.constructors
                .filter { it.parameters.isEmpty() }
                .first()
                .call() as Function
        } else {
            null
        }

    override fun addExecutedAnnotation(
        line: Int,
        annotation: MuteAnnotationExecuted,
    ) {
        executedAnnotationInternal[line] = annotation
    }

    override fun getExecutedAnnotation(): LinkedHashMap<Int, MuteAnnotationExecuted> = executedAnnotationInternal

    override fun findApiDescriptor(apiId: ApiId): ApiDescriptor =
        apiDescriptors.computeIfAbsent(apiId) {
            rpgSystem.findApiDescriptor(apiId)
        }

    override fun findApi(apiId: ApiId): Api =
        apis.computeIfAbsent(apiId) {
            rpgSystem.findApi(apiId)
        }

    fun useConfigurationFile(configurationFile: File?) {
        if (configurationFile == null) {
            this.loggingConfiguration = defaultLoggingConfiguration()
        } else {
            this.loggingConfiguration = loadLogConfiguration(configurationFile)
        }
    }

    override fun getConfiguration(): Configuration? = configuration
}
