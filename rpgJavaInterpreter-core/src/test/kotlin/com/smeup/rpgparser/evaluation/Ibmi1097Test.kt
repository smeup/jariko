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
 * A numeric field compared with *HIVAL or *LOVAL (jariko #1097).
 * The expected lines are the output of the same program on IBM i V7R5.
 */
open class Ibmi1097Test : AbstractTest() {
    @Test
    fun numbersComparedWithHivalAndLoval() {
        val expected =
            listOf(
                "K001 <YnnnYYnYnYnYYnY>",
                "K002 <nYYnYnnYnYnYnYY>",
                "K003 <nYYnYnYnnnYYnYn>",
                "K004 <nYYnYnnYnYnYnYY>",
                "K005 <nYYnYnnYnYnYnYY>",
                "K006 <YnnnYYnYnYnYYnY>",
                "K007 <nYYnYnnYnYnYnYY>",
                "K008 <nYYnYnYnnnYYnYn>",
                "K009 <nYYnYnnYnYnYnYY>",
                "K010 <nYYnYnnYnYnYnYY>",
                "K011 <YnnnYYnYnYnYYnY>",
                "K012 <nYYnYnnYnYnYnYY>",
                "K013 <nYYnYnYnnnYYnYn>",
                "K014 <nYYnYnnYnYnYnYY>",
                "K015 <nYYnYnnYnYnYnYY>",
                "K016 <YnnnYYnYnYnYYnY>",
                "K017 <nYYnYnnYnYnYnYY>",
                "K018 <nYYnYnYnnnYYnYn>",
                "K019 <nYYnYnnYnYnYnYY>",
                "K020 <nYYnYnnYnYnYnYY>",
                "K021 <YnnnYYnYnYnYYnY>",
                "K022 <nYYnYnnYnYnYnYY>",
                "K023 <nYYnYnYnnnYYnYn>",
                "K024 <nYYnYnnYnYnYnYY>",
                "K025 <nYYnYnnYnYnYnYY>",
                "K026 <YnnnYYnYnYnYYnY>",
                "K027 <nYYnYnnYnYnYnYY>",
                "K028 <nYYnYnYnnnYYnYn>",
                "K029 <nYYnYnnYnYnYnYY>",
                "K030 <nYYnYnnYnYnYnYY>",
                "K031 <YnnnYYnYnYnYYnY>",
                "K032 <nYYnYnnYnYnYnYY>",
                "K033 <nYYnYnYnnnYYnYn>",
                "K034 <nYYnYnnYnYnYnYY>",
                "K035 <YnnnYYnYnYnYYnY>",
                "K036 <nYYnYnnYnYnYnYY>",
                "K037 <nYYnYnYnnnYYnYn>",
                "K038 <nYYnYnnYnYnYnYY>",
                "K039 <YnnnYYnYnYnYYnY>",
                "K040 <nYYnYnnYnYnYnYY>",
                "K041 <nYYnYnYnnnYYnYn>",
                "K042 <nYYnYnnYnYnYnYY>",
                "K043 <YnnnYYnYnYnYYnY>",
                "K044 <nYYnYnnYnYnYnYY>",
                "K045 <nYYnYnYnnnYYnYn>",
                "K046 <nYYnYnnYnYnYnYY>",
                "K047 <YnnnYYnYnYnYYnY>",
                "K048 <nYYnYnnYnYnYnYY>",
                "K049 <nYYnYnYnnnYYnYn>",
                "K050 <nYYnYnnYnYnYnYY>",
                "K051 <YnnnYYnYnYnYYnY>",
                "K052 <nYYnYnnYnYnYnYY>",
                "K053 <nYYnYnYnnnYYnYn>",
                "K054 <nYYnYnnYnYnYnYY>",
                "K055 <YnnnYYnYnYnYYnY>",
                "K056 <nYYnYnnYnYnYnYY>",
                "K057 <nYYnYnYnnnYYnYn>",
                "K058 <nYYnYnnYnYnYnYY>",
                "K059 <YnnnYYnYnYnYYnY>",
                "K060 <nYYnYnnYnYnYnYY>",
                "K061 <nYYnYnYnnnYYnYn>",
                "K062 <nYYnYnnYnYnYnYY>",
                "K063 <nYYnYnnYnYnYnYY>",
                "K064 <YnnnYYnYnYnYYnY>",
                "K065 <nYYnYnnYnYnYnYY>",
                "K066 <nYYnYnYnnnYYnYn>",
                "K067 <nYYnYnnYnYnYnYY>",
                "K068 <nYYnYnnYnYnYnYY>",
                "K069 <YnnnYYnYnYnYYnY>",
                "K070 <nYYnYnnYnYnYnYY>",
                "K071 <nYYnYnYnnnYYnYn>",
                "K072 <nYYnYnnYnYnYnYY>",
                "K073 <nYYnYnnYnYnYnYY>",
                "K074 <YnnnYYnYnYnYYnY>",
                "K075 <nYYnYnYnnnYYnYn>",
                "K076 <YnnnYYnYnYnYYnY>",
                "K077 <YnnnYYnYnYnYYnY>",
                "K078 <YnnnY>",
                "K079 <001>",
                "K079C <equal>",
                "K080 <YnnnY>",
                "K081 <001>",
                "K081C <equal>",
                "K082 <nYnYn>",
                "K083 <010>",
                "K083C <not equal>",
                "K084 <YnnnY>",
                "K085 <001>",
                "K085C <equal>",
                "K086 <YnnnY>",
                "K087 <001>",
                "K087C <equal>",
            )
        assertEquals(expected, "IBMI1097".outputOf().map { it.trimEnd() })
    }

    @Test
    fun hivalAndLovalIntoLongNumbers() {
        val expected =
            listOf(
                "K01L <-999999999999999999",
                "K01H <999999999999999999",
                "K02L <-9999999999999999999",
                "K02H <9999999999999999999",
                "K03L <-999999999999999999999999999999",
                "K03H <999999999999999999999999999999",
                "K04L <-9999999999999999999999999",
                "K04H <9999999999999999999999999",
                "K05L len 64",
                "<-999999999999999999999999999999|",
                "|9999999999999999999999999999999>",
                "K05H len 63",
                "<9999999999999999999999999999999|",
                "|9999999999999999999999999999999>",
                "K06L len 64",
                "<-999999999999999999999999999999|",
                "|9999999999999999999999999999999>",
                "K06H len 63",
                "<9999999999999999999999999999999|",
                "|9999999999999999999999999999999>",
                "K07L <-9999999999999999999999.999999999",
                "K07H <9999999999999999999999.999999999",
                "K08L <-999999999",
                "K08H <999999999",
                "K09L <0",
                "K09H <65535",
                "K10L <-9223372036854775808",
                "K10H <9223372036854775807",
            )
        assertEquals(expected, "IBMI1065".outputOf().map { it.trimEnd() })
    }

    @Test
    fun limitsOfBinarySubfields() {
        val expected =
            listOf(
                "K01 <nn>",
                "K02 <nn>",
                "K03 <Yn>",
                "K04 <nn>",
                "K05 <Yn>",
                "K06 <Yn>",
                "K07 <Yn>",
                "K08 <9999>",
                "K09 <999999999>",
                "K10 <99>",
                "K11 <9999>",
                "K12 <-9999>",
                "K13 <-999999999>",
                "K14 <-99>",
                "K15 <-9999>",
            )
        assertEquals(expected, "IBMI1097B".outputOf().map { it.trimEnd() })
    }
}
