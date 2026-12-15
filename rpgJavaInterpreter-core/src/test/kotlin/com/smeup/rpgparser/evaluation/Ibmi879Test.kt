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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 879).
 */
open class Ibmi879Test : AbstractTest() {
    // The character field ALL is defined after Z1 and overlays it: it is cleared after Z1 and blanks it again.
    // The test passes with and without the fix, it guards the order of definition.
    @Test
    fun issue879ClearOfDataStructureBlanksNumericSubfieldWhenALaterCharacterFieldOverlaysIt() {
        assertEquals(listOf("[         ]"), "IBMI879".outputOf())
    }

    // ALL is defined before Z1: Z1 is cleared last and holds zeros.
    @Test
    fun issue879ClearOfDataStructureZeroesZonedSubfield() {
        assertEquals(listOf("[    00000]"), "IBMI879B".outputOf())
    }

    @Test
    fun issue879ClearOfDataStructureZeroesNumericSubfields() {
        assertEquals(listOf("[    ]", "0", ".00", "0"), "IBMI879T".outputOf())
    }

    // CLEAR of a multiple occurrence data structure clears the current occurrence only
    @Test
    fun issue879ClearOfMultipleOccurrenceDataStructureClearsTheCurrentOccurrenceOnly() {
        assertEquals(
            listOf("1 [abc] 123", "1 P 4.56", "2 [   ] 0", "2 P .00", "3 [abc] 123", "3 P 4.56"),
            "IBMI879O".outputOf(),
        )
    }
}
