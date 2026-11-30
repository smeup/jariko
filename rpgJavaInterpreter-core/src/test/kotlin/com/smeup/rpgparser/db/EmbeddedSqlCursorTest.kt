package com.smeup.rpgparser.db

import org.junit.Before
import org.junit.Test
import kotlin.test.assertEquals

/**
 * Embedded SQL: dynamic SQL (PREPARE/EXECUTE) and cursors (DECLARE/OPEN/FETCH/CLOSE).
 */
class EmbeddedSqlCursorTest : EmbeddedSqlTestBase() {
    @Before
    fun dropCursorTables() {
        com.smeup.rpgparser.db.utilities
            .execute(listOf("DROP TABLE SQLEMB03T IF EXISTS"))
    }

    @Test
    fun cursorsAndDynamicSql() {
        val output =
            run(
                "db/SQLEMB03",
                "CREATE TABLE SQLEMB03T (UTE VARCHAR(10) PRIMARY KEY, CON VARCHAR(10))",
                "INSERT INTO SQLEMB03T VALUES ('A', '1')",
                "INSERT INTO SQLEMB03T VALUES ('B', '2')",
                "INSERT INTO SQLEMB03T VALUES ('C', '3')",
            )
        assertEquals(
            listOf(
                "PREPARE 0",
                "OPEN 0",
                "REOPEN -502",
                "NEXT A/1 0",
                "NEXT B/2 0",
                "NEXT C/3 0",
                "END 100",
                "PRIOR C/3 0",
                "FIRST A/1 0",
                "LAST C/3 0",
                "ABS2 B/2 0",
                "REL2 100",
                "BEFORE 100",
                "AFTERBEFORE A/1 0",
                "CLOSE 0",
                "CLOSEAGAIN -501",
                "FETCHCLOSED -501",
                "EXEC 0",
                "EXECBAD 100",
                "EXECUNKNOWN -518",
                "IMMEDIATE 0",
                "OPENC2 0",
                "C2 B/UPDATED 0",
            ),
            output,
        )
    }
}
