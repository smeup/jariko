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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 928).
 */
open class Ibmi928Test : AbstractTest() {
    /**
     * +, -, * and / between an array and a scalar, a scalar and an array, two arrays, and the operators +=, -=, *=, /=
     * on an array are applied element by element, up to the smaller number of elements; the other elements of the
     * target are unchanged.
     */
    @Test
    fun issue928ArithmeticOnWholeArrays() {
        assertEquals(
            listOf(
                "C01-2-3-4",
                "C02-2-3-4",
                "C03-2-3-4",
                "C04-3-3-3",
                "C05-9-8-7",
                "C06-2-4-6",
                "C07-4-10-18",
                "C08--3--3--3",
                "C09-4-10-18",
                "C10-2-2-3",
                "C11-2-2-3",
                "C12-11-22-3",
                "C13-5-7",
                "C14-11-21-3",
                "C15-.25-.50-.75",
                "C16-9-12-15",
                "C17-4-5-6",
                "C18--3--3--3",
                "C19-1.50-3.25-5.75",
            ),
            "IBMI928".outputOf(),
        )
    }
}
