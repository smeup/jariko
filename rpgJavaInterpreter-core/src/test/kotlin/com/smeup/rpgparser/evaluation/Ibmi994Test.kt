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

/** The expected output was verified on a real IBM i (jariko issue 994). */
open class Ibmi994Test : AbstractTest() {
    @Test
    fun issue994ArraySubfieldsOfInzDataStructures() {
        val expected =
            listOf(
                "A [000000]",
                "B1 [0]",
                "B2 [0]",
                "C CI [0]",
                "C CU [0]",
                "C CB [0]",
                "D1 [000000]",
                "D2 [0]",
                "E1 [000000]",
                "E2 [-1.5]",
                "F1z [      ]",
                "F1p [0]",
                "F2z [      ]",
                "F2p [0]",
                "G [000000]",
                "H [00 00]",
                "I [      ]",
                "J [000000]",
                "K [000000]",
                "L [.000000]",
                "N []",
                "O [0]",
            )
        assertEquals(expected, "IBMI994".outputOf())
    }

    /** The subfields are initialised in declaration order: a later character subfield blanks the numbers under it. */
    @Test
    fun issue994CharacterSubfieldsOverNumericOnes() {
        val expected =
            listOf(
                "P [      ]",
                "Q [      |  ]",
                "R [      ]",
                "U [      ]",
                "V [000000]",
                "V2 [000]",
                "W1 [000000]",
                "W2 [000000]",
                "Y [      ]",
                "Z blanks",
                "La [.000000]",
                "Ls [.00]",
                "IT [        ]",
            )
        assertEquals(expected, "IBMI994B".outputOf())
    }

    @Test
    fun issue994LaterElementsAndLikeds() {
        val expected =
            listOf(
                "A later elem [      ]",
                "B like [      ]",
                "K likeds blanks",
                "KI likeds inz 0",
                "N model like [000000]",
            )
        assertEquals(expected, "IBMI994C".outputOf())
    }
}
