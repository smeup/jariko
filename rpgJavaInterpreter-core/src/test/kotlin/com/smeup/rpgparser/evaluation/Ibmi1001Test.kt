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
 * The programs' output was verified on a real IBM i (jariko issue 1001): MOVE and MOVEL of a figurative constant
 * into a varying field keep its current length, and an empty varying field is equal to every figurative constant.
 */
open class Ibmi1001Test : AbstractTest() {
    @Test
    fun issue1001FigurativeConstantsIntoVarying() {
        val expected =
            listOf(
                "C01 2 [  ]",
                "C02 2 [00]",
                "C03 2 [kk]",
                "C04 2 [xy]",
                "C05 2 EQ",
                "C06 2 EQ",
                "C07 2 [  ]",
                "C08 2 [00]",
                "C09 2 [kk]",
                "C10 2 [xy]",
                "C11 2 EQ",
                "C12 2 EQ",
                "C13 0 []",
                "C14 0 []",
                "C15 0 []",
                "C16 0 []",
                "C17 0 EQ",
                "C18 0 EQ",
                "C19 0 []",
                "C20 0 []",
                "C21 0 []",
                "C22 0 []",
                "C23 0 EQ",
                "C24 0 EQ",
                "C25 6 [      ]",
                "C26 6 [000000]",
                "C27 6 [kkkkkk]",
                "C28 6 [xyzxyz]",
                "C29 6 EQ",
                "C30 6 EQ",
                "C31 6 [      ]",
                "C32 6 [000000]",
                "C33 6 [kkkkkk]",
                "C34 6 [xyzxyz]",
                "C35 6 EQ",
                "C36 6 EQ",
                "C37 2 [99]",
                "C38 2 [  ]",
                "C39 0 []",
                "C40 0 []",
                "C41 2 [99]",
                "C42 2 [  ]",
                "C43 0 []",
                "C44 0 []",
                "C45 5 [xyzxy]",
                "C46 5 [xyzxy]",
                "C47 2 [kk]",
                "ZZ",
                "C48 2 [kk]",
                "C49 0 []",
                "ZZ",
                "C50 0 []",
                "C51 2 [kk]",
                "ZZ",
                "C52 2 [kk]",
                "C53 0 []",
                "ZZ",
                "C54 0 []",
                "C55 2 [  ]",
                "C56 0",
                "C57 0",
                "C58 [xyzxyz]",
                "C59 [      ]",
                "C60 [000000]",
                "C61 [xyzxyz]",
                "C62 [      ]",
                "C63 [000000]",
                "C64 6 [      ]",
                "C65 6 [kkkkkk]",
                "C66 6 [000000]",
                "C67 6 [      ]",
                "C68 6 [kkkkkk]",
                "C69 6 [000000]",
            )
        assertEquals(expected, "IBMI1001".outputOf())
    }

    @Test
    fun issue1001IndicatorConstantsAndVaryingArrays() {
        val expected =
            listOf(
                "D01 2 [11]",
                "D02 2 [00]",
                "D03 2 [11]",
                "D04 2 [00]",
                "D05 0 []",
                "D06 0 []",
                "D07 0 []",
                "D08 0 []",
                "D09 6 [111111]",
                "D10 6 [000000]",
                "D11 6 [111111]",
                "D12 6 [000000]",
                "D31-1 1 [ ]",
                "D31-2 0 []",
                "D31-3 5 [     ]",
                "D32-1 1 [0]",
                "D32-2 0 []",
                "D32-3 5 [00000]",
                "D33-1 1 [x]",
                "D33-2 0 []",
                "D33-3 5 [xyxyx]",
                "D34-1 1 [1]",
                "D34-2 0 []",
                "D34-3 5 [11111]",
                "D35-1 1 EQ",
                "D35-2 0 EQ",
                "D35-3 5 EQ",
                "D36-1 1 EQ",
                "D36-2 0 EQ",
                "D36-3 5 EQ",
                "D37-1 1 [ ]",
                "D37-2 0 []",
                "D37-3 5 [     ]",
                "D38-1 1 [0]",
                "D38-2 0 []",
                "D38-3 5 [00000]",
                "D39-1 1 [x]",
                "D39-2 0 []",
                "D39-3 5 [xyxyx]",
                "D40-1 1 [1]",
                "D40-2 0 []",
                "D40-3 5 [11111]",
                "D41-1 1 EQ",
                "D41-2 0 EQ",
                "D41-3 5 EQ",
                "D42-1 1 EQ",
                "D42-2 0 EQ",
                "D42-3 5 EQ",
            )
        assertEquals(expected, "IBMI1001B".outputOf())
    }

    @Test
    fun issue1001VaryingArraySubfields() {
        val expected =
            listOf(
                "E01-1 1 [ ] ZZ",
                "E01-2 0 [] ZZ",
                "E01-3 5 [     ] ZZ",
                "E02-1 1 [0] ZZ",
                "E02-2 0 [] ZZ",
                "E02-3 5 [00000] ZZ",
                "E03-1 1 [x] ZZ",
                "E03-2 0 [] ZZ",
                "E03-3 5 [xyxyx] ZZ",
                "E04-1 1 [1] ZZ",
                "E04-2 0 [] ZZ",
                "E04-3 5 [11111] ZZ",
                "E05-1 1 [ ] ZZ",
                "E05-2 0 [] ZZ",
                "E05-3 5 [     ] ZZ",
                "E06-1 1 [0] ZZ",
                "E06-2 0 [] ZZ",
                "E06-3 5 [00000] ZZ",
                "E07-1 1 [x] ZZ",
                "E07-2 0 [] ZZ",
                "E07-3 5 [xyxyx] ZZ",
                "E08-1 1 [1] ZZ",
                "E08-2 0 [] ZZ",
                "E08-3 5 [11111] ZZ",
            )
        assertEquals(expected, "IBMI1001C".outputOf())
    }

    @Test
    fun issue1001EmptyVaryingAgainstFigurativeConstants() {
        val expected =
            listOf(
                "G11 YES",
                "G12 NO",
                "G13 NO",
                "G14 NO",
                "G15 YES",
                "G16 YES",
                "G17 YES",
                "G18 NO",
                "G21 YES",
                "G22 NO",
                "G23 NO",
                "G24 NO",
                "G25 YES",
                "G26 YES",
                "G27 YES",
                "G28 NO",
                "G31 YES",
                "G32 NO",
                "G33 NO",
                "G34 NO",
                "G35 YES",
                "G36 YES",
                "G37 YES",
                "G38 NO",
                "G41 YES",
                "G42 NO",
                "G43 NO",
                "G44 NO",
                "G45 YES",
                "G46 YES",
                "G47 YES",
                "G48 NO",
                "G51 YES",
                "G52 NO",
                "G53 NO",
                "G54 NO",
                "G55 YES",
                "G56 YES",
                "G57 YES",
                "G58 NO",
                "G61 YES",
                "G62 NO",
                "G63 NO",
                "G64 NO",
                "G65 YES",
                "G66 YES",
                "G67 YES",
                "G68 NO",
                "G71 YES",
                "G72 NO",
                "G73 NO",
                "G74 NO",
                "G75 YES",
                "G76 YES",
                "G77 YES",
                "G78 NO",
                "H12 NO",
                "H13 NO",
                "H21 YES",
                "H22 NO",
                "H23 NO",
                "H31 YES",
                "H32 NO",
                "H33 NO",
                "H41 WHEN LOVAL",
            )
        assertEquals(expected, "IBMI1001D".outputOf())
    }

    @Test
    fun issue1001EmptyVaryingInIfxx() {
        val expected =
            listOf(
                "K11 YES",
                "K12 NO",
                "K13 NO",
                "K14 NO",
                "K15 YES",
                "K16 YES",
                "K17 YES",
                "K21 YES",
                "K22 NO",
                "K23 NO",
                "K24 NO",
                "K25 YES",
                "K26 YES",
                "K27 YES",
                "K31 YES",
                "K32 NO",
                "K33 NO",
                "K34 NO",
                "K35 YES",
                "K36 YES",
                "K37 YES",
                "K41 YES",
                "K42 NO",
                "K43 NO",
                "K44 NO",
                "K45 YES",
                "K46 YES",
                "K47 YES",
                "K51 YES",
                "K52 NO",
                "K53 NO",
                "K54 NO",
                "K55 YES",
                "K56 YES",
                "K57 YES",
                "K61 YES",
                "K62 NO",
                "K63 NO",
                "K64 NO",
                "K65 YES",
                "K66 YES",
                "K67 YES",
            )
        assertEquals(expected, "IBMI1001E".outputOf())
    }

    @Test
    fun issue1001LookupOfEmptyElement() {
        val expected =
            listOf(
                "N11 0",
                "N12 2 found",
                "N21 0",
                "N22 2 found",
                "N31 2",
                "N32 2 found",
                "N41 0",
            )
        assertEquals(expected, "IBMI1001F".outputOf())
    }
}
