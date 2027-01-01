package com.smeup.rpgparser.evaluation

import com.smeup.rpgparser.AbstractTest
import kotlin.test.Test
import kotlin.test.assertEquals

class Ibmi1070Test : AbstractTest() {
    @Test
    fun allFillsEveryElementOfAnArray() {
        val expected =
            listOf(
                "A xyx|xyx|xyx",
                "B 121|121|121",
                "C xyx|xyx|xyx",
                "D 121|121|121",
                "E xyx|xyx|xyx",
                "F xyx|xyx|xyx",
                "G 121|121|121",
                "H 121|121|121",
                "I 121.21|121.21|121.21",
                "J 121.21|121.21|121.21",
                "K xyxy|xyxy|xyxy",
            )
        assertEquals(expected, "IBMI1070".outputOf().map { it.trimEnd() })
    }
}
