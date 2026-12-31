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
 * A division by zero in DIV, %DIV and %REM is status 00102 (jariko #1004).
 * The expected lines are the output of the same cases on IBM i V7R5.
 */
open class Ibmi1004Test : AbstractTest() {
    @Test
    fun divisionByZeroIsStatus102() {
        val expected =
            listOf(
                "K01 <102 7 8>",
                "K02 <102 7 8>",
                "K03 <102 7 8>",
                "K04 <102 7 8>",
                "K05 <102 000 7>",
                "K06 <102 7 8>",
                "K07 <102 7.00>",
                "K08 <102 7>",
                "K09 <102 7>",
                "K10 <102 7 8>",
                "K11 <102 7 8>",
                "K12 <102 7 8>",
                "K13 <102 7 8>",
                "K14 <102 7>",
                "K15 <102 7>",
                "K16 <102 7 8>",
                "K17 <102 7 8>",
            )
        assertEquals(expected, "IBMI1004".outputOf().map { it.trimEnd() })
    }
}
