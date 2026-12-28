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
 * A parameter of the *ENTRY PLIST defined with *LIKE DEFINE receives the value passed by the caller (#1079).
 * The expected values are the output of IBMI1079 on IBM i V7R5.
 */
open class Ibmi1079Test : AbstractTest() {
    @Test
    fun issue1079EntryParameterDefinedWithLikeDefine() {
        val expected =
            listOf(
                "EPA 1 [LIS1/POS] BACK",
                "EPA 2 [LIS2/POS] BACK",
                "EPB 1 [LIS1/POS] BACK",
                "EPB 2 [LIS2/POS] BACK",
                "EPC 1 [LIS1/POS] BACK",
                "EPC 2 [LIS2/POS] BACK",
                "EPD 1 [LIS1/POS] BACK",
                "EPD 2 [LIS2/POS] BACK",
                "EPE 1 1.25/-2.50/7/cd   /cd   /arr",
                "EPN 2.25/-3.50/8",
                "EPV cd   /arr",
                "EPE 2 2.25/-3.50/8/cd   /cd   /arr",
                "EPN 3.25/-4.50/9",
                "EPV cd   /arr",
                "EPE 3 3.25/-4.50/9/cd   /cd   /arr",
                "EPN 4.25/-5.50/10",
                "EPV cd   /arr",
            )
        assertEquals(expected, "IBMI1079".outputOf().map { it.trimEnd() })
    }
}
