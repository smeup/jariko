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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1092).
 */
open class Ibmi1092Test : AbstractTest() {
    /** %CHECKR. */
    @Test
    fun issue1092CheckReverse() {
        assertEquals(
            listOf(
                "C1 3",
                "C2 0",
                "C3 3",
                "C4 10",
                "C5 2",
                "C6 4",
                "C7 0",
                "C8 6",
                "C9 3",
                "CA 2",
                "CB 0",
                "CD 3",
                "CE 1",
                "CF 1",
                "CG 1",
                "CH abc|",
                "CC 00100",
                "E1 00100",
                "E2 00100",
                "E3 5",
                "E4 00100",
                "E5 00100",
                "E6 00100",
            ),
            "IBMI1092".outputOf(),
        )
    }

    /** The type of the result of %CHECKR. */
    @Test
    fun issue1092CheckReverseResultType() {
        assertEquals(
            listOf(
                "T1 [00000000000000000003]",
                "T2 [00000000000000000003]",
                "T3 [                   3]",
                "T4 [20]",
                "T5 [33]",
                "T6 yes",
            ),
            "IBMI1092B".outputOf(),
        )
    }
}
