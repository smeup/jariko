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
 * LIKE of an array defines a single field with the type of one element, not another array (#1074).
 * The expected values are the output of IBMI1074 on IBM i V7R5.
 */
open class Ibmi1074Test : AbstractTest() {
    @Test
    fun issue1074LikeOfAnArrayIsASingleField() {
        val expected =
            listOf(
                "01 AC LOOKUP [2]",
                "02 AC VAL [BB ]",
                "03 AC SIZE [3]",
                "04 AZ LOOKUP [3]",
                "05 AZ VAL [7]",
                "06 AP LOOKUP [3]",
                "07 AP VAL [7.25]",
                "08 AI LOOKUP [3]",
                "09 AI VAL [-7]",
                "10 AU LOOKUP [3]",
                "11 AU VAL [7]",
                "12 AB LOOKUP [3]",
                "13 AB VAL [7]",
                "14 AV LOOKUP [4]",
                "15 AV VAL [VAR]",
                "16 AV LEN [3]",
                "17 AN VAL [1]",
                "18 QCD LOOKUP [1]",
                "19 QCD VAL [L/*]",
                "20 QNR VAL [7]",
                "21 DQ VAL [WXYZ]",
                "22 DQ SIZE [4]",
                "25 DIM VAL [a  b  ]",
                "26 DIM ELEM [2]",
                "27 LIKE LIKE [zz ]",
                "28 SUBFIELD [subtt]",
                "29 DS SIZE [5]",
                "30 DEFINE C [def]",
                "31 DEFINE P [1.50]",
                "33 LOCAL [locx]",
                "34 LOCAL GLOB [pro]",
                "35 PARM [pro]",
                "32 AFTER PRC [chg]",
            )
        assertEquals(expected, "IBMI1074".outputOf().map { it.trimEnd() })
    }

    @Test
    fun issue1074LikeDefineOfAnArrayTypesASubfield() {
        val expected =
            listOf(
                "1 [abc] 3",
                "2 [abczz] 5",
            )
        assertEquals(expected, "IBMI1074A".outputOf().map { it.trimEnd() })
    }

    @Test
    fun issue1074InzOfASubfieldLikeANumericArray() {
        val expected =
            listOf(
                "1 I 0",
                "2 U 0",
                "3 B 0",
                "4 P .00",
                "5 SCALAR I 0",
            )
        assertEquals(expected, "IBMI1074B".outputOf().map { it.trimEnd() })
    }

    @Test
    fun issue1074LikeOfADataStructureArray() {
        val expected =
            listOf(
                "1 DEFINE [abcde] 5",
                "2 MOVEL [ZZcde]",
                "3 LIKE [fghij] 5",
                "4 SUBF [klmno] 5",
            )
        assertEquals(expected, "IBMI1074C".outputOf().map { it.trimEnd() })
    }
}
