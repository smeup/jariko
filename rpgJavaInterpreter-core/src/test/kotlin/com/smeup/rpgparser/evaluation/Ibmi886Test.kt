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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 886).
 */
open class Ibmi886Test : AbstractTest() {
    @Test
    fun issue886XfootOfNumericArraysWithoutDecimals() {
        assertEquals(
            listOf(
                "xfoot zoned 15",
                "%xfoot zoned 15",
                "%xfoot packed 12",
                "%xfoot int 9",
                "%xfoot uns 6",
                "%xfoot dec 3.75",
                "%xfoot empty 0",
                "xfoot neg -3",
            ),
            "IBMI886".outputOf(),
        )
    }
}
