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
 * The programs' output was verified on a real IBM i (jariko issue 1016): array elements as factor 1 of the `*ENTRY`
 * parameters, and as factor 1, factor 2 and result of the parameters of a CALL; factor 2 of a named PLIST.
 */
open class Ibmi1016Test : AbstractTest() {
    @Test
    fun issue1016ArrayElementsAsParameters() {
        val expected =
            listOf(
                "01 A=0/11/33 N=abc// S=0/0 Z=11",
                "02 A=13/12/33 N=abc/def/ S=56/0 Z=11",
                "04 21/20/21",
                "05 31/0/31",
                "06 31",
                "07 3/41/0",
                "08 51",
                "09 61",
                "10 71/70",
            )
        assertEquals(expected, "IBMI1016M".outputOf())
    }

    /** When factor 2 is moved and the element chosen, qualified names, and a PLIST used inside a procedure. */
    @Test
    fun issue1016MoveOrderAndQualifiedNames() {
        val expected =
            listOf(
                "11 4/20/31",
                "12 4/20/100",
                "17 4/99/31",
                "13 41",
                "14 51",
                "15 61",
                "18 9",
                "16 71",
                "Y 0/0/11/3/11",
            )
        assertEquals(expected, "IBMI1016X".outputOf())
    }
}
