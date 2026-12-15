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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 880).
 */
open class Ibmi880Test : AbstractTest() {
    @Test
    fun issue880MoveOfNegativeNumberIntoZoned() {
        assertEquals(listOf("-12045"), "IBMI880".outputOf())
    }

    @Test
    fun issue880MoveAndMovelOfNegativeNumberSignRules() {
        assertEquals(
            listOf(
                "movel short 4545",
                "movel short to neg -4545",
                "move pos to neg 12007",
                "movel full -45",
                "move to char ab04N",
                "movel to char 04Nde",
                "move to packed -.45",
            ),
            "IBMI880M".outputOf(),
        )
    }
}
