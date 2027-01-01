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
 * Each test runs a program whose output was verified on a real IBM i (jariko issues 1103 and 1021).
 */
open class Ibmi1103Test : AbstractTest() {
    /** The indexes %LOOKUP, %LOOKUPLT, LE, GT and GE give on sorted arrays. */
    @Test
    fun issue1103SortedLookup() {
        assertEquals(
            listOf(
                "S3-1 0 0 0 1 1",
                "S3-2 1 0 1 3 1",
                "S3-3 0 2 2 3 3",
                "S3-4 3 2 3 4 3",
                "S3-5 4 3 4 6 4",
                "S3-6 6 5 6 0 6",
                "S3-7 0 6 6 0 0",
                "S3-8 0 2 2 3 3",
                "S3-9 4 3 4 6 4",
                "S3-10 0 5 5 6 6",
                "S3-11 0 0 0 1 1",
                "S3-e 0 0 0 1 1",
                "S3-v 4 3 4 6 4",
                "T3-1 0 0 0 6 6",
                "T3-2 5 0 5 4 5",
                "T3-3 0 5 5 4 4",
                "T3-4 4 5 4 3 4",
                "T3-5 2 4 2 1 2",
                "T3-6 1 2 1 0 1",
                "T3-7 0 1 1 0 0",
                "T3-8 0 5 5 4 4",
                "T3-9 2 4 2 1 2",
                "T3-10 0 2 2 1 1",
                "T3-11 0 0 0 6 6",
                "T3-e 0 0 0 6 6",
                "T3-v 2 4 2 1 2",
                "V5-1 0 0 0 1 1",
                "V5-2 1 0 1 3 1",
                "V5-3 0 2 2 3 3",
                "V5-4 3 2 3 4 3",
                "V5-5 4 3 4 6 4",
                "V5-6 6 5 6 0 6",
                "V5-7 0 6 6 0 0",
                "V5-8 0 2 2 3 3",
                "V5-9 4 3 4 6 4",
                "V5-10 0 5 5 6 6",
                "V5-11 0 0 0 1 1",
                "V5-e 0 0 0 1 1",
                "V5-v 4 3 4 6 4",
                "W5-1 0 0 0 6 6",
                "W5-2 5 0 5 4 5",
                "W5-3 0 5 5 4 4",
                "W5-4 4 5 4 3 4",
                "W5-5 2 4 2 1 2",
                "W5-6 1 2 1 0 1",
                "W5-7 0 1 1 0 0",
                "W5-8 0 5 5 4 4",
                "W5-9 2 4 2 1 2",
                "W5-10 0 2 2 1 1",
                "W5-11 0 0 0 6 6",
                "W5-e 0 0 0 6 6",
                "W5-v 2 4 2 1 2",
                "NA-10 1 0 1 3 1",
                "NA-20 3 2 3 5 3",
                "NA-25 0 4 4 5 5",
                "NA-30 5 4 5 0 5",
                "NA-5 0 0 0 1 1",
                "NA-40 0 6 6 0 0",
                "ND-10 5 0 5 4 5",
                "ND-20 3 5 3 2 3",
                "ND-25 0 3 3 2 2",
                "ND-30 1 3 1 0 1",
                "ND-5 0 0 0 6 6",
                "ND-40 0 1 1 0 0",
                "F-1 1 0 1 3 1",
                "F-2 4 3 4 6 4",
                "F-3 0 2 2 3 3",
                "U3-1 1",
                "U3-2 4",
                "U3-3 4",
                "U3-4 0",
                "E1-1 1 0 1 2 1",
                "E1-2 2 1 2 3 2",
                "E1-3 3 2 3 0 3",
                "E1-4 0 1 1 2 2",
                "E1-5 0 2 2 3 3",
                "E2-1 3 0 3 2 3",
                "E2-2 2 3 2 1 2",
                "E2-3 1 2 1 0 1",
                "E2-4 0 3 3 2 2",
                "E2-5 0 2 2 1 1",
                "R-1 4 3 4 6 4",
                "R-2 5 0 5 6 5",
                "R-3 4 3 4 0 4",
                "R-4 2 0 2 3 2",
                "R-5 0 0 0 4 4",
                "R-6 0 0 0 3 3",
                "Q-1 2 4 2 0 2",
                "Q-2 0 5 5 0 0",
                "Q-3 2 4 2 0 2",
                "Q-4 5 0 5 4 5",
                "Q-5 0 4 4 0 0",
                "Q-6 5 0 5 4 5",
            ),
            "IBMI1103".outputOf(),
        )
    }

    /** A data structure as the searched value of a sorted array. */
    @Test
    fun issue1103DataStructureArgument() {
        assertEquals(
            listOf(
                "D-1 1 0 1 2 1",
                "D-2 3 2 3 4 3",
                "D-3 0 2 2 3 3",
            ),
            "IBMI1103B".outputOf(),
        )
    }

    /** Figurative constants searched in sorted arrays, and a multiple-occurrence data structure as the argument. */
    @Test
    fun issue1103FigurativeAndOccursArguments() {
        assertEquals(
            listOf(
                "NA-Z 2 1 2 3 2",
                "NA-H 0 3 3 0 0",
                "NA-L 0 0 0 1 1",
                "ND-Z 2 3 2 1 2",
                "ND-H 0 1 1 0 0",
                "ND-L 0 0 0 3 3",
                "ZA-Z 2 1 2 3 2",
                "ZA-H 0 3 3 0 0",
                "ZA-L 0 0 0 1 1",
                "IA-Z 2 1 2 3 2",
                "IA-H 0 3 3 0 0",
                "IA-L 0 0 0 1 1",
                "NB-Z 1 0 1 2 1",
                "NB-H 3 2 3 0 3",
                "NB-L 0 0 0 1 1",
                "NB-9 3 2 3 0 3",
                "NB-1 0 2 2 3 3",
                "CA-B 1 0 1 2 1",
                "CA-Z 2 1 2 0 0",
                "CA-X 0 1 1 4 3",
                "CA-H 0 4 4 0 0",
                "CA-L 0 0 0 1 1",
                "O-1 0 1 1 2 2",
            ),
            "IBMI1103C".outputOf(),
        )
    }
}
