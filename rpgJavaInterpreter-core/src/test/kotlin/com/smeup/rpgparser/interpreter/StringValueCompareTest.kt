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

import java.nio.charset.Charset
import kotlin.random.Random
import kotlin.test.Test
import kotlin.test.assertEquals

/** [StringValue.compare] gives what encoding both strings and comparing the bytes gives, whatever the charset. */
class StringValueCompareTest {
    /** The comparison by encoding, as StringValue.compare computed it before its single-byte shortcut. */
    private fun byEncoding(
        a: String,
        b: String,
        charset: Charset,
        descend: Boolean,
    ): Int {
        if (a == b) return 0
        val s1 = String(a.toByteArray(charset), Charsets.ISO_8859_1)
        val s2 = String(b.toByteArray(charset), Charsets.ISO_8859_1)
        return if (descend) s2.compareTo(s1) else s1.compareTo(s2)
    }

    private fun randomString(random: Random): String {
        // Letters, digits, blanks, accented and unmappable characters, and now and then a surrogate pair
        val alphabet = "ABCabc019 .-àéüß€中\u0000ÿ"
        return buildString {
            repeat(random.nextInt(0, 6)) {
                if (random.nextInt(20) == 0) append("😀") else append(alphabet[random.nextInt(alphabet.length)])
            }
        }
    }

    @Test
    fun sameResultAsEncoding() {
        val random = Random(42)
        for (charset in listOf(Charset.forName("IBM037"), Charsets.ISO_8859_1, Charsets.UTF_8)) {
            repeat(20_000) {
                val a = randomString(random)
                val b = randomString(random)
                for (descend in listOf(false, true)) {
                    assertEquals(
                        byEncoding(a, b, charset, descend),
                        StringValue(a).compare(StringValue(b), charset, descend),
                        "'$a' vs '$b' in $charset, descend=$descend",
                    )
                }
            }
        }
    }

    /**
     * Strings with a common prefix, where the comparison skips equal characters: surrogate pairs and lone surrogates
     * in the prefix, at the first difference and in the tail of the longer string.
     */
    @Test
    fun sameResultAsEncodingWithCommonPrefix() {
        val random = Random(7)
        val pieces = listOf("A", "b", " ", "é", "€", "😀", "\uD83D", "\uDE00", "中")

        fun piece() = pieces[random.nextInt(pieces.size)]
        for (charset in listOf(Charset.forName("IBM037"), Charsets.ISO_8859_1, Charsets.UTF_8)) {
            repeat(20_000) {
                val prefix = buildString { repeat(random.nextInt(0, 4)) { append(piece()) } }
                val a = prefix + buildString { repeat(random.nextInt(0, 3)) { append(piece()) } }
                val b = prefix + buildString { repeat(random.nextInt(0, 3)) { append(piece()) } }
                assertEquals(
                    byEncoding(a, b, charset, false),
                    StringValue(a).compare(StringValue(b), charset),
                    "'$a' vs '$b' in $charset",
                )
            }
        }
    }
}
