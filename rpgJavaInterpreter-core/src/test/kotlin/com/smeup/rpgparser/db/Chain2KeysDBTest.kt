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
import com.smeup.rpgparser.interpreter.*
import org.junit.BeforeClass
import org.junit.Test
import kotlin.test.assertEquals

open class Chain2KeysDBTest : AbstractTest() {
    companion object {
        @BeforeClass
        @JvmStatic
        fun init() {
            // Chain2KeysDBTestCompiled creates the same table on the suite's shared database
            execute(listOf("DROP TABLE MYFILE2 IF EXISTS", sqlCreateTestTable(), insertRecords()))
        }

        private fun sqlCreateTestTable() =
            """
            CREATE TABLE MYFILE2 (
                "__RNN" BIGINT GENERATED ALWAYS AS IDENTITY (START WITH 1) PRIMARY KEY,
                KY1TST CHAR(5) DEFAULT '' NOT NULL,
                KY2TST DECIMAL(2, 0) DEFAULT 0 NOT NULL,
                DESTST CHAR(40) DEFAULT '' NOT NULL,
                UNIQUE(KY1TST, KY2TST) )
            """.trimIndent()

        private fun insertRecords() =
            "INSERT INTO MYFILE2 (KY1TST, KY2TST, DESTST) VALUES('ABA', 1, 'ABA1'), ('ABC', 1, 'ABC1'), ('ABC', 12, 'ABC12'), ('XYZ', 1, 'XYZ1')"
    }

    @Test
    open fun findsExistingRecord() {
        assertEquals(
            listOf("Found: ABC12"),
            outputOfDBPgm(
                "db/CHAIN2KEYS",
                listOf(createMetadata()),
                emptyList(),
                mapOf("toFind1" to StringValue("ABC"), "toFind2" to StringValue("12")),
            ),
        )
    }

    /**
     * CHAIN, SETLL, READE and READ in loops: on the native runtime they synchronize only the record fields and the
     * KLIST fields, and the loop counters stay native.
     */
    @Test
    open fun fileStatementsInLoops() {
        assertEquals(
            listOf("Chain 1: ABC1", "Chain 2: ABC12", "Chain 3: not found", "Reade: 2 13", "Read: 4 AAAX"),
            outputOfDBPgm("db/NATIVEFILE", listOf(createMetadata()), emptyList()),
        )
    }

    private fun createMetadata() =
        FileMetadata(
            "MYFILE2",
            "MYFILE2",
            "TS2REC",
            listOf(
                DbField("KY1TST", StringType(5)),
                DbField("KY2TST", NumberType(2, 0)),
                DbField("DESTST", StringType(40)),
            ),
            listOf("KY1TST", "KY2TST"),
        )

    @Test
    open fun doesntFindNonExistingRecord() {
        assertEquals(
            listOf("Not found"),
            outputOfDBPgm(
                "db/CHAIN2KEYS",
                listOf(createMetadata()),
                emptyList(),
                mapOf("toFind1" to StringValue("ZZZ"), "toFind2" to StringValue("99")),
            ),
        )
    }
}
