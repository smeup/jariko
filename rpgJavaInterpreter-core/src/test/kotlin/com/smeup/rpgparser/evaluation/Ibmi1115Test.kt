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
 * The sign of a zoned number in its last character (jariko #1115): x'D0' for a negative one that ends with 0, and the
 * positive signs x'C0' to x'C9'. x'D0' is shown as `*`, because its character depends on the CCSID.
 * IBMI1115.ibmi.txt is the output of the same program on IBM i V7R5, apart from trailing blanks. Three cases that ran
 * on IBM i are left out of the program, jariko differs there for other reasons:
 * - A19 and A23, a MOVE that leaves only zeros of a negative number: IBM i keeps the minus sign, x'D0';
 * - C05, SORTA of a zoned array of a data structure: jariko sorts its characters and not its values.
 */
open class Ibmi1115Test : AbstractTest() {
    @Test
    fun signInTheLastDigit() {
        val expected = javaClass.getResource("/IBMI1115.ibmi.txt")!!.readText().trimEnd()
        assertEquals(expected.lines(), "IBMI1115".outputOf())
    }

    /**
     * x'C0', the sign of a positive number that ends with 0, is `{` in Cp037, the code page of jariko. The IBM i program
     * writes it as a hexadecimal literal, which jariko does not decode: these are its results for the same bytes.
     */
    @Test
    fun positiveSignOnZero() {
        val source =
            listOf(
                "     D DS1             DS",
                "     D  Z30                           3S 0",
                "     D  C3                            3    OVERLAY(Z30)",
                "     D DS1B            DS",
                "     D  Z30B                          3S 0",
                "     D  C3B                           3    OVERLAY(Z30B)",
                "     D DS2             DS",
                "     D  Z52                           5S 2",
                "     D  C5                            5    OVERLAY(Z52)",
                "     D DS3             DS",
                "     D  Z10                           1S 0",
                "     D  C1                            1    OVERLAY(Z10)",
                "     D MSG             S             52",
                "     C                   EVAL      C3 = '12{'",
                "     C                   EVAL      MSG = %CHAR(Z30)",
                "     C     MSG           DSPLY",
                "     C                   EVAL      Z30B = Z30",
                "     C     C3B           DSPLY",
                "     C                   EVAL      C5 = '0012{'",
                "     C                   EVAL      MSG = %CHAR(Z52)",
                "     C     MSG           DSPLY",
                "     C                   EVAL      C1 = '{'",
                "     C                   EVAL      MSG = %CHAR(Z10)",
                "     C     MSG           DSPLY",
                "     C                   SETON                                        LR",
            ).joinToString("\n")
        assertEquals(listOf("120", "120", "1.20", "0"), source.outputOf())
    }
}
