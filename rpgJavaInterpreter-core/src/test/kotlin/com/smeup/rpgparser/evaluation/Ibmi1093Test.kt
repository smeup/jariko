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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1093).
 */
open class Ibmi1093Test : AbstractTest() {
    /** %DECH. */
    @Test
    fun issue1093DecHalfAdjust() {
        assertEquals(
            listOf(
                "H1 [2.35]",
                "H2 [-2.35]",
                "H3 [2.34]",
                "H4 [3]",
                "H5 [-3]",
                "H6 [.01]",
                "H7 [.00]",
                "H8 [2.3457]",
                "H9 [-2.346]",
                "HA [-7.00]",
                "HB [12]",
                "HD [7.0]",
                "O1 00103",
                "O2 [999]",
                "O3 00103",
                "O4 00103",
                "S1 [12.35]",
                "S2 [-12.35]",
                "S3 [-12.35]",
                "S4 [12.50]",
                "S5 [12.35]",
                "S6 [.50]",
                "S7 00105",
                "S8 00105",
                "S9 [2.00]",
                "SA 00105",
                "W1 [0000235]",
                "W2 [7]",
                "W4 [00235]",
                "W8 [     2.35 ]",
                "W9 [2.350]",
                "WA [2.352.35]",
                "WB [2.346]",
                "WC [9]",
                "WD [5]",
                "WG [0000002]",
                "X1 345",
            ),
            "IBMI1093".outputOf(),
        )
    }
}
