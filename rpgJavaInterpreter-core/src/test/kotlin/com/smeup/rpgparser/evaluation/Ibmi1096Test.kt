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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1096).
 */
open class Ibmi1096Test : AbstractTest() {
    /** The indicators of TESTN for digits, signed digits, blanks and other characters. */
    @Test
    fun issue1096Testn() {
        assertEquals(
            listOf(
                "T01 [100]",
                "T02 [010]",
                "T03 [010]",
                "T04 [001]",
                "T05 [000]",
                "T06 [000]",
                "T07 [000]",
                "T08 [000]",
                "T09 [000]",
                "T10 [000]",
                "T11 [100]",
                "T12 [100]",
                "T13 [100]",
                "T14 [100]",
                "T15 [000]",
                "T16 [000]",
                "T17 [000]",
                "T18 [000]",
                "T19 [000]",
                "T20 [000]",
                "T21 [000]",
                "T22 [010]",
                "T23 [010]",
                "T24 [010]",
                "T25 [010]",
                "T26 [000]",
                "T27 [000]",
                "T28 [000]",
                "T29 [000]",
                "T30 [000]",
                "T31 [000]",
                "T32 [100]",
                "T33 [100]",
                "T34 [100]",
                "T35 [100]",
                "T36 [100]",
                "T37 [000]",
                "T38 [000]",
                "T39 [000]",
                "T40 [000]",
                "T42 [000]",
                "T43 [000]",
                "T44 [000]",
                "T47 [010]",
                "T48 [010]",
                "T49 [010]",
                "T52 [000]",
                "T53 [000]",
                "ON1 [100]",
                "ON2 [010]",
                "ON3 [001]",
                "ON4 [000]",
                "A1 [100]",
                "A2 [001]",
                "A3 [100]",
                "A4 [100]",
                "A5 [100]",
                "A6 [100]",
                "A7 [100]",
                "A8 [000]",
                "B1 [010]",
                "B2 [000]",
                "B3 [100]",
                "B4 [010]",
                "B5 [000]",
                "V1 [100]",
                "V2 [010]",
                "V3 [001]",
                "V4 [001]",
                "V5 [000]",
                "V6 [100]",
                "P1 [100]",
                "E1 [100]",
                "Z1 [100]",
                "Z2 [100]",
                "Z3 [100]",
                "Z4 [100]",
                "L1 [001]",
                "L2 [001]",
                "D1 [100]",
            ),
            "IBMI1096".outputOf(),
        )
    }
}
