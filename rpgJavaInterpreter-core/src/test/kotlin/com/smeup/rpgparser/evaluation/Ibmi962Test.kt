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

    /**
     * The other element types: a character array in a data structure (T1-T4), numeric arrays in a data structure,
     * where the elements before the start keep their bytes (G1-G5), integer, unsigned and binary arrays (I, U, B);
     * an index past the end raises error 00121 and changes nothing (X1, X2).
     */
    @Test
    fun issue962MoveaOfAFigurativeConstantOnOtherArrays() {
        assertEquals(
            listOf(
                "T1 [ababxxxx]",
                "T2 [xyzxyzxy]",
                "T3 [abab0000]",
                "T4 [ab      ]",
                "G1 [ABCDEF000000]",
                "G2 [ABCDEF999999]",
                "G3 [000000000000]",
                "G4 [999999999999]",
                "G5 [      000000]",
                "I1 7 0 0",
                "I2 7 32767 32767",
                "I3 7 -32768 -32768",
                "U1 7 0 0",
                "U2 7 65535 65535",
                "U3 7 0 0",
                "B1 7 0 0",
                "B2 7 999999999 999999999",
                "B3 7 -999999999 -999999999",
                "X1 error 121",
                "X2 [abab]",
            ),
            "IBMI962B".outputOf(),
        )
    }
}
