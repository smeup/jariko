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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 894).
 */
open class Ibmi894Test : AbstractTest() {
    /**
     * %LOOKUP (exact match) on ASCEND and DESCEND arrays, standalone and subfields: first, middle, last element, values
     * below, between and above, duplicates (the first one is returned), a start index; LOOKUP with the EQ indicator.
     */
    @Test
    fun issue894LookupOnSequencedArrays() {
        assertEquals(
            listOf(
                "E01-1-3-5-4-0-0-0",
                "E02-5-3-1-2-0-0-0",
                "E03-1-3-5-4-0-0-0",
                "E04-5-3-1-2-0-0-0",
                "E05-2-1-5-0",
                "E06-0-4",
                "E07-4-1",
                "E08-2-1",
            ),
            "IBMI894".outputOf(),
        )
    }
}
