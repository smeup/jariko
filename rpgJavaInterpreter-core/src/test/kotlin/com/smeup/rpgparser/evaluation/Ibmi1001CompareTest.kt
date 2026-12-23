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
 * The programs' output was verified on a real IBM i (jariko issue 1001): a figurative constant compared with a
 * character field has the length of the field.
 */
open class Ibmi1001CompareTest : AbstractTest() {
    @Test
    fun issue1001FieldsAndLookup() {
        val expected =
            listOf(
                "M11 YES",
                "M12 NO",
                "M13 NO",
                "M14 NO",
                "M15 YES",
                "M21 YES",
                "M22 NO",
                "M23 NO",
                "M24 NO",
                "M25 YES",
                "M31 YES",
                "M32 NO",
                "M33 NO",
                "M34 NO",
                "M35 YES",
                "M41 YES",
                "M42 NO",
                "M43 NO",
                "M44 NO",
                "M45 YES",
                "M51 NO",
                "M52 YES",
                "M53 NO",
                "M54 YES",
                "M55 NO",
                "M61 YES",
                "M62 NO",
                "M63 NO",
                "M64 NO",
                "M65 YES",
                "N11 0",
                "N12 2 found",
                "N21 0",
                "N22 2 found",
                "N31 2",
                "N32 2 found",
                "N41 0",
                "N42 2 found",
            )
        assertEquals(expected, "IBMI1001I".outputOf())
    }

    @Test
    fun issue1001EveryOperatorAndConstant() {
        val expected =
            listOf(
                "P11 NYYNYN-NYN",
                "P12 NYNYNY-NNY",
                "P13 NYNYNY-NNY",
                "P14 NYNYNY-NNY",
                "P15 NYNYNY-NNY",
                "P16 NYYNYN-NYN",
                "P17 NYNYNY-NNY",
                "P18 NYNYNY-NNY",
                "P21 YNNNYY-YNN",
                "P22 NYNYNY-NNY",
                "P23 NYNYNY-NNY",
                "P24 NYNYNY-NNY",
                "P25 NYNYNY-NNY",
                "P26 NYYNYN-NYN",
                "P27 NYNYNY-NNY",
                "P28 NYNYNY-NNY",
                "P31 NYYNYN-NYN",
                "P32 YNNNYY-YNN",
                "P33 NYYNYN-NYN",
                "P34 NYYNYN-NYN",
                "P35 NYNYNY-NNY",
                "P36 NYYNYN-NYN",
                "P37 NYNYNY-NNY",
                "P38 YNNNYY-YNN",
                "P41 NYYNYN-NYN",
                "P42 NYYNYN-NYN",
                "P43 NYYNYN-NYN",
                "P44 NYYNYN-NYN",
                "P45 NYNYNY-NNY",
                "P46 NYYNYN-NYN",
                "P47 YNNNYY-YNN",
                "P48 NYYNYN-NYN",
                "P51 NYYNYN-NYN",
                "P52 NYNYNY-NNY",
                "P53 NYNYNY-NNY",
                "P54 NYNYNY-NNY",
                "P55 NYNYNY-NNY",
                "P56 NYYNYN-NYN",
                "P57 NYNYNY-NNY",
                "P58 NYNYNY-NNY",
                "P61 NYNYNY-NNY",
                "P62 NYNYNY-NNY",
                "P63 NYNYNY-NNY",
                "P64 NYNYNY-NNY",
                "P65 NYNYNY-NNY",
                "P66 YNNNYY-YNN",
                "P67 NYNYNY-NNY",
                "P68 NYNYNY-NNY",
                "Q11 NYYNYN-NYN",
                "Q12 NYNYNY-NNY",
                "Q13 NYNYNY-NNY",
                "Q14 NYNYNY-NNY",
                "Q15 NYNYNY-NNY",
                "Q16 NYYNYN-NYN",
                "Q17 NYNYNY-NNY",
                "Q18 NYNYNY-NNY",
                "Q21 YNNNYY-YNN",
                "Q22 NYNYNY-NNY",
                "Q23 NYNYNY-NNY",
                "Q24 NYNYNY-NNY",
                "Q25 NYNYNY-NNY",
                "Q26 NYYNYN-NYN",
                "Q27 NYNYNY-NNY",
                "Q28 NYNYNY-NNY",
                "Q31 NYYNYN-NYN",
                "Q32 YNNNYY-YNN",
                "Q33 NYYNYN-NYN",
                "Q34 NYYNYN-NYN",
                "Q35 NYNYNY-NNY",
                "Q36 NYYNYN-NYN",
                "Q37 NYNYNY-NNY",
                "Q38 YNNNYY-YNN",
                "Q41 NYYNYN-NYN",
                "Q42 NYYNYN-NYN",
                "Q43 NYYNYN-NYN",
                "Q44 NYYNYN-NYN",
                "Q45 NYNYNY-NNY",
                "Q46 NYYNYN-NYN",
                "Q47 YNNNYY-YNN",
                "Q48 NYYNYN-NYN",
                "Q51 NYYNYN-NYN",
                "Q52 NYNYNY-NNY",
                "Q53 NYNYNY-NNY",
                "Q54 NYNYNY-NNY",
                "Q55 NYNYNY-NNY",
                "Q56 NYYNYN-NYN",
                "Q57 NYNYNY-NNY",
                "Q58 NYNYNY-NNY",
                "Q61 NYNYNY-NNY",
                "Q62 NYNYNY-NNY",
                "Q63 NYNYNY-NNY",
                "Q64 NYNYNY-NNY",
                "Q65 NYNYNY-NNY",
                "Q66 YNNNYY-YNN",
                "Q67 NYNYNY-NNY",
                "Q68 NYNYNY-NNY",
            )
        assertEquals(expected, "IBMI1001G".outputOf())
    }

    @Test
    fun issue1001LookupOfFigurativeConstants() {
        val expected =
            listOf(
                "R11 0",
                "R12 2 found",
                "R21 0",
                "R22 2 found",
                "S11 2",
                "S12 2 found",
                "S21 2",
                "S22 2 found",
                "S31 2",
                "S32 2 found",
                "S41 2",
                "S42 2 found",
                "S51 2",
                "S52 2 found",
                "S61 2",
                "S62 2 found",
                "S71 2",
                "S72 2 found",
            )
        assertEquals(expected, "IBMI1001H".outputOf())
    }

    @Test
    fun issue1001LookupOnSortedArrays() {
        val expected =
            listOf(
                "T11  1 0 1 2 1",
                "T21  4 3 4 5 4",
                "T31  3 2 3 4 3",
                "T41  5 4 5 0 5",
                "T51  4 3 4 5 4",
                "T61  0 5 5 0 0",
                "T71  0 0 0 1 1",
                "U11  5 0 5 4 5",
                "U21  2 3 2 1 2",
                "U31  3 4 3 2 3",
                "U41  1 2 1 0 1",
                "U51  2 3 2 1 2",
                "U61  0 1 1 0 0",
                "U71  0 0 0 5 5",
            )
        assertEquals(expected, "IBMI1001J".outputOf())
    }

    @Test
    fun issue1001LookupOfEmptyElementsInSortedArrays() {
        val expected =
            listOf(
                "V11  1 0 1 2 1 op 1",
                "V12  0 4 4 5 5 op 1",
                "V13  0 3 3 4 4 op 1",
                "V14  0 5 5 0 0 op 1",
                "V15  0 4 4 5 5 op 1",
                "V16  0 5 5 0 0 op 1",
                "V17  0 0 0 1 1 op 1",
                "W11  5 0 5 4 5 op 5",
                "W12  0 2 2 1 1 op 2",
                "W13  0 3 3 2 2 op 3",
                "W14  0 1 1 0 0 op 1",
                "W15  0 2 2 1 1 op 2",
                "W16  0 1 1 0 0 op 5",
                "W17  0 0 0 5 5 op 5",
                "V22  0 4 4 5 5 op 1",
                "V23  0 3 3 4 4 op 1",
                "V24  0 5 5 0 0 op 1",
                "V25  0 4 4 5 5 op 1",
                "V26  0 5 5 0 0 op 1",
                "V27  0 0 0 1 1 op 1",
                "W22  0 2 2 1 1 op 2",
                "W23  0 3 3 2 2 op 3",
                "W24  0 1 1 0 0 op 1",
                "W25  0 2 2 1 1 op 2",
                "W26  0 1 1 0 0 op 4",
                "W27  0 0 0 5 5 op 4",
            )
        assertEquals(expected, "IBMI1001K".outputOf())
    }

    @Test
    fun issue1001LookupOfShortVaryingElements() {
        val expected =
            listOf(
                "X11 0",
                "X21 0 op 2",
                "X31 3 op 1",
                "X41 0 op 4",
                "X51 0 op 2",
                "X61 0",
                "X71 0",
                "Y11 0",
                "Y21 0 op 3",
                "Y31 2 op 1",
                "Y41 0 op 4",
                "Y51 0 op 3",
                "Y61 0",
                "Y71 0",
            )
        assertEquals(expected, "IBMI1001L".outputOf())
    }
}
