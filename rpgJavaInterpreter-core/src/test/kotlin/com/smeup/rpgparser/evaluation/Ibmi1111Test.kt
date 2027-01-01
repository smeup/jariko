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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1111).
 */
open class Ibmi1111Test : AbstractTest() {
    /** %LEN of an indicator. */
    @Test
    fun issue1111LenOfIndicator() {
        assertEquals(
            listOf(
                "L1 [1]",
                "L2 [1]",
                "L3 [1]",
                "L4 [1]",
                "L5 [1]",
                "L6 [1]",
                "L7 [1]",
                "L8 [1]",
                "L9 [4]",
            ),
            "IBMI1111".outputOf(),
        )
    }
}
