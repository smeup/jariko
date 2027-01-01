/*
 * Copyright 2027 The Jariko Authors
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
import org.junit.Test
import kotlin.test.assertEquals

/**
 * A procedure name belongs to its module: two programs with procedures of the same name run their own ones.
 * The expected lines are the output of the same programs on IBM i V7R5.
 */
open class ProcedureSameNameTest : AbstractTest() {
    @Test
    fun eachProgramRunsItsOwnProcedures() {
        val expected =
            listOf(
                "A1 FROM_A",
                "B1 FROM_B",
                "B2 NESTED FROM_B",
                "A2 NESTED FROM_A",
            )
        assertEquals(expected, "PRNAMEA".outputOf().map { it.trimEnd() })
    }

    @Test
    fun eachProgramHasItsOwnStaticVariables() {
        val expected =
            listOf(
                "A1 1",
                "A2 2",
                "B1 1",
                "A3 3",
                "B2 2",
            )
        assertEquals(expected, "STNAMEA".outputOf().map { it.trimEnd() })
    }

    @Test
    fun staticVariablesGetTheValuesOfTheCalledProgram() {
        val expected =
            listOf(
                "ARRAY 1",
                "COPY 1",
                "ARRAY 2",
                "COPY 2",
            )
        assertEquals(expected, "STCALLA".outputOf().map { it.trimEnd() })
    }
}
