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
 * The programs' output was verified on a real IBM i (jariko issues 998 and 999): a data structure keeps its length,
 * and a caller keeps the bytes which follow those of a shorter parameter.
 */
open class Ibmi998Test : AbstractTest() {
    @Test
    fun issue998StringsIntoDataStructures() {
        val expected =
            listOf(
                "01 11 [abcdefghijk]",
                "02 11 [ponmlkjihgf]",
                "03 11 [xy         ]",
                "04 11 [klmnopqrstu]",
                "05 11 [abcdefghijk]",
                "06 20 [ABCDEFGHIJK         ]",
                "07 11 [abcdefghijk]",
                "08 11 [tuvwxyz0123]",
                "09 11 [xyCDEFGHIJK]",
                "10 11 [ABCDEFGHIxy]",
                "11 11 [xy         ]",
                "12 11 [         xy]",
                "13 20 [abcdefghijklmnopqrst]",
                "14 8 [00012345]",
                "15 6 [12/345]",
                "16 4 [abcd]",
                "17 4 [zz  ]",
                "20 4 [zz  ]",
                "21 4 [abcd]",
                "18 16 [11 [abcdefghijk]]",
                "19 30 [new        lmnopqrstuvwxyz0123]",
            )
        assertEquals(expected, "IBMI998M".outputOf())
    }

    @Test
    fun issue998ShorterParameters() {
        val expected =
            listOf(
                "01 30 [abcdefghijklmnopqrstuvwxyz0123]",
                "02 10 [0123456789]",
                "03 30 [new        lmnopqrstuvwxyz0123]",
                "04 10 [zz  456789]",
                "05 20 [ABCDEFGHIJKLMNOPQRST]",
                "06 20 [new        LMNOPQRST]",
                "07 10 [11  456789]",
                "08 10 [zz  456789]",
                "09 10 [0123456789]",
            )
        assertEquals(expected, "IBMI998N".outputOf())
    }
}
