package com.smeup.rpgparser.interpreter

import java.math.BigDecimal
import java.util.Random
import kotlin.test.Test
import kotlin.test.assertEquals

class EncodeToZonedTest {
    /**
     * The implementation before the optimization: [encodeToZoned] must give the same result, but for the last digit of a
     * negative value that ends with 0, x'D0' on IBM i (jariko #1115).
     */
    private fun reference(
        inValue: BigDecimal,
        digits: Int,
        scale: Int,
    ): String {
        val inChars =
            inValue
                .abs()
                .movePointRight(scale)
                .toBigInteger()
                .toString()
                .toCharArray()
        val buffer = IntArray(inChars.size)
        val sign = inValue.signum()
        inChars.forEachIndexed { index, char -> buffer[index] = char.code }
        if (sign < 0) {
            val last = buffer[inChars.size - 1] - 0x030
            buffer[inChars.size - 1] = if (last == 0) '}'.code else last + 0x0049
        }
        var s = ""
        buffer.forEach { byte -> s += byte.toChar() }
        return s.padStart(digits, '0')
    }

    @Test
    fun sameResultAsTheReferenceImplementation() {
        val random = Random(42)
        val values = "0 0.000000 1 -1 5 -5 11473.3 -2294.67 9178.63 -0.000001 0.000001".split(" ").toMutableList()
        val digitsOf = { n: Int -> (1..n).joinToString("") { random.nextInt(10).toString() } }
        repeat(2000) {
            val sign = if (random.nextBoolean()) "-" else ""
            val integerPart = digitsOf(random.nextInt(15)).ifEmpty { "0" }
            val decimalPart = digitsOf(random.nextInt(7)).ifEmpty { "0" }
            values.add("$sign$integerPart.$decimalPart")
        }
        listOf(Pair(21, 6), Pair(15, 2), Pair(9, 0), Pair(5, 2), Pair(3, 0)).forEach { (digits, scale) ->
            values.forEach {
                val value = BigDecimal(it)
                assertEquals(
                    reference(value, digits, scale),
                    encodeToZoned(value, digits, scale),
                    "value=$it digits=$digits scale=$scale",
                )
            }
        }
    }
}
