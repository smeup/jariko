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
import com.smeup.rpgparser.db.utilities.executePostgres
import com.smeup.rpgparser.db.utilities.isPostgresAvailable
import com.smeup.rpgparser.db.utilities.outputOfDBPgmPostgres
import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.interpreter.DbField
import com.smeup.rpgparser.interpreter.FileMetadata
import com.smeup.rpgparser.interpreter.StringType
import org.junit.Assume.assumeTrue
import org.junit.Before
import org.junit.Test
import kotlin.test.assertEquals

/**
 * x'00' in a record and in a key on PostgreSQL, which refuses it in a text: reload puts a blank in its place
 * (smeup/reload#168). With an older reload this test fails. Skipped when PostgreSQL is not reachable.
 */
class NulInPostgresTest : AbstractTest() {
    @Before
    fun requirePostgres() = assumeTrue(isPostgresAvailable())

    @Test
    fun nulIsStoredAsBlank() {
        val drop = "DROP TABLE IF EXISTS \"NULPG_T\""
        try {
            assertEquals(
                listOf("CHAIN low: LOW A B", "SETLL *LOVAL, READ: LOW C D"),
                outputOfDBPgmPostgres(
                    programName = "db/NULPG",
                    metadata =
                        listOf(
                            FileMetadata(
                                name = "P26FILE",
                                tableName = "NULPG_T",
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
                    initialSQL =
                        listOf(
                            drop,
                            """
                            CREATE TABLE "NULPG_T" (
                               "__RNN" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                               "K1" CHAR(3) NOT NULL, "TX" CHAR(120) NOT NULL, "VV" CHAR(3) NOT NULL )
                            """.trimIndent(),
                        ),
                    configuration = Configuration(),
                ),
            )
        } finally {
            executePostgres(listOf(drop))
        }
    }
}
