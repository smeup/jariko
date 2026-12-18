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
 * The program runs the operations of `docs/ibmi-proof/FOUNDSET` (smeuperp) on the same data, and the expected lines are
 * its output on IBM i (V7R5, jariko issue 859): logical P17L0 has `KA, KC`, P17L1 `KA DESCEND, KC`, P17L2
 * `KA, KC DESCEND`, P17FILE is the physical file without keys; rows KA/KC 200/10, 100/20, 300/10, 200/30, 200/10,
 * 100/10, 300/20 (RRN 1-7).
 */
open class Ibmi859Test : AbstractTest() {
    /**
     * Each line is `step-%FOUND(file)-%FOUND`, then `*IN51*IN53` for the steps with the not found (71-72) and equal
     * (75-76) indicators: after SETLL (SETGT) %FOUND is on when the file has a record at or after (after) the key in its
     * key order, by RRN without keys; NR is its opposite; READ and READP do not change it.
     */
    @Test
    open fun issue859FoundAfterSetllAndSetgt() {
        assertEquals(
            listOf(
                "F01-0-0",
                "F02-1-1",
                "F03-0-0",
                "F04-1-1",
                "F05-0-0",
                "F06-1-1",
                "F07-0-0",
                "F08-1-1",
                "F09-1-1",
                "F10-0-0",
                "F11-1-1",
                "F12-1-1",
                "F13-0-0",
                "F14-1-1",
                "F15-1-1",
                "F16-1-1",
                "F17-1-1",
                "F18-0-0",
                "F19-0-0",
                "F20-1-1",
                "I01-0-0-10",
                "I02-1-1-01",
                "I03-1-1-00",
                "I04-0-0-10",
                "I05-1-1-00",
                "R01-0-0",
                "R02-1-1",
                "R03-0-0",
                "A01-0-0",
                "A02-1-1",
                "A03-0-0",
                "A04-1-1",
                "A05-1-1",
                "A06-0-0",
                "A07-1-1",
                "A08-0-0",
                "A09-1-1",
                "A10-1-1",
                "A11-1-1",
                "U01-1-1",
                "U02-0-0",
                "U03-0-0",
                "U04-1-1",
                "U05-1-1",
            ),
            outputOfDBPgm(
                "db/IBMI859",
                listOf(
                    createMetadata("P17L0", "FSTAB0", listOf("KA", "KC")),
                    createMetadata("P17L1", "FSTAB1", listOf("KA DESC", "KC")),
                    createMetadata("P17L2", "FSTAB2", listOf("KA", "KC DESC")),
                    createMetadata("P17FILE", "FSTAB3", emptyList()),
                ),
                listOf("FSTAB0", "FSTAB1", "FSTAB2", "FSTAB3").flatMap { initialSQL(it) },
            ),
        )
    }

    private fun createMetadata(
        name: String,
        tableName: String,
        accessFields: List<String>,
    ) = FileMetadata(
        name = name,
        tableName = tableName,
        recordFormat = "P17REC",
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
