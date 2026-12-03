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
        assertEquals("TAB", firstTableName("SELECT EXTRACT(YEAR FROM D) INTO :Y FROM TAB"))
        assertEquals("TAB", firstTableName("SELECT TRIM(BOTH ' ' FROM X) FROM TAB"))
        assertEquals("T", firstTableName("SELECT * FROM (SELECT A FROM T) X"))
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

    @Test
    fun parsePrepareAndExecute() {
        assertEquals(PrepareSpec("S1", ":§SQL"), parsePrepare("PREPARE S1 FROM :§SQL"))
        assertEquals(PrepareSpec("STMT", "SELECT A FROM T WHERE B = ?"), parsePrepare("prepare stmt from SELECT A FROM T WHERE B = ?"))
        assertNull(parsePrepare("PREPARE S1"))
        assertEquals("STMT", parseExecuteName("EXECUTE STMT"))
        assertNull(parseExecuteName("EXECUTE IMMEDIATE :X"))
        assertEquals(":X", parseExecuteImmediate("EXECUTE IMMEDIATE :X"))
    }

    @Test
    fun parseDeclare() {
        assertEquals(DeclareSpec("C1", "S1"), parseDeclare("DECLARE C1 CURSOR FOR S1"))
        assertEquals(DeclareSpec("C1", "S1"), parseDeclare("DECLARE C1 SCROLL CURSOR FOR S1"))
        assertEquals(DeclareSpec("C1", "S1"), parseDeclare("declare c1 insensitive scroll cursor with hold for S1"))
        assertEquals(
            DeclareSpec("C2", "SELECT A FROM T WHERE B = :K"),
            parseDeclare("DECLARE C2 CURSOR FOR SELECT A FROM T WHERE B = :K FOR READ ONLY"),
        )
        assertNull(parseDeclare("SELECT 1"))
        assertEquals(true, isStatementName("S1"))
        assertEquals(false, isStatementName("SELECT A FROM T"))
        assertEquals(false, isStatementName("SELECT"))
    }

    @Test
    fun parseFetch() {
        assertEquals(FetchSpec("NEXT", null, "C1"), parseFetch("FETCH C1"))
        assertEquals(FetchSpec("NEXT", null, "C1"), parseFetch("FETCH NEXT FROM C1"))
        assertEquals(FetchSpec("PRIOR", null, "C1"), parseFetch("FETCH PRIOR FROM C1"))
        assertEquals(FetchSpec("BEFORE", null, "C1"), parseFetch("FETCH BEFORE FROM C1"))
        assertEquals(FetchSpec("ABSOLUTE", "3", "C1"), parseFetch("FETCH ABSOLUTE 3 FROM C1"))
        assertEquals(FetchSpec("RELATIVE", ":N", "C1"), parseFetch("FETCH RELATIVE :N FROM C1"))
        assertEquals(FetchSpec("RELATIVE", "-1", "C1"), parseFetch("FETCH RELATIVE -1 C1"))
    }

    @Test
    fun usingAndCursorNames() {
        val r = extractUsingClause("OPEN C1 USING :A, :B.F")
        assertEquals("OPEN C1", r.sql)
        assertEquals(listOf("A", "B.F"), r.usingVariables)
        assertEquals(emptyList(), extractUsingClause("OPEN C1").usingVariables)
        assertEquals("C1", parseCursorName("OPEN C1"))
        assertEquals("C1", parseCursorName("close c1"))
        assertNull(parseCursorName("OPEN"))
    }

    @Test
    fun indicatorVariables() {
        val parsed = parseHostVariables("INSERT INTO T VALUES (:A:IA, :B, :C:IC)")
        assertEquals("INSERT INTO T VALUES (?, ?, ?)", parsed.sql)
        assertEquals(listOf("A", "B", "C"), parsed.hostVariables)
        assertEquals(listOf("IA", null, "IC"), parsed.indicators)

        val into = extractIntoClause("FETCH C1 INTO :WKTO, :WKAN:XIANA, :WKCO:XICON")!!
        assertEquals("FETCH C1", into.sql)
        assertEquals(listOf("WKTO", "WKAN", "WKCO"), into.intoVariables)
        assertEquals(listOf(null, "XIANA", "XICON"), into.intoIndicators)

        val using = extractUsingClause("OPEN C1 USING :A:IA, :B")
        assertEquals("OPEN C1", using.sql)
        assertEquals(listOf("A", "B"), using.usingVariables)
        assertEquals(listOf("IA", null), using.usingIndicators)

        // a cast is not an indicator
        assertEquals(listOf("A"), parseHostVariables("SELECT :A::int FROM T").hostVariables)
        assertEquals(listOf<String?>(null), parseHostVariables("SELECT :A::int FROM T").indicators)
    }

    @Test
    fun closeCursorOption() {
        assertEquals("ENDMOD", parseCloseCursorOption("SET OPTION CloSqlCsr = *ENDMOD"))
        assertEquals("ENDACTGRP", parseCloseCursorOption("Set Option Commit = *NONE, CLOSQLCSR=*ENDACTGRP"))
        assertNull(parseCloseCursorOption("SET OPTION COMMIT = *NONE"))
    }

    @Test
    fun valuesAndWithAreClassified() {
        assertEquals(SqlKind.VALUES, classify("VALUES CURRENT DATE INTO :D"))
        assertEquals(SqlKind.WITH, classify("WITH X AS (SELECT 1 FROM T) SELECT A INTO :A FROM X"))
    }

    @Test
    fun deleteWhereCurrentOfIsParsed() {
        assertEquals("C_DEL", parseDeleteCurrentOf("DELETE FROM MUDB010F WHERE CURRENT OF C_DEL"))
        assertEquals("C_DEL", parseDeleteCurrentOf("delete from LIB/T where current of c_del"))
        assertNull(parseDeleteCurrentOf("DELETE FROM T WHERE K = 1"))
    }

    @Test
    fun forUpdateCursorsAreRecognised() {
        assertEquals(true, parseDeclare("DECLARE C CURSOR FOR SELECT * FROM T FOR UPDATE")?.forUpdate)
        assertEquals(true, parseDeclare("DECLARE C CURSOR FOR SELECT * FROM T FOR UPDATE OF A, B")?.forUpdate)
        assertEquals(false, parseDeclare("DECLARE C CURSOR FOR SELECT * FROM T ORDER BY A FOR READ ONLY")?.forUpdate)
        assertEquals(false, parseDeclare("DECLARE C CURSOR FOR SELECT * FROM T")?.forUpdate)
    }

    @Test
    fun updateSetRowIsParsed() {
        assertEquals(
            UpdateSetRow("MUDB030F", "T", " WHERE RRN(T) = ?"),
            parseUpdateSetRow("UPDATE MUDB030F T SET ROW = ? WHERE RRN(T) = ?"),
        )
        assertEquals(
            UpdateSetRow("MUDB020F", null, " WHERE F§D02A = ?"),
            parseUpdateSetRow("update MUDB020F set row = ? WHERE F§D02A = ?"),
        )
        assertNull(parseUpdateSetRow("UPDATE T SET A = ? WHERE B = ?"))
    }
}
