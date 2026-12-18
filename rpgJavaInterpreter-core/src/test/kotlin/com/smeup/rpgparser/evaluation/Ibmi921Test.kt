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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 921).
 */
open class Ibmi921Test : AbstractTest() {
    /**
     * ITER goes on with the innermost loop it is in: DOW, DOU, DOWxx and DOUxx, inside a DO/FOR or alone;
     * a DOU whose condition holds at the ITER ends; the ITER of an inner DO/DOW stays with it.
     */
    @Test
    fun issue921IterInDowDouDowxxDouxx() {
        assertEquals(
            listOf(
                "C1-/13/13",
                "C2-/13/13",
                "C3-/13/13",
                "C4-/13/13",
                "C5-13",
                "C6-13",
                "C7-13",
                "C8-13",
                "C9-1",
                "C10-/13E/13E",
                "C11-/13E/13E",
            ),
            "IBMI921".outputOf(),
        )
    }
}
