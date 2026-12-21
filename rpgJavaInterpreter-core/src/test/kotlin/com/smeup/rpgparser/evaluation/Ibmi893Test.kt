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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 893).
 */
open class Ibmi893Test : AbstractTest() {
    /**
     * %SQRT of a negative value, whatever its type or the expression it comes from, is status 00101: it is caught by
     * MONITOR / ON-ERROR 00101 and leaves the target unchanged. %SQRT of 0 and of a positive value give no error.
     * %SQRT of a negative constant does not compile on the IBM i (RNF0574), so it is not in the program.
     */
    @Test
    fun issue893SqrtOfNegativeValue() {
        assertEquals(
            listOf(
                "S01 00101 R=7.00",
                "S02 ok R=.00",
                "S03 ok R=2.00",
                "S04 00101 R=7.00",
                "S05 00101 R=7.00",
                "S06 00101 R=7.00",
                "S08 00101 R=7.00",
                "S09 00101 R=7.00",
                "S10 00101",
            ),
            "IBMI893".outputOf(),
        )
    }
}
