package com.smeup.rpgparser.evaluation

import com.smeup.rpgparser.AbstractTest
import kotlin.test.Test
import kotlin.test.assertEquals

class Ibmi1201Test : AbstractTest() {
    @Test
    fun moveaIntoAnElementWhoseIndexWasSetFromDecimals() {
        val expected =
            listOf(
                "A EVAL   |aa|bb|cc|",
                "B ZADD   |aa|bb|cc|",
                "C DIVIDE   |aa|bb|cc|",
                "D ADD   |aa|bb|cc|",
                "E PADDED   |aa|bb|cc|",
                "F STRING   |wx|yz|  |",
                "G NUMERIC 0,11,22,0",
                "H ELEMENT   |bb|cc|  |",
                "I PASTEND ERR",
            )
        assertEquals(expected, "IBMI1201".outputOf().map { it.trimEnd() })
    }
}
