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
import com.smeup.rpgparser.interpreter.LowValValue
import com.smeup.rpgparser.interpreter.StringType
import com.smeup.rpgparser.interpreter.StringValue
import com.smeup.rpgparser.interpreter.asString
import org.junit.Test
import kotlin.test.assertEquals

/**
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 959).
 */
open class Ibmi959Test : AbstractTest() {
    /**
     * *LOVAL assigned to a character field (also varying, a data structure subfield, an array element, a data
     * structure as a whole, with EVAL, MOVE and MOVEL) fills every position with x'00': the field is equal to *LOVAL
     * and not to *BLANKS. *HIVAL is equal to *HIVAL. A varying field has its whole declared length. M01-M05: the field compared with *LOVAL on either side (=, <>, <, <=, >,
     * >=): x'00' is the lowest value, equal to *LOVAL and smaller than anything else; a field with INZ(*LOVAL). L is "equal to
     * *LOVAL", B "equal to *BLANKS", H "equal to *HIVAL".
     */
    @Test
    fun issue959LowValueOfACharacterFieldIsNotBlanks() {
        assertEquals(
            listOf(
                "L01:L",
                "L02:H",
                "L03:L",
                "L04:L",
                "L05:L len=5",
                "L06:L",
                "L07:L",
                "L08:L",
                "L09:L",
                "L10:H",
                "L12:",
                "L13:B",
                "L15:H len=5",
                "L16:H",
                "L17:H",
                "L18:H",
                "L19:L",
                "L20:L",
                "L21:L",
                "L22:L",
                "L23:H",
                "M01:ger",
                "M02:Ggns",
                "M03:Ggns",
                "M04:Ggns",
                "M05:L",
            ),
            "IBMI959".outputOf(),
        )
    }

    /**
     * As a key of a database file the low value of a character field stays the blanks it has always been: the x'00'
     * of the field would be sent to the database, which cannot store it in a text (PostgreSQL rejects it). This is
     * the previous behaviour, kept: it is not a result of the IBM i.
     */
    @Test
    fun issue959LowValueAsDatabaseKeyIsBlanks() {
        assertEquals("   ", LowValValue.asString(StringType(3)))
        assertEquals("   ", StringValue("\u0000\u0000\u0000").asString(StringType(3)))
        assertEquals("ab ", StringValue("ab ").asString(StringType(3)))
    }
}
