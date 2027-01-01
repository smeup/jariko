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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 990).
 */
open class Ibmi990Test : AbstractTest() {
    /** MOVEA into an indicator array. */
    @Test
    fun issue990MoveaIntoIndicatorArray() {
        assertEquals(
            listOf(
                "V1 110000",
                "V2 110000",
                "V3 001111",
                "V4 111010",
                "V5 101010",
                "V6 000000",
                "V7 111110",
                "V8 011111",
                "V9 100000",
                "VA 011011",
                "VC 011000",
                "VD 111100",
                "VE 111010",
                "VF 100000",
                "VG 1000",
                "VH 1010",
                "VI zz0000",
                "VJ zz1010",
                "VK 111000",
                "VL 101111",
                "VN 010111",
                "VO 000101",
                "VP 011110",
                "VQ 010000",
                "VR 1011",
                "VS 110000",
                "VT 0100",
                "VU 00121",
                "VW 101111",
                "VX 010100",
                "VY 010101",
                "VZ 110000",
                "W0 101010",
            ),
            "IBMI990".outputOf(),
        )
    }
}
