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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 883).
 */
open class Ibmi883Test : AbstractTest() {
    @Test
    fun issue883AddOverflowTruncatesStandAlone() {
        assertEquals(listOf(".99"), "IBMI883".outputOf())
    }

    @Test
    fun issue883AddOverflowTruncatesDsField() {
        assertEquals(listOf(".99"), "IBMI883D".outputOf())
    }

    @Test
    fun issue883SubZaddZsubOverflowTruncates() {
        assertEquals(listOf("sub -.01", "zadd 345.67", "zsub -234.50", "add packed .99", "add dspacked .99"), "IBMI883A".outputOf())
    }

    @Test
    fun issue883ZaddOverflowIntoBinaryTruncates() {
        assertEquals(listOf("stored 9999"), "IBMI883X".outputOf())
    }
}
