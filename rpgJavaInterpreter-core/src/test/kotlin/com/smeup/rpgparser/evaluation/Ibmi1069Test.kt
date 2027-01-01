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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1069).
 */
open class Ibmi1069Test : AbstractTest() {
    /** A string expression into a whole array (S cases) string arrays in a sum (R cases), numeric ones (N cases). */
    @Test
    fun issue1069StringSumIntoArray() {
        assertEquals(
            listOf(
                "S01 [a    |a    |a    ]",
                "S02 [aw   |aw   |aw   ]",
                "S03 [a    |a    |a    ]",
                "S04 [aw   |aw   |aw   ]",
                "S05 [ab   |ab   |ab   ]",
                "S06 [xyxyx|xyxyx|xyxyx]",
                "S07 [aw|aw|aw]",
                "S08 [a    |a    |a    ]",
                "S09 [7.   |7.   |7.   ]",
                "S10 [aw   |aw   |aw   ]",
                "S11 [aw  |aw  |aw  ]",
                "S12 [a    |a    |a    ]",
                "S13 [ q   | q   | q   ]",
                "S14 [ q   |xyw  | q   ]",
                "S15 [xy-xy|xy-xy|xy-xy]",
                "R01 [a  . |bb . |ccc. ]",
                "R02 [.a   |.bb  |.ccc ]",
                "R03 [a  |bb |ccc]",
                "R04 [a.|bb .|ccccc]",
                "R05 [a.|bb .|ccccc]",
                "R06 [axy  |bb xy|ccccc]",
                "R07 [aa   |abb  |accc ]",
                "R08 [a  xy|bb xy|cccxy]",
                "R09 [a  <>|bb <>|ccc<>]",
                "R10 [a  a |bb bb|ccccc]",
                "R11 [aw   |aw   |aw   ]",
                "R12 [a  1 |bb 22|aw   ]",
                "R13 [1  . |22 . |aw   ]",
                "N1 11/22/99",
                "N2 11/22/99",
                "N3 11/22/30",
            ),
            "IBMI1069".outputOf(),
        )
    }

    /** Arrays of different size into a subfield or %SUBARR, type A subfields, integer and binary arrays. */
    @Test
    fun issue1069ShorterArraysAndTypeASubfields() {
        assertEquals(
            listOf(
                "Q1 11|18|30|",
                "Q2 11|18|30|",
                "Q3 1|-2|30|",
                "Q4 1  |22 |z  |",
                "Q5 1  |22 |z  |",
                "U1 2|-4|30|",
                "U2 10|2|-4|",
                "U3 1|-2|30|",
                "A1 aw |aw |aw |",
                "A2 ab |ab |ab |",
                "A3 z  |z  |z  |",
                "A4 -2 |-2 |-2 |",
                "I1 11|18|30|",
                "I2 11|18|30|",
                "I3 11|18|30|",
                "I4 11|18|30|",
            ),
            "IBMI1069C".outputOf(),
        )
    }
}
