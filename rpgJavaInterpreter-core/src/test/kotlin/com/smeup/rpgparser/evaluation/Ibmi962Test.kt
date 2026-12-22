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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 962).
 */
open class Ibmi962Test : AbstractTest() {
    /**
     * MOVEA of a figurative constant into an array element fills the array from that element to the last one and
     * leaves the previous ones unchanged; the pattern of *ALL goes on from one element to the next. Cases: *BLANKS
     * (B1-B3, P1), *ZEROS (Z1, I1 with a variable index), *ALL'x' and *ALL'xyz' (A1, A2), the whole array (A3, W1),
     * *ON and *OFF (F1, F2), *HIVAL and *LOVAL (H1, L1), zoned and packed arrays (N1-N6), an array in a data
     * structure (S1-S3).
     */
    @Test
    fun issue962MoveaOfAFigurativeConstantStartsAtTheElement() {
        assertEquals(
            listOf(
                "B1 [abab    ]",
                "B2 [        ]",
                "B3 [ababab  ]",
                "Z1 [abab0000]",
                "A1 [ababxxxx]",
                "A2 [abxyzxyz]",
                "A3 [xyzxyzxy]",
                "W1 [        ]",
                "F1 [abab1111]",
                "F2 [ab000000]",
                "P1 [abab    ]",
                "I1 [ab000000]",
                "H1 abab 3 4",
                "L1 abab 3 4",
                "N1 7 7 0 0",
                "N2 1.50 .00 .00 .00",
                "N3 7 7 999 999",
                "N4 7 7 -999 -999",
                "N5 1.50 1.50 999.99 999.99",
                "N6 1.50 1.50 -999.99 -999.99",
                "S1 [abab    ]",
                "S2 [ababxyzx]",
                "S3 [abab0000]",
            ),
            "IBMI962".outputOf(),
        )
    }
}
