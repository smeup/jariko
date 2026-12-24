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
 * Integer, unsigned and binary subfields, mostly arrays (jariko #1008 and #994 point 3).
 * The expected lines are the output of the same programs on IBM i V7R5, apart from trailing blanks,
 * which the IBM i capture does not keep.
 */
open class Ibmi1008Test : AbstractTest() {
    @Test
    fun writingAndReadingAnElementOfAnIntegerOrUnsignedArraySubfield() {
        val expected =
            listOf(
                "A11 7",
                "A12 127",
                "A13 -128",
                "A1T ZZ",
                "A1N -7",
                "A21 7",
                "A22 32767",
                "A23 -32768",
                "A2T ZZ",
                "A2N -7",
                "A31 7",
                "A32 2147483647",
                "A33 -2147483648",
                "A3T ZZ",
                "A3N -7",
                "A41 7",
                "A42 9223372036854775807",
                "A43 -9223372036854775808",
                "A4T ZZ",
                "A4N -7",
                "A51 7",
                "A52 255",
                "A53 0",
                "A5T ZZ",
                "A61 7",
                "A62 65535",
                "A63 0",
                "A6T ZZ",
                "A71 7",
                "A72 4294967295",
                "A73 0",
                "A7T ZZ",
                "A81 7",
                "A82 9223372036854775807",
                "A83 0",
                "A8T ZZ",
            )
        assertEquals(expected, "IBMI1008".outputOf())
    }

    @Test
    fun operationsOnAnIntegerArraySubfield() {
        val expected =
            listOf(
                "B01 30 -10 20 ZZ",
                "B02 20",
                "B04 40",
                "B05 2",
                "B06 3",
                "B07 -10 20 30 ZZ",
                "B08 30 -10 20",
                "B09 1 2 -3 ZZ",
                "B10 5 5 5 ZZ",
                "B11 6 6 6 ZZ",
                "B12 12 12 12 ZZ",
                "B13 9 -9 19 ZZ",
                "B14 4 4 4 ZZ",
                "B15 5 5 5 ZZ",
                "B16 0 0 0 ZZ",
                "B17 0 0",
                "B18 0 0 0 ZZ",
                "B19 0 0 0",
                "B20 0 0 0 ZZ",
                "B21 30 -10 20 ZZ",
                "B22 7 -7 8 ZZ",
                "B23 0 2147483647 -2147483648 ZZ",
                "B24 0 0 0 ZZ",
                "B25 11 -12 13",
                "B26 11 -12",
                "B27 99",
                "B28 -1 100 200 1",
            )
        assertEquals(expected, "IBMI1008B".outputOf())
    }

    @Test
    fun moveIntoAnElementOfAnIntegerArraySubfield() {
        val expected =
            listOf(
                "D01 123 0 0 ZZ",
                "D03 123 0 99 ZZ",
            )
        assertEquals(expected, "IBMI1008D".outputOf())
    }

    @Test
    fun integerSubfieldsWithInzStartFromZeroAndLargeUnsignedValuesAreKept() {
        val expected =
            listOf(
                "E01 3I 0",
                "E01A 0 0",
                "E02 5I 0",
                "E02A 0 0",
                "E03 10I 0",
                "E03A 0 0",
                "E04 20I 0",
                "E04A 0 0",
                "E05 3U 0",
                "E05A 0 0",
                "E06 5U 0",
                "E06A 0 0",
                "E07 10U 0",
                "E07A 0 0",
                "E08 20U 0",
                "E08A 0 0",
                "E09 4B 0",
                "E09A 0 0",
                "E10 9B 0",
                "E10A 0 0",
                "E11 5P 0",
                "E11A 0 0",
                "E12 5S 0",
                "E12A 0 0",
                "F1 0 0",
                "F2 -3 -3",
                "F3 9",
                "F4 0 0",
                "G1 2147483647",
                "G1A 2147483647",
                "G2 2147483648",
                "G2A 2147483648",
                "G3 4294967296",
                "G3A 4294967296",
                "G4 9223372036854775807",
                "G4A 9223372036854775807",
                "G5 9223372036854775808",
                "G5A 9223372036854775808",
                "G6 18446744073709551615",
                "G6A 18446744073709551615",
                "G7 4294967295",
            )
        assertEquals(expected, "IBMI1008E".outputOf())
    }

    @Test
    fun sortaOfAnArraySubfieldNotAtTheStartOfItsDataStructure() {
        val expected =
            listOf(
                "S1 HHH -10 20 30 ZZ",
                "S2 HHH -10 20 30 ZZ",
                "S4 H 30 20 -10 ZZ",
                "S3 7 aa bb cc ZZ",
                "S5 HEAD aa 30 bb 10 cc -5 ZZ",
                "S6 HEAD cc -5 bb 10 aa 30 ZZ",
                "S7 HHH aa 300 bb 10 cc -5 ZZ",
                "S8 HHH cc -5 bb 10 aa 300 ZZ",
            )
        assertEquals(expected, "IBMI1008F".outputOf())
    }

    @Test
    fun sortaAndReadingOfAPartOfAnArraySubfield() {
        val expected =
            listOf(
                "R11 50 20 30 40 10",
                "R12 50 40 10 20 30",
                "R13 40 30 0 0 0",
                "R21 HHH 50 20 30 40 10 ZZ",
                "R22 HHH 50 40 10 20 30 ZZ",
                "R23 40 30 0 0 0",
                "R5 HEAD dd4 bb2 cc3 aa1 ZZ",
            )
        assertEquals(expected, "IBMI1008G".outputOf())
    }
}
