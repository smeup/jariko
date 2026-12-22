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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 956).
 */
open class Ibmi956Test : AbstractTest() {
    /**
     * %ABS is exact and its result has the decimals of its operand. Cases: large zoned and packed values (L1-L5);
     * zoned values and expressions (S1-S9); literals, a nested %ABS, integer and unsigned fields (T2-T7), a negated
     * field (T9); the result assigned (E1, E2), compared (C1) and used by other built-in functions (D1-D3).
     */
    @Test
    fun issue956AbsIsExactAndKeepsTheDecimals() {
        assertEquals(
            listOf(
                "L1 123456789012345678.91",
                "L2 123456789012345678901.123456789",
                "L3 123456789012345678901234567891",
                "L4 123456789012345678.92",
                "L5 123456789012345678.92",
                "S1 1.50",
                "S2 3.00",
                "S3 7",
                "S4 .00",
                "S5 3.00",
                "S6 10.50",
                "S7 8.50",
                "S8 2.50",
                "S9 14",
                "T2 5",
                "T3 5.250",
                "T4 1.50",
                "T5 2147483647",
                "T6 922337203685477001",
                "T7 4000000000",
                "T9 1.50",
                "E1 123456789012345678.91",
                "E2 1.50",
                "C1 eq",
                "D1 1",
                "D2 1",
                "D3 1.50",
            ),
            "IBMI956".outputOf(),
        )
    }

    /**
     * The %ABS of a division whose quotient is a round number, such as 100 / 0.5, can be compared with *ZERO.
     */
    @Test
    fun issue956AbsOfADivisionComparedWithZero() {
        assertEquals(listOf("Q1 not zero", "Q2 greater"), "IBMI956B".outputOf().map { it.trimEnd() })
    }
}
