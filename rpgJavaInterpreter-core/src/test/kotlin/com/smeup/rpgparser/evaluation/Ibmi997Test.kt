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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 997).
 */
open class Ibmi997Test : AbstractTest() {
    /** Numeric subfields whose bytes are not, or only look like not, a number. */
    @Test
    fun issue997InvalidBytesOfNumericSubfields() {
        assertEquals(
            listOf(
                "Z01A [1234]",
                "Z02A [-1331]",
                "Z03A [1134]",
                "Z05A [ERR907]",
                "Z06A [1234]",
                "Z07A [12045]",
                "Z08A [12345]",
                "Z09A [ERR907]",
                "Z10A [ERR907]",
                "Z19A [ERR907]",
                "Z03C [1134]",
                "Z03I [ne0]",
                "Z03S [1135]",
                "Z03Z [1134]",
                "Z03Y [1134]",
                "Z03M [     01134]",
                "Z10C [ERR907]",
                "Z10I [ERR907]",
                "Z10S [ERR907]",
                "Z10Z [ERR907]",
                "Z10Y [ERR907]",
                "Z10M [ERR907]",
                "Z20A [12345]",
                "Z21A [12342]",
                "Z22A [12545]",
                "P11 [ERR907]",
                "A1 [ERR907]",
                "A2 [34567]",
                "A3 [ERR907]",
                "A4 [1234]",
                "A5 [58023]",
            ),
            "IBMI997".outputOf(),
        )
    }

    /** What must keep working around subfields holding no number. */
    @Test
    fun issue997LikeSubfieldsLeadingBlanksAndWrites() {
        assertEquals(
            listOf(
                "L1 [12345]",
                "L2 [-7]",
                "L3 [42]",
                "B1 [.05]",
                "W1 [12   00001]",
                "W2 [777]",
                "W3 [ERR907]",
                "P17 [ERR907]",
            ),
            "IBMI997B".outputOf(),
        )
    }

    @Test
    fun issue997BlankSubfieldsAndLen() {
        val expected =
            listOf(
                "LEN SF(2) 4",
                "LEN SF(I) 4",
                "LEN PF 5",
                "LEN ZF 3",
                "ZF error",
                "PF error",
                "LEN SF(9) 4",
            )
        assertEquals(expected, "IBMI997G".outputOf())
    }
}
