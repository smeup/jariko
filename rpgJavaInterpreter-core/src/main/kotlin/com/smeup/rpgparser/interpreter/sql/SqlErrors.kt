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

package com.smeup.rpgparser.interpreter.sql

import com.smeup.rpgparser.interpreter.isTableNotFound
import java.sql.SQLException

/** Outcome of an embedded SQL statement: what the program sees in SQLCODE / SQLSTATE. */
internal data class SqlOutcome(
    val code: Int,
    val state: String,
    val message: String = "",
) {
    companion object {
        val OK = SqlOutcome(0, "00000")
        val NO_DATA = SqlOutcome(100, "02000")
        val TOO_MANY_ROWS = SqlOutcome(-811, "21000", "The result of a SELECT INTO has more than one row")
        val NOT_SUPPORTED = SqlOutcome(-84, "42612", "Unsupported SQL statement")
        val NO_CONNECTION = SqlOutcome(-30080, "08001", "No SQL connection available")
        val CURSOR_ALREADY_OPEN = SqlOutcome(-502, "24502", "The cursor is already open")
        val UNKNOWN_CURSOR = SqlOutcome(-501, "24501", "The cursor is not open")
        val CURSOR_NOT_OPEN_FOR_UPDATE = SqlOutcome(-507, "24501", "The cursor is not open")
        val CURSOR_NOT_POSITIONED = SqlOutcome(-508, "24504", "The cursor is not positioned on a row")
        val CURSOR_NOT_UPDATABLE = SqlOutcome(-510, "42828", "The cursor is not updatable")
        val UNKNOWN_STATEMENT = SqlOutcome(-518, "07003", "The statement is not prepared")
        val HOST_VARIABLE_ERROR = SqlOutcome(-206, "42703", "Host variable not found or not usable")
    }
}

/**
 * Maps a JDBC error to the DB2 SQLCODE/SQLSTATE a RPG program expects. The mapping is by SQLSTATE class, so it works
 * for every database; the SQLSTATE is the one reported by the database.
 */
internal fun SQLException.toSqlOutcome(): SqlOutcome {
    val state = sqlState?.takeIf { it.isNotBlank() } ?: "58004"
    val code =
        when {
            isTableNotFound() -> -204
            state == "23505" -> -803
            state == "23502" -> -407
            state == "23503" -> -530
            state == "23513" -> -545
            state.startsWith("23") -> -530
            state.startsWith("22") -> -302
            state.startsWith("42") -> -104
            state.startsWith("08") -> -30080
            else -> -911
        }
    return SqlOutcome(code, state, message ?: "")
}
