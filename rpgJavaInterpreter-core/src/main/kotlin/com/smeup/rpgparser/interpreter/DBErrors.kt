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

import java.sql.SQLException

/**
 * SQLSTATEs reported by the supported databases when a table does not exist:
 * - 42704: undefined object (Db2 for i, SQL0204);
 * - 42P01: undefined table (PostgreSQL);
 * - 42S02: base table or view not found (MySQL).
 */
private val TABLE_NOT_FOUND_SQL_STATES = setOf("42704", "42P01", "42S02")

private const val HSQLDB_SQL_STATE = "42501"
private const val HSQLDB_OBJECT_NOT_FOUND_MESSAGE = "object not found"

/**
 * True when this exception, or one of its causes, is a database error saying that the table does not exist.
 * It is deliberately narrow: a lost connection, a syntax error or a missing privilege must not match.
 */
internal fun Throwable.isTableNotFound(): Boolean =
    generateSequence(this) { it.cause?.takeIf { cause -> cause !== it } }
        .take(MAX_CAUSE_DEPTH)
        .filterIsInstance<SQLException>()
        .flatMap { generateSequence(it) { e -> e.nextException } }
        .any { it.isTableNotFoundSqlException() }

private const val MAX_CAUSE_DEPTH = 16

private fun SQLException.isTableNotFoundSqlException(): Boolean =
    sqlState in TABLE_NOT_FOUND_SQL_STATES ||
        // HSQLDB uses 42501 also for missing privileges: the message tells the two apart
        (sqlState == HSQLDB_SQL_STATE && message?.contains(HSQLDB_OBJECT_NOT_FOUND_MESSAGE, ignoreCase = true) == true)
