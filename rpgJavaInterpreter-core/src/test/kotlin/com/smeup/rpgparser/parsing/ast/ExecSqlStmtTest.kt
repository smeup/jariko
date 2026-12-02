package com.smeup.rpgparser.parsing.ast

import com.smeup.rpgparser.assertASTCanBeProduced
import com.smeup.rpgparser.parsing.ast.createCompilationUnit
import com.smeup.rpgparser.parsing.ast.encodeToByteArray
import com.smeup.rpgparser.parsing.ast.encodeToString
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

    private val expectedSql03 = listOf("DECLARE C1 CURSOR FOR S1", "SELECT CON INTO :XCON FROM T")

    private fun sqlOf(cu: com.smeup.rpgparser.parsing.ast.CompilationUnit) = cu.collectByType(ExecSqlStmt::class.java).map { it.sql }

    private fun astOfSql03(): com.smeup.rpgparser.parsing.ast.CompilationUnit =
        javaClass.getResourceAsStream("/SQL03.rpgle")!!.use { inputStream ->
            com.smeup.rpgparser.parsing.facade
                .RpgParserFacade()
                .parseAndProduceAst(inputStream)
        }

    @Test
    fun sqlTextSurvivesJsonSerialization() {
        com.smeup.rpgparser.execution.MainExecutionContext
            .execute(
                systemInterface =
                    com.smeup.rpgparser.jvminterop
                        .JavaSystemInterface(),
            ) {
                assertEquals(expectedSql03, sqlOf(astOfSql03().encodeToString().createCompilationUnit()))
            }
    }

    @Test
    fun sqlTextSurvivesBinarySerialization() {
        com.smeup.rpgparser.execution.MainExecutionContext
            .execute(
                systemInterface =
                    com.smeup.rpgparser.jvminterop
                        .JavaSystemInterface(),
            ) {
                assertEquals(expectedSql03, sqlOf(astOfSql03().encodeToByteArray().createCompilationUnit()))
            }
    }
}
