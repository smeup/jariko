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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1109).
 */
open class Ibmi1109Test : AbstractTest() {
    /** MOVEA from the indicators, and into a VARYING field. */
    @Test
    fun issue1109MoveaOfIndicators() {
        assertEquals(
            listOf(
                "C1 [11011]",
                "C2 [101]",
                "C3 [101zz]",
                "C4 [101  ]",
                "C5 [10000/00101]",
                "C6 [011/000]",
                "C7 [101/   ]",
                "C8 [zzz/110/110]",
                "C9 [11011000]",
                "CA [1       ]",
                "CB [1101100]",
                "CC [11011000]",
                "CG [1101100]",
                "CJ [ABCDEFG]",
                "CK [AB]",
                "CL [ABCDEFGHI ]",
                "CM [1      ]",
                "CN []",
                "CO [GHI    ]",
            ),
            "IBMI1109".outputOf(),
        )
    }

    /** MOVEA from one indicator, from a wrong index, and into a data structure with (P). */
    @Test
    fun issue1109SingleIndicatorAndBadIndex() {
        assertEquals(
            listOf(
                "S1 [1zzzzz]",
                "S2 [1     ]",
                "S3 [1zzzzz]",
                "S4 ERR [zzzzz]",
                "S5 ERR [zzzzz]",
                "S6 [01zzz]",
                "D1 [1       ]",
                "D2 [DEFGHIzz]",
                "D3 [GHI     ]",
            ),
            "IBMI1109B".outputOf(),
        )
    }
}
