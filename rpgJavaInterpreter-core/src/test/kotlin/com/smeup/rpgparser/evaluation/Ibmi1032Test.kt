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
import kotlin.test.assertFails
import kotlin.test.assertTrue

/**
 * A whole data structure in a comparison (jariko #1032) is a character field of its length: against figurative
 * constants, strings, character fields and other data structures, in expressions and in the fixed-form compare
 * operation codes. Each line says which comparisons are true: E =, N <>, L <, G >, A <=, B >=.
 * The expected lines are the output of the same program on IBM i V7R5.
 */
open class Ibmi1032Test : AbstractTest() {
    @Test
    fun dataStructureComparesAsCharacters() {
        val expected =
            listOf(
                "01 [E...AB              ]",
                "02 [.N.G.B              ]",
                "03 [.N.G.B              ]",
                "04 [.N.G.B              ]",
                "05 [.N.G.B              ]",
                "07 [.NL.A.              ]",
                "08 [E...AB              ]",
                "09 [.N.G.B              ]",
                "10 [.NL.A.              ]",
                "11 [.NL.A.              ]",
                "12 [E...AB              ]",
                "13 [.NL.A.              ]",
                "14 [.N.G.B              ]",
                "16 [.NL.A.              ]",
                "17 [.NL.A.              ]",
                "18 [.NL.A.              ]",
                "19 [.N.G.B              ]",
                "20 [E...AB              ]",
                "21 [.N.G.B              ]",
                "23 [.NL.A.              ]",
                "24 [.NL.A.              ]",
                "25 [.NL.A.              ]",
                "26 [.NL.A.              ]",
                "27 [.NL.A.              ]",
                "28 [E...AB              ]",
                "30 [.NL.A.              ]",
                "31 [.NL.A.              ]",
                "32 [.NL.A.              ]",
                "33 [E...AB              ]",
                "34 [.NL.A.              ]",
                "35 [.N.G.B              ]",
                "37 [.NL.A.              ]",
                "38 [.NL.A.              ]",
                "39 [.NL.A.              ]",
                "40 [.NL.A.              ]",
                "41 [.NL.A.              ]",
                "42 [.NL.A.              ]",
                "43 [E...AB              ]",
                "44 [.NL.A.              ]",
                "45 [.N.G.B              ]",
                "46 [.N.G.B              ]",
                "47 [.N.G.B              ]",
                "48 [.N.G.B              ]",
                "49 [.N.G.B              ]",
                "50 [.N.G.B              ]",
                "51 [E...AB              ]",
                "52 [.NL.A.              ]",
                "53 [.N.G.B              ]",
                "54 [.N.G.B              ]",
                "55 [E...AB              ]",
                "56 [E...AB              ]",
                "57 [E...AB              ]",
                "58 [E...AB              ]",
                "59 [.NL.A.              ]",
                "60 [.N.G.B              ]",
                "61 [.N.G.B              ]",
                "62 [.NL.A.              ]",
                "63 [.NL.A.              ]",
                "64 [.N.G.B              ]",
                "65 [.N.G.B              ]",
                "66 [.NL.A.              ]",
                "67 [E...AB              ]",
                "68 [.N.G.B              ]",
                "69 [E...AB              ]",
                "70 [E...AB              ]",
                "71 [E...AB              ]",
                "72 [E...AB              ]",
                "73 [.NL.A.              ]",
                "74 [.N.G.B              ]",
                "75 [.NL.A.              ]",
                "76 [.N.G.B              ]",
                "77 [E...AB              ]",
                "78 [E...AB              ]",
                "79 [.NL.A.              ]",
                "80 [.NL.A.              ]",
                "81 [.N.G.B              ]",
                "82 [.N.G.B              ]",
                "83 [.NL.A.              ]",
                "84 [.NL.A.              ]",
                "85 [.N.G.B              ]",
                "86 [.N.G.B              ]",
                "87 [E...AB              ]",
                "88 [E...AB              ]",
                "89 [.N.G.B              ]",
                "90 [E...AB              ]",
                "91 [.N.G.B              ]",
                "92 [.N.G.B              ]",
                "93 [.N.G.B              ]",
                "94 [.NL.A.              ]",
                "95 [E...AB              ]",
                "96 [.NL.A.              ]",
                "97 [E...AB              ]",
                "106 [E...AB              ]",
                "107 [.NL.A.              ]",
                "108 [.NL.A.              ]",
                "109 [.N.G.B              ]",
                "113 [E...AB              ]",
                "F1 [E...AB              ]",
                "F2 [..E...              ]",
                "F3 [WDW...              ]",
                "F4 [.NL.A.              ]",
                "F5 [.L....              ]",
                "F6 [O.O...              ]",
                "F7 [E...AB              ]",
                "F8 [..E...              ]",
                "F9 [WDW...              ]",
                "F10 [.N.G.B              ]",
                "F11 [G.....              ]",
                "F12 [O.O...              ]",
                "F13 [E...AB              ]",
                "F14 [..E...              ]",
                "F15 [WDW...              ]",
                "F16 [.N.G.B              ]",
                "F17 [G.....              ]",
                "F18 [O.O...              ]",
            )
        assertEquals(expected, "IBMI1032".outputOf())
    }

    @Test
    fun dataStructureWithBinaryNumbers() {
        val expected =
            listOf(
                "01 P 500 600 [.N....              ]",
                "02 P 1 -1 [.N....              ]",
                "03 P 12 3 [.N....              ]",
                "04 P -1 -2 [.N....              ]",
                "05 P 100 99 [.N....              ]",
                "06 P 0 1 [.N....              ]",
                "07 I 256 1 [.N....              ]",
                "08 I 1 -1 [.N....              ]",
                "09 I 10 9 [.N....              ]",
                "10 I -1 -2 [.N....              ]",
                "11 U 256 1 [.N....              ]",
                "12 U 2 1 [.N....              ]",
                "13 B 256 1 [.N....              ]",
                "14 B 1 -1 [.N....              ]",
                "15 B 64 65 [.N....              ]",
                "16 Z 1 -1 [.N.G.B              ]",
                "17 Z -5 -3 [.N.G.B              ]",
                "18 Z 12 3 [.N.G.B              ]",
                "19 L 65536 1 [.N....              ]",
                "20 L 1 -1 [.N....              ]",
            )
        assertEquals(expected, "IBMI1032B".outputOf())
    }

    @Test
    fun orderOfBinaryNumbersIsRefused() {
        val error = assertFails { "IBMI1032C".outputOf() }
        assertTrue(error.stackTraceToString().contains("it holds packed, binary or integer numbers"))
    }
}
