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
 * Each test runs a program whose output was verified on a real IBM i (jariko issues 934 and 946).
 */
open class Ibmi934Test : AbstractTest() {
    /**
     * H lines: EVAL(H) rounds half up to the decimals of the target whatever the expression (variable, sum, product,
     * literal, negation, division), with zoned, packed and integer targets and with +=.
     * D lines: with +=, -=, *= a division is not cut to the decimals of the target before the operation.
     */
    @Test
    fun issues934And946EvalHalfAdjustAndCompoundDivision() {
        assertEquals(
            listOf(
                "H01--23.3",
                "H02-7.1",
                "H03-7.1",
                "H04-23.3",
                "H05--23.3",
                "H06-21.2",
                "H07--7.1",
                "H08-7.1",
                "H09-7.0",
                "H10-7",
                "H11-8",
                "H12--8",
                "H13--23.3",
                "H14-1.1",
                "H15--23.2",
                "D01-1.63",
                "D02-1.63",
                "D03-8.36",
                "D04--6.73",
                "D05-6.73",
                "D06-3.37",
                "D07--3.36",
                "D08-4.37",
                "D09-4.36",
            ),
            "IBMI934".outputOf(),
        )
    }
}
