package com.smeup.rpgparser.interpreter.sql

import java.sql.SQLException
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertNull

class SqlTextTest {
    @Test
    fun classifyUsesTheFirstKeyword() {
        assertEquals(SqlKind.SELECT, classify("select * from t"))
        assertEquals(SqlKind.INSERT, classify("  INSERT INTO t VALUES(1)"))
        assertEquals(SqlKind.FETCH, classify("FETCH NEXT FROM C1 INTO :A"))
        assertEquals(SqlKind.OTHER, classify("CREATE TABLE T(A INT)"))
        assertEquals(SqlKind.OTHER, classify(""))
    }

    @Test
    fun hostVariablesAreReplacedByQuestionMarks() {
        val parsed = parseHostVariables("SELECT A FROM T WHERE B = :XUTX AND C = :£IVDID AND D = :§SQL.F1")
        assertEquals("SELECT A FROM T WHERE B = ? AND C = ? AND D = ?", parsed.sql)
        assertEquals(listOf("XUTX", "£IVDID", "§SQL.F1"), parsed.hostVariables)
    }

    @Test
    fun literalsAndCastsAreNotHostVariables() {
        val parsed = parseHostVariables("SELECT ':NOT', 'it''s :NOT', \":ALSO\", A::int FROM T WHERE B = :REAL")
        assertEquals("SELECT ':NOT', 'it''s :NOT', \":ALSO\", A::int FROM T WHERE B = ?", parsed.sql)
        assertEquals(listOf("REAL"), parsed.hostVariables)
    }

    @Test
    fun noHostVariables() {
        val parsed = parseHostVariables("SELECT 1 FROM T WHERE A = 'x' ")
        assertEquals("SELECT 1 FROM T WHERE A = 'x' ", parsed.sql)
        assertEquals(emptyList(), parsed.hostVariables)
    }

    @Test
    fun intoClauseIsExtracted() {
        val r = extractIntoClause("SELECT UTE, CON INTO :XUTX, :XCON FROM T WHERE UTE = :K")!!
        assertEquals("SELECT UTE, CON FROM T WHERE UTE = :K", r.sql)
        assertEquals(listOf("XUTX", "XCON"), r.intoVariables)
    }

    @Test
    fun intoClauseAtTheEnd() {
        val r = extractIntoClause("FETCH C1 INTO :SQL_DAT")!!
        assertEquals("FETCH C1", r.sql)
        assertEquals(listOf("SQL_DAT"), r.intoVariables)
    }

    @Test
    fun insertIntoIsNotAnIntoClause() {
        assertNull(extractIntoClause("INSERT INTO T (A) VALUES (:A)"))
        assertNull(extractIntoClause("SELECT 'INTO :X' FROM T"))
    }

    @Test
    fun firstTableName() {
        assertEquals("MYTABLE", firstTableName("SELECT A FROM MYTABLE WHERE B=1"))
        assertEquals("MUDB020F", firstTableName("DELETE FROM LIB.MUDB020F WHERE A=1"))
        assertEquals("T1", firstTableName("update \"T1\" set a=1"))
        assertEquals("T", firstTableName("INSERT INTO LIB/T (A) VALUES (1)"))
        assertEquals("*", firstTableName("COMMIT"))
        assertEquals("*", firstTableName("SET OPTION COMMIT=*NONE"))
    }

    @Test
    fun sqlExceptionsAreMappedToDb2Codes() {
        assertEquals(-803, SQLException("dup", "23505").toSqlOutcome().code)
        assertEquals(-407, SQLException("null", "23502").toSqlOutcome().code)
        assertEquals(-104, SQLException("syntax", "42601").toSqlOutcome().code)
        assertEquals(-204, SQLException("nf", "42P01").toSqlOutcome().code)
        assertEquals(-302, SQLException("conv", "22018").toSqlOutcome().code)
        assertEquals(-911, SQLException("other", "99999").toSqlOutcome().code)
        assertEquals("23505", SQLException("dup", "23505").toSqlOutcome().state)
    }
}
