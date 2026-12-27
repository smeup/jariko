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
 * %SUBST with a length of zero is an empty string, not the rest of the string (#1076).
 * The expected values are the output of IBMI1076 on IBM i V7R5.
 */
open class Ibmi1076Test : AbstractTest() {
    @Test
    fun issue1076SubstWithLengthZero() {
        val expected =
            listOf(
                "01 FIX L=0 [] 0",
                "02 VAR L=0 [] 0",
                "03 TO FIX []",
                "04 EXPR [] 0",
                "05 PACKED [] 0",
                "06 CONC []",
                "07 EQ BLANK",
                "09 LEN 1 [)] 1",
                "10 NO LEN [SchPar()]",
                "11 ARRAY [] 0",
                "12 DS FIELD [] 0",
                "13 DS [] 0",
                "14 LEN 0",
                "15 TRIM []",
                "16 SCAN 0",
                "17 START 1 [] 0",
                "18 LAST [] 0",
            )
        assertEquals(expected, "IBMI1076".outputOf().map { it.trimEnd() })
    }

    /** The functions that receive the empty string: a loop that never ends must fail, not stop the suite. */
    @Test(timeout = 60_000)
    fun issue1076EmptyStringAsArgument() {
        val expected =
            listOf(
                "01 TRIML [  1234ab  ]",
                "02 TRIMR [  1234ab  ]",
                "04 INT ERR",
                "05 INTH ERR",
                "06 DEC ERR",
                "07 REPLACE [xy]",
                "08 REPL 1 0 [xy]",
                "09 REPL BY [1567890]",
                "10 SCAN EMPTY ERR",
                "11 CHECK SRC [0]",
                "13 XLATE SRC []",
                "14 SCAN BOTH ERR",
                "16 CHECK CMP [1]",
                "21 INT BLANK ERR",
                "22 INT ABC ERR",
                "23 INTH ABC ERR",
                "24 INTH BLANK ERR",
                "25 INTH 1.5 [2]",
                "26 REPL SHORT [xyz]",
            )
        assertEquals(expected, "IBMI1076A".outputOf().map { it.trimEnd() })
    }
}
