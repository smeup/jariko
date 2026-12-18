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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 924).
 */
open class Ibmi924Test : AbstractTest() {
    /**
     * LOOKUP from an index out of range (0, greater than the number of elements, negative) is status 00121,
     * caught by MONITOR, and leaves the index as it is: with the EQ, LO and HI indicators, on an unsorted and an ASCEND array.
     */
    @Test
    fun issue924LookupFromAnIndexOutOfRangeIsStatus00121() {
        assertEquals(
            listOf(
                "MEQ1-I2-1",
                "MEQ0-E121-I0",
                "MEQ4-E121-I4",
                "MEQM-E121-I-1",
                "SEQ1-I2-1",
                "SEQ0-E121-I0",
                "SEQ4-E121-I4",
                "SEQM-E121-I-1",
                "SLO0-E121-I0",
                "SLO4-E121-I4",
                "SLOM-E121-I-1",
                "SHI1-I3-1",
                "SHI0-E121-I0",
                "SHI4-E121-I4",
                "SHIM-E121-I-1",
            ),
            "IBMI924".outputOf(),
        )
    }
}
