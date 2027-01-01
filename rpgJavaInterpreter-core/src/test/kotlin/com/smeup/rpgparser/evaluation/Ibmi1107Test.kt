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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1107).
 */
open class Ibmi1107Test : AbstractTest() {
    /** DIV and MVR with results too large for their field. */
    @Test
    fun issue1107DivOverflow() {
        assertEquals(
            listOf(
                "P1 [990]",
                "P2 [990]",
                "P3 [-990]",
                "P4 [0]",
                "P5 [345]",
                "P6 [999]",
                "S1 [990]",
                "S2 [-234]",
                "E1 [0]",
                "E2 [34]",
                "D1 [284.28]",
                "D2 [-284.28]",
                "B1 [9990]",
                "B2 [-2345]",
                "I1 ERR [7]",
                "I2 ERR [7]",
                "I3 ERR [7]",
                "I4 ERR [7]",
                "U1 ERR [7]",
                "U2 ERR [7]",
                "U3 ERR [7]",
                "H1 [0]",
                "H2 [0]",
                "H3 [0]",
                "M1 [427 / .100]",
                "M2 [-427 / -.100]",
                "M3 [23 / 45.000]",
                "M4 [1 / 0]",
                "M5 [333 / 100]",
                "M6 ERR [1]",
                "M7 [99 / 9]",
            ),
            "IBMI1107".outputOf(),
        )
    }
}
