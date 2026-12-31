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
 * %SUBST and SUBST beyond the string raise status 100 (jariko #1106).
 * The expected lines are the output of the same programs on IBM i V7R5.
 */
open class Ibmi1106Test : AbstractTest() {
    @Test
    fun substringBeyondTheString() {
        val expected =
            listOf(
                "V01 [ab]",
                "V02 [b]",
                "V03 E100",
                "V04 E100",
                "V05 []",
                "V06 E100",
                "V07 E100",
                "V08 E100",
                "V09 [ab]",
                "V10 E100",
                "V11 E100",
                "V12 E100",
                "V13 E100",
                "V14 E100",
                "V15 E100",
                "V16 E100",
                "F01 [j]",
                "F02 E100",
                "F03 E100",
                "F04 E100",
                "F05 E100",
                "F06 E100",
                "F07 [j]",
                "F08 E100",
                "F09 E100",
                "F10 E100",
                "F11 E100",
                "D01 [st]",
                "D02 E100",
                "D03 E100",
                "D04 E100",
                "A01 [xy]",
                "A02 E100",
                "A03 E100",
                "A04 E100",
                "T01 [b]",
                "T02 E100",
                "T03 E100",
                "T04 E100",
                "T05 E100",
                "X01 [aXYd]",
                "X01v [aXYd]",
                "X02 [abcX]",
                "X02v [abcX]",
                "X03 E100",
                "X03v [abcd]",
                "X04 E100",
                "X04v [abcd]",
                "X05 E100",
                "X05v [abcd]",
                "X06 E100",
                "X06v [abcd]",
                "X07 [abcX]",
                "X07v [abcX]",
                "X08 E100",
                "X08v [abcd]",
                "X09 E100",
                "X09v [abcd]",
                "X10 E100",
                "X10v [abcd]",
                "X11 E100",
                "X11v [abcd]",
                "Y01 [abcdefghXY]",
                "Y01v [abcdefghXY]",
                "Y02 E100",
                "Y02v [abcdefghij]",
                "Y03 E100",
                "Y03v [abcdefghij]",
                "Y04 E100",
                "Y04v [abcdefghij]",
                "Y05 [abcdefghiX]",
                "Y05v [abcdefghiX]",
                "Y06 E100",
                "Y06v [abcdefghij]",
                "Y07 E100",
                "Y07v [abcdefghij]",
                "Y08 E100",
                "Y08v [abcdefghij]",
                "O01 [ab..........]",
                "O02 [b...........]",
                "O03 E100",
                "O04 E100",
                "O05 E100",
                "O06 E100",
                "O07 [ab..........]",
                "O08 E100",
                "O09 E100",
                "O10 E100",
                "P01 [j...........]",
                "P02 E100",
                "P03 E100",
                "P04 [j...........]",
                "P05 E100",
                "P06 E100",
                "P07 E100",
                "P08 E100",
            )
        assertEquals(expected, "IBMI1106".outputOf().map { it.trimEnd() })
    }

    @Test
    fun substringOfOtherSourcesAndOfEmptyStrings() {
        val expected =
            listOf(
                "K01 [b]",
                "K02 E100",
                "K03 E100",
                "K04 E100",
                "L01 [d]",
                "L02 E100",
                "L03 E100",
                "L04 E100",
                "N01 [3]",
                "N02 E100",
                "N03 E100",
                "N04 E100",
                "M01 [c]",
                "M02 E100",
                "M03 E100",
                "M04 E100",
                "R01 [j]",
                "R02 E100",
                "R03 E100",
                "R04 E100",
                "Q01 E100",
                "Q02 E100",
                "E01 E100",
                "E02 E100",
                "E03 E100",
                "E04 E100",
                "E05 E100",
                "E06 E100",
                "E07 E100",
            )
        assertEquals(expected, "IBMI1106B".outputOf().map { it.trimEnd() })
    }

    @Test
    fun substringWithNegativeLength() {
        val expected =
            listOf(
                "F11 E100",
                "V11 E100",
                "X11 E100",
                "O11 E100",
                "F12 E100",
                "V12 E100",
                "X12 E100",
                "O12 E100",
                "F15 E100",
                "V15 E100",
                "X15 E100",
                "O15 E100",
                "F21 E103",
                "V21 E103",
                "X21 E103",
                "O21 E100",
                "F22 E100",
                "V22 E100",
                "X22 E100",
                "O22 E100",
                "F25 E100",
                "V25 E100",
                "X25 E100",
                "O25 E100",
                "F31 E103",
                "V31 E103",
                "X31 E103",
                "O31 E100",
                "F32 E103",
                "V32 E103",
                "X32 E103",
                "O32 E100",
                "F35 E100",
                "V35 E100",
                "X35 E100",
                "O35 E100",
            )
        assertEquals(expected, "IBMI1106C".outputOf().map { it.trimEnd() })
    }

    @Test
    fun procedureResultsAndSubstWithErrorExtender() {
        val expected =
            listOf(
                "F1 [ab   ]",
                "F3 [  ]",
                "V1 [ab]",
                "S1 ERR [**********]",
                "S2 ERR [**********]",
                "S3 ERR [**********]",
                "S4 OK  [CDEFGHIJ**]",
                "S5 OK  [AB********]",
                "P1 ERR [**********]",
            )
        assertEquals(expected, "IBMI1106D".outputOf().map { it.trimEnd() })
    }
}
