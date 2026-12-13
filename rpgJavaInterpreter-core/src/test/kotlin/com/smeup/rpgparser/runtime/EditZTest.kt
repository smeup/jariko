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

package com.smeup.rpgparser.runtime

import com.smeup.rpgparser.interpreter.DecEdit
import com.smeup.rpgparser.interpreter.DecimalValue
import com.smeup.rpgparser.interpreter.NumberType
import com.smeup.rpgparser.interpreter.formatAs
import java.math.BigDecimal
import kotlin.random.Random
import kotlin.test.Test
import kotlin.test.assertEquals

/** The native %EDITC with Z of integers gives what the old runtime gives. */
class EditZTest {
    @Test
    fun sameAsTheOldRuntime() {
        val random = Random(42)
        for (decedit in listOf(DecEdit.DOT, DecEdit.COMMA)) {
            for (digits in 1..18) {
                val max = "9".repeat(digits).toLong()
                val values = listOf(0L, 1L, -1L, 10L, -10L, max, -max) + List(200) { random.nextLong(-max, max + 1) }
                for (v in values) {
                    val type = NumberType(digits, 0)
                    val old = DecimalValue(BigDecimal.valueOf(v)).formatAs("Z", type, decedit).value
                    assertEquals(old, editZ(v, digits), "$v with $digits digits, $decedit")
                }
            }
        }
    }
}
