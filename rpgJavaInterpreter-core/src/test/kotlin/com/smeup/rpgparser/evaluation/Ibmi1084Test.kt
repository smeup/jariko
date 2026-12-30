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
 * MOVE and MOVEL of characters into numeric fields (jariko #1084).
 * The files IBMI1084*.ibmi.txt are the output of the same programs on IBM i V7R5, apart from trailing blanks, which the
 * IBM i capture does not keep. 63 cases that ran on IBM i are left out of the programs, those of a hexadecimal literal:
 * jariko reads X'D0' as the text D0.
 */
open class Ibmi1084Test : AbstractTest() {
    @Test
    fun intoIntegerAndUnsigned() = check("IBMI1084")

    @Test
    fun intoBinaryPackedAndZoned() = check("IBMI1084B")

    @Test
    fun digitAndSignOfEachCharacter() = check("IBMI1084C")

    @Test
    fun dataStructuresArraysIndicatorsAndConstants() = check("IBMI1084D")

    @Test
    fun literals() = check("IBMI1084E")

    @Test
    fun emptyLiteralAndVaryingArrays() = check("IBMI1084F")

    /** Numbers moved into single elements, qualified subfields and whole arrays, out of range and with the P extender too. */
    @Test
    fun numbersIntoElementsSubfieldsAndArrays() = check("IBMI1084G")

    private fun check(program: String) {
        val expected = javaClass.getResource("/$program.ibmi.txt")!!.readText().trimEnd()
        assertEquals(expected.lines(), program.outputOf())
    }
}
