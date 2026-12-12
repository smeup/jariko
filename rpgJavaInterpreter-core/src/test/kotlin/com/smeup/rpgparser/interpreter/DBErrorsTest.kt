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

package com.smeup.rpgparser.interpreter

import org.junit.Test
import java.sql.SQLException
import kotlin.test.assertFalse
import kotlin.test.assertTrue

class DBErrorsTest {
    @Test
    fun missingTableIsRecognizedOnTheSupportedDatabases() {
        assertTrue(SQLException("[SQL0204] B£G40EWK in *LIBL di tipo *FILE non trovato.", "42704", -204).isTableNotFound())
        assertTrue(SQLException("relation \"x\" does not exist", "42P01").isTableNotFound())
        assertTrue(SQLException("Table 'db.x' doesn't exist", "42S02").isTableNotFound())
        assertTrue(SQLException("user lacks privilege or object not found: X", "42501").isTableNotFound())
    }

    @Test
    fun missingTableIsRecognizedInsideAWrappedException() {
        val wrapped = RuntimeException("Program B£G40E - Issue executing SetllStmt", SQLException("not found", "42704"))
        assertTrue(wrapped.isTableNotFound())
    }

    @Test
    fun otherDatabaseErrorsAreNotMissingTables() {
        assertFalse(SQLException("connection lost", "08006").isTableNotFound())
        assertFalse(SQLException("syntax error", "42601").isTableNotFound())
        assertFalse(SQLException("user lacks privilege on X", "42501").isTableNotFound())
        assertFalse(RuntimeException("boom").isTableNotFound())
    }
}
