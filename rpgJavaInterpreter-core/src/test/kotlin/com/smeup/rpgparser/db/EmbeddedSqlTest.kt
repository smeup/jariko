package com.smeup.rpgparser.db

import com.smeup.rpgparser.AbstractTest
import com.smeup.rpgparser.db.utilities.outputOfDBPgm
import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.execution.JarikoCallback
import com.smeup.rpgparser.interpreter.FeatureFlag
import org.junit.Test
import kotlin.test.assertEquals

/**
 * Embedded SQL (EXEC SQL) executed through the Reload connections. The scenarios are written once, and run on
 * every supported database by the subclasses.
 */
abstract class EmbeddedSqlTestBase : AbstractTest() {
    protected fun configuration() =
        Configuration(
            jarikoCallback =
                JarikoCallback().apply {
                    featureFlagIsOn = { it == FeatureFlag.EmbeddedSqlFlag }
                },
        )

    /** Executes the DB program after the [initialSql], and returns what it displays */
    protected abstract fun run(
        program: String,
        vararg initialSql: String,
    ): List<String>

    /** Drops the tables which the test creates, so that it can run again */
    protected abstract fun dropTables(vararg tables: String)

    /** SQLSTATE the database reports for a table which does not exist */
    protected abstract val tableNotFoundState: String

    /** SQLSTATE the database reports for a syntax error */
    protected abstract val syntaxErrorState: String

    @Test
    fun insertSelectUpdateDelete() {
        dropTables("SQLEMB01T")
        val output =
            run(
                "db/SQLEMB01",
                "CREATE TABLE SQLEMB01T (UTE VARCHAR(10) PRIMARY KEY, CON VARCHAR(10), NUM DECIMAL(7,2))",
            )
        assertEquals(
            listOf(
                "INS 0 00000",
                "SEL CON1 12.50 0 00000",
                "SELNONE 100 02000",
                "UPD 0 00000",
                "AFTER NEW 0 00000",
                "UPDNONE 100 02000",
                "DUP -803 23505",
                "MANY -811 21000",
                "DEL 0 00000",
                "DELNONE 100 02000",
                "NOTABLE -204 $tableNotFoundState",
            ),
            output,
        )
    }

    @Test
    fun deleteWhereCurrentOf() {
        dropTables("SQLEMB10T")
        val output =
            run(
                "db/SQLEMB10",
                "CREATE TABLE SQLEMB10T (K INTEGER PRIMARY KEY)",
                "INSERT INTO SQLEMB10T VALUES (1)",
                "INSERT INTO SQLEMB10T VALUES (2)",
                "INSERT INTO SQLEMB10T VALUES (3)",
            )
        // Codes verified on IBM i with RPGPROOF11: not open -507, not positioned -508, not FOR UPDATE -510
        assertEquals(
            listOf("NOTOPEN -507", "NOTPOS -508", "DEL 1 0", "COUNT 2", "TWICE -508", "NEXT 2", "READONLY -510", "LOOP 2 0"),
            output,
        )
    }

    @Test
    fun dataStructureAsHostVariable() {
        dropTables("SQLEMB11T")
        val output =
            run(
                "db/SQLEMB11",
                "CREATE TABLE SQLEMB11T (\"__RNN\" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, " +
                    "A VARCHAR(5), B INTEGER, C VARCHAR(3))",
            )
        // Subfields in column order; the hidden __RNN column is not part of the record (verified on IBM i, RPGPROOF12)
        assertEquals(
            listOf(
                "INS 0",
                "INSQ 0",
                "SEL 0 AAAAA 125 CCC",
                "UPD 0",
                "UPDQ 0",
                "AFTER NEWAA 99 ZZZ",
                "FET 0 EEEEE 8 FFF",
            ),
            output,
        )
    }

    @Test
    fun cursorsAndDynamicSql() {
        dropTables("SQLEMB03T")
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

    @Test
    fun valuesWithFirstRowOnTooManyRowsCommitFirstAndSetHost() {
        dropTables("SQLEMB06T")
        val output =
            run(
                "db/SQLEMB06",
                "CREATE TABLE SQLEMB06T (K VARCHAR(10) PRIMARY KEY, V VARCHAR(10))",
            )
        assertEquals(
            listOf(
                "COMMITFIRST 0",
                "MANY ONE -811",
                "WITH TWO 0",
                "VALUES 7 0",
                "EXTRACT 2020 0",
                "SETHOST -84",
            ),
            output,
        )
    }

    @Test
    fun cursorsAreClosedAtTheEndOfTheProgramOnlyWithEndMod() {
        dropTables("SQLEMB07T")
        val output =
            run(
                "db/SQLEMB09",
                "CREATE TABLE SQLEMB07T (V VARCHAR(10))",
                "INSERT INTO SQLEMB07T VALUES ('A')",
            )
        assertEquals(
            listOf(
                "ENDMOD OPEN 0",
                "ENDMOD OPEN 0",
                "ENDACTGRP OPEN 0",
                "ENDACTGRP OPEN -502",
            ),
            output,
        )
    }

    @Test
    fun typesNullsDataStructuresErrorsAndNestedPrograms() {
        dropTables("SQLEMB04T")
        val output =
            run(
                "db/SQLEMB04",
                "CREATE TABLE SQLEMB04T (UTE VARCHAR(10) PRIMARY KEY, CON VARCHAR(10), NUM DECIMAL(7,2), INT INTEGER)",
                "INSERT INTO SQLEMB04T VALUES ('A', 'ALPHA', 1.5, 1)",
                "INSERT INTO SQLEMB04T VALUES ('N', NULL, NULL, NULL)",
            )
        assertEquals(
            listOf(
                "DS ALPHA 1.50 0",
                "NULL [] .00 0",
                "COUNT 2 0",
                "TYPES 3.14 42 0",
                "NOHOSTVAR -206",
                "PREPNOTABLE -204",
                "PREPSYNTAX -104",
                "COMMIT 0",
                "ROLLBACK 0",
                "IND KEEP -1 9.00 -1 0",
                "IND2 ALPHA 0 1.50 0 0",
                "INDNULL 1 0",
                "OUTER1 A 0",
                "INNEROPEN 0",
                "INNER TYPES",
                "OUTER2 I 0",
            ),
            output,
        )
    }
}

/**
 * Embedded SQL on the in memory HSQLDB of the DB tests.
 */
class EmbeddedSqlTest : EmbeddedSqlTestBase() {
    override val tableNotFoundState = "42501"
    override val syntaxErrorState = "42581"

    override fun run(
        program: String,
        vararg initialSql: String,
    ): List<String> =
        outputOfDBPgm(
            programName = program,
            metadata = emptyList(),
            initialSQL = initialSql.toList(),
            configuration = configuration(),
        )

    override fun dropTables(vararg tables: String) {
        com.smeup.rpgparser.db.utilities
            .execute(tables.map { "DROP TABLE $it IF EXISTS" })
    }

    @Test
    fun aNotJdbcConnectionIsNotSupported() {
        val config =
            configuration().apply {
                reloadConfig =
                    com.smeup.rpgparser.execution.ReloadConfig(
                        nativeAccessConfig =
                            com.smeup.dbnative.DBNativeAccessConfig(
                                listOf(
                                    com.smeup.dbnative.ConnectionConfig(
                                        fileName = "*",
                                        url = "as400://localhost/SOMELIB",
                                        user = "u",
                                        password = "p",
                                    ),
                                ),
                            ),
                        metadataProducer = { error("no metadata expected") },
                    )
            }
        assertEquals(
            listOf("CODE -30080"),
            outputOfDBPgm(programName = "db/SQLEMB02", metadata = emptyList(), initialSQL = emptyList(), configuration = config),
        )
    }

    @Test
    fun withTheFlagTurnedOffExecSqlIsAMock() {
        val config =
            configuration().apply {
                jarikoCallback.featureFlagIsOn = { false }
            }
        val output =
            outputOfDBPgm(
                programName = "db/SQLEMB02",
                metadata = emptyList(),
                initialSQL = emptyList(),
                configuration = config,
            )
        assertEquals(listOf("CODE 100"), output)
    }

    @Test
    fun withoutReloadConfigExecSqlIsStillAMock() {
        val si = com.smeup.rpgparser.CollectorSystemInterface()
        val program =
            com.smeup.rpgparser.execution.getProgram(
                nameOrSource = "db/SQLEMB02",
                systemInterface = si,
                programFinders = listOf(resourcesFinder()),
            )
        program.singleCall(emptyMap(), configuration())
        assertEquals(listOf("CODE 100"), si.displayed.map { it.trimEnd() })
    }

    private fun resourcesFinder() =
        com.smeup.rpgparser.rpginterop.DirRpgProgramFinder(
            java.io
                .File(
                    {}
                        .javaClass.classLoader
                        .getResource("db/SQLEMB02.rpgle")!!
                        .path,
                ).parentFile.parentFile,
        )
}
