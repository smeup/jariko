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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 923).
 */
open class Ibmi923Test : AbstractTest() {
    /**
     * RESET in a procedure resets the procedure's own data or the global data, never a local of the caller:
     * a global with the same name as a local of the caller, a local, a global with no clash, a local of the caller itself.
     */
    @Test
    fun issue923ResetInAProcedure() {
        assertEquals(
            listOf(
                "C1-OUTER X=7",
                "C4-OUTER X=5",
                "C1-program X=1",
                "C2-LOCRES Y=3",
                "C3-program G=4",
            ),
            "IBMI923".outputOf(),
        )
    }
}
