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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 955).
 */
open class Ibmi955Test : AbstractTest() {
    /**
     * RESET of a data structure restores the initial values (INZ of the subfields, or the default of the type) every
     * time, not only the first: with and without INZ on the subfields, qualified, with an array subfield, with packed,
     * integer, binary, unsigned and varying subfields (negative values too), with an overlay, after a RESET of a single
     * subfield and from a subroutine. RESET of a standalone field or array behaves the same way. Not in the program: a
     * DS array (jariko does not parse DS5(1).E1 as an EVAL target) and an OCCURS DS (jariko cannot read it after RESET: smeup/jariko#968).
     */
    @Test
    fun issue955ResetOfDataStructureRepeats() {
        assertEquals(
            listOf(
                "R01-1 1 ABC",
                "R01-2 1 ABC",
                "R01-3 1 ABC",
                "R02-1 1.50 abcd 3",
                "R02-2 1.50 abcd 3",
                "R03-1 0",
                "R03-2 0",
                "R04-1 4 QRS",
                "R04-2 4 QRS",
                "R06-1 3 abc",
                "R06-2 3 abc",
                "R07-1 5 5 5",
                "R07-2 5 5 5",
                "R08-1 1 ZZZ",
                "R08-2 1 ZZZ",
                "R09-1 2 6 6",
                "R09-2 2 6 6",
                "R11-1 -1.50 -7 -3 5 abc 3",
                "R11-2 -1.50 -7 -3 5 abc 3",
                "R12-1 abcdef",
                "R12b-1 abcdef",
                "R12-2 abcdef",
                "R12b-2 abcdef",
                "R14-1 1 ABC",
                "R14-2 1 ABC",
                "R10 1 ABC",
            ),
            "IBMI955".outputOf().map { it.trimEnd() },
        )
    }
}
