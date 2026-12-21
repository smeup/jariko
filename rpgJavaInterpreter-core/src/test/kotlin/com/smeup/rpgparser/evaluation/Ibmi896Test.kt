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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 896).
 */
open class Ibmi896Test : AbstractTest() {
    /**
     * A varying string keeps its trailing blanks as the left operand of +: its current length includes them. Left
     * operand varying with a literal, a fixed character field, a varying field, a data structure and an indicator on
     * the right; VARYING(4); an empty and an all blank value; +=; a list built in a loop; %LEN and a comparison of the
     * result. A fixed length character field on the left, and a varying one on the right, are unchanged.
     */
    @Test
    fun issue896VaryingKeepsItsTrailingBlanksAsLeftOperandOfPlus() {
        assertEquals(
            listOf(
                "V01 [x <]",
                "V02 [x  <]",
                "V03 [   <]",
                "V04 [<]",
                "V05 [x y ]",
                "V06 [x ab ]",
                "V07 [ab   <]",
                "V08 [item item item ]",
                "V09 [x abcd]",
                "V10 [x 1]",
                "V11 [x <]",
                "V12 [x <]",
                "V13 3",
                "V14 Y",
                "V16 [x <x >]",
                "V17 [x x ]",
            ),
            "IBMI896".outputOf(),
        )
    }

    /**
     * Whatever way a varying field gets its value, its length is the length of that value: a data structure, a fixed
     * character field (its blanks are kept), %TRIM, %SUBST, another varying field, *BLANKS, %CHAR, a concatenation. The
     * blanks in the length are not lost, and none is added: a data structure assigned to a varying field does not pad it
     * to the declared length.
     */
    @Test
    fun issue896VaryingGetsTheLengthOfTheValueAssignedToIt() {
        assertEquals(
            listOf(
                "A01 [abcd<]",
                "A02 [ab   <]",
                "A03 [ab<]",
                "A04 [ab <]",
                "A05 [y <]",
                "A06 [     <]",
                "A07 [ab   c<]",
                "A08 [x<]",
                "A09 [12<]",
                "A10 [x y <]",
            ),
            "IBMI896B".outputOf(),
        )
    }
}
