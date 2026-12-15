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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 891).
 */
open class Ibmi891Test : AbstractTest() {
    @Test
    fun issue891DiffAndSubdurOfDates() {
        assertEquals(
            listOf(
                "days 395",
                "days back -395",
                "months 13",
                "months back -13",
                "years 1",
                "years back -1",
                "subdur d 395",
                "subdur m 13",
                "subdur y 1",
                "leap days 365",
                "leap months 11",
                "leap years 0",
                "over leap day 366",
                "same 0",
                "ts-date 0",
            ),
            "IBMI891".outputOf(),
        )
    }
}
