/*
 * Copyright 2019 Sme.UP S.p.A.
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

package com.smeup.rpgparser.interpreter.sql

import org.junit.Test
import kotlin.test.assertEquals

class SqlIdentifiersTest {
    @Test
    fun tablesAndColumnsAreQuotedInUpperCase() {
        assertEquals(
            "SELECT * FROM \"MUDB010F\" ORDER BY \"F§D01A\" FOR READ ONLY",
            quoteIdentifiers("SELECT * FROM MUDB010F ORDER BY F§D01A FOR READ ONLY"),
        )
    }

    @Test
    fun lowerCaseNamesAreFoldedLikeDb2() {
        assertEquals("select \"A\" from \"T\"", quoteIdentifiers("select a from t"))
    }

    @Test
    fun quotedIdentifiersAndLiteralsAreLeftAlone() {
        assertEquals(
            "SELECT \"a\" FROM \"MyTab\" WHERE \"X\" = 'it''s from t' AND \"Y\" = ?",
            quoteIdentifiers("SELECT \"a\" FROM \"MyTab\" WHERE X = 'it''s from t' AND Y = ?"),
        )
    }

    @Test
    fun functionsAreNotQuotedButSameNameColumnsAre() {
        assertEquals(
            "SELECT COALESCE(MIN(\"F§D01A\"), 0), COALESCE(MAX(\"F§D01A\"), 0) INTO ?, ? FROM \"MUDB010F\"",
            quoteIdentifiers("SELECT COALESCE(MIN(F§D01A), 0), COALESCE(MAX(F§D01A), 0) INTO ?, ? FROM MUDB010F"),
        )
        assertEquals("SELECT \"DATE\" FROM \"T\"", quoteIdentifiers("SELECT DATE FROM T"))
        assertEquals("SELECT DATE(\"D\") FROM \"T\"", quoteIdentifiers("SELECT DATE(D) FROM T"))
    }

    @Test
    fun rrnIsMappedToTheRelativeRecordNumberColumn() {
        assertEquals(
            "SELECT * FROM \"MUDB020F\" \"A\" ORDER BY \"A\".\"__RNN\" FOR READ ONLY",
            quoteIdentifiers("SELECT * FROM MUDB020F A ORDER BY RRN(A) FOR READ ONLY"),
        )
        assertEquals(
            "SELECT COALESCE(MIN(\"T\".\"__RNN\"), 0) FROM \"MUDB020F\" \"T\"",
            quoteIdentifiers("SELECT COALESCE(MIN(RRN(T)), 0) FROM MUDB020F T"),
        )
    }

    @Test
    fun aMarkerComparedWithRrnIsCastToBigintSoThePrimaryKeyIsUsed() {
        assertEquals(
            "SELECT * FROM \"MUDB040F\" \"T\" WHERE \"T\".\"__RNN\" = CAST(? AS BIGINT)",
            quoteIdentifiers("SELECT * FROM MUDB040F T WHERE RRN(T) = ?"),
        )
        assertEquals(
            "DELETE FROM \"MUDB040F\" \"T\" WHERE \"T\".\"__RNN\">=CAST(? AS BIGINT) AND \"A\" = ?",
            quoteIdentifiers("DELETE FROM MUDB040F T WHERE RRN(T)>=? AND A = ?"),
        )
        assertEquals(
            "SELECT * FROM \"T\" WHERE CAST(? AS BIGINT) <> \"T\".\"__RNN\"",
            quoteIdentifiers("SELECT * FROM T WHERE ? <> RRN(T)"),
        )
        // not a comparison with a marker: unchanged
        assertEquals(
            "SELECT * FROM \"T\" WHERE \"T\".\"__RNN\" = 5 AND \"B\" = ? ORDER BY \"T\".\"__RNN\"",
            quoteIdentifiers("SELECT * FROM T WHERE RRN(T) = 5 AND B = ? ORDER BY RRN(T)"),
        )
    }

    @Test
    fun qualifiedNamesAndAliasesAreQuotedPartByPart() {
        assertEquals(
            "SELECT \"T\".\"A\", \"T\".* FROM \"LIB\".\"TAB\" AS \"T\" WHERE \"T\".\"B\" > 10",
            quoteIdentifiers("SELECT t.a, t.* FROM lib.tab AS t WHERE t.b > 10"),
        )
    }

    @Test
    fun castsAreNotQuoted() {
        assertEquals(
            "SELECT \"A\"::numeric, CAST(\"B\" AS INTEGER) FROM \"T\"",
            quoteIdentifiers("SELECT A::numeric, CAST(B AS INTEGER) FROM T"),
        )
    }

    @Test
    fun numbersAreNotIdentifiers() {
        assertEquals(
            "SELECT \"A\" FROM \"T\" WHERE \"A\" > 1.5e3 AND \"B\" = 10",
            quoteIdentifiers("SELECT A FROM T WHERE A > 1.5e3 AND B = 10"),
        )
    }

    @Test
    fun extractFieldIsNotAnIdentifier() {
        assertEquals("SELECT EXTRACT(YEAR FROM \"D\") FROM \"T\"", quoteIdentifiers("SELECT EXTRACT(YEAR FROM D) FROM T"))
    }

    @Test
    fun typedLiteralsAreNotIdentifiers() {
        assertEquals(
            "SELECT \"A\" FROM \"T\" WHERE \"D\" > DATE '2020-03-04'",
            quoteIdentifiers("SELECT A FROM T WHERE D > DATE '2020-03-04'"),
        )
    }
}
