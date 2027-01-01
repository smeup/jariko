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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1090).
 */
open class Ibmi1090Test : AbstractTest() {
    /** %UPPER and %LOWER. */
    @Test
    fun issue1090UpperAndLower() {
        assertEquals(
            listOf(
                "U1 [ÀÈÉÌÒÙ/6]",
                "U2 [àèéìòù/6]",
                "U3 [ÇÑÄÖÜÂÊØÅ/9]",
                "U4 [çñäöüâêøå/9]",
                "U5 [ßÿ§°1-_/7]",
                "U6 [abCDEF/6]",
                "U7 [abCDef/6]",
                "U8 [ABcdEF/6]",
                "U9 [ABCDE     /10]",
                "UA [abcDE     /10]",
                "UB [ABC/3]",
                "UC [ABCDEXY/7]",
                "UD [abCD/4]",
                "UE yes",
                "UF [ABCDE     xy]",
                "L1 [ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏ/16]",
                "L2 [ÐÑÒÓÔÕÖØÙÚÛÜÝÞÿµ/16]",
                "L3 [àáâãäåæçèéêëìíîï/16]",
                "L4 [ðñòóôõöøùúûüýþ×÷/16]",
                "E1 00100",
                "E2 00100",
                "E3 [abcdeF]",
                "E4 00100",
                "E5 [abcdef]",
                "E6 [abCDEF]",
                "E7 00100",
                "E8 00100",
                "E9 00100",
                "EA []",
                "EB []",
                "UG [/0]",
            ),
            "IBMI1090".outputOf(),
        )
    }

    /** %UPPER and %LOWER with array elements, and inside %REPLACE. */
    @Test
    fun issue1090ArrayElementsAndReplace() {
        assertEquals(
            listOf(
                "P1 [abCDEF]",
                "P2 [ABcdEF]",
                "P3 [XYZ]",
                "P4 [xELLO WORLD]",
                "P5 [ABello world]",
                "P6 [xello world]",
                "PA [HELLO|]",
                "PB [ABCDE]",
            ),
            "IBMI1090B".outputOf(),
        )
    }
}
