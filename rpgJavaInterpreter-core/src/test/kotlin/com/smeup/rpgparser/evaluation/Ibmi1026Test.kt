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
 * `EVAL %SUBST(S:start:length) = value` changes exactly `length` characters, or those from the start to the current end
 * of the string without a length: the value is cut or completed with blanks (#1026).
 * The expected values are the output of the IBMI1026 programs on IBM i V7R5.
 */
open class Ibmi1026Test : AbstractTest() {
    /** Fixed and varying strings: the number after the bracket is the current length, which never changes. */
    @Test
    fun issue1026FixedAndVaryingStrings() {
        val expected =
            listOf(
                "01 [12CDEFGHIJ]",
                "02 [ABC12FGHIJ]",
                "03 [ABCDEFGHI1]",
                "04 [ABCDEFG123]",
                "05 [ABC12FGHIJ]",
                "06 [ABC1   HIJ]",
                "07 [1234567890]",
                "08 [ABCDEFG123]",
                "09 [ABCDEFG123]",
                "10 [ABC1      ]",
                "11 [1         ]",
                "12 [ABC  FGHIJ]",
                "13 [ABC       ]",
                "14 [AB12EFGHIJ]",
                "15 [AB12EFGHIJ]",
                "16 [ABC123GHIJ]",
                "17 [AB12345678]",
                "18 [AXCDEFGHIJ]",
                "19 [A12DEFGHIJ]",
                "20 [A1  EFGHIJ]",
                "21 [A   EFGHIJ]",
                "22 [AXYZ1FGHIJ]",
                "23 [ABCDEFXYZ1]",
                "24 [AX1  FGHIJ]",
                "25 [A12DEFGHIJ]",
                "26 [A12DEFGHIJ]",
                "27 [ABCABCGHIJ]",
                "28 [AABCDEGHIJ]",
                "29 [BCDEFFGHIJ]",
                "30 [ABABCDEFGH]",
                "31 [ABCDEFGHIJ]",
                "32 [XELLO]5",
                "33 [H12LO]5",
                "34 [HEL12]5",
                "35 [H12LO]5",
                "36 [H1  O]5",
                "37 [12345]5",
                "38 [HEL12]5",
                "39 [12345]5",
                "40 [HEL12]5",
                "41 [HE1  ]5",
                "42 [1    ]5",
                "43 [H  LO]5",
                "44 [H    ]5",
                "45 [HE12O]5",
                "46 [HXYLO]5",
                "47 [HHELO]5",
                "48 [HELLO]5",
                "49 [ABCDEFGH1J]10",
            )
        assertEquals(expected, "IBMI1026".outputOf().map { it.trimEnd() })
    }

    /** Array elements, fields and whole data structures. A figurative constant fills the part, an indicator variable does not. */
    @Test
    fun issue1026ElementsFieldsAndFigurativeConstants() {
        val expected =
            listOf(
                "01 [abcd/aXcd/abcd]",
                "02 [abcd/abcd/aWXd]",
                "03 [abcd/aX  /abcd]",
                "04 [abcd/abWX/abcd]",
                "05 [abcd/aX  /abcd]",
                "06 [uno/Xue/tre]",
                "07 [uno/dWX/tre]",
                "08 [uno/X  /tre]",
                "09 [aXcd/efgh]",
                "10 [abWX/efgh]",
                "11 [X  d/efgh]",
                "12 [abc/dXf/ghi]",
                "13 [HXLLO]5",
                "14 [HELWX]5",
                "15 [HEX  ]5",
                "16 [a1cd/HELLO/xyz]",
                "17 [ab12/HELLO/xyz]",
                "18 [abcd/H1LLO/xyz]",
                "19 [abcd/HE1  /xyz]",
                "20 [abc/d1f]",
                "21 [abc1/2fgh]",
                "22 [abc1/    ]",
                "23 [abc1/2fgh]",
                "24 [a1cd/efgh]",
                "25 [AabDEFGHIJ]",
                "26 [ABC   GHIJ]",
                "27 [ABC       ]",
                "28 [ABC000GHIJ]",
                "29 [ABC0000000]",
                "30 [ABCxyxGHIJ]",
                "31 [ABCxyxyxyx]",
                "32 [ABC111GHIJ]",
                "33 [ABC1111111]",
                "34 [ABC000GHIJ]",
                "35 [ABC0000000]",
                "36 [abcd/a  d/abcd]",
                "37 [abcd/axyx/abcd]",
                "38 [a  d/efgh]",
                "39 [a00d/HELLO/xyz]",
                "40 [ABCDEFGHIJ]",
                "41 [ABC1EFGHIJ]",
                "42 [ABC1  GHIJ]",
            )
        assertEquals(expected, "IBMI1026B".outputOf().map { it.trimEnd() })
    }

    /** A range outside the string is status 00100, a negative length another error; the string does not change. */
    @Test
    fun issue1026RangeOutsideTheString() {
        val expected =
            listOf(
                "01 100 [ABCDEFGHIJ]",
                "02 100 [ABCDEFGHIJ]",
                "03 ERR [ABCDEFGHIJ]",
                "04 100 [ABCDEFGHIJ]",
                "05 100 [ABCDEFGHIJ]",
                "06 100 [ABCDEFGHIJ]",
                "07 100 [ABCDEFGHIJ]",
                "08 100 [ABCDEFGHIJ]",
                "09 100 [ABCDEFGHIJ]",
                "10 100 [ABCDEFGHIJ]",
                "11 100 [ABCDEFGHIJ]",
                "12 100 [ABCDEFGHIJ]",
                "13 100 [HELLO]5",
                "14 ERR [HELLO]5",
                "15 100 [HELLO]5",
                "16 100 [HELLO]5",
                "17 100 [HELLO]5",
                "18 100 [HELLO]5",
                "19 100 [HELLO]5",
                "20 100 [HELLO]5",
                "21 100 [HELLO]5",
                "22 100 [HELLO]5",
                "23 100 []0",
                "24 100 []0",
                "25 100 [ABCDEFGHIJ]",
                "26 100 [HELLO]5",
                "27 100 [abcd/abcd]",
                "28 100 [abcd/efgh]",
            )
        assertEquals(expected, "IBMI1026C".outputOf().map { it.trimEnd() })
    }

    /** Figurative constants into a varying string; *HIVAL and *LOVAL into a fixed one. */
    @Test
    fun issue1026FigurativeConstantsIntoVarying() {
        val expected =
            listOf(
                "01 [H   O]5",
                "02 [HE   ]5",
                "03 [H000O]5",
                "04 [HE000]5",
                "05 [HxyxO]5",
                "06 [HExyx]5",
                "07 [H111O]5",
                "08 [HE111]5",
                "09 [H000O]5",
                "10 [HE000]5",
                "11 [ABC...GHIJ/1  ]",
                "12 [ABC...GHIJ/1  ]",
            )
        assertEquals(expected, "IBMI1026G".outputOf().map { it.trimEnd() })
    }
}
