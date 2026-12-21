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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 971).
 */
open class Ibmi971Test : AbstractTest() {
    /**
     * A varying subfield of a data structure keeps its length in the two bytes before its data, as on IBM i, so it can
     * be empty and it keeps trailing blanks. Each line is the length and the value between brackets. Cases: the
     * initial value of a subfield of an INZ data structure (A02), with INZ('ab') (A03) and with INZ alone (J01); the
     * size of the data structure (A05); assigning an empty value, a value of blanks, a value with a trailing or a
     * leading blank, a full one, a longer one, *BLANKS, concatenations and copies (B01-B17); MOVE and MOVEL (H01-H03);
     * %TRIM, comparison and %SUBST (I01-I06); CLEAR of the subfield, of the data structure (also a qualified one, with
     * an array subfield) and RESET (C01-C08, J05, J08, J11-J13); an array subfield, its elements, CLEAR of an element
     * (D01-D12); a multiple occurrence data structure (F01-F04); the copy of a data structure (G01, G02); the layout
     * of the data structure, the length first and the data after it (L01-L04); MOVE and MOVEL of a varying field into a data
     * structure, which move the data without the length (M01-M05); a varying subfield of 9000 (N01-N03).
     */
    @Test
    fun issue971VaryingSubfieldOfADataStructureKeepsItsLength() {
        assertEquals(
            listOf(
                "A02 0[]",
                "A03 2[ab]",
                "A05 15 7",
                "B01 0[]",
                "B02 0[]",
                "B03 0[]",
                "B04 2[  ]",
                "B05 3[ab ]",
                "B06 5[abcde]",
                "B07 3[ ab]",
                "B08 2[ax]",
                "B09 2[a ]",
                "B10 5[     ]",
                "B11 5[abcde]",
                "B12 1[x]",
                "B13 2[ab]",
                "B14 3[ab ]",
                "B15 abc 12 2[ab]",
                "B16 abc 12 1[a]",
                "B17 abc 12 0[]",
                "C01 0[]",
                "C02 [   ] 0",
                "C03 2[ab]",
                "C04 0[]",
                "C05 0[]",
                "C06 0[]",
                "C07 0[]",
                "C08 1[x]",
                "D01 2[ab]",
                "D02 2[cd]",
                "D03 0[]",
                "D04 2[cd]",
                "D05 2[  ]",
                "D06 2[c ]",
                "D07 0[]",
                "D08 2[c ]",
                "D09 0[]",
                "D10 0[]",
                "D11 [  ]",
                "D12 22qq",
                "F01 0[]",
                "F02 2[ab]",
                "F03 3[cd ]",
                "F04 2[ab]",
                "G01 3[ab ]",
                "G02 0[]",
                "H01 5[xycde]",
                "H02 5[abcxy]",
                "H03 2[xb]",
                "I01 0[]",
                "I02 0[]",
                "I03 EQ",
                "I04 [  ]",
                "I05 1",
                "I06 1[b]",
                "J01 0[]",
                "J05 0[]",
                "J08 [qq]",
                "J11 0[]",
                "J12 0[]",
                "J13 0[]",
                "L01 7",
                "L02 [ab ]",
                "L03 [xy]",
                "L04 [abc] [xy]",
                "M01 [abc       ]",
                "M02 [       abc]",
                "M03 [xy     abc]",
                "M04 [        xy]",
                "M05 [        xy]",
                "N01 2[ab]",
                "N02 1",
                "N03 0",
            ),
            "IBMI971".outputOf(),
        )
    }
}
