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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 884).
 */
open class Ibmi884Test : AbstractTest() {
    @Test
    fun issue884ZerosIntoNumericWithDecimals() {
        assertEquals(listOf("zadd .00", "eval .00", "move .00"), "IBMI884".outputOf())
    }

    @Test
    fun issue884ZerosIntoPackedZonedIntegerAndCharacter() {
        assertEquals(listOf("packed .00", "zoned .00", "int 0", "char 00000", "charl 00000"), "IBMI884B".outputOf())
    }

    // EVAL fills the whole declared length of a varying field, MOVE and MOVEL keep its current length
    @Test
    fun issue884ZerosIntoVaryingCharacter() {
        assertEquals(listOf("[0000000000]", "10", "[00]", "2", "[00]"), "IBMI884V".outputOf())
    }
}
