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
import org.junit.Test
import kotlin.test.assertEquals

/**
 * CHECK and CHECKR (jariko #1094, #1095).
 * The expected lines are the output of the same programs on IBM i V7R5.
 */
open class Ibmi1094Test : AbstractTest() {
    @Test
    fun checkAndCheckr() {
        val expected =
            listOf(
                "K01 <2 1> found",
                "K02 <2 1> found",
                "K03 <2 1> found",
                "K04 <0 0>",
                "K05 <2 1> found",
                "K06 <0 0>",
                "K07 <0 0>",
                "K08 <0 0>",
                "K09 <2 1> found",
                "K10 <3 1> found",
                "K11 <2 1> found",
                "K12 <2 1> found",
                "K13 <2 1> found",
                "K14 <2 1> found",
                "K15 <2 1> found",
                "K16 <0 0>",
                "K17 <0 0>",
                "K18 <100>",
                "K19 <100>",
                "K20 <100>",
                "K21 <2 1> found",
                "K22 <99 1> found",
                "K23 <99 0>",
                "K24 <4 2 0 0 1>",
                "K25 <1 1> found",
                "K26 <0 0>",
                "K27 <2 1> found",
                "K28 <3 1> found",
                "K29 <0 0>",
                "K30 <0 0>",
                "K31 <0 0>",
                "K32 <0 0>",
                "K33 <1 1> found",
                "K34 <3 1> found",
                "K35 <1 1> found",
                "K36 <1 1> found",
                "K37 <1 1> found",
                "K38 <2 1> found",
                "K39 <1 1> found",
                "K40 <0 0>",
                "K41 <0 0>",
                "K42 <100>",
                "K43 <100>",
                "K44 <100>",
                "K45 <1 1> found",
                "K46 <99 1> found",
                "K47 <99 0>",
                "K48 <2 4 0 0 1>",
            )
        assertEquals(expected, "IBMI1094".outputOf().map { it.trimEnd() })
    }

    @Test
    fun checkWithErrorIndicator() {
        val expected =
            listOf(
                "K01 <99 10>",
                "K02 <1 01>",
                "K03 <99 10>",
                "K04 <99 10>",
                "K05 <1 01>",
                "K06 <99 10>",
            )
        assertEquals(expected, "IBMI1094B".outputOf().map { it.trimEnd() })
    }

    @Test
    fun checkWithErrorExtender() {
        val expected =
            listOf(
                "K01 <0 0>",
                "K02 <100>",
                "K03 <0 0>",
                "K04 <100>",
                "K05 <99 0>",
                "K05 error",
                "K06 <99 0>",
                "K06 error",
                "K07 <1 1>",
                "K08 <99 0>",
                "K08 error",
                "K09 <99 0>",
                "K09 error",
                "K10 <1 1>",
            )
        assertEquals(expected, "IBMI1094E".outputOf().map { it.trimEnd() })
    }
}
