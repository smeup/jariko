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
 * Each test runs a program whose output was verified on a real IBM i (edit words and *ZEROS into varying fields).
 */
open class IbmiCoverageTest : AbstractTest() {
    @Test
    fun editwOfTheEditWordsUsedInTheSources() {
        assertEquals(
            listOf(
                "a1 [        ]",
                "a2 [      5 ]",
                "a3 [   1,50 ]",
                "a4 [ 123,45 ]",
                "a5 [   7,25-]",
                "a6 [9999,99 ]",
                "a7 [9999,99-]",
                "a8 [      1 ]",
                "b1 [        ]",
                "b2 [      5 ]",
                "b3 [12,3456 ]",
                "b4 [   5000-]",
                "b5 [99,9999 ]",
                "c1 [    ,0 %]",
                "c2 [  15,0 %]",
                "c3 [1234,5-%]",
                "c4 [    ,5 %]",
            ),
            "IBMIREV3".outputOf(),
        )
    }

    @Test
    fun zerosIntoVaryingAtInitEvalAndMovel() {
        assertEquals(
            listOf("inz len 10", "inz [0000000000]", "eval len 10", "eval [0000000000]", "movel len 2", "movel [00]"),
            "IBMIREV2".outputOf(),
        )
    }
}
