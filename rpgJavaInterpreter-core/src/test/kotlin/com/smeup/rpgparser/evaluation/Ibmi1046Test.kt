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
 * The program output was verified on a real IBM i (jariko issue 1046): OVERLAY(name:*NEXT) places a subfield after the
 * furthest byte of the previous subfields overlaying the same name, not after the sum of their sizes or after the last one.
 */
open class Ibmi1046Test : AbstractTest() {
    @Test
    fun issue1046OverlayNext() {
        val expected =
            listOf(
                "A INIIDX1=0",
                "A INIIDX100=0",
                "A FINIDX1=0",
                "A FINIDX100=0",
                "A pos FILEK=55",
                "A pos FILEP=56",
                "A pos INIIDX=57",
                "A pos FINIDX=59",
                "A pos FINIDX100=59",
                "A INIIDX3=-7",
                "A FINIDX3=300",
                "A INIIDX4=0",
                "G TYU1=0",
                "G TYU3=0",
                "G TYBI1=0",
                "G TYBI3=0",
                "G TYS1=0",
                "G TYS3=0",
                "G TYP1=0",
                "G TYP3=0",
                "G TYC1=[  ]",
                "G pos TYU=11",
                "G pos TYBI=13",
                "G pos TYS=15",
                "G pos TYP=18",
                "G pos TYC=20",
                "B sub *NEXT=7",
                "C sub *NEXT=7",
                "D sub *NEXT=8",
                "F sub *NEXT=7",
                "H sub *NEXT=9",
                "B ds *NEXT=7",
                "C ds *NEXT=7",
                "D ds *NEXT=8",
                "F ds *NEXT=7",
                "H ds *NEXT=9",
            )
        assertEquals(expected, "IBMI1046".outputOf())
    }

    @Test
    fun issue1046DataStructureLengthAndNextOnItsName() {
        val expected =
            listOf(
                "R1 size=7",
                "R1 pos C=7",
                "R2 size=15",
                "R2 pos B=11",
                "R3 size=7",
                "R3 pos B=7",
                "R4 size=7",
                "R4 pos C=7",
                "R5 size=6",
                "R5 pos A=1",
                "R7 size=11",
                "R7 pos C=11",
                "R8 size=11",
                "R8 pos B=9",
                "R9 size=11",
                "R9 pos B=11",
                "R10 size=7",
                "R10 pos B=7",
            )
        assertEquals(expected, "IBMI1046B".outputOf())
    }
}
