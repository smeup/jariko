package com.smeup.rpgparser.evaluation

import com.smeup.rpgparser.AbstractTest
import kotlin.test.Test
import kotlin.test.assertEquals

class Ibmi1137Test : AbstractTest() {
    @Test
    fun valuesMovedIntoIndicatorArrays() {
        val expected =
            listOf(
                "A 1|1|1",
                "B 0|0|0",
                "C 1|1|1",
                "E 1|1|1",
                "F 0|0|0",
                "G 1|1|1",
                "H 0|0|0",
                "I 1|1|1",
                "J 1|1|1",
                "K 1|1|1",
                "L 1|1",
                "M 0|0",
                "N 1|1",
                "O 1|1",
                "P 1|1|1",
                "Q 1|1|1",
                "R 1|1|1",
                "S 1|0|1",
                "T 1|0|1",
                "U 1|0|1",
                "V 0|1|0",
                "W 0|1|1",
                "X 0|1|1",
                "Y 0|0|0",
                "Z 1|1|1",
                "1 12|12",
                "2 125|125",
                "3 qqz|qqz",
                "4 zqq|zqq",
                "5 z  |z",
            )
        assertEquals(expected, "IBMI1137".outputOf().map { it.trimEnd() })
    }

    @Test
    fun figurativeAndEmptyValuesIntoIndicatorsAndTypeAArrays() {
        val expected =
            listOf(
                "A ---|---",
                "B ---|---|qqq",
                "C ---|---|qqq",
                "D ---|---|qqq",
                "E qqq|qqq|---",
                "F 000|000|qqq",
                "G 000|000|qqq",
                "H qqq|qqq|000",
                "I 1|1|1",
                "J 1|1|1",
                "K 0|0|0",
                "L 1|0|1",
                "M 1",
                "N 1",
                "O 0|0|0",
                "P 1|1|1",
                "Q 1",
                "R 1",
                "T 0|1|0",
            )
        assertEquals(expected, "IBMI1137B".outputOf().map { it.trimEnd() })
    }
}
