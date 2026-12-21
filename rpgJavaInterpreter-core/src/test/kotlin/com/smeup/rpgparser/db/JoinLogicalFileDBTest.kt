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
import com.smeup.rpgparser.interpreter.JoinMetadata
import com.smeup.rpgparser.interpreter.NumberType
import com.smeup.rpgparser.interpreter.StringType
import org.junit.Test
import kotlin.test.assertEquals

/**
 * Join logical files: the metadata names the primary file in `tableName`, the join in `joinType` and `joins`, and the file
 * each field comes from in its `joinRef`; reload builds the join when it reads (a join logical file is read-only).
 *
 * The RPG program db/JOINLF runs the reads of `docs/ibmi-proof/RPGPROOF23` (smeuperp) on the same data, and the
 * expected lines are the ones that program wrote on IBM i (V7R5, 2026-12-18): P23J1 joins P23HDR to P23DET on
 * HID = DOID (JFILE, JFLD, JDUPSEQ(DLINE)), keyed HID; P23J2 is the same with JDFTVAL (left outer join).
 * Rows in arrival order: P23HDR 3/C003, 1/C001, 2/C002; P23DET 9/1/Z, 2/1/C, 1/2/B, 1/1/A: header 1 has two details,
 * read in JDUPSEQ order (1/1/A before 1/2/B, which arrived first). Other orders: SQLJoinLogicalDuplicatesTest of reload.
 * Each record is shown HID/DLINE/DITEM/HCUST/RRN, where RRN is the INFDS relative record number.
 *
 * What IBM i shows and the metadata reproduces:
 * - the RRN of a join record is the RRN of the record of the primary file (P23HDR), so it is not unique;
 * - the key fields can only be fields of the primary file (CRTLF fails with CPD7986 otherwise);
 * - with JDFTVAL a primary record without secondary records is returned once, with the defaults of the secondary
 *   fields (0, blanks): `joinType` LEFT.
 */
open class JoinLogicalFileDBTest : AbstractTest() {
    /** RPGPROOF23 on P23J1: inner join. */
    @Test
    open fun innerJoin() {
        assertEquals(
            listOf(
                "T01 READ 1/1/A/C001/2 1/2/B/C001/2 2/1/C/C002/3 EOF",
                "T02 CHAIN 1 2 3 1/1/A/C001/2 2/1/C/C002/3 NF",
                "T03 SETLL 1 READE 1 1/1/A/C001/2 1/2/B/C001/2 EOF",
                "T04 SETGT HIVAL READP 2/1/C/C002/3 1/2/B/C001/2 1/1/A/C001/2 EOF",
            ),
            outputOfDBPgm("db/JOINLF", listOf(createMetadata("INNER")), initialSQL()),
        )
    }

    /** RPGPROOF23 on P23J2: JDFTVAL, left outer join. */
    @Test
    open fun leftOuterJoin() {
        assertEquals(
            listOf(
                "T01 READ 1/1/A/C001/2 1/2/B/C001/2 2/1/C/C002/3 3/0//C003/1 EOF",
                "T02 CHAIN 1 2 3 1/1/A/C001/2 2/1/C/C002/3 3/0//C003/1",
                "T03 SETLL 1 READE 1 1/1/A/C001/2 1/2/B/C001/2 EOF",
                "T04 SETGT HIVAL READP 3/0//C003/1 2/1/C/C002/3 1/2/B/C001/2 1/1/A/C001/2 EOF",
            ),
            outputOfDBPgm("db/JOINLF", listOf(createMetadata("LEFT")), initialSQL()),
        )
    }

    private fun createMetadata(joinType: String) =
        FileMetadata(
            name = "ORDERS",
            tableName = "P23HDR",
            recordFormat = "ORDERSR",
            fields =
                listOf(
                    DbField("HID", NumberType(5, 0, "S"), "P23HDR"),
                    DbField("HCUST", StringType(5), "P23HDR"),
                    DbField("DLINE", NumberType(3, 0, "S"), "P23DET"),
                    DbField("DITEM", StringType(5), "P23DET"),
                ),
            accessFields = listOf("HID"),
            joinType = joinType,
            joins = listOf(JoinMetadata(from = "P23HDR", to = "P23DET", fields = listOf("HID=DOID"), dupSeq = listOf("DLINE"))),
        )

    private fun initialSQL() =
        listOf(
            "DROP TABLE P23HDR IF EXISTS",
            "DROP TABLE P23DET IF EXISTS",
            """
            CREATE TABLE P23HDR (
               "__RNN" BIGINT GENERATED ALWAYS AS IDENTITY (START WITH 1) PRIMARY KEY,
               HID DECIMAL(5, 0) DEFAULT 0 NOT NULL,
               HCUST CHAR(5) DEFAULT '' NOT NULL )
            """.trimIndent(),
            """
            CREATE TABLE P23DET (
               "__RNN" BIGINT GENERATED ALWAYS AS IDENTITY (START WITH 1) PRIMARY KEY,
               DOID DECIMAL(5, 0) DEFAULT 0 NOT NULL,
               DLINE DECIMAL(3, 0) DEFAULT 0 NOT NULL,
               DITEM CHAR(5) DEFAULT '' NOT NULL )
            """.trimIndent(),
        ) +
            listOf("3/C003", "1/C001", "2/C002").map { row ->
                val (hid, hcust) = row.split("/")
                "INSERT INTO P23HDR (HID, HCUST) VALUES ($hid, '$hcust')"
            } +
            listOf("9/1/Z", "2/1/C", "1/2/B", "1/1/A").map { row ->
                val (doid, dline, ditem) = row.split("/")
                "INSERT INTO P23DET (DOID, DLINE, DITEM) VALUES ($doid, $dline, '$ditem')"
            }
}
