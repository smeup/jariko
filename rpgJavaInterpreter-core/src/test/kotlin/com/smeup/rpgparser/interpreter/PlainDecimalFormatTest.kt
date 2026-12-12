/*
 * Copyright 2019 Sme.UP S.p.A.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     https://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package com.smeup.rpgparser.interpreter

import java.math.BigDecimal
import java.math.BigInteger
import java.text.DecimalFormat
import java.text.DecimalFormatSymbols
import java.util.Locale
import kotlin.random.Random
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertNull

/** [plainDecimalFormat] gives what the DecimalFormat used by %EDITC gives, or null when it cannot. */
class PlainDecimalFormatTest {
    private fun reference(
        value: BigDecimal,
        decimals: Int,
        locale: Locale,
    ): String {
        val pattern = if (decimals == 0) "#" else "#." + "0".repeat(decimals)
        return DecimalFormat(pattern, DecimalFormatSymbols(locale)).format(value.abs())
    }

    @Test
    fun sameAsDecimalFormat() {
        val random = Random(31)
        repeat(50_000) {
            val decimals = random.nextInt(0, 19)
            val precision = random.nextInt(1, 19)
            val bits = BigInteger(precision * 3, java.util.Random(random.nextLong())).let { if (random.nextBoolean()) it.negate() else it }
            val value = BigDecimal(bits, decimals)
            if (value.precision() > 18) return@repeat
            assertEquals(reference(value, decimals, Locale.US), plainDecimalFormat(value, decimals, '.'), "$value decimals=$decimals")
            assertEquals(reference(value, decimals, Locale.ITALY), plainDecimalFormat(value, decimals, ','), "$value decimals=$decimals")
        }
    }

    @Test
    fun zeroAndSmallValues() {
        for (v in listOf("0", "0.00", "0.50", "-0.05", "7", "-12.30", "100.00")) {
            val value = BigDecimal(v)
            assertEquals(reference(value, value.scale(), Locale.US), plainDecimalFormat(value, value.scale(), '.'), v)
        }
    }

    /** DecimalFormat rounds a value with more decimals: that case is left to it. */
    @Test
    fun otherScaleIsLeftToDecimalFormat() {
        assertNull(plainDecimalFormat(BigDecimal("1.235"), 2, '.'))
        assertNull(plainDecimalFormat(BigDecimal("1.2"), 2, '.'))
        assertNull(plainDecimalFormat(BigDecimal("1234567890123456789"), 0, '.'))
    }
}
