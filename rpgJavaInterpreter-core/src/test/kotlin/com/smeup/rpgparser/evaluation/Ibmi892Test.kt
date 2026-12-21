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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 892).
 */
open class Ibmi892Test : AbstractTest() {
    /**
     * CLEAR of a varying string gives it length 0 (not its maximum length of blanks), also for an array of varying
     * strings, one element of it, a field with a 4 bytes length (VARYING(4)) and in a subroutine. A fixed length
     * character field or array is cleared to blanks, and %SIZE does not change. EVAL V = *BLANKS and RESET are
     * unchanged. A varying field inside a data structure is not part of this test: jariko keeps no length for it.
     */
    @Test
    fun issue892ClearOfAVaryingStringGivesLengthZero() {
        assertEquals(
            listOf(
                "K01 0[]",
                "K02 0[]",
                "K03 1[x]",
                "K04 1[x]",
                "K05 5[     ]",
                "K06 0[]",
                "K07 0[]",
                "K08 0[]",
                "K09 2[ef]",
                "K11 3[   ]",
                "K12 0",
                "K16 5[     ]",
                "K17 2[ab]",
                "K18 0[]",
                "K19 0[]",
                "K21 0[]",
                "K20 0[]",
                "K22 [    ][    ]",
                "K23 7 0",
            ),
            "IBMI892".outputOf(),
        )
    }
}
