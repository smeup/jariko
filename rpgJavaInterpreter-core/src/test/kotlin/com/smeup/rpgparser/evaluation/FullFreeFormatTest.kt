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
import com.smeup.rpgparser.parsing.facade.SourceReferenceType
import org.junit.Test

/**
 * Fully free-format sources (`**FREE` in the first line) are not supported: they must be rejected with a parse error
 * instead of producing an empty program (jariko issue 828).
 */
open class FullFreeFormatTest : AbstractTest() {
    @Test
    fun fullFreeSourceIsRejected() {
        executePgmCallBackTest(
            pgm = "FULLFREE01",
            sourceReferenceType = SourceReferenceType.Program,
            sourceId = "FULLFREE01",
            expected = mapOf(1 to FULL_FREE_NOT_SUPPORTED),
        )
    }

    @Test
    fun fullFreeSourceInLowercaseIsRejected() {
        executePgmCallBackTest(
            pgm = "FULLFREE02",
            sourceReferenceType = SourceReferenceType.Program,
            sourceId = "FULLFREE02",
            expected = mapOf(1 to FULL_FREE_NOT_SUPPORTED),
        )
    }

    private companion object {
        const val FULL_FREE_NOT_SUPPORTED = "Fully free-format sources (**FREE) are not supported"
    }
}
