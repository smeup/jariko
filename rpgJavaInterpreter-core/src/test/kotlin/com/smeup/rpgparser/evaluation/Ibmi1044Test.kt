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
 * *ZEROS moved or assigned to an indicator (jariko #1044) sets it off.
 * The expected lines are the output of the same program on IBM i V7R5.
 */
open class Ibmi1044Test : AbstractTest() {
    @Test
    fun zerosIntoIndicators() {
        val expected =
            listOf(
                "K001 <0>",
                "K002 <0>",
                "K003 <000>",
                "K004 <101>",
                "K005 <0>",
                "K006 <00>",
                "K007 <000>",
                "K008 <0>",
                "K009 <0>",
                "K010 <000>",
                "K011 <101>",
                "K012 <0>",
                "K013 <00>",
                "K014 <000>",
                "K015 <0>",
                "K016 <0>",
                "K017 <000>",
                "K018 <101>",
                "K019 <0>",
                "K020 <00>",
                "K021 <000>",
                "K022 <0>",
                "K023 <0>",
                "K024 <000>",
                "K025 <101>",
                "K026 <0>",
                "K027 <00>",
                "K028 <000>",
                "K029 <0>",
                "K030 <0>",
                "K031 <000>",
                "K032 <101>",
                "K033 <0>",
                "K034 <00>",
                "K035 <000>",
                "K036 <0>",
                "K037 <0>",
                "K038 <000>",
                "K039 <101>",
                "K040 <0>",
                "K041 <00>",
                "K042 <000>",
                "K043 <0>",
                "K044 <0>",
                "K045 <000>",
                "K046 <101>",
                "K047 <0>",
                "K048 <00>",
                "K049 <000>",
                "K050 <0>",
                "K051 <0>",
                "K052 <000>",
                "K053 <101>",
                "K054 <0>",
                "K055 <00>",
                "K056 <000>",
                "K057 <0>",
                "K058 <0>",
                "K059 <000>",
                "K060 <101>",
                "K061 <0>",
                "K062 <00>",
                "K063 <000>",
                "K064 <0>",
                "K065 <0>",
                "K066 <000>",
                "K067 <101>",
                "K068 <0>",
                "K069 <00>",
                "K070 <000>",
                "K071 <0>",
                "K072 <0>",
                "K073 <000>",
                "K074 <101>",
                "K075 <0>",
                "K076 <00>",
                "K077 <000>",
                "K078 <0>",
                "K079 <0>",
                "K080 <000>",
                "K081 <101>",
                "K082 <0>",
                "K083 <00>",
                "K084 <000>",
                "K085 <1>",
                "K086 <1>",
                "K088 <111>",
                "K089 <1>",
                "K091 <111>",
                "K092 <1>",
                "K093 <1>",
                "K095 <111>",
                "K096 <1>",
                "K098 <111>",
                "K099 <1>",
                "K100 <1>",
                "K102 <111>",
                "K103 <1>",
                "K105 <111>",
                "K106 <1>",
                "K107 <1>",
                "K109 <111>",
                "K110 <1>",
                "K112 <111>",
                "K197 <0>",
                "K198 <0>",
                "K200 <101>",
                "K201 <0>",
                "K204 <0>",
                "K205 <0>",
                "K207 <101>",
                "K208 <0>",
                "K211 <0>",
                "K212 <0>",
                "K214 <101>",
                "K215 <0>",
                "K218 <0>",
                "K219 <0>",
                "K220 <000>",
                "K221 <101>",
                "K222 <0>",
                "K223 <00>",
                "K224 <000>",
                "K225 <1>",
                "K226 <1>",
                "K228 <111>",
                "K229 <1>",
                "K232 <1>",
                "K233 <1>",
                "K235 <111>",
                "K236 <1>",
                "K239 <1>",
                "K240 <1>",
                "K242 <111>",
                "K243 <1>",
                "K246 <1>",
                "K247 <1>",
                "K249 <111>",
                "K250 <1>",
                "K255 <0>",
                "K900 <Y  >",
                "K901 <0  >",
            )
        assertEquals(expected, "IBMI1044".outputOf().map { it.trimEnd() })
    }

    @Test
    fun comparisonsOfIndicatorsWithZeros() {
        val expected =
            listOf(
                "K01 <YnnnYYYYY>",
                "K02 <YnnnY>",
                "K03 <YnnnYYYYY>",
                "K04 <YnnnY>",
                "K05 <YnnnYYYYY>",
                "K06 <YnnnY>",
                "K07 <YnnnYYYYY>",
                "K08 <YnnnY>",
                "K09 <YnnnYYYYY>",
                "K10 <YnnnY>",
                "K11 <YnnnYYYYY>",
                "K12 <YnnnY>",
                "K13 <YnnnYYYYY>",
                "K14 <YnnnY>",
                "K15 <YnnnYYYYY>",
                "K16 <YnnnY>",
                "K17 <nYnYnYnnn>",
                "K18 <nYYnn>",
                "K19 <nYnYnYnnn>",
                "K20 <nYYnn>",
                "K21 <nYnYnYnnn>",
                "K22 <nYYnn>",
                "K23 <nYnYnYnnn>",
                "K24 <nYYnn>",
            )
        assertEquals(expected, "IBMI1044B".outputOf().map { it.trimEnd() })
    }

    @Test
    fun zerosIntoCharacterArrays() {
        val expected =
            listOf(
                "K01<000|000|000>",
                "K02<000|000|000>",
                "K03<000|000|000>",
                "K04<000|000|000>",
                "K05<000|000|000>",
                "K06<000|000|000>",
                "K07<000|000|000>",
                "K08<000|000|000>",
                "K09<00|00|00>",
                "K10<00|00|00>",
                "K11<00|00|00>",
                "K12<000|000|000>",
            )
        assertEquals(expected, "IBMI1044C".outputOf().map { it.trimEnd() })
    }
}
