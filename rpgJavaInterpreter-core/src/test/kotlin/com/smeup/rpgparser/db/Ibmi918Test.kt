/*
 * Copyright 2026 The Jariko Authors
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package com.smeup.rpgparser.db

import com.smeup.rpgparser.AbstractTest
import com.smeup.rpgparser.interpreter.DbField
import com.smeup.rpgparser.interpreter.FileMetadata
import com.smeup.rpgparser.interpreter.NumberType
import com.smeup.rpgparser.interpreter.StringType
import org.junit.Test
import kotlin.test.assertEquals

/**
 * The program runs the operations of `docs/ibmi-proof/FOUNDF2` (smeuperp) on the same data, and the expected lines are
 * its output on IBM i (V7R5, jariko issue 918): logical P17L1 has `KA DESCEND, KC`, logical P17L2 `KA, KC DESCEND`
 * (record format renamed), rows KA/KC 200/10, 100/20, 300/10, 200/30, 200/10, 100/10, 300/20.
 *
 * Left out: S07, S10, S13, a SETLL/SETGT positioned on no record (%FOUND off on IBM i, on in jariko: reload's
 * setll/setgt do not query, followed in its own issue).
 */
open class Ibmi918Test : AbstractTest() {
    /**
     * Each line is `step-%FOUND(P17L1)%FOUND(P17L2)-%FOUND`: %FOUND(file) is the outcome of the last CHAIN, SETLL or SETGT
     * on that file, %FOUND of the last one on any file; READ changes neither.
     */
    @Test
    open fun issue918FoundOfAFile() {
        assertEquals(
            listOf(
                "S00-00-0",
                "S01-10-1",
                "S02-10-0",
                "S03-10-0",
                "S04-11-1",
                "S05-01-0",
                "S06-01-0",
                "S08-01-1",
                "S09-01-1",
                "S11-01-1",
                "S12-11-1",
            ),
            outputOfDBPgm(
                "db/IBMI918",
                listOf(
                    createMetadata("P17L1", "FNDTAB1", "P17REC", listOf("KA DESC", "KC")),
                    createMetadata("P17L2", "FNDTAB2", "P17REC", listOf("KA", "KC DESC")),
                ),
                initialSQL("FNDTAB1") + initialSQL("FNDTAB2"),
            ),
        )
    }

    private fun createMetadata(
        name: String,
        tableName: String,
        recordFormat: String,
        accessFields: List<String>,
    ) = FileMetadata(
        name = name,
        tableName = tableName,
        recordFormat = recordFormat,
        fields =
            listOf(
                DbField("KA", NumberType(5, 0, "S")),
                DbField("KC", NumberType(3, 0, "S")),
                DbField("VV", StringType(3)),
            ),
        accessFields = accessFields,
    )

    private fun initialSQL(tableName: String) =
        listOf(
            """
            CREATE TABLE $tableName (
               "__RNN" BIGINT GENERATED ALWAYS AS IDENTITY (START WITH 1) PRIMARY KEY,
               KA DECIMAL(5, 0) DEFAULT 0 NOT NULL,
               KC DECIMAL(3, 0) DEFAULT 0 NOT NULL,
               VV CHAR(3) DEFAULT '' NOT NULL )
            """.trimIndent(),
            "COMMENT ON TABLE $tableName IS 'P17REC'",
        ) +
            listOf(200 to 10, 100 to 20, 300 to 10, 200 to 30, 200 to 10, 100 to 10, 300 to 20).mapIndexed { i, (ka, kc) ->
                "INSERT INTO $tableName (KA, KC, VV) VALUES($ka, $kc, 'R${i + 1}')"
            }
}
