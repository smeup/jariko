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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 929).
 */
open class Ibmi929Test : AbstractTest() {
    /**
     * SCAN and %SCAN of an empty search string are status 00100 and leave the result as it is;
     * with the error indicator (73-74) SCAN sets it on instead. An empty string to search into is not found (0).
     * %TRIM of blanks is an empty search string too; the %SCAN on the right of OR/AND is not evaluated when the left decides.
     */
    @Test(timeout = 60_000)
    fun issue929ScanOfAnEmptySearchStringIsStatus00100() {
        assertEquals(
            listOf(
                "S1-E100-P9-0",
                "S2-E100-P9-0",
                "S3-E100-P9-0",
                "S4-P0-0",
                "S5-E100-P9-0",
                "B1-E100-P9-0",
                "B2-E100-P9-0",
                "B3-P0",
                "B4-E100-P9-0",
                "T1-E100-P9-0",
                "T2-T-OK",
                "T3-F-OK",
                "T4-E100-P9-0",
                "T5-E100-P9-0",
                "S6-P9-01",
            ),
            "IBMI929".outputOf(),
        )
    }
}
