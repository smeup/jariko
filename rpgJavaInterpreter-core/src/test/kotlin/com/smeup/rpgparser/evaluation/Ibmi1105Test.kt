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
 * Each test runs a program whose output was verified on a real IBM i (jariko issues 1105 and 1133).
 */
open class Ibmi1105Test : AbstractTest() {
    /** %INT (ids ending in a) and %INTH (ids ending in b) of decimal, integer and character values. */
    @Test
    fun issue1105IntAndInth() {
        assertEquals(
            listOf(
                "PAa [-3]",
                "PAb [-4]",
                "PBa [3]",
                "PBb [4]",
                "PCa [-3]",
                "PCb [-3]",
                "PDa [-3]",
                "PDb [-4]",
                "PEa [0]",
                "PEb [-1]",
                "PFa [0]",
                "PFb [1]",
                "PGa [-2]",
                "PGb [-3]",
                "PHa [0]",
                "PHb [0]",
                "ZAa [-3]",
                "ZAb [-4]",
                "LAa [-3]",
                "LAb [-4]",
                "LBa [3]",
                "LBb [4]",
                "XAa [-3]",
                "XAb [-4]",
                "XBa [-3]",
                "XBb [-4]",
                "BAa [-12345678901234567]",
                "BAb [-12345678901234568]",
                "BBa [12345678901234567]",
                "BBb [12345678901234567]",
                "BCa [-9007199254740993]",
                "BCb [-9007199254740993]",
                "OAa ERR",
                "OAb ERR",
                "OBa ERR",
                "OBb ERR",
                "IAa [-7]",
                "IAb [-7]",
                "IBa [7]",
                "IBb [7]",
                "ICa [-9000000000000000000]",
                "ICb [-9000000000000000000]",
                "IDa [65535]",
                "IDb [65535]",
                "IEa ERR",
                "IEb ERR",
                "IFa [-12]",
                "IFb [-12]",
                "IGa [-12]",
                "IGb [-12]",
                "IHa [8]",
                "IHb [8]",
                "IIa [-5]",
                "IIb [-5]",
                "IJa [10]",
                "IJb [10]",
                "IKa [-8]",
                "IKb [-8]",
                "ILa [7]",
                "ILb [7]",
                "SAa [-3]",
                "SAb [-4]",
                "SBa [-2]",
                "SBb [-3]",
                "SCa [-2]",
                "SCb [-3]",
            ),
            "IBMI1105".outputOf(),
        )
    }
}
