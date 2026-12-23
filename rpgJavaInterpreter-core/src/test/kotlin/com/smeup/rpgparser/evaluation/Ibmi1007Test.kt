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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1007).
 *
 * The end of a procedure leaves the indicators of the program as they are (LR, RT, a function key, an overflow),
 * RETURN in a procedure does not set RT, and a procedure can set LR and RT for the program. Whether the program stays active shows in the count of its calls (RUN).
 */
open class Ibmi1007Test : AbstractTest() {
    private val expected =
        listOf(
            "01 A RUN=1 LR=1 RT=0",
            "02 B RUN=2 LR=0 RT=1",
            "03 C RUN=3 LR=0 RT=0",
            "04 D RUN=4 LR=0 RT=0",
            "05 N RUN=5 LR=0 RT=0",
            "06 E RUN=6 LR=1 RT=0",
            "07 N RUN=1 LR=0 RT=0",
            "08 F RUN=2 LR=0 RT=0",
            "09 N RUN=3 LR=0 RT=0",
            "10 G RUN=4 LR=0 RT=1",
            "11 N RUN=5 LR=0 RT=0",
            "12 H RUN=6 LR=1 RT=0",
            "13 N RUN=1 LR=0 RT=0",
            "14 I RUN=2 LR=0 RT=0",
            "15 N RUN=3 LR=0 RT=0",
            "16 L RUN=4 LR=1 RT=0",
            "17 N RUN=1 LR=0 RT=0",
            "18 K KC=1",
            "19 O OF=1",
        )

    /** The caller calls the program many times in one request. */
    @Test
    fun issue1007IndicatorsWithinOneRequest() {
        assertEquals(expected, "IBMI1007M".outputOf(configuration = Configuration(memorySliceStorage = MemoryStorage())))
    }

    /** Every call is a request of its own: the program state goes through the storage. */
    @Test
    fun issue1007IndicatorsAcrossRequests() {
        val configuration = Configuration(memorySliceStorage = MemoryStorage())
        val actual =
            expected.mapIndexed { index, line ->
                val mode = line.substring(3, 4)
                val result = getProgram(nameOrSource = "IBMI1007P").singleCall(listOf(mode, ""), configuration)!!
                "%02d %s %s".format(index + 1, mode, result.parmsList[1].trimEnd())
            }
        assertEquals(expected, actual)
    }
}
