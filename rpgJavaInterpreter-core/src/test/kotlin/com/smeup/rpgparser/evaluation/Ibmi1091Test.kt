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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1091).
 */
open class Ibmi1091Test : AbstractTest() {
    /** %SCANRPL. */
    @Test
    fun issue1091ScanReplace() {
        assertEquals(
            listOf(
                "S1 [bxxnxxnxx/9]",
                "S2 [bnn/3]",
                "S3 [banona/6]",
                "S4 [banana/6]",
                "S5 [bb/2]",
                "S6 [ba/2]",
                "S7 [aabaa/5]",
                "S8 [bonono    /10]",
                "S9 [banana____/10]",
                "SA [banono/6]",
                "SB [baXna/5]",
                "SC [banana/6]",
                "SD [banXa/5]",
                "SE [/0]",
                "SF [banana/6]",
                "SG [banana/6]",
                "SH [banana/6]",
                "SI [banano  /8]",
                "SJ [ba  na  na  /12]",
                "SK [/0]",
                "SL [bANana/6]",
                "SM [bxxnx]",
                "SN [zxxxnxxxnxxx/12]",
                "SO [b n n|/6]",
                "SP [xnxxxx/6]",
                "SQ [bynyny/6]",
                "SR yes",
                "SS 9",
                "E1 00100",
                "E2 00100",
                "E3 [banano]",
                "E4 00100",
                "E5 [banono]",
                "E6 00100",
                "E7 00100",
                "E8 []",
                "E9 00100",
                "EA 00100",
                "EB 00100",
                "EC 00100",
            ),
            "IBMI1091".outputOf(),
        )
    }
}
