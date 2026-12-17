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
import com.smeup.rpgparser.interpreter.NumberType
import com.smeup.rpgparser.interpreter.StringType
import org.junit.Test
import kotlin.test.assertEquals

/**
 * Logical files with select/omit rules: in the metadata, `implicitWhere` is the DDS rules as an SQL condition on the
 * physical table; jariko passes it to reload, which reads only the records that meet it.
 *
 * The RPG program db/SELOMIT runs the reads of `docs/ibmi-proof/RPGPROOF19`-`22` (smeuperp) on the same data, with
 * the rules of each of them in the metadata of P19L4, and the expected lines are the output of those programs on
 * IBM i (V7R5, 2026-12-16; logicals FIFO keyed KD, KA, DYNSLT No). Rows in arrival order, KD/KA/VB/VC/VV:
 * K1/1001/A/20260101/R1, K1/1000/A/20260101/R2, K2/2000/Z/20250630/R3, K2/2001/B/20250629/R4, K3/3000/C/20260601/R5,
 * K3/3001/D/20260602/R6, K4/4000/E/20261231/R7, K4/4001/A/20270101/R8, K1/1001/Z/20261231/R9, K5/5000/X/20250101/R10.
 * Left out: T03, a CHAIN on a partial key (on the default dialect of the test database reload does not order an
 * uncapped CHAIN), and the writes of T10-T13 (checked in reload, SQLSelectOmitTest).
 */
open class SelectOmitDBTest : AbstractTest() {
    /** RPGPROOF19: P19L4, the rules of MUDB044L. */
    @Test
    open fun rulesOfMudb044lOmitsSelectAndImplicitOmit() {
        assertEquals(
            listOf(
                "T01 READ K1/1001/R1 K3/3000/R5 EOF",
                "T02 SETGT HIVAL READP K3/3000/R5 K1/1001/R1 EOF",
                "T04 CHAIN K1/1000 K1/1001 K5/5000 EOF K1/1001/R1 EOF",
                "T05 SETLL K2 READx2 K3/3000/R5 EOF",
                "T06 SETGT K1 READ SETGT K3 READP K3/3000/R5 K3/3000/R5",
                "T07 SETLL K1 READE K1 K1/1001/R1 EOF",
                "T08 SETGT K1 READPE K1 K1/1001/R1 EOF",
                "T09 SETLL EQ K5 K1/1000 K1 K2/2001 EQ=0 EQ=0 EQ=1 EQ=0",
            ),
            outputOfDBPgm(
                "db/SELOMIT",
                listOf(
                    createMetadata(
                        "P19TAB4",
                        "NOT(\"KA\" <= 1000) AND NOT(\"VC\" < 20250630) AND NOT(\"VC\" > 20260601) AND \"VB\" IN ('A', 'B', 'C', 'D')",
                    ),
                ),
                initialSQL("P19TAB4"),
            ),
        )
    }

    /** RPGPROOF20: P19L5, the rules of MUDB045L. */
    @Test
    open fun rulesOfMudb045lSelectValues() {
        assertEquals(
            listOf(
                "T01 READ K1/1000/R2 K1/1001/R1 K1/1001/R9 K2/2000/R3 K4/4001/R8 EOF",
                "T02 SETGT HIVAL READP K4/4001/R8 K2/2000/R3 K1/1001/R9 K1/1001/R1 K1/1000/R2 EOF",
                "T04 CHAIN K1/1000 K1/1001 K5/5000 K1/1000/R2 K1/1001/R1 EOF",
                "T05 SETLL K2 READx2 K2/2000/R3 K4/4001/R8",
                "T06 SETGT K1 READ SETGT K3 READP K2/2000/R3 K2/2000/R3",
                "T07 SETLL K1 READE K1 K1/1000/R2 K1/1001/R1 K1/1001/R9 EOF",
                "T08 SETGT K1 READPE K1 K1/1001/R9 K1/1001/R1 K1/1000/R2 EOF",
                "T09 SETLL EQ K5 K1/1000 K1 K2/2001 EQ=0 EQ=1 EQ=1 EQ=0",
            ),
            outputOfDBPgm("db/SELOMIT", listOf(createMetadata("P19TAB5", "\"VB\" IN ('A', 'Z')")), initialSQL("P19TAB5")),
        )
    }

    /** RPGPROOF21: P19L6, the rules of MUDB046L. */
    @Test
    open fun rulesOfMudb046lSelectRange() {
        assertEquals(
            listOf(
                "T01 READ K1/1000/R2 K1/1001/R1 K1/1001/R9 K3/3000/R5 K3/3001/R6 K4/4000/R7 EOF",
                "T02 SETGT HIVAL READP K4/4000/R7 K3/3001/R6 K3/3000/R5 K1/1001/R9 K1/1001/R1 K1/1000/R2 EOF",
                "T04 CHAIN K1/1000 K1/1001 K5/5000 K1/1000/R2 K1/1001/R1 EOF",
                "T05 SETLL K2 READx2 K3/3000/R5 K3/3001/R6",
                "T06 SETGT K1 READ SETGT K3 READP K3/3000/R5 K3/3001/R6",
                "T07 SETLL K1 READE K1 K1/1000/R2 K1/1001/R1 K1/1001/R9 EOF",
                "T08 SETGT K1 READPE K1 K1/1001/R9 K1/1001/R1 K1/1000/R2 EOF",
                "T09 SETLL EQ K5 K1/1000 K1 K2/2001 EQ=0 EQ=1 EQ=1 EQ=0",
            ),
            outputOfDBPgm(
                "db/SELOMIT",
                listOf(createMetadata("P19TAB6", "\"VC\" >= 20260101 AND \"VC\" <= 20261231")),
                initialSQL("P19TAB6"),
            ),
        )
    }

    /** RPGPROOF22: P19L2, the rules of MUDB024L. */
    @Test
    open fun rulesOfMudb024lOmitsOnlyAndImplicitSelect() {
        assertEquals(
            listOf(
                "T01 READ K2/2001/R4 K3/3000/R5 K3/3001/R6 K4/4000/R7 K5/5000/R10 EOF",
                "T02 SETGT HIVAL READP K5/5000/R10 K4/4000/R7 K3/3001/R6 K3/3000/R5 K2/2001/R4 EOF",
                "T04 CHAIN K1/1000 K1/1001 K5/5000 EOF EOF K5/5000/R10",
                "T05 SETLL K2 READx2 K2/2001/R4 K3/3000/R5",
                "T06 SETGT K1 READ SETGT K3 READP K2/2001/R4 K3/3001/R6",
                "T07 SETLL K1 READE K1 EOF",
                "T08 SETGT K1 READPE K1 EOF",
                "T09 SETLL EQ K5 K1/1000 K1 K2/2001 EQ=1 EQ=0 EQ=0 EQ=1",
            ),
            outputOfDBPgm(
                "db/SELOMIT",
                listOf(createMetadata("P19TAB2", "NOT(\"VB\" = 'A') AND NOT(\"VB\" = 'Z')")),
                initialSQL("P19TAB2"),
            ),
        )
    }

    private fun createMetadata(
        tableName: String,
        implicitWhere: String,
    ) = FileMetadata(
        name = "P19L4",
        tableName = tableName,
        recordFormat = "P19REC",
        fields =
            listOf(
                DbField("KD", StringType(3)),
                DbField("KA", NumberType(5, 0, "S")),
                DbField("VB", StringType(1)),
                DbField("VC", NumberType(8, 0, "S")),
                DbField("VV", StringType(3)),
            ),
        accessFields = listOf("KD", "KA"),
        implicitWhere = implicitWhere,
    )

    private fun initialSQL(tableName: String) =
        listOf(
            """
            CREATE TABLE $tableName (
               "__RNN" BIGINT GENERATED ALWAYS AS IDENTITY (START WITH 1) PRIMARY KEY,
               KD CHAR(3) DEFAULT '' NOT NULL,
               KA DECIMAL(5, 0) DEFAULT 0 NOT NULL,
               VB CHAR(1) DEFAULT '' NOT NULL,
               VC DECIMAL(8, 0) DEFAULT 0 NOT NULL,
               VV CHAR(3) DEFAULT '' NOT NULL )
            """.trimIndent(),
            "COMMENT ON TABLE $tableName IS 'P19REC'",
        ) +
            listOf(
                "K1/1001/A/20260101",
                "K1/1000/A/20260101",
                "K2/2000/Z/20250630",
                "K2/2001/B/20250629",
                "K3/3000/C/20260601",
                "K3/3001/D/20260602",
                "K4/4000/E/20261231",
                "K4/4001/A/20270101",
                "K1/1001/Z/20261231",
                "K5/5000/X/20250101",
            ).mapIndexed { i, row ->
                val (kd, ka, vb, vc) = row.split("/")
                "INSERT INTO $tableName (KD, KA, VB, VC, VV) VALUES('$kd', $ka, '$vb', $vc, 'R${i + 1}')"
            }
}
