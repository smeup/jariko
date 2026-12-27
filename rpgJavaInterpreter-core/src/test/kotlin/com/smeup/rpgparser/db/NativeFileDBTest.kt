/*
 * Copyright 2019 Sme.UP S.p.A.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     https://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package com.smeup.rpgparser.db

import com.smeup.dbnative.DBNativeAccessConfig
import com.smeup.rpgparser.AbstractTest
import com.smeup.rpgparser.db.utilities.execute
import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.execution.ReloadConfig
import com.smeup.rpgparser.interpreter.BooleanType
import com.smeup.rpgparser.interpreter.DbField
import com.smeup.rpgparser.interpreter.FeatureFlag
import com.smeup.rpgparser.interpreter.FileMetadata
import com.smeup.rpgparser.interpreter.NumberType
import com.smeup.rpgparser.interpreter.StringType
import com.smeup.rpgparser.interpreter.TimeStampType
import com.smeup.rpgparser.parsing.parsetreetoast.RpgType
import com.smeup.rpgparser.runtime.NativeRuntime
import com.smeup.rpgparser.utils.compile
import org.junit.BeforeClass
import java.io.File
import kotlin.io.path.createTempDirectory
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertFails
import kotlin.test.assertTrue

/**
 * File statements run natively must give what the old runtime gives (see docs/native_runtime.md, Files). Each program
 * runs twice, with the native runtime off and on (the configuration of the run decides: a
 * -Djariko.features.NativeRuntimeFlag system property would make both runs native).
 */
open class NativeFileDBTest : AbstractTest() {
    companion object {
        @BeforeClass
        @JvmStatic
        fun init() {
            execute(
                listOf(
                    "DROP TABLE NATF457 IF EXISTS",
                    """
                    CREATE TABLE NATF457 (
                        "__RNN" BIGINT GENERATED ALWAYS AS IDENTITY (START WITH 1) PRIMARY KEY,
                        KY1TST CHAR(5) DEFAULT '' NOT NULL,
                        KY2TST DECIMAL(2, 0) DEFAULT 0 NOT NULL,
                        DESTST CHAR(40) DEFAULT '' NOT NULL,
                        UNIQUE(KY1TST, KY2TST) )
                    """.trimIndent(),
                    "INSERT INTO NATF457 (KY1TST, KY2TST, DESTST) VALUES('ABA', 1, 'ABA1'), ('ABC', 1, 'ABC1'), " +
                        "('ABC', 12, 'ABC12'), ('XYZ', 1, 'XYZ1')",
                ),
            )
        }

        /** What NATIVE471 shows (see clearOfRecordFormats). */
        private val CLEARED =
            listOf(
                // The varying VAR keeps its 8 blanks (see NATIVE471)
                "1 FIX1    /.00//8/.00/.000/0/0/0",
                "2 A01DSASHR-A [   /          /]/0001-01-01-00.00.00.000000/0",
                "3 ABA1/0 ABC1/0 ABC12/0",
                "4 F2 X/-.05 /.00",
            )

        private val metadata =
            FileMetadata(
                "NATF457",
                "NATF457",
                "NATF4R",
                listOf(
                    DbField("KY1TST", StringType(5)),
                    DbField("KY2TST", NumberType(2, 0)),
                    DbField("DESTST", StringType(40)),
                ),
                listOf("KY1TST", "KY2TST"),
            )
    }

    private fun output(
        programName: String,
        native: Boolean,
        tables: List<FileMetadata> = listOf(metadata),
        configure: (Configuration) -> Unit = {},
    ): List<String> {
        val configuration = Configuration().also(configure)
        val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
        configuration.jarikoCallback.featureFlagIsOn = { flag ->
            if (flag == FeatureFlag.NativeRuntimeFlag) native else defaultFlags(flag)
        }
        return outputOfDBPgm(programName, tables, configuration = configuration)
    }

    /**
     * As [assertSameOutput], on [tables] created again by [sql] before each run (the program changes them), and with
     * no statement left to the old runtime.
     */
    private fun assertSameOutputOn(
        programName: String,
        tables: List<FileMetadata>,
        sql: List<String>,
        expected: List<String>,
    ) {
        execute(sql)
        assertEquals(expected, output(programName, native = false, tables = tables), "old runtime")
        execute(sql)
        assertEquals(expected, output(programName, native = true, tables = tables), "native runtime")
        execute(sql)
        assertEquals(listOf(), delegatedStatements(programName, tables))
    }

    private fun assertSameOutput(
        programName: String,
        expected: List<String>,
    ) {
        assertEquals(expected, output(programName, native = false), "old runtime")
        assertEquals(expected, output(programName, native = true), "native runtime")
    }

    /** The statements of the main program handed whole to the old runtime, when it runs natively. */
    private fun delegatedStatements(
        programName: String,
        tables: List<FileMetadata> = listOf(metadata),
    ): List<String>? {
        var compiled = false
        var delegated: List<String>? = null
        NativeRuntime.compiled = { cu, statements ->
            // The first program compiled is the caller, before it calls the others
            if (cu.procedureName == null && !compiled) {
                compiled = true
                delegated = statements?.map { "${it::class.simpleName} at line ${it.position?.start?.line}" }
            }
        }
        try {
            output(programName, native = true, tables = tables)
        } finally {
            NativeRuntime.compiled = null
        }
        assertTrue(compiled, "$programName not compiled by the native runtime")
        return delegated
    }

    /** CHAIN, SETLL, SETGT, READ, READE, READP, READPE outside loops: found, not found, indicators, end of file. */
    @Test
    fun fileStatements() {
        assertSameOutput(
            "db/NATIVE457",
            listOf(
                "110 ABC12 ABC12",
                "001 ABC99 KEPT",
                "110 XYZ1 XYZ1",
                "4 111",
                "00 ABC1 ABC1",
                "00 ABC12 ABC12",
                "11 ABC12 ABC12",
                "00 XYZ1 XYZ1",
                "11 XYZ1 XYZ1",
                "00 ABC1 ABC1",
                "00 ABC12 ABC12",
                "00 ABC1 ABC1",
                "11 ABC1 ABC1",
                "110 ABC12 ABC12",
            ),
        )
        assertEquals(listOf(), delegatedStatements("db/NATIVE457"))
    }

    /** The fields of a KLIST are searched in the whole program: a procedure data structure must not stop it. */
    @Test
    fun klistWithProcedureDataStructure() {
        assertSameOutput("db/NATIVE502", listOf("0 ABC12", "NAMEVALUE"))
    }

    /**
     * As klistWithProcedureDataStructure, the program loaded from its compiled form (.bin), where the fields of a data
     * structure do not have it as their parent.
     */
    @Test
    fun klistWithProcedureDataStructureCompiled() {
        val compiledDir = createTempDirectory("native502").toFile()
        try {
            // The compiled form is looked for by the program name alone, without the "db/" folder of the source
            val dbDir = compiledDir
            val compilation = Configuration()
            compilation.reloadConfig = ReloadConfig(DBNativeAccessConfig(emptyList()), { metadata })
            compile(File(javaClass.getResource("/db/NATIVE502.rpgle")!!.toURI()), dbDir, compilation)
            assertTrue(File(dbDir, "NATIVE502.bin").exists())
            listOf(false, true).forEach { native ->
                val configuration = Configuration()
                configuration.options.compiledProgramsDir = compiledDir
                configuration.jarikoCallback.featureFlagIsOn = { flag ->
                    if (flag == FeatureFlag.NativeRuntimeFlag) native else flag.on
                }
                // Not through AbstractTest, which sets its own folder of compiled programs
                val output =
                    com.smeup.rpgparser.db.utilities
                        .outputOfDBPgm("db/NATIVE502", listOf(metadata), listOf(), configuration = configuration)
                assertEquals(listOf("0 ABC12", "NAMEVALUE"), output, "native: $native")
            }
        } finally {
            compiledDir.deleteRecursively()
        }
    }

    /** READ, READE and CHAIN in loops: the fields they fill stay on the old runtime, the counters are native. */
    @Test
    fun fileStatementsInLoops() {
        assertSameOutput(
            "db/NATIVE458",
            listOf("1 4 XYZ1", "2 2 13", "3 ABC1 ABC1"),
        )
        assertEquals(listOf(), delegatedStatements("db/NATIVE458"))
    }

    /**
     * CHAIN, SETLL, SETGT, READ, READE and READP in procedures, %FOUND, %EOF and %EQUAL read there: the procedures run
     * natively (their calls are not left to the old runtime), but for a call whose statement reads an indicator
     * before it.
     */
    @Test
    fun fileStatementsInProcedures() {
        assertSameOutput(
            "db/NATIVE463",
            listOf(
                "1 0 ABC12 ABC12",
                "0 1 ABD12 KEPT",
                "2 ABC12 ABC12",
                "1 0 XYZ1",
                "1 1 XYZ1",
                "10 0 ABC12",
                "0 0 1",
            ),
        )
        assertEquals(listOf("EvalStmt at line 73"), delegatedStatements("db/NATIVE463"))
    }

    /**
     * File statements of procedures left to the old runtime: a procedure with a local of the name of a record field
     * (the old runtime fills the local; the procedures whose file statements reach a field of that name stay there
     * too).
     */
    @Test
    fun fileStatementsInProceduresLeftToTheOldRuntime() {
        assertSameOutput("db/NATIVE464", listOf("1 ABC1 PROGRAM", "0 1"))
        assertEquals(listOf("EvalStmt at line 26", "EvalStmt at line 37"), delegatedStatements("db/NATIVE464"))
    }

    /**
     * %ERROR after OPEN(E), CLOSE(E) and CALL(E) in procedures (NATIVE489): each running procedure has its own, off when
     * it starts, and leaves the one of the main program and of the procedure that calls it as they are; also nested,
     * recursive, in a loop, not read, and in a procedure the old runtime runs (POLD).
     */
    @Test
    fun errorOfFilesInProcedures() {
        val program = "db/NATIVE489"
        assertSameOutput(
            program,
            listOf("1 0 1", "2 1", "3 1 0", "4 1 0", "5 0", "6 1 0", "7 1010 0", "8 0110 0", "8 0110 0", "9 101 0") +
                listOf("10 2 0", "11 110 0", "12 0 1 0", "13 1 1", "14 0 1", "15 01 1", "15 01 0"),
        )
        // The call of POLD, and the expression that reads %ERROR before the call of PFAIL (run then by the old runtime)
        assertEquals(listOf("EvalStmt at line 75", "EvalStmt at line 80"), delegatedStatements(program))
        assertEquals(setOf("PFAIL", "POLD"), proceduresOfTheOldRuntime(program))
    }

    /** The procedures of [programName] the old runtime runs: they are compiled alone, the native ones in the program. */
    private fun proceduresOfTheOldRuntime(programName: String): Set<String> {
        val names = mutableSetOf<String>()
        NativeRuntime.compiled = { cu, _ -> cu.procedureName?.let { names += it } }
        try {
            output(programName, native = true)
        } finally {
            NativeRuntime.compiled = null
        }
        return names
    }

    /** FEOD and UNLOCK, in a loop and out of it: native, the mock statement callback told as many times. */
    @Test
    fun feodAndUnlock() {
        fun run(native: Boolean): Pair<List<String>, List<String>> {
            val mocks = mutableListOf<String>()
            val out = output("db/NATIVE465", native) { it.jarikoCallback.onMockStatement = { stmt -> mocks += stmt::class.simpleName!! } }
            return out to mocks
        }
        val expected = listOf("3 ABC1") to List(4) { listOf("FeodStmt", "UnlockStmt") }.flatten()
        assertEquals(expected, run(native = false), "old runtime")
        assertEquals(expected, run(native = true), "native runtime")
        assertEquals(listOf(), delegatedStatements("db/NATIVE465"))
    }

    /** Programs that hold no variable natively, with file statements: native all the same. */
    @Test
    fun fileStatementsOfAProgramHoldingNothing() {
        assertSameOutput("db/NATIVE466", listOf("FOUND", "NOT FOUND", "EQ=1", "EQ=0"))
        assertEquals(listOf(), delegatedStatements("db/NATIVE466"))
        assertSameOutput("db/NATIVE467", listOf("DONE"))
        assertEquals(listOf(), delegatedStatements("db/NATIVE467"))
    }

    /** NATF468 (see NATIVE468): strings and numbers of every kind. */
    private val table468 =
        FileMetadata(
            "NATF468",
            "NATF468",
            "NATF4R",
            listOf(
                DbField("KCH", StringType(3)),
                DbField("KPK", NumberType(3, 2, RpgType.PACKED)),
                DbField("FIX", StringType(8)),
                DbField("VAR", StringType(8, varying = true)),
                DbField("ZON", NumberType(5, 2, RpgType.ZONED)),
                DbField("PKD", NumberType(6, 3, RpgType.PACKED)),
                DbField("BIN", NumberType(9, 0, RpgType.BINARY)),
                DbField("INT", NumberType(10, 0, RpgType.INTEGER)),
                DbField("UNS", NumberType(10, 0, RpgType.UNSIGNED)),
            ),
            listOf("KCH", "KPK"),
        )

    /** The SQL that creates NATF468 with its records (see NATIVE468). */
    private val sql468 =
        listOf(
            "DROP TABLE NATF468 IF EXISTS",
            """
            CREATE TABLE NATF468 (
                "__RNN" BIGINT GENERATED ALWAYS AS IDENTITY (START WITH 1) PRIMARY KEY,
                KCH CHAR(3) DEFAULT '' NOT NULL,
                KPK DECIMAL(5, 2) DEFAULT 0 NOT NULL,
                FIX CHAR(8) DEFAULT '' NOT NULL,
                VAR VARCHAR(8) DEFAULT '' NOT NULL,
                ZON DECIMAL(7, 2) DEFAULT 0 NOT NULL,
                PKD DECIMAL(9, 3) DEFAULT 0 NOT NULL,
                BIN INTEGER DEFAULT 0 NOT NULL,
                INT INTEGER DEFAULT 0 NOT NULL,
                UNS INTEGER DEFAULT 0 NOT NULL,
                UNIQUE(KCH, KPK) )
            """.trimIndent(),
            "INSERT INTO NATF468 (KCH, KPK, FIX, VAR, ZON, PKD, BIN, INT, UNS) VALUES " +
                "('AAA', 1.50, 'FIX1', 'V1', 12.34, -1.234, 12, -7, 3), " +
                "('AAA', 2.25, 'F2 X', 'V2  ', -0.05, 100.5, -3, 2147483647, 65535), " +
                "('BBB', 0, '', '', 0, 0, 0, 0, 0)",
        )

    /**
     * Keys built from the native variables and records read straight into them, in loops: fixed and varying strings,
     * zoned, packed, binary, integer and unsigned numbers; READ, READE, CHAIN with a KLIST, SETLL with a variable,
     * WRITE and UPDATE of fields set natively.
     */
    @Test
    fun numbersAndStringsInLoops() {
        assertSameOutputOn(
            "db/NATIVE468",
            listOf(table468),
            sql468,
            listOf(
                // B, I and U fields: the text of the database decoded as their bytes (see NATIVE468)
                "1 3 12.29 99.266 7695873976",
                "FIX1/V1:2|F2 X/V2  :4|/:0|",
                "2 0//.00 1/FIX1/12.34 1/F2 X/-.05",
                "3 BBB 808464432 1",
                "4 W1/V1 :3/1.50/-1.000/825241648 W2/V2 :3/3.00/-2.000/842018864",
                "5 14.29",
            ),
        )
    }

    /** NATF469 (see NATIVE469): a timestamp, an indicator, a field over a data structure, a shared field. */
    private val table469 =
        FileMetadata(
            "NATF469",
            "NATF469",
            "NATF9R",
            listOf(
                DbField("K69", StringType(3)),
                DbField("TSP", TimeStampType),
                DbField("FLG", BooleanType),
                DbField("D69", StringType(10)),
                DbField("DESTST", StringType(40)),
            ),
            listOf("K69"),
        )

    /** The SQL that creates NATF469 with its records (see NATIVE469). */
    private val sql469 =
        listOf(
            "DROP TABLE NATF469 IF EXISTS",
            """
            CREATE TABLE NATF469 (
                "__RNN" BIGINT GENERATED ALWAYS AS IDENTITY (START WITH 1) PRIMARY KEY,
                K69 CHAR(3) DEFAULT '' NOT NULL,
                TSP CHAR(26) NOT NULL,
                FLG CHAR(1) DEFAULT '0' NOT NULL,
                D69 CHAR(10) DEFAULT '' NOT NULL,
                DESTST CHAR(40) DEFAULT '' NOT NULL,
                UNIQUE(K69) )
            """.trimIndent(),
            "INSERT INTO NATF469 (K69, TSP, FLG, D69, DESTST) VALUES " +
                "('A01', '2024-02-29-13.45.30.123456', '1', 'DSA1', 'SHR-A'), " +
                "('A02', '1999-12-31-23.59.59.000000', '0', 'DSB2', 'SHR-B')",
        )

    /**
     * Fields that do not all go straight into native variables, in loops: a timestamp, an indicator, a
     * field of a data structure, a field two files share, the fields of a file with a prefix and a renamed format.
     */
    @Test
    fun fieldsOfManyKindsInLoops() {
        assertSameOutputOn(
            "db/NATIVE469",
            listOf(metadata, table468, table469),
            sql468 + sql469,
            listOf(
                "1 A01/1/DSA/SHR-A A02/0/DSB/SHR-B",
                "2 1999-12-31-23.59.59.000000 ABC1 ABC1",
                "3 FIX1/12.34 F2 X/-.05 F2 X/-.05",
            ),
        )
    }

    /**
     * Record and key fields held natively in loops meet statements the old runtime runs (kept there by the test): the
     * record read straight into the native variables is written to the old runtime before it reads it, and a key
     * field it sets is read again before the native key is built.
     */
    @Test
    fun fieldsReadNativelyMeetTheOldRuntime() {
        val oldLines = setOf(25, 31, 33)
        val outer = NativeRuntime.keptOnOldRuntime
        NativeRuntime.keptOnOldRuntime = { it.position?.start?.line in oldLines || outer?.invoke(it) == true }
        try {
            assertSameOutput("db/NATIVE470", listOf("1 4 XYZ1 XYZ1", "2 ABC12 ABC12"))
            assertEquals(
                listOf("EvalStmt at line 25", "EvalStmt at line 31", "EvalStmt at line 33"),
                delegatedStatements("db/NATIVE470"),
            )
        } finally {
            NativeRuntime.keptOnOldRuntime = outer
        }
    }

    /**
     * CLEAR of record formats: each field of the format gets *BLANKS, in its slot when it goes straight (numbers,
     * strings, indicators), through the old runtime otherwise (a timestamp, a field over a data structure); a
     * prefixed and renamed format in a loop; conditioned by an indicator.
     */
    @Test
    fun clearOfRecordFormats() {
        assertSameOutputOn("db/NATIVE471", listOf(metadata, table468, table469), sql468 + sql469, CLEARED)
    }

    /**
     * Fields cleared natively read by statements the old runtime runs (kept there by the test): the old runtime
     * reads FIX before the CLEAR, and the blanks of the slots are written to it before it reads them after.
     */
    @Test
    fun clearedFieldsMeetTheOldRuntime() {
        val oldLines = setOf(36, 38, 70)
        val outer = NativeRuntime.keptOnOldRuntime
        NativeRuntime.keptOnOldRuntime = { it.position?.start?.line in oldLines || outer?.invoke(it) == true }
        try {
            val tables = listOf(metadata, table468, table469)
            execute(sql468 + sql469)
            assertEquals(CLEARED, output("db/NATIVE471", native = false, tables = tables), "old runtime")
            execute(sql468 + sql469)
            assertEquals(CLEARED, output("db/NATIVE471", native = true, tables = tables), "native runtime")
            execute(sql468 + sql469)
            assertEquals(
                listOf("EvalStmt at line 36", "EvalStmt at line 38", "EvalStmt at line 70"),
                delegatedStatements("db/NATIVE471", tables),
            )
        } finally {
            NativeRuntime.keptOnOldRuntime = outer
        }
    }

    /** A CHAIN on a closed file: the same error on both runtimes. */
    @Test
    fun chainOnClosedFile() {
        val old = assertFails { output("db/NATIVE459", native = false) }
        val native = assertFails { output("db/NATIVE459", native = true) }
        assertEquals(causes(old), causes(native))
    }

    private fun causes(error: Throwable): List<String> =
        generateSequence(error) { it.cause.takeIf { cause -> cause !== it } }.map { "${it::class.simpleName}: ${it.message}" }.toList()
}
