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

import com.smeup.rpgparser.AbstractTest
import com.smeup.rpgparser.db.utilities.execute
import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.interpreter.DbField
import com.smeup.rpgparser.interpreter.FeatureFlag
import com.smeup.rpgparser.interpreter.FileMetadata
import com.smeup.rpgparser.interpreter.NumberType
import com.smeup.rpgparser.interpreter.StringType
import com.smeup.rpgparser.runtime.NativeRuntime
import org.junit.BeforeClass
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
    ): List<String> {
        val configuration = Configuration()
        val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
        configuration.jarikoCallback.featureFlagIsOn = { flag ->
            if (flag == FeatureFlag.NativeRuntimeFlag) native else defaultFlags(flag)
        }
        return outputOfDBPgm(programName, listOf(metadata), configuration = configuration)
    }

    private fun assertSameOutput(
        programName: String,
        expected: List<String>,
    ) {
        assertEquals(expected, output(programName, native = false), "old runtime")
        assertEquals(expected, output(programName, native = true), "native runtime")
    }

    /** The statements of the main program handed whole to the old runtime, when it runs natively. */
    private fun delegatedStatements(programName: String): List<String>? {
        var compiled = false
        var delegated: List<String>? = null
        NativeRuntime.compiled = { cu, statements ->
            if (cu.procedureName == null) {
                compiled = true
                delegated = statements?.map { "${it::class.simpleName} at line ${it.position?.start?.line}" }
            }
        }
        try {
            output(programName, native = true)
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

    /** READ, READE and CHAIN in loops: the fields they fill stay on the old runtime, the counters are native. */
    @Test
    fun fileStatementsInLoops() {
        assertSameOutput(
            "db/NATIVE458",
            listOf("1 4 XYZ1", "2 2 13", "3 ABC1 ABC1"),
        )
        assertEquals(listOf(), delegatedStatements("db/NATIVE458"))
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
