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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 932).
 */
open class Ibmi932Test : AbstractTest() {
    /**
     * A unary minus (or plus) applies to the operand next to it, with a precedence above **: -N + K is (-N) + K,
     * -N ** 2 is (-N) ** 2, -N <= K is (-N) <= K; NOT binds tighter than AND.
     */
    @Test
    fun issue932UnaryMinusPrecedence() {
        assertEquals(
            listOf(
                "C01--4.00",
                "C02--15.00",
                "C03-25.00",
                "C05--6.00",
                "C06-6.00",
                "C07--6.00",
                "C08--5.00",
                "C09--4.00",
                "C10-4.00",
                "C12--4.00",
                "C13-4.00",
                "C16-26.00",
                "C17--14.00",
                "C11--2.50",
                "C04-yes",
                "C14-yes",
                "C15-yes",
                "C18-no",
                "C19-yes",
            ),
            "IBMI932".outputOf(),
        )
    }
}
