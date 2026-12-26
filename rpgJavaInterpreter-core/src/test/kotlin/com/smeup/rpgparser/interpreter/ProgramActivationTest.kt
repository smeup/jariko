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

import com.smeup.rpgparser.AbstractTest
import com.smeup.rpgparser.execution.CommandLineParms
import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.execution.ResourceProgramFinder
import com.smeup.rpgparser.execution.getProgram
import com.smeup.rpgparser.jvminterop.JavaSystemInterface
import com.smeup.rpgparser.logging.LogChannel
import com.smeup.rpgparser.parsing.ast.NamedActivationGroup
import com.smeup.rpgparser.parsing.ast.ResetStmt
import com.smeup.rpgparser.parsing.ast.Statement
import com.smeup.rpgparser.runtime.NativeRuntime
import java.io.File
import java.io.PrintStream
import kotlin.test.Test
import kotlin.test.assertEquals

/**
 * What the host sees of the activation of a program (see ProgramActivation), step by step and on both runtimes: the
 * callbacks, the traces, the program stack, the variables of the program at its start and at its end, the memory
 * slices loaded and stored, the error events. The programs are NATIVE491, which calls the others or ends, and
 * NATC493A-D, in the default activation group, a named one, a new one and the one of the caller.
 *
 * The expected steps are in runtime/NATIVE491-steps.txt, one section for each case: they were written before the
 * activation left the old interpreter. To write them again after a wanted change, run the test with the environment
 * variable WRITE_STEPS set to the path of that file, then read the differences.
 */
class ProgramActivationTest : AbstractTest() {
    /** One request of the host after the other, on the same storage of the memory slices. */
    private inner class Host(
        private val native: Boolean,
        private val logs: Boolean = false,
    ) {
        val steps = mutableListOf<String>()
        private val stored = mutableMapOf<MemorySliceId, Map<String, Value>>()
        private val memory = IMemorySliceStorage.createMemoryStorage(stored)

        /** The name of the group of an ACTGRP(*NEW) changes at every run. */
        private fun String.withoutId() = replace(Regex("[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}"), "(id)")

        private fun step(text: String) {
            steps += text.withoutId()
        }

        private fun MemorySliceId.text() = "$activationGroup/$programName"

        private val storage =
            object : IMemorySliceStorage {
                override fun open() = step("storage open")

                override fun load(memorySliceId: MemorySliceId): Map<String, Value> {
                    val values = memory.load(memorySliceId)
                    step("storage load ${memorySliceId.text()}: ${text(values)}")
                    return values
                }

                override fun beginTrans() = step("storage begin")

                override fun store(
                    memorySliceId: MemorySliceId,
                    values: Map<String, Value>,
                ) {
                    step("storage store ${memorySliceId.text()}: ${text(values)}")
                    // Copied, as a real storage does
                    memory.store(memorySliceId, values.mapValues { it.value.copy() })
                }

                override fun commitTrans() = step("storage commit")

                override fun rollbackTrans() = step("storage rollback")

                override fun close() = step("storage close")

                private fun text(values: Map<String, Value>) =
                    listOf("RUNS", "INITS", "*INZSR", "*IN")
                        .mapNotNull { name -> values[name]?.let { "$name=${it.asString().value}" } }
                        .joinToString(" ")
            }

        private fun stack() = MainExecutionContext.getProgramStack().joinToString(">") { it.name }

        /** The variables a program has, when it has them. */
        private fun variables(symbolTable: ISymbolTable): String =
            listOf("RUNS", "INITS", "MODE", "OUT", "HOW")
                .filter { it in symbolTable }
                .joinToString(" ") { "$it=[${symbolTable[it].asString().value.trimEnd()}]" }

        fun configuration(
            exitInRT: Boolean? = null,
            group: String? = null,
        ) = Configuration(memorySliceStorage = storage).apply {
            val defaultFlags = jarikoCallback.featureFlagIsOn
            jarikoCallback.featureFlagIsOn = { flag -> if (flag == FeatureFlag.NativeRuntimeFlag) native else defaultFlags(flag) }
            // The traces of the statements are not part of the activation
            jarikoCallback.acceptJarikoTrace = { it.kind !in setOf(JarikoTraceKind.Parsing, JarikoTraceKind.CompositeStatement) }
            jarikoCallback.startJarikoTrace = { step("trace ${it.kind} ${it.description}") }
            jarikoCallback.finishJarikoTrace = { step("trace end") }
            jarikoCallback.onInterpreterCreation = { step("interpreter created, variables: ${variables(it.getGlobalSymbolTable())}") }
            jarikoCallback.onEnterPgm = { name, symbolTable -> step("enter $name, stack ${stack()}, variables: ${variables(symbolTable)}") }
            jarikoCallback.onExitPgm =
                { name, symbolTable, _ -> step("exit $name, stack ${stack()}, variables: ${variables(symbolTable)}") }
            jarikoCallback.getActivationGroup = { name, activationGroup ->
                step("group of $name? ${activationGroup?.type?.javaClass?.simpleName} ${activationGroup?.assignedName}")
                group?.let { ActivationGroup(NamedActivationGroup(it), it) }
            }
            jarikoCallback.exitInRT = { name ->
                step("does $name keep its state?")
                exitInRT
            }
            jarikoCallback.onError = { step("error at line ${it.absoluteLine}: ${firstLine(it.error)}") }
            jarikoCallback.onCallPgmError = { step("failed call at line ${it.absoluteLine}, stack ${stack()}: ${firstLine(it.error)}") }
        }

        fun systemInterface() =
            object : JavaSystemInterface(PrintStream(java.io.OutputStream.nullOutputStream())) {
                override fun display(value: String) = step("display ${value.trimEnd()}")

                override fun getAllLogHandlers(): MutableList<InterpreterLogHandler> =
                    if (logs) mutableListOf(logHandler) else super.getAllLogHandlers()
            }

        /** The log of the start and the end of the programs, without the times. */
        private val logHandler =
            object : InterpreterLogHandler {
                override fun accepts(entry: LogEntry) = true

                override fun handle(renderer: LazyLogEntry) {
                    val text = renderer.renderContent(" ")
                    val scopes = listOf("SYMTBLINI", "SYMTBLLOAD", "SYMTBLSTORE", "INTERPRETATION")
                    val name = renderer.entry.source().filename
                    if (scopes.any { it in text }) step("log ${renderer.entry.scope} $name ${renderer.entry.action.orEmpty()} $text")
                    if (renderer.entry.scope == LogChannel.DATA.getPropertyName() &&
                        listOf("RUNS", "MODE").any { it in text }
                    ) {
                        step("log data $text")
                    }
                }
            }

        /** The host runs [program] with [params], in a request of its own. */
        fun request(
            program: String,
            params: Map<String, Value>,
            configuration: Configuration = configuration(),
            systemInterface: JavaSystemInterface = systemInterface(),
        ) {
            step("request $program ${params.map { "${it.key}=${it.value.asString().value}" }}")
            runCatching {
                getProgram(program, systemInterface, listOf(ResourceProgramFinder("/runtime/")))
                    .singleCall(CommandLineParms(params), configuration)
            }.onSuccess { result ->
                step("result ${result!!.namedParams!!.map { "${it.key}=${text(it.value)}" }}")
            }.onFailure { error ->
                generateSequence(error) { it.cause }.forEach { step("failure ${it.javaClass.simpleName}: ${firstLine(it)}") }
                error.suppressed.forEach { step("suppressed ${firstLine(it)}") }
            }
        }

        private fun text(value: Value) = if (value is NullValue) "null" else value.asString().value.trimEnd()

        /** The message of [error], without the position in the source which follows the line. */
        private fun firstLine(error: Throwable) =
            error.message
                .orEmpty()
                .lines()
                .joinToString(" ") { it.substringBefore(" of SourceReference") }

        /** The host runs NATIVE491, which calls [program] with each of the [modes] and then ends as [how] says. */
        fun calls(
            program: String,
            modes: String,
            how: String = "LR",
            configuration: Configuration = configuration(),
            systemInterface: JavaSystemInterface = systemInterface(),
        ) = request(
            "NATIVE491",
            mapOf(
                "PGM" to StringValue(program.padEnd(10)),
                "MODES" to StringValue(modes.padEnd(20)),
                "HOW" to StringValue(how),
            ),
            configuration,
            systemInterface,
        )
    }

    private fun parameters(mode: String) = mapOf("MODE" to StringValue(mode), "OUT" to StringValue(" ".repeat(40)))

    /** The steps of [requests] are the ones of the section [case] of the file, on both runtimes. */
    private fun check(
        case: String,
        logs: Boolean = false,
        requests: Host.() -> Unit,
    ) {
        val old = Host(native = false, logs).apply(requests).steps
        System.getenv("WRITE_STEPS")?.let { path ->
            File(path).appendText("== $case\n" + old.joinToString("") { it.trimEnd() + "\n" })
            return
        }
        val expected =
            javaClass
                .getResource("/runtime/NATIVE491-steps.txt")!!
                .readText()
                .split(Regex("(?m)^== "))
                .single { it.lines().first() == case }
                .lines()
                .drop(1)
                .filter { it.isNotEmpty() }
        assertEquals(expected.joinToString("\n"), old.joinToString("\n") { it.trimEnd() }, "old runtime")
        // Each program compiled by the native runtime, with the statements left to the old one
        val compiled = mutableListOf<List<Statement>?>()
        NativeRuntime.compiled = { _, delegated -> compiled += delegated }
        val native =
            try {
                Host(native = true, logs).apply(requests).steps
            } finally {
                NativeRuntime.compiled = null
            }
        assertEquals(expected.joinToString("\n"), native.joinToString("\n") { it.trimEnd() }, "native runtime")
        // With the logs on, the old runtime runs every statement
        if (logs) assertEquals(listOf(), compiled) else assertEquals(setOf<List<Statement>?>(listOf()), compiled.toSet())
    }

    /** RT keeps the variables, the indicators and *INZSR as run; LR starts again; both within a request. */
    @Test
    fun callsEndingWithRtAndLr() = check("calls ending with RT and LR") { calls("NATC493A", "RTRTLRRT") }

    /** The state goes through the storage: *INZSR does not run again, indicator 50 is still on; LR empties it. */
    @Test
    fun stateRestoredByAnotherRequest() =
        check("state restored by another request") {
            calls("NATC493A", "RT")
            calls("NATC493A", "RTLR")
            calls("NATC493A", "RT")
        }

    /** The same program objects in two requests: their variables are still there, nothing is loaded. */
    @Test
    fun programsKeptByTheHost() =
        check("programs kept by the host") {
            val systemInterface = systemInterface()
            calls("NATC493A", "RT", how = "RT", systemInterface = systemInterface)
            calls("NATC493A", "RT", how = "RT", systemInterface = systemInterface)
        }

    @Test
    fun activationGroups() =
        check("activation groups") {
            for (program in listOf("NATC493B", "NATC493C", "NATC493D")) calls(program, "RTRT")
            // Run by the host, *CALLER is the default group
            for (program in listOf("NATC493B", "NATC493C", "NATC493D")) request(program, parameters("RT"))
        }

    /** The host changes the activation group, and decides whether the state is kept. */
    @Test
    fun activationGroupAndExitDecidedByTheHost() =
        check("activation group and exit decided by the host") {
            calls("NATC493A", "LRRT", configuration = configuration(exitInRT = true, group = "HOST"))
            calls("NATC493A", "RTRT", configuration = configuration(exitInRT = false, group = "HOST"))
        }

    /** A failure of *INZSR or of the program, caught by the caller: the next call starts again. */
    @Test
    fun failuresCaughtByTheCaller() = check("failures caught by the caller") { calls("NATC493A", "RTFBRTLRFIRT") }

    /** The caller itself fails, after the program it called ended with RT: only its own state is lost. */
    @Test
    fun failureOfTheCaller() =
        check("failure of the caller") {
            calls("NATC493A", "RT", how = "RT")
            calls("NATC493A", "RT", how = "FB")
            calls("NATC493A", "RT", how = "RT")
        }

    @Test
    fun recursion() =
        check("recursion") {
            calls("NATC493A", "RCRT")
            calls("NATC493A", "RLRT")
        }

    @Test
    fun runByTheHost() =
        check("run by the host") {
            for (mode in listOf("RT", "RT", "LR", "FI", "FB", "RT")) request("NATC493A", parameters(mode))
        }

    /** Fewer parameters than *ENTRY has, more, one of another name, a value of a type which cannot be converted. */
    @Test
    fun parametersOfTheHost() =
        check("parameters of the host") {
            request("NATC493A", mapOf("MODE" to StringValue("RT")))
            request("NATC493A", parameters("RT") + ("MORE" to StringValue("X")))
            request("NATC493A", mapOf("MODE" to StringValue("RT"), "OTHER" to StringValue("X")))
            request("NATC473A", mapOf("X" to BooleanValue.TRUE, "Y" to StringValue(""), "K" to IntValue(1)))
            request("NATC493A", parameters("RT"))
        }

    /**
     * The initial values are kept from one run to the next: a string the host changes in place, in the symbol table it
     * is given, is as new at the next activation.
     */
    @Test
    fun initialValuesAreNotShared() {
        for (native in listOf(false, true)) {
            val found = mutableListOf<String>()
            Host(native).run {
                val configuration = configuration()
                configuration.jarikoCallback.onExitPgm = { name, symbolTable, _ ->
                    if (name == "NATC493A") {
                        val inner = symbolTable["INNER"] as StringValue
                        found += inner.value
                        inner.value = "ZZ"
                    }
                }
                calls("NATC493A", "LRLRLR", configuration = configuration)
            }
            assertEquals(List(3) { "  " }, found, "native runtime: $native")
        }
    }

    /**
     * A program the host keeps, run in two requests which do not share the storage: RESET gives back what each one
     * passed, also to a variable that receives the parameter as factor 1, and the STATIC variable of a procedure gets
     * its initial value. The same on both runtimes, RESET run natively on the native one.
     */
    @Test
    fun resetAndStaticOfAProgramKept() {
        assertEquals(listOf("ONE   6", "TWO   6"), excluding("NATC493E") { resetsOfAProgramKept(native = false) }, "old runtime")
        // The statements of the program handed to the old runtime, for each time it is compiled
        val delegated = mutableListOf<List<Statement>?>()
        NativeRuntime.compiled = { cu, statements -> if (cu.procedureName == null) delegated += statements }
        try {
            assertEquals(listOf("ONE   6", "TWO   6"), resetsOfAProgramKept(native = true), "native runtime")
        } finally {
            NativeRuntime.compiled = null
        }
        // Compiled once, at the first request
        assertEquals(1, delegated.size)
        assertEquals(listOf(), delegated.single()!!.filterIsInstance<ResetStmt>())
    }

    /** What NATC493E shows in two requests to the same program, the first passing ONE and the second TWO. */
    private fun resetsOfAProgramKept(native: Boolean): List<String> {
        val found = mutableListOf<String>()
        val systemInterface = Host(native).systemInterface()
        for (passed in listOf("ONE  ", "TWO  ")) {
            val host = Host(native)
            val configuration = host.configuration()
            configuration.jarikoCallback.onExitPgm = { _, symbolTable, _ ->
                found += (symbolTable["OUT"] as StringValue).value.trimEnd()
            }
            val parameters = mapOf("RESULT" to StringValue(passed), "OUT" to StringValue(" ".repeat(40)))
            host.request("NATC493E", parameters, configuration, systemInterface)
        }
        return found
    }

    /**
     * Runs [block] with [program] on the old runtime: excluded, and not only with the flag off, because the system
     * property of the flag, when set, wins over the callback.
     */
    private fun <T> excluding(
        program: String,
        block: () -> T,
    ): T {
        val previous = System.getProperty(NativeRuntime.EXCLUDE_PROPERTY)
        System.setProperty(NativeRuntime.EXCLUDE_PROPERTY, program)
        try {
            return block()
        } finally {
            if (previous == null) {
                System.clearProperty(NativeRuntime.EXCLUDE_PROPERTY)
            } else {
                System.setProperty(NativeRuntime.EXCLUDE_PROPERTY, previous)
            }
        }
    }

    /** With the logs on every statement runs on the old runtime: the log of the start and of the end of a program. */
    @Test
    fun logs() = check("logs", logs = true) { calls("NATC493A", "RTRTLR") }
}
