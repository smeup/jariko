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
import com.smeup.rpgparser.execution.CallProgramHandler
import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.interpreter.BlanksValue
import com.smeup.rpgparser.interpreter.DataStructValue
import com.smeup.rpgparser.interpreter.DataStructureType
import com.smeup.rpgparser.interpreter.FieldDefinition
import com.smeup.rpgparser.interpreter.StringValue
import com.smeup.rpgparser.interpreter.UnlimitedStringType
import com.smeup.rpgparser.interpreter.UnlimitedStringValue
import com.smeup.rpgparser.interpreter.keepBytesAfterParameter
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

    @Test
    fun issue998ProcedureWhichChangesTheVariableItself() {
        assertEquals(listOf("04 [zz  4567X9]"), "IBMI998T".outputOf())
    }

    /** A call handled outside the interpreter gives back the parameters: the caller data structure stays whole. */
    @Test
    fun issue998CallHandlerAndLongerDataStructure() {
        val source =
            listOf(
                "     D DSC             DS",
                "     D  K                            20",
                "     C                   EVAL      DSC = 'ABCDEFGHIJKLMNOPQRST'",
                "     C                   CALL      'IBMI998F'",
                "     C                   PARM      'R'           Mode              1",
                "     C                   PARM                    DSC",
                "     C                   PARM      '0123'        Chr               4",
                "     C     K             DSPLY",
                "     C                   SETON                                        LR",
            ).joinToString("\n")
        val configuration = Configuration()
        configuration.options.callProgramHandler =
            CallProgramHandler { _, _, params -> params.values.toList() }
        assertEquals(listOf("ABCDEFGHIJKLMNOPQRST"), source.outputOf(configuration = configuration))
    }

    @Test
    fun issue998OccurrenceTargetsAndFactor1() {
        val expected = listOf("01 6 [two   ]", "02 6 [two   ]", "03 8 [changed ]", "04 8 [abcdefgh]")
        assertEquals(expected, "IBMI998Q".outputOf())
    }

    /** A call handler which gives back text for a data structure parameter does not blank the rest of the caller's. */
    @Test
    fun issue998CallHandlerGivingTextForADataStructure() {
        val source =
            listOf(
                "     D DSC             DS",
                "     D  K                            20",
                "     C                   EVAL      DSC = 'ABCDEFGHIJKLMNOPQRST'",
                "     C                   CALL      'IBMI998F'",
                "     C                   PARM      'R'           Mode              1",
                "     C                   PARM                    DSC",
                "     C                   PARM      '0123'        Chr               4",
                "     C     K             DSPLY",
                "     C                   SETON                                        LR",
            ).joinToString("\n")
        val configuration = Configuration()
        configuration.options.callProgramHandler =
            CallProgramHandler { _, _, params -> params.values.map { StringValue(it.asString().value) } }
        assertEquals(listOf("ABCDEFGHIJKLMNOPQRST"), source.outputOf(configuration = configuration))
    }

    /** A call handler which gives back an unlimited string for a data structure parameter does not blank the rest of the caller's. */
    @Test
    fun issue998CallHandlerGivingUnlimitedTextForADataStructure() {
        val source =
            listOf(
                "     D DSC             DS",
                "     D  K                            20",
                "     C                   EVAL      DSC = 'ABCDEFGHIJKLMNOPQRST'",
                "     C                   CALL      'IBMI998F'",
                "     C                   PARM      'R'           Mode              1",
                "     C                   PARM                    DSC",
                "     C                   PARM      '0123'        Chr               4",
                "     C     K             DSPLY",
                "     C                   SETON                                        LR",
            ).joinToString("\n")
        val configuration = Configuration()
        configuration.options.callProgramHandler =
            CallProgramHandler { _, _, params -> params.values.map { UnlimitedStringValue(it.asString().value) } }
        assertEquals(listOf("ABCDEFGHIJKLMNOPQRST"), source.outputOf(configuration = configuration))
    }

    /** Unlimited strings, which only jariko has, are not in the bytes: the ones the callee gave back are kept. */
    @Test
    fun issue998UnlimitedSubfieldChangedByTheCallee() {
        val unlimited = FieldDefinition("U", UnlimitedStringType, calculatedStartOffset = 20, calculatedEndOffset = 20)
        val current = DataStructValue("ABCDEFGHIJKLMNOPQRST").apply { set(unlimited, UnlimitedStringValue("old")) }
        val returned = DataStructValue("new       ").apply { set(unlimited, UnlimitedStringValue("changed")) }
        val result =
            keepBytesAfterParameter(
                returned,
                DataStructureType(emptyList(), 10),
                true,
                { current },
                DataStructureType(emptyList(), 20),
            ) as DataStructValue
        assertEquals("new       KLMNOPQRST", result.asString().value)
        assertEquals("changed", result[unlimited].asString().value)
        assertEquals("old", current[unlimited].asString().value)
    }

    @Test
    fun issue998OtherLengthFactor1AndOccurrenceIntoArrays() {
        val expected =
            listOf(
                "01 20 [abcdefgh            ]",
                "02 4 [abcd]",
                "03 6 [two   ]",
                "04 6 [two   ]",
                "05 6 [x     ]",
                "06 6 [two   ]",
            )
        assertEquals(expected, "IBMI998R".outputOf())
    }

    /** A figurative constant given back by a call handler blanks the whole data structure, its name is not data. */
    @Test
    fun issue998CallHandlerGivingBlanksForADataStructure() {
        val source =
            listOf(
                "     D DSC             DS",
                "     D  K                            20",
                "     D Txt             S             22",
                "     C                   EVAL      DSC = 'ABCDEFGHIJKLMNOPQRST'",
                "     C                   CALL      'IBMI998F'",
                "     C                   PARM      'R'           Mode              1",
                "     C                   PARM                    DSC",
                "     C                   PARM      '0123'        Chr               4",
                "     C                   EVAL      Txt = '[' + K + ']'",
                "     C     Txt           DSPLY",
                "     C                   SETON                                        LR",
            ).joinToString("\n")
        val configuration = Configuration()
        configuration.options.callProgramHandler =
            CallProgramHandler { _, _, params -> params.values.map { BlanksValue } }
        assertEquals(listOf("[" + " ".repeat(20) + "]"), source.outputOf(configuration = configuration))
    }

    @Test
    fun issue998OccurrenceIntoVaryingArray() {
        assertEquals(listOf("01 4 [two ]", "02 4 [two ]", "03 6 [abcdef]"), "IBMI998S".outputOf())
    }
}
