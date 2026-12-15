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
    fun issue892DateAtYearBoundaryIsNotShiftedToTheWeekYear() {
        assertEquals(listOf("dec 1 20241231", "dec 2 20251229", "dec 3 20230101", "dec 4 20261231", "dec 5 20210102"), "IBMI892".outputOf())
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
}
