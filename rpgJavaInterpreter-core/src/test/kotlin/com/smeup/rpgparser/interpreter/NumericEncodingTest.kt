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
import kotlin.random.Random
import kotlin.test.Test
import kotlin.test.assertEquals

/**
 * [encodeToZoned] and [encodeToPacked] compute the digits on longs when the value fits in one: they must give what
 * the BigDecimal computation gives, for any value, scale of the value and scale of the field.
 */
class NumericEncodingTest {
    /** The digits as the encoders computed them before the long shortcut. */
    private fun referenceDigits(
        value: BigDecimal,
        scale: Int,
    ) = value
        .abs()
        .movePointRight(scale)
        .toBigInteger()
        .toString()

    /** Zoned as before the shortcut: digits left padded with '0', the sign in the last digit, `}` for 0 (jariko #1115). */
    private fun referenceZoned(
        value: BigDecimal,
        digits: Int,
        scale: Int,
    ): String {
        val chars = referenceDigits(value, scale).padStart(digits, '0').toCharArray()
        if (value.signum() < 0) chars[chars.size - 1] = "}JKLMNOPQR"[chars[chars.size - 1] - '0']
        return String(chars)
    }

    private fun randomValue(random: Random): BigDecimal {
        val precision = random.nextInt(1, 25)
        val unscaled = BigInteger(precision * 4, java.util.Random(random.nextLong())).let { if (random.nextBoolean()) it.negate() else it }
        return BigDecimal(unscaled, random.nextInt(-3, 22))
    }

    @Test
    fun zonedAsBigDecimal() {
        val random = Random(17)
        repeat(50_000) {
            val value = randomValue(random)
            val scale = random.nextInt(0, 21)
            val digits = random.nextInt(1, 31)
            assertEquals(referenceZoned(value, digits, scale), encodeToZoned(value, digits, scale), "$value digits=$digits scale=$scale")
        }
    }

    /** Packed: the decoded value is the value truncated to the scale of the field, when it has room for it. */
    @Test
    fun packedAsBigDecimal() {
        val random = Random(23)
        repeat(50_000) {
            val value = randomValue(random)
            val scale = random.nextInt(0, 21)
            val digits = referenceDigits(value, scale).length + random.nextInt(0, 3)
            val expected = BigDecimal(BigInteger(referenceDigits(value, scale)), scale).let { if (value.signum() < 0) it.negate() else it }
            val decoded = decodeFromPacked(encodeToPacked(value, digits, scale), digits, scale)
            assertEquals(0, expected.compareTo(decoded), "$value digits=$digits scale=$scale: $decoded")
        }
    }
}
