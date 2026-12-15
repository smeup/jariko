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
 * Each test runs a program whose output was verified on a real IBM i (numeric overflow).
 */
open class IbmiOverflowTest : AbstractTest() {
    @Test
    fun overflowRaisesStatus103() {
        assertEquals(
            listOf(
                "p big 25000000000000000000",
                "i fits 9000000000000000000",
                "i big err 103",
                "u big err 103",
                "q big err 103",
                "s big err 103",
                "i via div 2500000000",
            ),
            "IBMIREV1".outputOf(),
        )
    }

    @Test
    fun integerAndUnsignedByteRanges() {
        assertEquals(
            listOf(
                "c1 ok 127",
                "c2 err 103",
                "c3 ok -128",
                "c4 err 103",
                "c5 ok 32767",
                "c6 err 103",
                "c7 ok -32768",
                "c8 err 103",
                "c9 ok 2147483647",
                "c10 err 103",
                "c11 ok -2147483648",
                "c12 err 103",
                "c13 ok 9223372036854775807",
                "c14 err 103",
                "c15 ok -9223372036854775807",
                "c16 err 103",
                "c17 ok 255",
                "c18 err 103",
                "c19 err 103",
                "c20 ok 65535",
                "c21 err 103",
                "c22 err 103",
                "c23 ok 4294967295",
                "c24 err 103",
                "c25 err 103",
                "c26 ok 18446744073709551615",
                "c27 err 103",
                "c28 err 103",
            ),
            "IBMIREV4".outputOf(),
        )
    }
}
