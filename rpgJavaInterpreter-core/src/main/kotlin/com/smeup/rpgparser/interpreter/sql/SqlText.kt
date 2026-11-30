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

// Pure text helpers for embedded SQL: no database, no interpreter.

/** Kind of an embedded SQL statement, from its first keyword. */
internal enum class SqlKind {
    SELECT,
    INSERT,
    UPDATE,
    DELETE,
    PREPARE,
    EXECUTE,
    DECLARE,
    OPEN,
    FETCH,
    CLOSE,
    COMMIT,
    ROLLBACK,
    SET,
    OTHER,
}

internal fun classify(sql: String): SqlKind {
    val first = sql.trimStart().takeWhile { it.isLetter() }.uppercase()
    return SqlKind.values().firstOrNull { it.name == first && it != SqlKind.OTHER } ?: SqlKind.OTHER
}

/** SQL with every host variable replaced by `?`; [hostVariables] are the names, in order of appearance, upper case. */
internal data class ParsedSql(
    val sql: String,
    val hostVariables: List<String>,
)

private fun isHostVarStart(c: Char) = c.isLetter() || c in "£§@#\$_"

private fun isHostVarPart(c: Char) = c.isLetterOrDigit() || c in "£§@#\$_"

/**
 * Replaces the host variables (`:name`, `:ds.field`) with `?`.
 * Quoted literals and identifiers are left untouched, and so is the PostgreSQL cast `::`.
 */
internal fun parseHostVariables(sql: String): ParsedSql {
    val out = StringBuilder()
    val names = mutableListOf<String>()
    var i = 0
    while (i < sql.length) {
        val c = sql[i]
        when {
            c == '\'' || c == '"' -> {
                val end = skipQuoted(sql, i)
                out.append(sql, i, end)
                i = end
            }
            c == ':' && i + 1 < sql.length && sql[i + 1] == ':' -> {
                out.append("::")
                i += 2
            }
            c == ':' && i + 1 < sql.length && isHostVarStart(sql[i + 1]) -> {
                var j = i + 1
                while (j < sql.length && (isHostVarPart(sql[j]) || (sql[j] == '.' && j + 1 < sql.length && isHostVarStart(sql[j + 1])))) j++
                names.add(sql.substring(i + 1, j).uppercase())
                out.append('?')
                i = j
            }
            else -> {
                out.append(c)
                i++
            }
        }
    }
    return ParsedSql(out.toString(), names)
}

/** Index just after the closing quote of the literal starting at [start]; a doubled quote is an escaped one. */
private fun skipQuoted(
    sql: String,
    start: Int,
): Int {
    val quote = sql[start]
    var i = start + 1
    while (i < sql.length) {
        if (sql[i] == quote) {
            if (i + 1 < sql.length && sql[i + 1] == quote) {
                i += 2
            } else {
                return i + 1
            }
        } else {
            i++
        }
    }
    return sql.length
}

/** A statement whose `INTO :a, :b` clause has been taken out. */
internal data class SqlWithInto(
    val sql: String,
    val intoVariables: List<String>,
)

/**
 * Takes the `INTO :host1, :host2` clause out of [sql] (SELECT INTO / FETCH INTO).
 * `INSERT INTO table` is not touched: the INTO of a host clause is the one followed by a `:`.
 * Returns null if the statement has no such clause.
 */
internal fun extractIntoClause(sql: String): SqlWithInto? {
    var i = 0
    while (i < sql.length) {
        val c = sql[i]
        if (c == '\'' || c == '"') {
            i = skipQuoted(sql, i)
            continue
        }
        if (isIntoKeywordAt(sql, i)) {
            var j = i + 4
            while (j < sql.length && sql[j].isWhitespace()) j++
            if (j < sql.length && sql[j] == ':') {
                val names = mutableListOf<String>()
                while (j < sql.length && sql[j] == ':') {
                    var k = j + 1
                    while (k < sql.length &&
                        (isHostVarPart(sql[k]) || (sql[k] == '.' && k + 1 < sql.length && isHostVarStart(sql[k + 1])))
                    ) {
                        k++
                    }
                    names.add(sql.substring(j + 1, k).uppercase())
                    j = k
                    while (j < sql.length && sql[j].isWhitespace()) j++
                    if (j < sql.length && sql[j] == ',') {
                        j++
                        while (j < sql.length && sql[j].isWhitespace()) j++
                    } else {
                        break
                    }
                }
                val rest = sql.substring(j)
                val head = sql.substring(0, i).trimEnd()
                return SqlWithInto(if (rest.isBlank()) head else "$head $rest", names)
            }
        }
        i++
    }
    return null
}

private fun isIntoKeywordAt(
    sql: String,
    i: Int,
): Boolean =
    sql.regionMatches(i, "INTO", 0, 4, ignoreCase = true) &&
        (i == 0 || !isHostVarPart(sql[i - 1])) &&
        (i + 4 >= sql.length || sql[i + 4].isWhitespace())

private val TABLE_REGEX = Regex("""\b(?:FROM|INTO|UPDATE|JOIN)\s+([^\s,;()]+)""", RegexOption.IGNORE_CASE)

/**
 * Name used to resolve the connection of a statement: the first table it names, without library/schema qualifier or quotes.
 * `*` (the catch-all of the connection configuration) if the statement names no table.
 */
internal fun firstTableName(sql: String): String {
    val raw = TABLE_REGEX.find(sql)?.groupValues?.get(1) ?: return "*"
    if (raw.startsWith(":") || raw == "?") return "*"
    val unqualified = raw.substringAfterLast('.').substringAfterLast('/').trim('"')
    return unqualified.uppercase().ifBlank { "*" }
}
