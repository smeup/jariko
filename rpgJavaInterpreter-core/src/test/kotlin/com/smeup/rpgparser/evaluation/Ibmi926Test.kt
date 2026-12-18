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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 926).
 */
open class Ibmi926Test : AbstractTest() {
    /**
     * %LEN of an element of a numeric array is the digits of the element (zoned, packed, integer, unsigned, binary,
     * data structure subfield), with a literal and a variable index; %LEN of an expression is the digits of its result.
     */
    @Test
    fun issue926LenOfANumericArrayElement() {
        assertEquals(
            listOf(
                "Z-5-5",
                "P-7-7",
                "I-10-10",
                "I3-3-3",
                "U-5-5",
                "B-9-9",
                "C-4-4",
                "S-4-4",
                "E1-6",
                "E2-8",
                "E3-6",
                "E4-6",
                "E5-5",
            ),
            "IBMI926".outputOf(),
        )
    }
}
