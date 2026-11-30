package com.smeup.rpgparser.db

import com.smeup.rpgparser.AbstractTest
import com.smeup.rpgparser.db.utilities.outputOfDBPgm
import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.execution.JarikoCallback
import com.smeup.rpgparser.interpreter.FeatureFlag
import org.junit.Before
import org.junit.Test
import kotlin.test.assertEquals

/**
 * Common part of the tests of embedded SQL (EXEC SQL) executed through the Reload connections.
 */
abstract class EmbeddedSqlTestBase : AbstractTest() {
    protected open fun configuration() =
        Configuration(
            jarikoCallback =
                JarikoCallback().apply {
                    featureFlagIsOn = { it == FeatureFlag.EmbeddedSqlFlag }
                },
        )

    protected fun run(
        program: String,
        vararg initialSql: String,
    ): List<String> =
        outputOfDBPgm(
            programName = program,
            metadata = emptyList(),
            initialSQL = initialSql.toList(),
            configuration = configuration(),
        )
}

/**
 * Embedded SQL (EXEC SQL) executed through the Reload connections: statements without cursors.
 */
class EmbeddedSqlTest : EmbeddedSqlTestBase() {
    @Before
    fun dropTables() {
        com.smeup.rpgparser.db.utilities
            .execute(listOf("DROP TABLE SQLEMB01T IF EXISTS"))
    }

    @Test
    fun insertSelectUpdateDelete() {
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
                "NOTABLE -204 42501",
            ),
            output,
        )
    }

    @Test
    fun withoutTheFlagExecSqlIsStillAMock() {
        val output =
            outputOfDBPgm(
                programName = "db/SQLEMB02",
                metadata = emptyList(),
                initialSQL = emptyList(),
                configuration = Configuration(),
            )
        assertEquals(listOf("CODE 100"), output)
    }

    @Test
    fun withTheFlagButWithoutReloadConfigExecSqlIsStillAMock() {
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
