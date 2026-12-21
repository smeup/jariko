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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 895).
 */
open class Ibmi895Test : AbstractTest() {
    /**
     * Numbers are compared by value, whatever their type: an integer (zoned, packed, integer, unsigned or binary with
     * 0 decimals, or an integer literal) against a decimal one is not compared by its integer part. Each line is the
     * result of the six comparisons of a pair: E is =, N is <>, L is <, l is <=, G is >, g is >=. %LOOKUP of an
     * integer in a decimal array, and of a decimal in an integer array (also sorted ASCEND and DESCEND ones), looks for
     * the same value. The fixed-format operations IFEQ, IFNE, IFLT, IFLE, IFGT, IFGE (F01-F03), COMP (F04-F06), CASEQ (F07)
     * and CABEQ (F08) compare by value too.
     */
    @Test
    fun issue895IntegerAndDecimalAreComparedByValue() {
        assertEquals(
            listOf(
                "C01:NLl",
                "C02:NLl",
                "C03:NLl",
                "C04:NLl",
                "C05:NLl",
                "C06:NLl",
                "C07:NGg",
                "C08:NGg",
                "C09:NLl",
                "C10:NGg",
                "C11:NGg",
                "C12:NLl",
                "C13:Elg",
                "C14:NGg",
                "C15:NLl",
                "C16:NLl",
                "C17:NLl",
                "C18:NLl",
                "L01:3",
                "L02:0",
                "L03:3",
                "L04:3",
                "L05:0",
                "L06:2",
                "L07:0",
                "L08:3",
                "L09:0",
                "L10:3",
                "F01:NLl",
                "F02:NGg",
                "F03:NGg",
                "F04:L",
                "F05:H",
                "F06:H",
                "F07:",
                "F08:N",
            ),
            "IBMI895".outputOf(),
        )
    }
}
