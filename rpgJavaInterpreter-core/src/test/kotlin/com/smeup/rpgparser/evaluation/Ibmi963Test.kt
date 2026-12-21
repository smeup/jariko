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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 963).
 */
open class Ibmi963Test : AbstractTest() {
    /**
     * %DEC(value:digits:decimals) has the digits and decimals asked for, whatever the value: the extra decimals are
     * truncated, the missing ones are zeros, and a value whose integer part does not fit in digits - decimals
     * positions is an error (status 00103, caught here by MONITOR). The first line of a case is %CHAR of the %DEC
     * itself, the second (n) is the value assigned to a 15,5 field. Cases: a numeric expression (D01, D02), a string
     * (D03, D04, D17, D18, D24), more decimals than the value has (D05, D06), no decimals (D07, D08, D17, D20), one
     * decimal (D09, D10), arithmetic on the result (D12), a value that just fits (D11, D19, D27), a value below 1 or zero (D25, D26, D28), and the errors (E01-E05).
     */
    @Test
    fun issue963DecHasTheDigitsAndDecimalsAsked() {
        assertEquals(
            listOf(
                "D01 3.08",
                "D01n 3.08000",
                "D02 -3.08",
                "D02n -3.08000",
                "D03 3.14",
                "D03n 3.14000",
                "D04 -3.14",
                "D04n -3.14000",
                "D05 2.500",
                "D05n 2.50000",
                "D06 5.00",
                "D06n 5.00000",
                "D07 3",
                "D07n 3.00000",
                "D08 -3",
                "D08n -3.00000",
                "D09 3.0",
                "D09n 3.00000",
                "D10 -12.3",
                "D10n -12.30000",
                "D11 12.34",
                "D11n 12.34000",
                "D12 3080.00",
                "D12n 3080.00000",
                "D17 3",
                "D17n 3.00000",
                "D18 3.1415",
                "D18n 3.14150",
                "D19 -12.34",
                "D19n -12.34000",
                "D20 5",
                "D20n 5.00000",
                "D24 3.14",
                "D24n 3.14000",
                "D25 .00",
                "D25n .00000",
                "D26 -.50",
                "D26n -.50000",
                "D27 99.99",
                "D27n 99.99000",
                "D28 .00",
                "D28n .00000",
                "E01 error",
                "E02 error",
                "E03 error",
                "E04 error",
                "E05 error",
            ),
            "IBMI963".outputOf(),
        )
    }
}
