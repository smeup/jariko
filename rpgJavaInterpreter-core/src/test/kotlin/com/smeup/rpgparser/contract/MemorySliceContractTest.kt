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

package com.smeup.rpgparser.contract

import com.smeup.rpgparser.AbstractTest
import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.execution.getProgram
import com.smeup.rpgparser.interpreter.MemorySliceId
import com.smeup.rpgparser.interpreter.MemoryStorage
import com.smeup.rpgparser.interpreter.Value
import com.smeup.rpgparser.interpreter.serialization.ValueMapSerializer
import com.smeup.rpgparser.jvminterop.JavaSystemInterface
import org.junit.Assume.assumeTrue
import org.junit.Test
import java.io.File
import kotlin.test.assertEquals
import kotlin.test.assertNotNull

/**
 * Contract with kokos-sdk-java-rpgle: the state of a program ended with RT is saved between calls as a memory slice,
 * encoded with [ValueMapSerializer] and kept outside jariko (Redis). A state saved by one version of jariko must be
 * loaded by the next ones, whatever the internal representation of values becomes.
 *
 * `contract/CTRMEM01.state` is the state saved by the version of jariko this test was written with. It must not be
 * regenerated to make a change pass: a change that breaks [savedStateIsRestored] breaks the sessions kept by kokos.
 */
open class MemorySliceContractTest : AbstractTest() {
    private val source = javaClass.getResource("/contract/CTRMEM01.rpgle")!!.readText()

    // The activation group set in the program; the program name of a program run from source is its source
    private val sliceId = MemorySliceId(activationGroup = "CTRMEM", programName = source)

    /** What the program displays when it finds the state set by its first call (DSPLY puts the minus sign last). */
    private val expectedOutput =
        listOf(
            "1",
            "1234567.89-",
            "1234.567",
            "123456789-",
            "987654321",
            "65000",
            "HELLO WORLD",
            "VARYING TEXT",
            "1",
            "1",
            "22-",
            "333",
            "AB",
            "WXYZ",
            "DS CHAR",
            "12345.67-",
            "123456.789",
            "42-",
            "1",
            "2-",
            "30",
            "999-",
        )

    /** A state saved by an earlier version of jariko is loaded and gives back every value. */
    @Test
    fun savedStateIsRestored() {
        val saved = javaClass.getResource("/contract/CTRMEM01.state")
        assertNotNull(saved, "contract/CTRMEM01.state is missing")
        assertEquals(expectedOutput, displayedWithState(ValueMapSerializer.decode(saved.readText().trim())))
    }

    /** A state saved by this version, encoded and decoded as kokos does, gives back every value. */
    @Test
    fun stateSavedNowIsRestored() {
        val encoded = ValueMapSerializer.encode(firstCallState())
        assertEquals(expectedOutput, displayedWithState(ValueMapSerializer.decode(encoded)))
    }

    /**
     * Writes `contract/CTRMEM01.state` again. Runs only with JARIKO_CONTRACT_REGENERATE=true, and only for a reason
     * agreed with the clients: see the class comment.
     */
    @Test
    fun regenerateSavedState() {
        assumeTrue(System.getenv("JARIKO_CONTRACT_REGENERATE") == "true")
        File("src/test/resources/contract/CTRMEM01.state").writeText(ValueMapSerializer.encode(firstCallState()) + "\n")
    }

    /** Runs the first call and returns the state jariko saves at its end. */
    private fun firstCallState(): Map<String, Value> {
        val storage = MemoryStorage()
        assertEquals(emptyList(), run(storage))
        return assertNotNull(storage.storage[sliceId], "the first call must save its state")
    }

    private fun displayedWithState(state: Map<String, Value>): List<String> {
        val storage = MemoryStorage()
        storage.storage[sliceId] = state
        return run(storage)
    }

    private fun run(storage: MemoryStorage): List<String> {
        val systemInterface = JavaSystemInterface()
        val program = getProgram(nameOrSource = source, systemInterface = systemInterface)
        program.singleCall(emptyList(), Configuration(memorySliceStorage = storage))
        return systemInterface.consoleOutput.map { it.trim() }
    }
}
