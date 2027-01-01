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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1108).
 */
open class Ibmi1108Test : AbstractTest() {
    /** MOVEA(P) and MOVEA of a VARYING field into arrays. */
    @Test
    fun issue1108MoveaOfVarying() {
        assertEquals(
            listOf(
                "P1 [MNO/P  /   /   ]",
                "P2 [   /   /   /   ]",
                "P3 [ABC/DEF/GHI/J  ]",
                "P4 [ABC/DEF/GHI/JKL]",
                "P5 [zzz/MNO/P  /   ]",
                "P6 [zzz/zzz/zzz/ABC]",
                "P7 [MNO/P  /   /   ]",
                "P8 [QR /   /   /   ]",
                "P9 [ab / cd/efg/   ]",
                "PA [cd / g /   /   ]",
                "PB [hel/lo /   /   ]",
                "N1 [MNO/Pzz/zzz/zzz]",
                "N2 [zzz/zzz/zzz/zzz]",
                "N3 [ABC/DEF/GHI/Jzz]",
                "N4 [ABC/DEF/GHI/JKL]",
                "N5 [zzz/MNO/Pzz/zzz]",
                "N6 [zzz/zzz/zzz/ABC]",
                "N7 [MNO/P  /   / zz]",
                "N8 [QRz/zzz/zzz/zzz]",
                "N9 [ab / cd/efg/   ]",
                "NA [cd / g /  z/zzz]",
                "NB [hel/loz/zzz/zzz]",
            ),
            "IBMI1108".outputOf(),
        )
    }

    /** MOVEA starting past the end of the array. */
    @Test
    fun issue1108MoveaPastTheEnd() {
        assertEquals(
            listOf(
                "P5 ERR [zzz]",
                "P6 ERR [zzz]",
                "N5 ERR [zzz]",
                "N6 ERR [zzz]",
            ),
            "IBMI1108B".outputOf(),
        )
    }
}
