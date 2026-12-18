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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 927).
 */
open class Ibmi927Test : AbstractTest() {
    /**
     * An element of a global array read in a procedure, with a local, literal, global, parameter and array element index,
     * in expressions and conditions; a local array with the same name hides it; a write from a procedure is seen by the program.
     */
    @Test
    fun issue927GlobalArrayElementInAProcedure() {
        assertEquals(
            listOf(
                "C1-BB",
                "C2-BB",
                "C3-CC",
                "C4-AA",
                "C5-CC/BB",
                "C6-50",
                "C7-YES",
                "C8-CC",
                "C9-LL -AA",
                "C10-ZZ",
            ),
            "IBMI927".outputOf(),
        )
    }
}
