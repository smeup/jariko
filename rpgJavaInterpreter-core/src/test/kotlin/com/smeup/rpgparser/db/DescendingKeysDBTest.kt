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
import com.smeup.rpgparser.interpreter.toReloadMetadata
import org.junit.Test
import kotlin.test.assertEquals
import com.smeup.dbnative.model.JoinMetadata as ReloadJoinMetadata

/**
 * Keys declared `DESCEND` in the DDS. In the metadata a descending key is written in `accessFields` as the field name
 * followed by `DESC` (`"F§D04C DESC"`, as in MUDB042L); jariko passes the field names and the direction to reload.
 *
 * The RPG programs db/DESCKEYS1 and db/DESCKEYS2 run the operations of `docs/ibmi-proof/RPGPROOF17` and `RPGPROOF18`
 * (smeuperp) on the same data, and the expected lines are the output of those programs on IBM i (V7R5, 2026-12-16):
 * logical P17L1 has `KA DESCEND, KC`, logical P17L2 has `KA, KC DESCEND`, both FIFO; rows written in the arrival
 * order 200/10/R1, 100/20/R2, 300/10/R3, 200/30/R4, 200/10/R5, 100/10/R6, 300/20/R7. Left out: a CHAIN on a partial
 * key (on the default dialect of the test database reload does not order an uncapped CHAIN, with ascending keys too)
 * and READP right after READ (reload refuses a change of read direction without a positioning in between).
 */
open class DescendingKeysDBTest : AbstractTest() {
    @Test
    open fun descendingFirstKey() {
        assertEquals(
            listOf(
                "T01 READ 300/10/R3 300/20/R7 200/10/R1 200/10/R5 200/30/R4 100/10/R6 100/20/R2 EOF",
                "T02 SETGT HIVAL READP EOF",
                "T04 SETLL 200/10 READx3 200/10/R1 200/10/R5 200/30/R4",
                "T05 SETLL 250/0 READx2 200/10/R1 200/10/R5",
                "T06 SETLL 200 READx3 200/10/R1 200/10/R5 200/30/R4",
                "T07 SETGT 200 READx2 100/10/R6 100/20/R2",
                "T08 SETGT 200/10 READx2 200/30/R4 100/10/R6",
                "T09 SETLL 200 READPx2 300/20/R7 300/10/R3",
                "T10 SETGT 200 READPE 200 200/30/R4 200/10/R5 200/10/R1 EOF",
                "T11 SETLL 200 READE 200 200/10/R1 200/10/R5 200/30/R4 EOF",
                "T12 CHAIN 250,200/30,200/10 EOF 200/30/R4 200/10/R1",
                "T13 SETLL 250|999|50 READ 200/10/R1 300/10/R3 EOF",
                "T14 SETLL 250 READP 300/20/R7",
                "T15 SETGT 200/30 READPx2 200/30/R4 200/10/R5",
                "T16 SETLL 200/20 READx2 200/30/R4 100/10/R6",
                "T18 SETLL 200/10 READE 200/10 200/10/R1 200/10/R5 EOF",
                "T19 SETGT 250 READx2 200/10/R1 200/10/R5",
                "T20 SETLL 300/15 READ 300/20/R7",
            ),
            outputOfDBPgm("db/DESCKEYS1", listOf(createMetadata("P17L1", "P17TAB1", listOf("KA DESC", "KC"))), initialSQL("P17TAB1")),
        )
    }

    @Test
    open fun descendingSecondKey() {
        assertEquals(
            listOf(
                "T01 READ 100/20/R2 100/10/R6 200/30/R4 200/10/R1 200/10/R5 300/20/R7 300/10/R3 EOF",
                "T02 SETGT HIVAL READP 300/10/R3 300/20/R7 200/10/R5 200/10/R1 200/30/R4 100/10/R6 100/20/R2 EOF",
                "T04 SETLL 200/10 READx3 200/10/R1 200/10/R5 300/20/R7",
                "T05 SETLL 250/0 READx2 300/20/R7 300/10/R3",
                "T06 SETLL 200 READx3 200/30/R4 200/10/R1 200/10/R5",
                "T07 SETGT 200 READx2 300/20/R7 300/10/R3",
                "T08 SETGT 200/10 READx2 300/20/R7 300/10/R3",
                "T09 SETLL 200 READPx2 100/10/R6 100/20/R2",
                "T10 SETGT 200 READPE 200 200/10/R5 200/10/R1 200/30/R4 EOF",
                "T11 SETLL 200 READE 200 200/30/R4 200/10/R1 200/10/R5 EOF",
                "T12 CHAIN 250,200/30,200/10 EOF 200/30/R4 200/10/R1",
                "T13 SETLL 250|999|50 READ 300/20/R7 EOF 100/20/R2",
                "T14 SETLL 250 READP 200/10/R5",
                "T15 SETGT 200/30 READPx2 200/30/R4 100/10/R6",
                "T16 SETLL 200/20 READx2 200/10/R1 200/10/R5",
                "T18 SETLL 200/10 READE 200/10 200/10/R1 200/10/R5 EOF",
                "T19 SETGT 250 READx2 300/20/R7 300/10/R3",
                "T20 SETLL 300/15 READ 300/10/R3",
            ),
            outputOfDBPgm("db/DESCKEYS2", listOf(createMetadata("P17L2", "P17TAB2", listOf("KA", "KC DESC"))), initialSQL("P17TAB2")),
        )
    }

    /**
     * The metadata of a logical file as generated for MUDB042L: keys `F§D04C` DESCEND and `F§D04A`, plus attributes
     * jariko does not use (`unique`, `joinFile`, `joinType`, `joinFields`, `implicitWhere`: old metadata, ignored).
     */
    @Test
    open fun metadataWithDescendingKeyAndExtraAttributes() {
        val json =
            """
            {"name": "MUDB042L", "tableName": "MUDB040F", "recordFormat": "MUDB04R", "unique": false,
            "joinFile": "", "joinType": "", "joinFields": [],
            "fields": [
            { "fieldName": "F§D04A", "type":{"type":"com.smeup.rpgparser.interpreter.NumberType","entireDigits":10, "decimalDigits":0, "rpgType":"S"}},
            { "fieldName": "F§D04B", "type":{"type":"com.smeup.rpgparser.interpreter.StringType","length":1, "varying":false}},
            { "fieldName": "F§D04C", "type":{"type":"com.smeup.rpgparser.interpreter.NumberType","entireDigits":8, "decimalDigits":0, "rpgType":"S"}}
            ], "accessFields": [ "F§D04C DESC", "F§D04A"], "implicitWhere": ""}
            """.trimIndent()
        val metadata = FileMetadata.createInstance(json)
        assertEquals(listOf(NumberType(8, 0, "S"), NumberType(10, 0, "S")), metadata.accessFieldsType)
        val reload = metadata.toReloadMetadata()
        assertEquals(listOf("F§D04C", "F§D04A"), reload.fileKeys)
        assertEquals(setOf("F§D04C"), reload.descendingKeys)
        assertEquals(emptyList(), reload.joins)
    }

    /**
     * The join attributes (`joinType`, `joins`, the `joinRef` of each field) are passed to reload, which builds the join
     * (see JoinLogicalFileDBTest); select/omit (`implicitWhere`) is passed too (see SelectOmitDBTest).
     */
    @Test
    open fun metadataWithSelectOmitAndJoinIsPassedToReload() {
        val selectOmit =
            FileMetadata.createInstance(
                """
                {"name": "MUDB045L", "tableName": "MUDB040F", "recordFormat": "MUDB04R", "unique": false,
                "joinType": "", "joins": [],
                "fields": [{ "fieldName": "F§D04B", "type":{"type":"com.smeup.rpgparser.interpreter.StringType","length":1, "varying":false}}],
                "accessFields": [ "F§D04B"], "implicitWhere": "\"F§D04B\" IN ('A', 'Z')"}
                """.trimIndent(),
            )
        assertEquals("\"F§D04B\" IN ('A', 'Z')", selectOmit.toReloadMetadata().implicitWhere)
        assertEquals(emptyList(), selectOmit.toReloadMetadata().joins)
        val join =
            FileMetadata.createInstance(
                """
                {"name": "MUDB040J", "tableName": "MUDB040F", "recordFormat": "MUDB40J", "unique": false,
                "joinType": "INNER", "joins": [{ "from": "MUDB040F", "to": "MUDB050F", "fields": [ "F§D04A=F§D05A"], "dupSeq": []}],
                "fields": [
                { "fieldName": "F§D04A", "joinRef": "MUDB040F", "type":{"type":"com.smeup.rpgparser.interpreter.NumberType","entireDigits":10, "decimalDigits":0, "rpgType":"S"}},
                { "fieldName": "F§D05B", "joinRef": "MUDB050F", "type":{"type":"com.smeup.rpgparser.interpreter.StringType","length":1, "varying":false}}
                ],
                "accessFields": [ "F§D04A"], "implicitWhere": ""}
                """.trimIndent(),
            )
        val reload = join.toReloadMetadata()
        assertEquals("INNER", reload.joinType)
        assertEquals(
            listOf(ReloadJoinMetadata("MUDB040F", "MUDB050F", listOf("F§D04A=F§D05A"), emptyList())),
            reload.joins,
        )
        assertEquals(listOf("MUDB040F", "MUDB050F"), reload.fields.map { it.joinRef })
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
