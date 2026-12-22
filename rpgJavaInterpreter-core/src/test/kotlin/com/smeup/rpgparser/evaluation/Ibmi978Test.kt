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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 978).
 */
open class Ibmi978Test : AbstractTest() {
    /**
     * EVAL of a data structure to another one copies its content into the storage of the target, as a character
     * string: it is cut or padded with blanks to the length of the target, and later changes of one data structure are
     * not seen in the other. Cases: a longer target (L1-L3); a shorter one (S1-S3); packed and zoned subfields (N1); a
     * varying subfield (V1); a multiple occurrence data structure as source and as target, where only the current
     * occurrence is involved (O1-O4); a data structure assigned to itself (E1); LIKEDS data structures (Y1-Y3); two
     * plain data structures (P1).
     */
    @Test
    fun issue978EvalOfADataStructureCopiesIt() {
        assertEquals(
            listOf(
                "L1 [abcde     ]",
                "L2 [abcde]",
                "L3 [fghij]",
                "S1 [fgh]",
                "S2 [fgh]",
                "S3 [klmno]",
                "N1 12.34 -7",
                "V1 [ab]",
                "O1 [o2 ]",
                "O2 [n2 ]",
                "O3 [pl ]",
                "O4 [o1 ]",
                "E1 [qqqqq     ]",
                "Y1 abc",
                "Y2 abc xyz",
                "Y3 abc",
                "P1 abc",
            ),
            "IBMI978".outputOf(),
        )
    }

    /**
     * The copy does not write into the storage the target had, which other variables may still use: a data structure
     * parameter longer than the one passed by the caller (C1, run on IBM i with the program name qualified with its
     * library), and an element of a data structure array the source was assigned to (A1).
     */
    @Test
    fun issue978TheCopyDoesNotWriteIntoSharedStorage() {
        assertEquals(
            listOf("C1 [11111]", "A1 [aaa]"),
            "IBMI978C".outputOf().map { it.trimEnd() }.filter { it.startsWith("C1") || it.startsWith("A1") },
        )
    }
}
