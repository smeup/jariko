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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 925).
 */
open class Ibmi925Test : AbstractTest() {
    /**
     * %LOOKUPxx and LOOKUP on array subfields declared ASCEND or DESCEND (numeric, character, in a qualified data
     * structure, with a start index) search in the declared order, as on standalone arrays.
     */
    @Test
    fun issue925AscendDescendOnArraySubfields() {
        assertEquals(
            listOf(
                "L01-3",
                "L02-3",
                "L03-1",
                "L04-2",
                "L05-0",
                "L06-2",
                "L07-4",
                "L08-2",
                "L09-2",
                "L10-3",
                "L11-4",
                "L12-3",
                "L13-3",
                "L14-2",
                "L15-3-1",
                "L16-2-1",
            ),
            "IBMI925".outputOf(),
        )
    }
}
