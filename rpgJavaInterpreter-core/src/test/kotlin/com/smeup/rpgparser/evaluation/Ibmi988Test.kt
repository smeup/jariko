package com.smeup.rpgparser.evaluation

import com.smeup.rpgparser.AbstractTest
import org.junit.Test
import kotlin.test.assertEquals

/** Binary fields with decimals, the expected values are the output of the program on IBM i (jariko issue 988). */
open class Ibmi988Test : AbstractTest() {
    @Test
    fun executeIBMI988() {
        val expected =
            listOf(
                "A01 -12.34",
                "A02 12.5",
                "A03 -.000000005",
                "A04 .1234",
                "A05 .00",
                "A06 -3.21",
                "A07 .00",
                "A08 -45.67",
                "B01 7.25",
                "B02 8.75",
                "B03 -26.25",
                "B04 1.23",
                "B05 -1.23",
                "B06 1.24",
                "B07 3.33",
                "B08 .50",
                "B09 -.05",
                "B10 -999.9",
                "B11 9999999.99",
                "B12 -.9999",
                "B13 .999999999",
                "B14 12.50",
                "B15 156.25",
                "B16 Y",
                "B17 Y",
                "B18        12.34-",
                "B19  12.5",
                "B20 -12",
                "B21 -12.34",
                "B23 9",
                "B24 4",
                "B25 2",
                "B26 12.34",
                "C01 3.45",
                "C02 4.55",
                "C03 -5.45",
                "C04 -13.62",
                "C05 -4.54",
                "C06 4.5",
                "C07  00000045M",
                "C08 1234.56",
                "C09 9871234.56",
                "D01 9999999.99",
                "D02 -9999999.99",
                "D03 999.9",
                "D04 .00",
                "D05 .00",
                "E01 err103",
                "E02 999.9",
                "E03 err103",
                "E04 234.5",
                "F01 .00",
                "F02 -1.50",
                "F03 3.45",
                "F04 -12.5",
                "F05 -99.99",
                "F06 -123456789",
                "F07 4",
                "F08 2",
                "F09 2",
                "F10 16",
                "F11 3.45",
                "G01 12.5",
                "G02 -12.34",
                "G03 6",
            )
        assertEquals(expected, "IBMI988".outputOf())
    }

    @Test
    fun executeIBMI988B() {
        val expected =
            listOf(
                "M1       1234",
                "M2 .5678",
                "M3 5678",
                "M4 .9178",
                "M5       0000",
                "M6       9999",
                "M7       001K",
                "M8       0150",
                "M9       072J",
                "N1 1.23",
                "N2 -45.60",
                "N3 .00",
                "N4A 123",
                "N4B -45",
                "N5 -44.37",
                "N6 78",
                "N7A 1.23",
                "N7B -45.60",
                "N8A -45.60",
                "N8B 1.23",
                "N9 7.50",
                "N10 1.23",
                "N11 -45.60",
            )
        assertEquals(expected, "IBMI988B".outputOf())
    }
}
