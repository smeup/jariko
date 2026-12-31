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
 * Figurative constants assigned to a whole data structure fill all its bytes (jariko #1039).
 * The expected lines are the output of the same program on IBM i V7R5.
 */
open class Ibmi1039Test : AbstractTest() {
    @Test
    fun figurativeConstantIntoDataStructure() {
        val expected =
            listOf(
                "EV-Z [00000]",
                "MR-Z [00000]",
                "MRP-Z [00000]",
                "ML-Z [00000]",
                "MLP-Z [00000]",
                "EV-A7 [77777]",
                "MR-A7 [77777]",
                "MRP-A7 [77777]",
                "ML-A7 [77777]",
                "MLP-A7 [77777]",
                "EV-AB [ababa]",
                "MR-AB [ababa]",
                "MRP-AB [ababa]",
                "ML-AB [ababa]",
                "MLP-AB [ababa]",
                "EV-ON [11111]",
                "MR-ON [11111]",
                "MRP-ON [11111]",
                "ML-ON [11111]",
                "MLP-ON [11111]",
                "EV-OF [00000]",
                "MR-OF [00000]",
                "MRP-OF [00000]",
                "ML-OF [00000]",
                "MLP-OF [00000]",
                "EV-BL [     ]",
                "MR-BL [     ]",
                "MRP-BL [     ]",
                "ML-BL [     ]",
                "MLP-BL [     ]",
                "I1 [00000]",
                "I2 [x00000]",
                "I3 [0]",
                "I4 [77777]",
                "I5 [777]",
                "MZ [00000]",
                "MZ-MZ [0]",
                "MZ-MN [0]",
                "MA7 [77777]",
                "MA7-MZ [777]",
                "MA1 [11111]",
                "MA1-MZ [111]",
                "MA1-MN [1]",
                "OZ [000000]",
                "OZ-OB [000]",
                "GZ [00000000]",
                "GZ-GB [00]",
                "CZ-1 [000]",
                "CZ-2 [qqq]",
                "DZ [qqqq0000qqqq]",
                "OAB [abcabc]",
                "OAB-OB [abc]",
                "GAB [abcabcab]",
                "GAB-GB [ab]",
                "CAB-1 [abc]",
                "CAB-2 [qqq]",
                "DAB [qqqqabcaqqqq]",
                "VZ-VB [00]",
                "VAB-VB [ba]",
            )
        assertEquals(expected, "IBMI1039".outputOf().map { it.trimEnd() })
    }

    @Test
    fun figurativeConstantIntoTheCurrentOccurrence() {
        val expected =
            listOf(
                "BLE-cur [   ]",
                "BLE-2 [qqq]",
                "BLE-1 [ppp]",
                "BLR-cur [   ]",
                "BLR-2 [qqq]",
                "BLR-1 [ppp]",
                "BLL-cur [   ]",
                "BLL-2 [qqq]",
                "BLL-1 [ppp]",
                "HIE-cur Y",
                "HIE-2 [qqq]",
                "HIE-1 [ppp]",
                "HIR-cur Y",
                "HIR-2 [qqq]",
                "HIR-1 [ppp]",
                "HIL-cur Y",
                "HIL-2 [qqq]",
                "HIL-1 [ppp]",
                "LOE-cur Y",
                "LOE-2 [qqq]",
                "LOE-1 [ppp]",
                "LOR-cur Y",
                "LOR-2 [qqq]",
                "LOR-1 [ppp]",
                "LOL-cur Y",
                "LOL-2 [qqq]",
                "LOL-1 [ppp]",
            )
        assertEquals(expected, "IBMI1039B".outputOf().map { it.trimEnd() })
    }
}
