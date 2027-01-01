package com.smeup.rpgparser.evaluation

import com.smeup.rpgparser.AbstractTest
import kotlin.test.Test
import kotlin.test.assertEquals

class Ibmi961Test : AbstractTest() {
    @Test
    fun moveOfAFigurativeConstantFillsAWholeArray() {
        val expected =
            listOf(
                "A 0|0|0",
                "B 0|0|0",
                "C 121|121|121",
                "D 121|121|121",
                "E 121.21|121.21|121.21",
                "F 1212121212|1212121212|1212121212",
                "G xyx|xyx|xyx",
                "H xyx|xyx|xyx",
                "I 000|000|000",
            )
        assertEquals(expected, "IBMI961".outputOf().map { it.trimEnd() })
    }
}
