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
 * MOVEL(P) into a negative numeric field: the old sign is lost with the old digits (jariko #1099).
 * The cases and their values are those of the IBM i grid (V7R5) with the same names, here in one program.
 */
open class Ibmi1099Test : AbstractTest() {
    @Test
    fun movelWithPIntoNegativeFieldLosesTheOldSign() {
        val expected =
            listOf(
                "MVL096 [120.000000]",
                "MVL116 [45.000000]",
                "MVL119 [-123]",
                "MVL120 [1.230000]",
                "MVL123 [-12]",
                "MVL124 [.123400]",
                "MVL127 [12500]",
                "MVL128 [125.000000]",
                "MVL132 [.000000]",
                "MVL136 [100.000000]",
            )
        assertEquals(expected, "IBMI1099".outputOf())
    }
}
