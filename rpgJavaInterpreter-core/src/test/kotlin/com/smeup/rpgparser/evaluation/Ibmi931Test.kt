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
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 931).
 */
open class Ibmi931Test : AbstractTest() {
    /**
     * Edit code X keeps all the digits and puts the sign of a negative value in the zone of the last digit
     * (0 is x'D0', shown here as the CCSID 37 character; 1-9 are J-R). Edit code Y lays out the digits of the field
     * (3 to 9) as a date, blanking the leading zeros of the first group except its last digit, without sign.
     */
    @Test
    fun issue931EditCodesXAndY() {
        assertEquals(
            listOf(
                "X1-[0012L]",
                "X2-[00000]",
                "X3-[00123]",
                "X4-[0000J]",
                "X5-[1234N]",
                "X6-[12345]",
                "X7-[0001}]",
                "X8-[0001J]",
                "X9-[0001K]",
                "X10-[0001L]",
                "X11-[0001M]",
                "X12-[0001N]",
                "X13-[0001O]",
                "X14-[0001P]",
                "X15-[0001Q]",
                "X16-[0001R]",
                "X17-[0123M]",
                "X18-[01234]",
                "X19-[0000N]",
                "X20-[00000]",
                "Y3=1-[ 0/1]",
                "Y3=12-[ 1/2]",
                "Y3=123-[12/3]",
                "Y4=1-[ 0/01]",
                "Y4=123-[ 1/23]",
                "Y4=1234-[12/34]",
                "Y5=1-[ 0/00/1]",
                "Y5=123-[ 0/12/3]",
                "Y5=12345-[12/34/5]",
                "Y6=0-[ 0/00/00]",
                "Y6=1-[ 0/00/01]",
                "Y6=11-[ 0/00/11]",
                "Y6=123-[ 0/01/23]",
                "Y6=1234-[ 0/12/34]",
                "Y6=12345-[ 1/23/45]",
                "Y6=123456-[12/34/56]",
                "Y6=-11-[ 0/00/11]",
                "Y7=1-[  0/00/01]",
                "Y7=1234567-[123/45/67]",
                "Y8=1-[ 0/00/0001]",
                "Y8=11-[ 0/00/0011]",
                "Y8=12345678-[12/34/5678]",
                "Y9=1-[  0/00/0001]",
                "Y9=123456789-[123/45/6789]",
            ),
            "IBMI931".outputOf(),
        )
    }
}
