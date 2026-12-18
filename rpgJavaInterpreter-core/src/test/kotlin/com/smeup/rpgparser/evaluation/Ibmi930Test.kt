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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 930).
 */
open class Ibmi930Test : AbstractTest() {
    /**
     * %EDITC and %EDITW of an expression use the precision IBM i gives its result: each line is
     * name-L<length of edit code Z>-<edit code 1>-<edit code Z>, for products, sums, differences, negations,
     * %ABS, and expressions of literals only.
     */
    @Test
    fun issue930EditOfAnExpressionKeepsItsPrecision() {
        assertEquals(
            listOf(
                "E1-L8-3,703.68-370368",
                "E2-L7-1,234.56-123456",
                "E3-L3-2.5-25",
                "E4-L8-1,234.56-123456",
                "E5-L10-3,086.400-3086400",
                "E6-L3-2.5-25",
                "E7-L7-1,234.56-123456",
                "E8-L8-1,232.06-123206",
                "E9-L8-1,237.06-123706",
                "E10-L6-6.25-625",
                "E11-L1-6-6",
                "E12-L2-2.5-25",
                "E13-L2-2.5-25",
                "E14-L9-3,701.18-370118",
                "E15-L9-617.280-617280",
                "E16-L3-10.0-100",
                "E17-L7-1,234.56-123456",
                "E18-L8-3,703.68-370368",
                "W1-  6",
            ),
            "IBMI930".outputOf(),
        )
    }
}
