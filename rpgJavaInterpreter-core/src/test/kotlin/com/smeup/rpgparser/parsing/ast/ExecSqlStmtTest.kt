package com.smeup.rpgparser.parsing.ast

import com.smeup.rpgparser.assertASTCanBeProduced
import com.strumenta.kolasu.model.collectByType
import kotlin.test.Test
import kotlin.test.assertEquals

class ExecSqlStmtTest {
    private fun sqlOf(exampleName: String): List<String> =
        assertASTCanBeProduced(exampleName = exampleName, considerPosition = true, compiledProgramsDir = null)
            .collectByType(ExecSqlStmt::class.java)
            .map { it.sql }

    @Test
    fun fixedFormatSqlTextIsRetained() {
        assertEquals(
            listOf(
                "DECLARE C1 CURSOR FOR S1",
                "PREPARE S1 FROM :§SQL",
                "SELECT UTE, CON INTO :XUTX, :XCON FROM MYTABLE WHERE UTE = 'A'",
            ),
            sqlOf("SQL02"),
        )
    }

    @Test
    fun singleLineFetchIsRetained() {
        assertEquals(listOf("FETCH C1 INTO :SQL_DAT"), sqlOf("SQL01"))
    }

    @Test
    fun sqlInTheMainBodyIsNotDropped() {
        assertEquals(
            listOf("DECLARE C1 CURSOR FOR S1", "SELECT CON INTO :XCON FROM T"),
            sqlOf("SQL03"),
        )
    }
}
