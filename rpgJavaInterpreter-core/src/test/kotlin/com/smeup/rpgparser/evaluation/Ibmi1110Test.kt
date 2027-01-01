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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1110).
 */
open class Ibmi1110Test : AbstractTest() {
    /** An indicator compared with a character value. */
    @Test
    fun issue1110IndicatorComparedWithCharacters() {
        assertEquals(
            listOf(
                "L1 [Y  Y Y]",
                "R1 [Y  Y Y]",
                "L2 [ Y  YY]",
                "R2 [ YYY  ]",
                "L3 [ YYY  ]",
                "R3 [ Y  YY]",
                "L4 [Y  Y Y]",
                "R4 [Y  Y Y]",
                "L5 [ Y  YY]",
                "R5 [ YYY  ]",
                "L6 [ Y  YY]",
                "R6 [ YYY  ]",
                "L7 [ YYY  ]",
                "R7 [ Y  YY]",
                "L8 [ Y  YY]",
                "R8 [ YYY  ]",
                "T1 [Y  Y Y]",
                "T2 [ YYY  ]",
                "V1 [ Y  YY]",
                "V2 [Y  Y Y]",
                "N1 [Y  Y Y]",
                "I1 [ Y  YY]",
                "Z1 [ Y  YY]",
                "Z2 [Y  Y Y]",
                "Z3 [ YYY  ]",
                "B1 [ Y  YY]",
                "B2 [Y  Y Y]",
                "B3 [Y  Y Y]",
                "P1 [100]",
                "P2 [001]",
                "P3 [010]",
                "P4 [100]",
                "P5 [010]",
                "P6 [100]",
                "P7 [001]",
                "P8 [001]",
                "P9 [010]",
            ),
            "IBMI1110".outputOf(),
        )
    }

    /** An indicator compared with a data structure, and looked up in an array of indicators. */
    @Test
    fun issue1110DataStructureAndLookup() {
        assertEquals(
            listOf(
                "D1 [Y  Y Y]",
                "D2 [ YYY  ]",
                "D3 [ YYY  ]",
                "D4 [Y  Y Y]",
                "K1 [2]",
                "K2 [1]",
                "K3 [0]",
                "K4 [0]",
            ),
            "IBMI1110B".outputOf(),
        )
    }
}
