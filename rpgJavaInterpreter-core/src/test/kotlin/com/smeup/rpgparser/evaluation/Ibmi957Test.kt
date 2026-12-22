package com.smeup.rpgparser.evaluation

import com.smeup.rpgparser.AbstractTest
import org.junit.Test
import kotlin.test.assertEquals

/** Subfields passed by reference to a procedure, the expected values are the output of the program on IBM i (jariko issue 957). */
open class Ibmi957Test : AbstractTest() {
    @Test
    fun executeIBMI957() {
        val expected =
            listOf(
                "A01 11.75",
                "A02 -40.50",
                "A03 -70",
                "A04 42",
                "A05 -50",
                "A06 -7.05",
                "A07 [ZYXWVU]",
                "A08 [ZYX]",
                "A09 [123WVU]",
                "A10 3[xyz]",
                "B01 11",
                "B02 13",
                "B04 -1",
                "B05 2",
                "C01 12",
                "C02 [new]",
                "C05 5",
                "C06 12",
                "C07 99",
                "C03 5",
                "C04 0",
                "C08 11",
                "C09 13",
                "D01 6",
                "D02 13.00",
                "E01 5",
                "E02 6",
                "E03 77",
                "F01 0",
                "F02 10",
                "G01 11",
                "G02 0",
            )
        assertEquals(expected, "IBMI957".outputOf())
    }
}
