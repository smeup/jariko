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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1041).
 */
open class Ibmi1041Test : AbstractTest() {
    /** EVAL %LEN of a VARYING field. */
    @Test
    fun issue1041AssignmentToLen() {
        assertEquals(
            listOf(
                "L1 [ab] 2",
                "L2 [ab  ] 4",
                "L3 [abcdefgh] 8",
                "L4 [xy] 2",
                "L5 [] 0",
                "L6 [          ] 10",
                "L7 [wx] 2",
                "L8 [wx    ] 6",
                "L9 [   ] 3",
                "LA [t] 1",
                "LB [t    ] 5",
                "LC [one] 3",
                "LD [six] 3",
                "LE [abc] 3",
                "LF [abc  ] 5",
                "LG [ff]",
                "LH [qu] 2",
                "LI [abc  ] 5",
                "LJ [abc    ] 7",
                "E1 00115 [abc] 3",
                "E2 00103 [abc] 3",
            ),
            "IBMI1041".outputOf(),
        )
    }
}
