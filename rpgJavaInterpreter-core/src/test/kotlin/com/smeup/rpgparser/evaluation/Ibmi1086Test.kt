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
 * XLATE (jariko #1086): the result keeps its current length, fixed or varying; the translated string overwrites it from
 * the left and the rest is left as it was, or blanked with (P). A start out of range is status 00100.
 * The expected lines are the output of the same programs on IBM i V7R5.
 */
open class Ibmi1086Test : AbstractTest() {
    @Test
    fun resultKeepsItsLength() {
        val expected =
            listOf(
                "01 [ABCABC....]",
                "02 [abCABC....]",
                "03 [ABCABC    ]",
                "04 [abCABC    ]",
                "05 [ABCAB]",
                "06 [ABCABCABCA]",
                "07 [AB .......]",
                "08 [abcabC....]",
                "09 [abcABC....]",
                "10 [ABC.......]",
                "11 [..........]",
                "12 [          ]",
                "13 [ABCABC....]",
                "14 [ABCABC    ]",
                "15 [ABC]",
                "16 [ABC]",
                "17 []",
                "18 []",
                "19 [ABC.....]",
                "20 [ABCABC....]",
                "21 [abCABC....]",
                "22 [ABC  ]",
                "23 [ABC..]",
                "24 [ABC.......]",
                "25 [ABCABC    ]",
                "26 [abcabC....]",
                "27 error 00100",
                "28 error 00100",
            )
        assertEquals(expected, "IBMI1086".outputOf().map { it.trimEnd() })
    }

    @Test
    fun startOutOfRange() {
        val expected =
            listOf(
                "09 [..........] 1",
                "10 [..........] 1",
                "01 [..........] 1",
                "02 [..........] 1",
                "03 [abcabC....] 0",
                "04 [..........] 1",
                "05 [..........] 1",
                "06 [abcabC....] 0",
                "07 [..........] 1",
                "08 [..........] 1",
                "11 [ABCABC....] 0",
            )
        assertEquals(expected, "IBMI1086E".outputOf().map { it.trimEnd() })
    }
}
