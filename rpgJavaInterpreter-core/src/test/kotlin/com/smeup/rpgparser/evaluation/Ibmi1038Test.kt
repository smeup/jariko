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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1038).
 */
open class Ibmi1038Test : AbstractTest() {
    /** %TRIM (ids ending in b), %TRIML (l) and %TRIMR (r), with and without the characters to trim. */
    @Test
    fun issue1038TrimCharacters() {
        assertEquals(
            listOf(
                "Ab [a!b/3]",
                "Al [a!b!/4]",
                "Ar [a!b/3]",
                "Bb [Hello worl/10]",
                "Bl [Hello world!/12]",
                "Br [Hello worl/10]",
                "Cb [a/1]",
                "Cl [axx/3]",
                "Cr [xxa/3]",
                "Db [a*b/3]",
                "Dl [a*b**/5]",
                "Dr [**a*b/5]",
                "Eb [a/1]",
                "El [a-* /4]",
                "Er [ *-a/4]",
                "Fb [/0]",
                "Fl [/0]",
                "Fr [/0]",
                "Gb [c/1]",
                "Gl [cba/3]",
                "Gr [abc/3]",
                "Hb [c/1]",
                "Hl [cba/3]",
                "Hr [abc/3]",
                "Ib [abc/3]",
                "Il [abc/3]",
                "Ir [abc/3]",
                "Jb [AxaA/4]",
                "Jl [AxaA/4]",
                "Jr [aAxaA/5]",
                "Kb [  x  /5]",
                "Kl [  x  /5]",
                "Kr [  x  /5]",
                "Lb [  /2]",
                "Ll [  x/3]",
                "Lr [xx  /4]",
                "Mb [/0]",
                "Ml [/0]",
                "Mr [/0]",
                "Nb [X/1]",
                "Nl [Xaa/3]",
                "Nr [aaX/3]",
                "Ob [1.50/4]",
                "Ol [1.50\$/5]",
                "Or [\$\$1.50/6]",
                "Pb [ a /3]",
                "Pl [ a /3]",
                "Pr [ a /3]",
                "Qb [/0]",
                "Ql [/0]",
                "Qr [/0]",
                "Sb [/0]",
                "Sl [/0]",
                "Sr [/0]",
                "Tb [a-b---    /10]",
                "Tl [a-b---    /10]",
                "Tr [a-b---    /10]",
                "Ub [a-b/3]",
                "Ul [a-b---    /10]",
                "Ur [a-b/3]",
                "Wb [123/3]",
                "Wl [12300  /7]",
                "Wr [000123/6]",
                "Xb [a/1]",
                "Xl [a**  /5]",
                "Xr [  **a/5]",
                "Yb [a/1]",
                "Yl [a**  /5]",
                "Yr [  **a/5]",
                "Zb [x/1]",
                "Zl [x  /3]",
                "Zr [  x/3]",
                "AAb [/0]",
                "AAl [/0]",
                "AAr [/0]",
                "ABb [/0]",
                "ABl [/0]",
                "ABr [/0]",
                "ACb [x  y/4]",
                "ACl [x  y    /8]",
                "ACr [  x  y/6]",
                "ADb [a/1]",
                "ADl [a../3]",
                "ADr [..a/3]",
                "AEb [z/1]",
                "AEl [z   /4]",
                "AEr [--z/3]",
                "AFb [a/1]",
                "AFl [a00   /6]",
                "AFr [00a/3]",
                "AGb [b/1]",
                "AGl [b0  /4]",
                "AGr [00b/3]",
                "AHb [a/1]",
                "AHl [ayx/3]",
                "AHr [yxa/3]",
                "CT2b [\ta\t/3]",
                "CT2l [\ta\t/3]",
                "CT2r [\ta\t/3]",
            ),
            "IBMI1038".outputOf(),
        )
    }
}
