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
import com.smeup.rpgparser.interpreter.DbField
import com.smeup.rpgparser.interpreter.FileMetadata
import com.smeup.rpgparser.interpreter.StringType
import org.junit.Test
import kotlin.test.assertEquals

/**
 * Regression for `*HIVAL SETGT` on an unkeyed (arrival sequence) file, as in MUDB01A103 (method 0F),
 * where it finds the maximum Relative Record Number of the physical file. The search argument of an
 * unkeyed file is an RRN, so `*HIVAL` must be turned into an RRN that is past the last record
 * (`DBFileMap`/`createKList`) instead of failing with
 * `TODO("'HiValValue.asString' is not yet implemented")`.
 *
 * Expected results are the ones proven on IBM i by `docs/ibmi-proof/RPGPROOF14`: `*HIVAL SETGT` then
 * `READP` returns the last record, `*HIVAL SETGT` then `READ` hits end of file, and on an empty file
 * `READP` hits end of file.
 */
open class SetgtHivalUnkeyedDBTest : AbstractTest() {
    @Test
    open fun executeSETGTHIVALUNKEYED() {
        assertEquals(
            listOf("Last: Third", "Next: EOF"),
            outputOfDBPgm(
                "db/SETGTHIVALUNKEYED",
                listOf(createMetadata("HVUNKEYED", "HVFMT")),
                listOf(
                    sqlCreateTestTable("HVUNKEYED"),
                    recordFormatTestTable("HVUNKEYED", "HVFMT"),
                    insertTestRecord("HVUNKEYED", "A0001", "First"),
                    insertTestRecord("HVUNKEYED", "A0002", "Second"),
                    insertTestRecord("HVUNKEYED", "A0003", "Third"),
                ),
            ),
        )
    }

    @Test
    open fun executeSETGTHIVALUNKEYEDEMPTY() {
        assertEquals(
            listOf("Last: none", "Next: EOF"),
            outputOfDBPgm(
                "db/SETGTHIVALUNKEYEDEMPTY",
                listOf(createMetadata("HVEMPTY", "HVFMTE")),
                listOf(
                    sqlCreateTestTable("HVEMPTY"),
                    recordFormatTestTable("HVEMPTY", "HVFMTE"),
                ),
            ),
        )
    }

    @Test
    open fun executeSETLLHIVALUNKEYED() {
        assertEquals(
            listOf("Last: Third"),
            outputOfDBPgm(
                "db/SETLLHIVALUNKEYED",
                listOf(createMetadata("HVSETLL", "HVFMTL")),
                listOf(
                    sqlCreateTestTable("HVSETLL"),
                    recordFormatTestTable("HVSETLL", "HVFMTL"),
                    insertTestRecord("HVSETLL", "A0001", "First"),
                    insertTestRecord("HVSETLL", "A0002", "Second"),
                    insertTestRecord("HVSETLL", "A0003", "Third"),
                ),
            ),
        )
    }

    // accessFields = emptyList(): the file has no key from jariko's point of view, so every
    // positioning/read argument is a Relative Record Number
    private fun createMetadata(
        name: String,
        recordFormat: String,
    ) = FileMetadata(
        name = name,
        tableName = name,
        recordFormat = recordFormat,
        fields =
            listOf(
                DbField("KEYTST", StringType(5)),
                DbField("DESTST", StringType(40)),
            ),
        accessFields = emptyList(),
    )

    // A physical identity column is kept on the table: reload's Relative Record Number support
    // derives row order from it, independently of whether the RPG side declares any access field
    private fun sqlCreateTestTable(name: String) =
        """
        CREATE TABLE $name (
           "__RNN" BIGINT GENERATED ALWAYS AS IDENTITY (START WITH 1) PRIMARY KEY,
           KEYTST CHAR(5) DEFAULT '' NOT NULL,
           DESTST CHAR(40) DEFAULT '' NOT NULL )
        """.trimIndent()

    private fun recordFormatTestTable(
        tableName: String,
        recordFormat: String,
    ) = "COMMENT ON TABLE $tableName IS '$recordFormat'"

    private fun insertTestRecord(
        tableName: String,
        key: String,
        description: String,
    ) = "INSERT INTO $tableName (KEYTST, DESTST) VALUES('$key', '$description')"
}
