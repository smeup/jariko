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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 888).
 */
open class Ibmi888Test : AbstractTest() {
    @Test
    fun issue888EditwBlanksConstantsToTheLeftOfTheFirstSignificantDigit() {
        assertEquals(
            listOf(
                "a [      45]",
                "b [      45]",
                "c [         123,45]",
                "d [12:34:56]",
                "e [   34:56]",
                "f [      45]",
                "g [        ]",
                "h [               ]",
                "i [  45.000]",
                "j [      45]",
                "k [    0.45]",
                "l [       5]",
                "m [    0.00]",
                "n [  .01.23]",
            ),
            "IBMI888".outputOf(),
        )
    }
}
