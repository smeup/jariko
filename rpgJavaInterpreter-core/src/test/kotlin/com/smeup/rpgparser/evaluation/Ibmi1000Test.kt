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
 * CLEAR of a data structure sets every subfield to the default value of its type (jariko #1000).
 * The expected lines are the output of the same program on IBM i V7R5.
 */
open class Ibmi1000Test : AbstractTest() {
    @Test
    fun clearOfDataStructureSubfields() {
        val expected =
            listOf(
                "A01 [   000000]",
                "D01 [    00  ]",
                "D02 [        ]",
                "D03 [  0000  ]",
                "D04 [    ]",
                "D05 [ 0  ]",
                "D06 [0000]",
                "D07 [ 00 ]",
                "D08 [    ]",
                "D09 [        ]",
                "D12 [    ]",
                "D13 [      ]",
                "D16 [    0]",
                "D17 [00      ]",
                "D18 [      ]",
                "D19 [    ]",
                "D20 [0000  ]",
                "N01 [.00]",
                "N02 [0]",
                "N03 [0]",
                "N04 [0]",
                "N05 [.00]",
                "N06 [0]",
                "E05 [  0]",
                "E06 [zz1]",
                "F03 [101]",
                "F02 [000]",
            )
        assertEquals(expected, "IBMI1000".outputOf().map { it.trimEnd() })
    }
}
