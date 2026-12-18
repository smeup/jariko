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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 922).
 */
open class Ibmi922Test : AbstractTest() {
    /**
     * The shorter string is padded with blanks before every comparison: <, <=, >, >=, IFxx, DOWxx, DOUxx, CABxx, COMP.
     * Fixed and varying, of different lengths, empty varying against blanks; a leading blank still counts.
     */
    @Test
    fun issue922StringsOfDifferentLengthsArePaddedWithBlanks() {
        assertEquals(
            listOf(
                "P1-EQ-LE-GE-IFEQ",
                "P2-EQ-LE-GE-IFEQ",
                "P3-EQ-LE-GE-IFEQ",
                "P4-EQ-LE-GE-IFEQ",
                "P5-EQ-LE-GE-IFEQ",
                "P6-NE-LT-LE-IFLT",
                "P7-NE-LT-LE-IFLT",
                "P8-EQ-LE-GE-IFEQ",
                "Q1-DOWEQ1-DOUNE3-COMPEQ",
                "Q7-DOWEQ0-DOUNE1-NOCAB-COMPLO",
                "LK-BIF2-BIFV2",
            ),
            "IBMI922".outputOf(),
        )
    }
}
