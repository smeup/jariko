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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 919).
 */
open class Ibmi919Test : AbstractTest() {
    /**
     * MOVEA of a character value into the indicators moves one character per indicator ('1' on, else off) from the
     * given one (*IN(nn), *IN(X), *IN from 01), up to 99, leaving the others unchanged; *ALL'x', *ON and *OFF fill
     * every indicator from the given one.
     */
    @Test
    fun issue919MoveaIntoIndicators() {
        assertEquals(
            listOf(
                "M01-1-0-1-1-0",
                "M02-0-1-1-0-1",
                "M03-0-1-1-1",
                "M04-0-1-1-1-1",
                "M05-0-0-0-0",
                "M06-0-1-1-1",
                "M07-0-1-0",
                "M08-0-1-0-1",
            ),
            "IBMI919".outputOf(),
        )
    }
}
