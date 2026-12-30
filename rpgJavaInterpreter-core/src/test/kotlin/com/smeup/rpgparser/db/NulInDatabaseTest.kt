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
import com.smeup.rpgparser.interpreter.StringType
import org.junit.Test
import kotlin.test.assertEquals

/**
 * x'00' in the character fields and in the keys of a database file. The program runs the operations of
 * `docs/ibmi-proof/RPGPROOF26` (smeuperp) and the expected lines are its output on IBM i (V7R5).
 */
open class NulInDatabaseTest : AbstractTest() {
    @Test
    open fun nulInRecordsAndKeysIsKept() {
        assertEquals(
            listOf(
                "T1 text unchanged, WRITE+CHAIN: YES",
                "sums 1020304.500000 -250.000001 .000000",
                "T2 sums of amounts read back: YES",
                "T3 text unchanged, UPDATE+CHAIN: YES",
                "T4 zoned packed int uns bin unchanged: YES",
                "mixed -12.50 100.00 -2 256 65536 1",
                "T5 order: LOW",
                "T5 order: BLK",
                "T5 order: AA0",
                "T5 order: AAB",
                "T5 order: AAA",
                "T5 order: none",
                "T6 *LOVAL SETLL READ: LOW",
                "T7 *LOVAL SETGT READ: BLK",
                "T8 field low SETLL READ: LOW",
                "T9 field low SETGT READ: BLK",
                "T10 field low SETLL READE: LOW",
                "T11 field low SETGT READP: LOW",
                "T12 blank SETLL READ: BLK",
                "T13 blank SETGT READ: AA0",
                "T14 blank SETLL READP: LOW",
                "T15 CHAIN low: LOW",
                "T16 CHAIN blank: BLK",
                "T17 CHAIN C1C100: AA0",
                "T18 CHAIN C1C140: AAB",
            ),
            outputOfDBPgm(
                "db/NULINDB",
                listOf(
                    FileMetadata(
                        name = "P26FILE",
                        tableName = "P26FILE",
                        recordFormat = "P26REC",
                        fields =
                            listOf(
                                DbField("K1", StringType(3)),
                                DbField("TX", StringType(120)),
                                DbField("VV", StringType(3)),
                            ),
                        accessFields = listOf("K1"),
                    ),
                ),
                listOf(
                    """
                    CREATE TABLE P26FILE (
                       "__RNN" BIGINT GENERATED ALWAYS AS IDENTITY (START WITH 1) PRIMARY KEY,
                       K1 CHAR(3) DEFAULT '' NOT NULL,
                       TX CHAR(120) DEFAULT '' NOT NULL,
                       VV CHAR(3) DEFAULT '' NOT NULL )
                    """.trimIndent(),
                    "COMMENT ON TABLE P26FILE IS 'P26REC'",
                ),
            ),
        )
    }
}
