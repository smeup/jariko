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
import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.interpreter.FeatureFlag
import org.junit.Test
import kotlin.test.assertEquals

/**
 * Half adjust (H) on Z-ADD, Z-SUB, ADD and SUB (jariko #1085).
 * The expected lines (IBMI1085*.expected.txt) are the output of the same programs on IBM i V7R5, apart from trailing
 * blanks, which the IBM i capture does not keep.
 */
open class Ibmi1085Test : AbstractTest() {
    /** Z-ADD(H) and Z-SUB(H) into every numeric type: half up, away from zero; a negative number is refused by an U field. */
    @Test
    fun zaddAndZsubIntoEveryNumericType() = assertEquals(expectedOf("IBMI1085"), linesOf("IBMI1085"))

    /** With (H) ZAddLegacyFlag makes no difference: the result is the one of IBM i. */
    @Test
    fun zaddAndZsubIntoEveryNumericTypeWithLegacyZAdd() {
        val configuration = Configuration()
        val flags = configuration.jarikoCallback.featureFlagIsOn
        configuration.jarikoCallback.featureFlagIsOn = { it == FeatureFlag.ZAddLegacyFlag || flags(it) }
        assertEquals(expectedOf("IBMI1085"), linesOf("IBMI1085", configuration))
    }

    /** ADD(H) and SUB(H), factor 1 present and absent: the exact result is rounded, not the factors. */
    @Test
    fun addAndSubIntoEveryNumericType() = assertEquals(expectedOf("IBMI1085B"), linesOf("IBMI1085B"))

    /**
     * Rounding that carries into an overflow (the high-order digits are lost, an integer field refuses it), decimals of
     * the result, literals, big numbers. The cases from 154 also set resulting indicators, which jariko does not
     * set, with or without (H): only the value, the first number in the brackets, is compared.
     */
    @Test
    fun overflowDecimalsAndLiterals() =
        assertEquals(expectedOf("IBMI1085C").map(::withoutIndicators), linesOf("IBMI1085C").map(::withoutIndicators))

    /** Array elements, data structure fields, DS.FIELD, occurrences and whole arrays. */
    @Test
    fun elementsFieldsAndWholeArrays() = assertEquals(expectedOf("IBMI1085D"), linesOf("IBMI1085D"))

    private fun withoutIndicators(line: String) = if (" IND " in line) line.replace(Regex(" [01] [01] [01]]$"), "]") else line

    private fun linesOf(
        program: String,
        configuration: Configuration = Configuration(),
    ) = program.outputOf(configuration = configuration).map { it.trimEnd() }

    private fun expectedOf(program: String) =
        Ibmi1085Test::class.java
            .getResource("/$program.expected.txt")!!
            .readText()
            .trimEnd()
            .lines()
}

/** The same programs loaded from their serialized AST: (H) is kept there. */
class Ibmi1085CompiledTest : Ibmi1085Test() {
    override fun useCompiledVersion() = true
}
