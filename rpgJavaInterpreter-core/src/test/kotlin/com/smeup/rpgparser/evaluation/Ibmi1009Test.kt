/*
 * Copyright 2026 The Jariko Authors
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package com.smeup.rpgparser.evaluation

import com.smeup.rpgparser.AbstractTest
import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.execution.getProgram
import com.smeup.rpgparser.interpreter.MemoryStorage
import org.junit.Test
import kotlin.test.assertEquals

/**
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1009).
 *
 * *INZSR runs only when a program is initialized: not again while it stays active (SETON RT), procedures included,
 * and again after it ended with SETON LR, also together with RT.
 */
open class Ibmi1009Test : AbstractTest() {
    private val expected =
        listOf(
            "01 PR INZ=1 RUN=1",
            "02 RT INZ=1 RUN=2",
            "03 LR INZ=1 RUN=3",
            "04 RT INZ=1 RUN=1",
            "05 RT INZ=1 RUN=2",
            "06 PR INZ=1 RUN=3",
            "07 PR INZ=1 RUN=4",
            "08 RT INZ=1 RUN=5",
            "09 BO INZ=1 RUN=6",
            "10 RT INZ=1 RUN=1",
            "11 PR INZ=1 RUN=2",
            "12 LR INZ=1 RUN=3",
            "13 PR INZ=1 RUN=1",
            "14 RT INZ=1 RUN=2",
        )

    /** The caller calls the program many times in one request. */
    @Test
    fun issue1009InzsrWithinOneRequest() {
        assertEquals(expected, "IBMI1009M".outputOf(configuration = Configuration(memorySliceStorage = MemoryStorage())))
    }

    /** Every call is a request of its own: the program state goes through the storage. */
    @Test
    fun issue1009InzsrAcrossRequests() {
        val configuration = Configuration(memorySliceStorage = MemoryStorage())
        val actual =
            expected.mapIndexed { index, line ->
                val mode = line.substring(3, 5)
                val result = getProgram(nameOrSource = "IBMI1009P").singleCall(listOf(mode, ""), configuration)!!
                "%02d %s %s".format(index + 1, mode, result.parmsList[1].trimEnd())
            }
        assertEquals(expected, actual)
    }

    /** The same sequence of calls, split into requests which make more than one call each. */
    @Test
    fun issue1009InzsrAcrossRequestsOfMoreCalls() {
        val configuration = Configuration(memorySliceStorage = MemoryStorage())
        // calls 3-4: a restored program ends with LR and is called again in the same request
        val requests = listOf(1..2, 3..4, 5..8, 9..10, 11..13, 14..14)
        val actual = requests.flatMap { caller(it).outputOf(configuration = configuration) }
        assertEquals(expected, actual)
    }

    /** A program which makes the given calls of [expected], displaying the same lines. */
    private fun caller(calls: IntRange): String {
        val statements =
            calls.joinToString("\n") {
                val prefix = expected[it - 1].substring(0, 5)
                listOf(
                    "     C                   EVAL      Mode = '${prefix.substring(3)}'",
                    "     C                   CALL      'IBMI1009P'",
                    "     C                   PARM                    Mode",
                    "     C                   PARM                    Msg",
                    "     C                   EVAL      Txt = '$prefix ' + Msg",
                    "     C     Txt           DSPLY",
                ).joinToString("\n")
            }
        return listOf(
            "     D Msg             S             30",
            "     D Txt             S             40",
            "     D Mode            S              2",
            statements,
            "     C                   SETON                                        LR",
        ).joinToString("\n")
    }
}
