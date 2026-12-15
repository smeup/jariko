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
 * Each test runs a program whose output was verified on a real IBM i (dates).
 */
open class IbmiDatesTest : AbstractTest() {
    @Test
    fun dateAtYearBoundaryIsNotShiftedToTheWeekYear() {
        val expected = listOf("dec 1 20241231", "dec 2 20251229", "dec 3 20230101", "dec 4 20261231", "dec 5 20210102")
        assertEquals(expected, "IBMIWEEKYEAR".outputOf())
    }

    @Test
    fun dateWithoutInzIsTheLowestDate() {
        assertEquals(listOf("dec dx 10101", "dec dj 40001", "dt 0001-01-01-00.00.00.000000"), "IBMIDATE5".outputOf())
    }

    @Test
    fun dateCharAndDecOfDates() {
        assertEquals(
            listOf(
                "char 2024-12-31",
                "char iso 2024-12-31",
                "char jul 24/366",
                "char dj 24/366",
                "char dj iso 2024-12-31",
                "dec 20241231",
                "dec iso 20241231",
                "dec jul 24366",
                "dec dj 24366",
                "dec dj iso 20241231",
            ),
            "IBMIDATE1".outputOf(),
        )
    }

    @Test
    fun dateMoveToCharAndNumber() {
        assertEquals(
            listOf(
                "move d1 c10 [2024-12-31]",
                "move d1 c12 [  2024-12-31]",
                "move dj c8 [  24/366]",
                "move dj c10 [    24/366]",
                "move iso d1 c10 [2024-12-31]",
                "move jul d1 c10 [    24/366]",
                "move d1 n8 20241231",
                "move d1 p8 20241231",
                "move dj n6 24366",
                "move dj n8 24366",
            ),
            "IBMIDATE2".outputOf(),
        )
    }

    @Test
    fun dateMovelToCharAndNumber() {
        assertEquals(
            listOf(
                "movel d1 c10 [2024-12-31]",
                "movel d1 c12 [2024-12-31  ]",
                "movel dj c8 [24/366  ]",
                "movel dj c10 [24/366    ]",
                "movel iso d1 c10 [2024-12-31]",
                "movel jul d1 c10 [24/366    ]",
                "movel d1 n8 20241231",
                "movel d1 p8 20241231",
                "movel dj n6 243660",
                "movel dj n8 24366000",
            ),
            "IBMIDATE3".outputOf(),
        )
    }

    @Test
    fun dateMovedFromNumberCharAndTimestamp() {
        assertEquals(
            listOf("iso num to d 20240131", "iso chr to d 20230615", "move d to ts 2025-12-29-10.30.00.000000", "move ts to d 20240305"),
            "IBMIDATE4".outputOf(),
        )
    }

    @Test
    fun dateMovelOfDateIntoDateAndTimestamp() {
        assertEquals(
            listOf("movel d to d 20241231", "movel dj to d 20241231", "movel d to ts 2024-12-31-10.30.00.000000"),
            "IBMIDATE6".outputOf(),
        )
    }

    @Test
    fun dateMoveFromNumberKeepsLeadingZeros() {
        assertEquals(listOf("jul 5001 20050101", "iso 1020304 1020304"), "IBMIDATE7".outputOf())
    }
}
