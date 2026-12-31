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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1098).
 */
open class Ibmi1098Test : AbstractTest() {
    /**
     * Factor 2 of ENDDO, or of the END that closes a DO, is the increment of the index: each line is the case, the
     * number of passes of the loop and the index or the fields the case looks at.
     */
    @Test
    fun issue1098IncrementOfEnddo() {
        assertEquals(
            listOf(
                "A1 [5 11]",
                "A2 [3 13]",
                "A3 [3 10]",
                "A4 [3 11]",
                "A5 [9 10]",
                "A6 [9 10]",
                "A7 [1 21]",
                "A8 [0 10]",
                "A9 [3 13]",
                "B1 [1 2]",
                "B2 [5]",
                "B3 [3]",
                "B4 [2]",
                "C1 [5 11]",
                "C2 [3 10]",
                "C3 [3 13]",
                "C4 [2 11]",
                "C7 [3 13]",
                "D2 [6 1]",
                "D3 [0 5]",
                "D4 [6 -9]",
                "D5 ERR [2 0]",
                "D6 [6]",
                "E1 [5 21]",
                "E2 [3 10]",
                "E3 [3 7 6]",
                "E4 [5]",
                "E5 [5 26]",
                "E6 [3 6]",
                "F1 [3 10]",
                "F2 [2 4]",
                "F3 [3]",
                "G1 [9 3]",
                "G2 [9 46]",
                "G3 ERR [2 65534]",
                "G4 [7 -3]",
                "G5 [7 -39]",
                "G6 [7 32]",
            ),
            "IBMI1098".outputOf(),
        )
    }
}
