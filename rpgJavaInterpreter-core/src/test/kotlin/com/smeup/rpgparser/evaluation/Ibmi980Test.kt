package com.smeup.rpgparser.evaluation

import com.smeup.rpgparser.AbstractTest
import org.junit.Test
import kotlin.test.assertEquals

/** Initial values of data structure subfields, the expected values are the output of the program on IBM i (jariko issue 980). */
open class Ibmi980Test : AbstractTest() {
    @Test
    fun executeIBMI980() {
        val expected =
            listOf(
                "A01 0[]",
                "A02 0[]",
                "A03 2[ab]",
                "A04 2[ab]",
                "B01 0[]",
                "B02 2[ab]",
                "B03 0[]",
                "B04 0[]",
                "B05 [   ]",
                "B06 .00",
                "B07 .00",
                "B08 0",
                "B09 0",
                "B10 0",
                "B11 -12.5",
                "B12 0",
                "B13 0",
                "B14 [  ]",
                "B15 0",
                "B16 0",
                "B17 0",
                "C01 0[]",
                "C02 2[ab]",
                "C03 0[]",
                "C04 0[]",
                "C05 [   ]",
                "C06 .00",
                "C07 .00",
                "C08 0",
                "C09 0",
                "C10 0",
                "C11 -12.5",
                "C12 0",
                "C13 0",
                "C14 [  ]",
                "C15 0",
                "C16 0",
                "C17 0",
                "D01 0[]",
                "D02 2[ab]",
                "D03 7.00",
                "D04 [x  ]",
                "E01 0[]",
                "E02 2[ab]",
                "E03 7.00",
                "E04 [x  ]",
                "F01 0[]",
                "F02 0[]",
                "F03 0[]",
                "F04 0[]",
                "F05 [   ]",
                "F06 .00",
                "F07 .00",
                "F08 0",
                "F09 0",
                "F10 0",
                "F11 .0",
                "F12 0",
                "F13 0",
                "F14 [  ]",
                "F15 0",
                "F16 0",
                "F17 0",
                "G01 0[]",
                "G02 2[ab]",
                "G03 0[]",
                "G04 0[]",
                "G05 [   ]",
                "G06 .00",
                "G07 .00",
                "G08 0",
                "G09 0",
                "G10 0",
                "G11 -12.5",
                "G12 0",
                "G13 0",
                "G14 [  ]",
                "G15 0",
                "G16 0",
                "G17 0",
            )
        assertEquals(expected, "IBMI980".outputOf())
    }

    @Test
    fun executeIBMI980B() {
        val expected =
            listOf(
                "A01 0[]",
                "A02 0[]",
                "A03 2[ab]",
                "A04 2[ab]",
                "B01 0[]",
                "B02 2[ab]",
                "C01 OK",
                "D03 0",
                "E03 1",
            )
        assertEquals(expected, "IBMI980B".outputOf())
    }
}
