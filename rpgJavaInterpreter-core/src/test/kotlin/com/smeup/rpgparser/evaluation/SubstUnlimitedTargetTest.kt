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
import com.smeup.rpgparser.interpreter.FeatureFlag
import org.junit.Test
import kotlin.test.assertEquals

/**
 * `EVAL %SUBST(S:start) = value` and `EVAL %SUBST(S:start:length) = value` with S an unlimited string (#1026).
 * Unlimited strings are an extension of jariko: the expected values are its own behaviour, NOT the output of an IBM i.
 * Without a length the value replaces the rest of the string, which grows or gets shorter, also from its end + 1.
 * *BLANKS, *ALL, *HIVAL and *LOVAL have no length of their own: they fill the characters that are there.
 */
open class SubstUnlimitedTargetTest : AbstractTest() {
    private val expected =
        listOf(
            "01 [HE12345]",
            "02 [ABC]",
            "03 [HELLOx]",
            "04 [HE1]",
            "05 [HE]",
            "06 [HELHELLO!]",
            "07 [HXYLO]",
            "08 [H1  O]",
            "09 [ABC]",
            "10 [HE12345]",
            "11 [HELLOx]",
            "12 [HXYLO]",
            "13 [ABC]",
            "14 [HE12345]",
            "15 [HELLOx]",
            "16 [HXYLO]",
            "17 [ABC]",
            "18 [HE12345]",
            "19 [HELLOx]",
            "20 [HXYLO]",
            "21 [HE1]",
            "22 [HE   ]",
            "23 [HELLO]",
            "24 [H   O]",
            "25 [HE0]",
            "26 [HELLO0]",
            "27 [H000O]",
            "28 [HE1]",
            "29 [HELLO1]",
            "30 [H111O]",
            "31 [HE0]",
            "32 [HELLO0]",
            "33 [H000O]",
            "34 [HExyx]",
            "35 [HELLO]",
            "36 [HxyxO]",
            "37 [HEx]",
            "38 [HEx]",
            "39 100 [HELLO]",
            "40 100 [HELLO]",
            "41 100 [HELLO]",
        )

    /** Variables, fields and array elements of type `0`. */
    @Test
    fun unlimitedType() {
        assertEquals(expected, "SUBSTUNL".outputOf().map { it.trimEnd() })
    }

    /** The same program with strings that are unlimited because of the feature flag. */
    @Test
    fun unlimitedByFeatureFlag() {
        val property = FeatureFlag.UnlimitedStringTypeFlag.getPropertyName()
        val previous = System.getProperty(property)
        System.setProperty(property, "on")
        try {
            assertEquals(expected, "SUBSTUNLF".outputOf().map { it.trimEnd() })
        } finally {
            if (previous == null) System.clearProperty(property) else System.setProperty(property, previous)
        }
    }
}
