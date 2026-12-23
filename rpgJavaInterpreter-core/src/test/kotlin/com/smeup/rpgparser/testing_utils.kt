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

@file:Suppress("DEPRECATION")
@file:JvmName("TestingUtils")

package com.smeup.rpgparser

import com.andreapivetta.kolor.yellow
import com.github.ajalt.clikt.core.CliktCommand
import com.github.ajalt.clikt.parameters.options.default
import com.github.ajalt.clikt.parameters.options.option
import com.smeup.dbnative.DBNativeAccessConfig
import com.smeup.rpgparser.RpgParser.*
import com.smeup.rpgparser.execution.*
import com.smeup.rpgparser.interpreter.*
import com.smeup.rpgparser.interpreter.Function
import com.smeup.rpgparser.jvminterop.JavaSystemInterface
import com.smeup.rpgparser.jvminterop.JvmMockProgram
import com.smeup.rpgparser.parsing.ast.*
import com.smeup.rpgparser.parsing.facade.*
import com.smeup.rpgparser.parsing.parsetreetoast.ToAstConfiguration
import com.smeup.rpgparser.parsing.parsetreetoast.injectMuteAnnotation
import com.smeup.rpgparser.parsing.parsetreetoast.injectProfilingAnnotations
import com.smeup.rpgparser.parsing.parsetreetoast.resolveAndValidate
import com.smeup.rpgparser.parsing.parsetreetoast.toAst
import com.smeup.rpgparser.rpginterop.DirRpgProgramFinder
import com.smeup.rpgparser.rpginterop.RpgProgramFinder
import com.smeup.rpgparser.rpginterop.RpgSystem
import com.smeup.rpgparser.utils.Format
import com.smeup.rpgparser.utils.compile
import com.strumenta.kolasu.model.ReferenceByName
import junit.framework.Assert
import org.antlr.v4.runtime.Lexer
import org.antlr.v4.runtime.Token
import org.apache.commons.io.input.BOMInputStream
import org.reflections.Reflections
import org.reflections.scanners.SubTypesScanner
import java.io.File
import java.io.FileInputStream
import java.io.InputStream
import java.nio.charset.StandardCharsets
import java.nio.file.Path
import java.util.*
import kotlin.reflect.full.isSubclassOf
import kotlin.test.assertEquals
import kotlin.test.assertTrue
import kotlin.test.fail

// Used only to get a class to be used for getResourceAsStream
class Dummy

interface PerformanceTest

interface DBPerformanceTest

val testCompiledDir =
    File(System.getProperty("java.io.tmpdir"), "jariko/test/bin").apply {
        if (!this.exists()) {
            this.mkdirs()
        }
    }

private val rpgTestSrcDir = File(Dummy::class.java.getResource("/ABSTEST.rpgle")!!.file).parent

// All programs for which we can ignore compilation programs
private val whiteListRegexp =
    Regex(
        "QILEGEN,CPERR.*|ERROR.*|APIERR.*|CALCFIB2.*|JDATWD.*|JD_001.*|JD_008.*|JD_URL.*|" +
            "JFTCPR.*|JRANDOMA.*|LOSER_PR.*|LOSER_PR.*|PROCEDURE_N.*|PROCEDURE_O.*|PROOF.*|TSTCPY05.*|TSTCPY07.*" +
            "£�MU1API.*|MUTE03_09.*|MUTE12_01.*|MUTE13_26.*|MUTE15_02.*|MUTE_ERROR.*|" +
            // fully free-format sources are rejected (jariko issue 828)
            "FULLFREE.*|" +
            // its file is described by the test which runs it (jariko issue 1009)
            "IBMI1009K.*|" +
            // its file is described by the test which runs it (jariko issue 1014)
            "IBMI1014P.*|IBMI1014X.*",
    )

// All api declared not valid (compilation unit will not be validated before the inclusion)
private val notValidApi =
    listOf(
        "QILEGEN,£C5PES",
        "QILEGEN,£PRZ",
    )

fun parseFragmentToCompilationUnit(
    code: String,
    toAstConfiguration: ToAstConfiguration = ToAstConfiguration(considerPosition = false),
): CompilationUnit {
    val completeCode =
        """
|     H*/COPY QILEGEN,£INIZH
|      *---------------------------------------------------------------
|     I*/COPY QILEGEN,£TABB£1DS
|     I*/COPY QILEGEN,£PDS
|     $code
        """.trimMargin("|")
    val configuration =
        Configuration().apply {
            reloadConfig =
                ReloadConfig(
                    nativeAccessConfig = DBNativeAccessConfig(emptyList()),
                    metadataProducer = { dbFile ->
                        FileMetadata(
                            name = dbFile,
                            tableName = dbFile,
                            recordFormat = dbFile,
                            fields = emptyList(),
                            accessFields = emptyList(),
                        )
                    },
                )
            // every error during ast creation must be thrown
            options.toAstConfiguration.afterPhaseErrorContinue = { _ -> false }
        }
    return MainExecutionContext.execute(configuration = configuration, systemInterface = JavaSystemInterface()) {
        val rContext = assertCodeCanBeParsed(completeCode)
        rContext.toAst(toAstConfiguration)
    }
}

fun parseFragmentToCompilationUnit(
    codeLines: List<String>,
    toAstConfiguration: ToAstConfiguration = ToAstConfiguration(considerPosition = false),
): CompilationUnit {
    val codeLinesAsSingleString = codeLines.joinToString("\n|     ")
    return parseFragmentToCompilationUnit(codeLinesAsSingleString, toAstConfiguration)
}

fun assertIsIntValue(
    value: Value,
    intValue: Long,
) {
    assertTrue(value is IntValue, "IntValue expected but found instead $value")
    assertEquals(intValue, value.value)
}

fun inputStreamFor(exampleName: String): InputStream {
    val resourceStream =
        Dummy::class.java.getResourceAsStream("/$exampleName.rpgle") ?: throw RuntimeException("$exampleName not found")
    return BOMInputStream(resourceStream)
}

fun inputStreamForCode(code: String): InputStream = code.byteInputStream(StandardCharsets.UTF_8)

fun assertExampleCanBeLexed(
    exampleName: String,
    onlyVisibleTokens: Boolean = true,
): List<Token> = assertCanBeLexed(inputStreamFor(exampleName), onlyVisibleTokens)

fun assertCodeCanBeLexed(
    code: String,
    onlyVisibleTokens: Boolean = true,
): List<Token> = assertCanBeLexed(inputStreamForCode(code), onlyVisibleTokens)

fun assertCanBeLexed(
    file: File,
    onlyVisibleTokens: Boolean = true,
): List<Token> = assertCanBeLexed(FileInputStream(file), onlyVisibleTokens)

fun assertCanBeLexed(
    inputStream: InputStream,
    onlyVisibleTokens: Boolean = true,
): List<Token> {
    val result =
        MainExecutionContext.execute(systemInterface = JavaSystemInterface()) {
            RpgParserFacade().lex(inputStream)
        }
    assertTrue(
        result.correct,
        message = "Errors: ${result.errors.joinToString(separator = ", ")}",
    )
    return if (onlyVisibleTokens) {
        result.root!!.filter { it.channel != Lexer.HIDDEN }
    } else {
        result.root!!
    }
}

fun assertCanBeParsed(
    inputStream: InputStream,
    withMuteSupport: Boolean = false,
): RContext =
    MainExecutionContext.execute(systemInterface = createJavaSystemInterface()) {
        val result =
            RpgParserFacade()
                .apply { this.muteSupport = withMuteSupport }
                .parse(inputStream)
        assertTrue(
            result.correct,
            message = result.dumpError(),
        )
        result.root!!.rContext
    }

fun assertCanBeParsed(
    exampleName: String,
    withMuteSupport: Boolean = false,
    withProfilingSupport: Boolean = false,
    printTree: Boolean = false,
): RContext = assertCanBeParsedResult(exampleName, withMuteSupport, withProfilingSupport, printTree).root!!.rContext

private class TestJavaSystemInterface : JavaSystemInterface() {
    override fun findCopy(copyId: CopyId): Copy? =
        getExecutionProgramNameWithNoExtension().let {
            // println("Finding copy: $copyId for program: $it")
            if (it == "" || it.matches(Regex("JD_001.*|JD_002|JD_003|JD_000.*"))) {
                println("Returning null copy for program: $it just to avoid test units regression".yellow())
                null
            } else {
                // println("Delegating superclass")
                super.findCopy(copyId)
            }
        }
}

private fun createJavaSystemInterface(): JavaSystemInterface =
    TestJavaSystemInterface().apply {
        rpgSystem.addProgramFinder(DirRpgProgramFinder(File(rpgTestSrcDir)))
        rpgSystem.addProgramFinder(DirRpgProgramFinder(File("src/test/resources/")))
    }

fun assertCanBeParsedResult(
    exampleName: String,
    withMuteSupport: Boolean = false,
    withProfilingSupport: Boolean = false,
    printTree: Boolean = false,
): RpgParserResult {
    val result =
        MainExecutionContext.execute(systemInterface = createJavaSystemInterface()) {
            it.executionProgramName = exampleName
            RpgParserFacade()
                .apply {
                    this.muteSupport = withMuteSupport
                    this.profilingSupport = withProfilingSupport
                }.parse(inputStreamFor(exampleName))
        }

    if (printTree) println(result.toTreeString())
    assertTrue(
        result.correct,
        message = "Errors: (line ${result.errors.firstLine()}) ${result.errors.joinToString(separator = ", ")}",
    )
    return result
}

/**
 * This test does not provide copy directive inclusion
 * */
fun assertCanBeParsed(
    exampleName: String,
    withMuteSupport: Boolean = false,
): RContext = assertCanBeParsed(inputStreamFor(exampleName), withMuteSupport)

fun assertCanBeParsed(
    file: File,
    withMuteSupport: Boolean = false,
): RContext = assertCanBeParsed(FileInputStream(file), withMuteSupport)

fun assertASTCanBeProduced(
    exampleName: String,
    considerPosition: Boolean = false,
    withMuteSupport: Boolean = false,
    withProfilingSupport: Boolean = false,
    printTree: Boolean = false,
    compiledProgramsDir: File?,
    afterAstCreation: (ast: CompilationUnit) -> Unit = {},
    reloadConfig: ReloadConfig =
        ReloadConfig(
            nativeAccessConfig = DBNativeAccessConfig(emptyList()),
            metadataProducer = { dbFile ->
                {}.javaClass.getResourceAsStream("/db/metadata/$dbFile.json").use {
                    it?.let { FileMetadata.createInstance(it) } ?: error("resource /db/metadata/$dbFile.json not found")
                }
            },
        ),
): CompilationUnit {
    val ast: CompilationUnit
    // if printTree true it is necessary create parserResult, then I can't load ast from bin
    if (printTree) {
        val result = assertCanBeParsedResult(exampleName, withMuteSupport, withProfilingSupport, printTree)
        val parseTreeRoot = result.root!!.rContext
        ast =
            parseTreeRoot.toAst(
                ToAstConfiguration(
                    considerPosition = considerPosition,
                ),
            )
        if (withMuteSupport) {
            if (!considerPosition) {
                throw IllegalStateException("Mute annotations can be injected only when retaining the position")
            }
            ast.injectMuteAnnotation(result.root!!.muteContexts!!)
        }
        if (withProfilingSupport) {
            if (!considerPosition) {
                throw IllegalStateException("Profiling annotations can be injected only when retaining the position")
            }
            ast.injectProfilingAnnotations(result.root.profilingContexts!!)
        }
        afterAstCreation.invoke(ast)
    } else {
        val configuration =
            Configuration(
                options =
                    Options(
                        muteSupport = withMuteSupport,
                        profilingSupport = withProfilingSupport,
                        compiledProgramsDir = compiledProgramsDir,
                        toAstConfiguration = ToAstConfiguration(considerPosition),
                    ),
                jarikoCallback = JarikoCallback(afterAstCreation = afterAstCreation),
                reloadConfig = reloadConfig,
            )
        ast =
            MainExecutionContext.execute(systemInterface = createJavaSystemInterface(), configuration = configuration) {
                it.executionProgramName = exampleName
                RpgParserFacade().parseAndProduceAst(inputStreamFor(exampleName))
            }
    }
    return ast
}

fun assertCodeCanBeParsed(code: String): RContext {
    val result = RpgParserFacade().parse(inputStreamForCode(code))
    assertTrue(
        result.correct,
        message = "Errors: ${result.errors.joinToString(separator = "\n")}",
    )
    return result.root!!.rContext
}

fun assertExpressionCanBeParsed(code: String): ExpressionContext {
    val result = RpgParserFacade().parseExpression(inputStreamForCode(code), printTree = true)
    assertTrue(
        result.correct,
        message = "Errors: ${result.errors.joinToString(separator = "\n")}",
    )
    return result.root!!
}

fun assertStatementCanBeParsed(
    code: String,
    addPrefix: Boolean = false,
): StatementContext {
    val codeToUse = if (addPrefix) "     C                   $code" else code
    val result = RpgParserFacade().parseStatement(inputStreamForCode(codeToUse))
    if (!result.correct) {
        val lexingResult = RpgParserFacade().lex(inputStreamForCode(code))
        if (lexingResult.correct) {
            println("Lexing completed successfully:")
            println("CODE <<<$code>>>")
            lexingResult.root!!.forEach {
                println(" * ${RpgLexer.VOCABULARY.getDisplayName(it.type)} '${it.text}'")
            }
        } else {
            println("Issue already at the lexical level")
        }
    }
    assertTrue(
        result.correct,
        message = "Errors: ${result.errors.joinToString(separator = ", ")}",
    )
    return result.root!!
}

fun CompilationUnit.assertNrOfMutesAre(expected: Int) {
    val actual =
        this.allDataDefinitions.map { it.muteAnnotations.size }.sum() +
            this.main.stmts.nrOfMutes() +
            this.subroutines.map { it.stmts.nrOfMutes() }.sum()
    assertEquals(expected, actual, "Expected $expected mutes, but were $actual")
}

fun List<Statement>.nrOfMutes() = this.map { it.muteAnnotations.size }.sum()

fun CompilationUnit.assertDataDefinitionIsPresent(
    name: String,
    dataType: Type,
    fields: List<FieldDefinition> = emptyList(),
): DataDefinition {
    assertTrue(this.hasDataDefinition(name), message = "Data definition $name not found in Compilation Unit")
    val dataDefinition = this.getDataDefinition(name)
    assertEquals(dataType, dataDefinition.type)
    assertEquals(
        fields.size,
        dataDefinition.fields.size,
        "Expected ${fields.size} fields, found ${dataDefinition.fields.size}",
    )
    for (i in 0 until fields.size) {
        assertEquals(
            fields[i],
            dataDefinition.fields[i],
            "Expected field $i was ${fields[i]}, found ${dataDefinition.fields[i]}",
        )
    }
    assertEquals(fields, dataDefinition.fields)
    return dataDefinition
}

fun CompilationUnit.assertFileDefinitionIsPresent(name: String): FileDefinition {
    assertTrue(this.hasFileDefinition(name), message = "File definition $name not found in Compilation Unit")
    val fileDefinition = this.getFileDefinition(name)
    return fileDefinition
}

fun assertToken(
    expectedTokenType: Int,
    expectedTokenText: String,
    token: Token,
    trimmed: Boolean = true,
) {
    assertEquals(expectedTokenType, token.type)
    if (trimmed) {
        val expected = expectedTokenText.trim()
        val actual = token.text.trim()
        assertEquals(expected, actual, "Expected <$expected> but got <$actual>")
    } else {
        assertEquals(expectedTokenText, token.text)
    }
}

fun dataRef(name: String) = DataRefExpr(ReferenceByName(name))

open class CollectorSystemInterface(
    var loggingConfiguration: LoggingConfiguration? = null,
    private val copySource: (copyId: CopyId) -> Copy? = { null },
) : SystemInterface {
    override var executedAnnotationInternal: LinkedHashMap<Int, MuteAnnotationExecuted> =
        LinkedHashMap<Int, MuteAnnotationExecuted>()
    override var extraLogHandlers: MutableList<InterpreterLogHandler> = mutableListOf()

    override fun loggingConfiguration(): LoggingConfiguration? = this.loggingConfiguration

    val displayed = LinkedList<String>()
    val programs = HashMap<String, Program>()
    private val copies = HashMap<CopyId, Copy?>()
    val functions = HashMap<String, Function>()
    var printOutput = false

    override fun findProgram(name: String): Program? {
        // I can't use getOrPut because SingletonRpgSystem.getProgram(name) could return null.
        // This implementation is a little bit mess but I don't matter because this is just a test interface never used
        // in real environment, moreover in the future I would remove it
        val program = programs[name]
        return if (program == null) {
            val foundProgram =
                kotlin
                    .runCatching {
                        SingletonRpgSystem.getProgram(name)
                    }.onFailure { it.printStackTrace() }
                    .getOrNull()
            if (foundProgram != null) {
                programs[name] = foundProgram
                foundProgram
            } else {
                null
            }
        } else {
            program
        }
    }

    override fun findFunction(
        globalSymbolTable: ISymbolTable,
        name: String,
    ): Function? {
        // this way I enable function searching also within compilation unit
        return functions.computeIfAbsent(name) {
            findFunctionInPackages(name) ?: RpgFunction.fromCurrentProgram(name)
        }
    }

    private val javaInteropPackages = LinkedList<String>()

    private fun findFunctionInPackages(programName: String): Function? {
        if (javaInteropPackages.isEmpty()) {
            javaInteropPackages.add("com.smeup.rpgparser.jvminterop")
        }
        return javaInteropPackages
            .asSequence()
            .map { packageName ->
                try {
                    val javaClass = this.javaClass.classLoader.loadClass("$packageName.$programName")
                    instantiateFunction(javaClass)
                } catch (e: Throwable) {
                    null
                }
            }.filter {
                it != null
            }.firstOrNull()
    }

    open fun instantiateFunction(javaClass: Class<*>): Function? =
        if (javaClass.kotlin.isSubclassOf(Function::class)) {
            javaClass.kotlin.constructors
                .filter {
                    it.parameters.isEmpty()
                }.first()
                .call() as Function
        } else {
            null
        }

    override fun findCopy(copyId: CopyId): Copy? =
        copies.computeIfAbsent(copyId) {
            copySource.invoke(copyId)
        }

    override fun display(value: String) {
        displayed.add(value)
        if (printOutput) println(value)
    }

    override fun getExecutedAnnotation(): LinkedHashMap<Int, MuteAnnotationExecuted> = this.executedAnnotationInternal

    override fun addExecutedAnnotation(
        line: Int,
        annotation: MuteAnnotationExecuted,
    ) {
        executedAnnotationInternal[line] = annotation
    }

    override fun findApiDescriptor(apiId: ApiId): ApiDescriptor {
        TODO("Not yet implemented")
    }

    override fun findApi(apiId: ApiId): Api {
        TODO("Not yet implemented")
    }
}

fun execute(
    cu: CompilationUnit,
    initialValues: Map<String, Value>,
    systemInterface: SystemInterface? = null,
    logHandlers: List<InterpreterLogHandler> = emptyList(),
    programName: String = "<UNSPECIFIED>",
): InternalInterpreter {
    val si = systemInterface ?: DummySystemInterface
    if (si == DummySystemInterface) {
        si.executedAnnotationInternal.clear()
    }
    si.addExtraLogHandlers(logHandlers)
    val interpreter = InternalInterpreter(si)
    try {
        // create just to pass to interpreter programName
        val interpretationContext =
            object : InterpretationContext {
                override val currentProgramName: String
                    get() = programName
                override var dataWrapUpChoice: DataWrapUpChoice?
                    get() = null
                    set(value) {}

                override fun shouldReinitialize(): Boolean = true
            }
        interpreter.setInterpretationContext(interpretationContext)
        interpreter.execute(cu, initialValues)
        interpreter.doSomethingAfterExecution()
    } catch (e: InterruptForDebuggingPurposes) {
        // nothing to do here
    }
    return interpreter
}

fun assertStartsWith(
    lines: List<String>,
    value: String,
) {
    if (lines.isEmpty()) {
        fail("Empty output")
    }
    assertTrue(lines.get(0).startsWith(value), Assert.format("Output not matching", value, lines))
}

/**
 * Executes a program and returns the output as a list of displayed messages.
 *
 * @param programName The name of the program to be executed.
 * @param initialValues The initial values for the program.
 * @param printTree A boolean value indicating whether the parse tree should be printed or not. Default value is false.
 * @param si The system interface to be used for the execution. Default is an instance of ExtendedCollectorSystemInterface.
 * @param compiledProgramsDir The directory where the compiled programs are located.
 * @param configuration The configuration for the execution of the program.
 * @param trimEnd A boolean value indicating whether the output should be trimmed or not. Default value is true.
 *
 * @return A list of strings representing the output of the program. If trimEnd is true, the strings are trimmed.
 */
fun outputOf(
    programName: String,
    initialValues: Map<String, Value> = mapOf(),
    printTree: Boolean = false,
    si: CollectorSystemInterface = ExtendedCollectorSystemInterface(),
    compiledProgramsDir: File?,
    configuration: Configuration = Configuration(),
    trimEnd: Boolean = true,
): List<String> {
    execute(
        programName,
        initialValues,
        logHandlers = SimpleLogHandler.fromFlag(TRACE),
        printTree = printTree,
        si = si,
        compiledProgramsDir = compiledProgramsDir,
        configuration = configuration,
    )
    return if (trimEnd) si.displayed.map(String::trimEnd) else si.displayed
}

const val TRACE = false

fun execute(
    programName: String,
    initialValues: Map<String, Value>,
    si: CollectorSystemInterface = ExtendedCollectorSystemInterface(),
    logHandlers: List<InterpreterLogHandler> = SimpleLogHandler.fromFlag(TRACE),
    printTree: Boolean = false,
    compiledProgramsDir: File?,
    // TODO inject configuration even for program without procedures
    configuration: Configuration = Configuration(),
): InternalInterpreter {
    val cu = assertASTCanBeProduced(programName, true, printTree = printTree, compiledProgramsDir = compiledProgramsDir)
    cu.resolveAndValidate()
    si.addExtraLogHandlers(logHandlers)
    // if we have some procedures we have to push in programstack current program see RpgFunction.fromCurrentProgram
    return MainExecutionContext.execute(systemInterface = si, configuration = configuration) { mainExecutionContext ->
        mainExecutionContext.executionProgramName = programName
        mainExecutionContext.programStack.push(
            RpgProgram(cu, programName).apply {
                // setup activationGroup is mandatory
                // view InternalInterpreter.getActivationGroupAssignedName
                activationGroup =
                    ActivationGroup(
                        type = NamedActivationGroup(configuration.defaultActivationGroupName),
                        assignedName = configuration.defaultActivationGroupName,
                    )
            },
        )
        val interpreter = execute(cu, initialValues, si, programName = programName)
        mainExecutionContext.programStack.pop()
        interpreter
    }
}

fun rpgProgram(name: String): RpgProgram = RpgProgram.fromInputStream(Dummy::class.java.getResourceAsStream("/$name.rpgle")!!, name)

fun executeAnnotations(annotations: SortedMap<Int, MuteAnnotationExecuted>): Int {
    var failed = 0
    annotations.forEach { (line, annotation) ->
        try {
            assertTrue(annotation.result.asBoolean().value)
        } catch (e: AssertionError) {
            println("${annotation.programName}:$line ${annotation.headerDescription()} ${annotation.result.asBoolean().value}")
            failed++
        }
    }
    return failed
}

class DummyProgramFinder(
    private val path: String,
) : RpgProgramFinder {
    fun getFile(name: String) = File(Dummy::class.java.getResource("$path$name.rpgle")!!.file)

    fun rpgSourceInputStream(nameOrSource: String): InputStream? = Dummy::class.java.getResourceAsStream("$path$nameOrSource.rpgle")

    override fun findRpgProgram(nameOrSource: String): RpgProgram? =
        rpgSourceInputStream(nameOrSource)?.let {
            RpgProgram.fromInputStream(it, nameOrSource)
        }

    override fun findCopy(copyId: CopyId): Copy? {
        TODO("Not yet implemented")
    }

    override fun findApiDescriptor(apiId: ApiId): ApiDescriptor? {
        TODO("Not yet implemented")
    }

    override fun findApi(apiId: ApiId): Api? {
        TODO("Not yet implemented")
    }
}

open class ExtendedCollectorSystemInterface(
    val jvmMockPrograms: List<JvmMockProgram> = emptyList(),
) : CollectorSystemInterface() {
    val programFinders = mutableListOf<RpgProgramFinder>(DummyProgramFinder("/"))
    private val rpgPrograms = HashMap<String, RpgProgram>()
    private val nameToMockPrograms: Map<String, Program>

    init {
        nameToMockPrograms = jvmMockPrograms.map { it.name to it }.toMap()
    }

    override fun findProgram(name: String): Program? = nameToMockPrograms[name] ?: super.findProgram(name) ?: findWithFinders(name)

    private fun findWithFinders(name: String): Program =
        rpgPrograms.getOrPut(name) {
            find(name)
        }

    private fun find(name: String): RpgProgram {
        programFinders.forEach {
            val pgm = it.findRpgProgram(name)
            if (pgm != null) return pgm
        }
        throw IllegalArgumentException("Program $name cannot be found")
    }
}

fun compileAllMutes(
    dirs: List<String>,
    format: Format = Format.BIN,
    metadataPaths: List<String> = emptyList(),
    copyPaths: List<String> = emptyList(),
) {
    println("Deleting $testCompiledDir")
    testCompiledDir.deleteRecursively()
    testCompiledDir.mkdirs()
    val copyDirs = copyPaths.map { File(rpgTestSrcDir, it) }
    dirs.forEach { it ->
        val muteSupport = it != "performance-ast"
        val srcDir = File(rpgTestSrcDir, it)
        println("Compiling dir ${srcDir.absolutePath} with muteSupport: $muteSupport")

        val configuration =
            Configuration().apply {
                reloadConfig =
                    ReloadConfig(
                        nativeAccessConfig = DBNativeAccessConfig(emptyList()),
                        metadataProducer = { dbFile ->
                            metadataPaths
                                .asSequence()
                                .map { Path.of(rpgTestSrcDir, it) }
                                .map { it.resolve("$dbFile.json").toFile() }
                                .firstOrNull { it.exists() }
                                ?.let { FileMetadata.createInstance(it.inputStream()) }
                                ?: error("resource $dbFile.json not found in $metadataPaths")
                        },
                    )

                dspfConfig =
                    DspfConfig(
                        metadataProducer = { displayFile ->
                            metadataPaths
                                .asSequence()
                                .map { Path.of(rpgTestSrcDir, it) }
                                .map { it.resolve("$displayFile.dspf").toFile() }
                                .firstOrNull { it.exists() }
                                ?.let {
                                    SimpleDspfConfig(displayFilePath = it!!.parent).getMetadata(displayFile)
                                } ?: error("resource $displayFile.dspf not found in $metadataPaths")
                        },
                        dspfProducer = { displayFile ->
                            metadataPaths
                                .asSequence()
                                .map { Path.of(rpgTestSrcDir, it) }
                                .map { it.resolve("$displayFile.dspf").toFile() }
                                .firstOrNull { it.exists() }
                                ?.let {
                                    SimpleDspfConfig(displayFilePath = it!!.parent).dspfProducer(displayFile)
                                } ?: error("resource $displayFile.dspf not found in $metadataPaths")
                        },
                    )

                options = Options(debuggingInformation = true)
                jarikoCallback.onError = { error ->
                    error.sourceReference?.let { sourceReference ->
                        if (!whiteListRegexp.matches(sourceReference.sourceId)) {
                            System.err.println(error)
                        }
                    } ?: System.err.println(error)
                }
                jarikoCallback.onApiInclusion = { apiId, api ->
                    if (!notValidApi.contains(apiId.toString())) {
                        api.compilationUnit.resolveAndValidate()
                    }
                }
            }
        val compiled =
            compile(
                src = srcDir,
                compiledProgramsDir = testCompiledDir,
                muteSupport = muteSupport,
                format = format,
                systemInterface = { dir ->
                    TestJavaSystemInterface().apply {
                        rpgSystem.addProgramFinder(DirRpgProgramFinder(dir))
                        // To avoid duplication, I add copyDir as further program finder only if different from program dir
                        copyDirs.filter { copyDir -> copyDir != dir }.forEach { copyDir ->
                            rpgSystem.addProgramFinder(DirRpgProgramFinder(copyDir))
                        }
                    }
                },
                // £MU1CSPEC.rpgle is no longer compilable because it was an error that it was before
                allowFile = { file -> !file.name.equals("£MU1CSPEC.rpgle") },
                configuration = configuration,
                allowCompilationError = { file, _ -> whiteListRegexp.matches(file.name) },
            )
        // now errors are displayed during the compilation
        val withErrors = compiled.filter { it.error != null }.map { it.srcFile.name }
        if (withErrors.isNotEmpty()) {
            error("Errors during compilation for these programs: ${withErrors.joinToString()}")
        }
    }
}

private class CompileAllMutes :
    CliktCommand(
        help = "Compile all rpg programs located in resources",
        name = "compileAllMutes",
    ) {
    private val dirs: String by option(
        "-dirs",
        help = "list of relative directories containing programs relative to path: $rpgTestSrcDir",
    ).default(
        listOf(
            ".",
            "data/ds",
            "data/interop",
            "primitives",
            "logging",
            "mute",
            "overlay",
            "performance",
            "performance-ast",
            "struct",
            "smeup",
        ).joinToString(),
    )
    private val format: String by option(
        "-format",
        help = "Compiled file format: [BIN|JSON]",
    ).default("BIN")

    private val metadataPaths: String by option(
        "-metadataPaths",
        help = "list of relative directories containing metadata relative to path: $rpgTestSrcDir",
    ).default(
        listOf(
            "db/metadata",
            "smeup/metadata",
        ).joinToString(),
    )

    override fun run() {
        compileAllMutes(
            dirs = dirs.split(",").map { it.trim() },
            format = Format.valueOf(format),
            metadataPaths = metadataPaths.split(",").map { it.trim() },
            copyPaths = listOf(".", "smeup"),
        )
    }
}

/**
 * Introduced only for compatibility with test cases that used still RpgSystem as singleton object
 * */
object SingletonRpgSystem : RpgSystem() {
    init {
        SINGLETON_RPG_SYSTEM = this
    }

    fun reset() {
        programFinders.clear()
    }
}

/**
 * Retrieves all subclasses of a given base class within a specified package.
 *
 * @param packageName The name of the package to search for subclasses.
 * @param baseClass The base class whose subclasses are to be found.
 * @return A set of classes that are subclasses of the specified base class.
 */
fun getAllSubclasses(
    packageName: String,
    baseClass: Class<*>,
): Set<Class<*>> {
    val reflections = Reflections(packageName, SubTypesScanner(false))
    return reflections.getSubTypesOf(baseClass).toSet()
}

fun main(args: Array<String>) {
    CompileAllMutes().main(args)
}

/**
 * The numbers that TIME gives at [t] for a result of 6, 12 and 14 digits: hhmmss, hhmmssddmmyy and hhmmssddmmyyyy.
 */
fun timeNumbers(t: java.time.LocalDateTime): List<Long> {
    val time = t.hour * 10000L + t.minute * 100L + t.second
    val date = t.dayOfMonth * 100L + t.monthValue
    return listOf(
        time,
        time * 1_000_000L + date * 100L + t.year % 100,
        time * 100_000_000L + date * 10_000L + t.year,
    )
}
