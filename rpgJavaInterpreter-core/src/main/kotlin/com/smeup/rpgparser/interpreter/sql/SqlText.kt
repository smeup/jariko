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

private const val NAME_CHARS = "A-Za-z0-9_£§@#$"

private val PREPARE_REGEX =
    Regex("""^\s*PREPARE\s+([$NAME_CHARS]+)\s+FROM\s+(.+?)\s*$""", setOf(RegexOption.IGNORE_CASE, RegexOption.DOT_MATCHES_ALL))

/** `PREPARE name FROM source`: [source] is either `:hostVariable` or the text of the statement. */
internal data class PrepareSpec(
    val name: String,
    val source: String,
)

internal fun parsePrepare(sql: String): PrepareSpec? =
    PREPARE_REGEX.find(sql)?.let { PrepareSpec(it.groupValues[1].uppercase(), it.groupValues[2]) }

private val DECLARE_REGEX =
    Regex(
        """^\s*DECLARE\s+([$NAME_CHARS]+)\s+(?:(?:INSENSITIVE|SENSITIVE|ASENSITIVE|DYNAMIC|NO\s+SCROLL|SCROLL)\s+)*""" +
            """CURSOR\s+(?:WITH(?:OUT)?\s+(?:HOLD|RETURN)\s+)*FOR\s+(.+?)\s*;?\s*$""",
        setOf(RegexOption.IGNORE_CASE, RegexOption.DOT_MATCHES_ALL),
    )

private val FOR_READ_ONLY_REGEX = Regex("""\s+FOR\s+(?:READ|FETCH)\s+ONLY\s*$""", RegexOption.IGNORE_CASE)

/**
 * `DECLARE name [SCROLL] CURSOR [WITH HOLD] FOR body`: [body] is the name of a prepared statement or a SELECT.
 * The DB2 only `FOR READ ONLY` / `FOR FETCH ONLY` clause is removed from the body.
 */
internal data class DeclareSpec(
    val name: String,
    val body: String,
)

internal fun parseDeclare(sql: String): DeclareSpec? =
    DECLARE_REGEX.find(sql)?.let { DeclareSpec(it.groupValues[1].uppercase(), it.groupValues[2].replace(FOR_READ_ONLY_REGEX, "")) }

/** True if [body] is just the name of a statement, not a SELECT. */
internal fun isStatementName(body: String) = Regex("^[$NAME_CHARS]+$").matches(body.trim()) && classify(body) == SqlKind.OTHER

/** `FETCH [orientation [argument]] [FROM] cursor` (the INTO clause already taken out). */
internal data class FetchSpec(
    val orientation: String,
    val argument: String?,
    val cursor: String,
)

private val FETCH_REGEX =
    Regex(
        """^\s*FETCH\s+(?:(NEXT|PRIOR|FIRST|LAST|BEFORE|AFTER|CURRENT)\s+|(ABSOLUTE|RELATIVE)\s+(:?[$NAME_CHARS+-]+)\s+)?""" +
            """(?:FROM\s+)?([$NAME_CHARS]+)\s*$""",
        RegexOption.IGNORE_CASE,
    )

internal fun parseFetch(sql: String): FetchSpec? =
    FETCH_REGEX.find(sql)?.let {
        val simple = it.groupValues[1]
        val withArg = it.groupValues[2]
        FetchSpec(
            orientation = (simple.ifEmpty { withArg }.ifEmpty { "NEXT" }).uppercase(),
            argument = it.groupValues[3].ifEmpty { null },
            cursor = it.groupValues[4].uppercase(),
        )
    }

private val USING_REGEX = Regex("""\s+USING\s+((?::[$NAME_CHARS.]+\s*,?\s*)+)\s*$""", RegexOption.IGNORE_CASE)

/** A statement whose trailing `USING :a, :b` clause has been taken out. */
internal data class SqlWithUsing(
    val sql: String,
    val usingVariables: List<String>,
)

internal fun extractUsingClause(sql: String): SqlWithUsing {
    val match = USING_REGEX.find(sql) ?: return SqlWithUsing(sql, emptyList())
    val names =
        match.groupValues[1]
            .split(',')
            .map { it.trim().removePrefix(":").uppercase() }
            .filter { it.isNotEmpty() }
    return SqlWithUsing(sql.substring(0, match.range.first), names)
}

private val SIMPLE_CURSOR_REGEX = Regex("""^\s*(OPEN|CLOSE)\s+([$NAME_CHARS]+)\s*$""", RegexOption.IGNORE_CASE)

/** Name of the cursor of an `OPEN c` / `CLOSE c` (USING clause already taken out). */
internal fun parseCursorName(sql: String): String? =
    SIMPLE_CURSOR_REGEX
        .find(sql)
        ?.groupValues
        ?.get(2)
        ?.uppercase()

private val EXECUTE_REGEX = Regex("""^\s*EXECUTE\s+([$NAME_CHARS]+)\s*$""", RegexOption.IGNORE_CASE)
private val EXECUTE_IMMEDIATE_REGEX =
    Regex("""^\s*EXECUTE\s+IMMEDIATE\s+(.+?)\s*$""", setOf(RegexOption.IGNORE_CASE, RegexOption.DOT_MATCHES_ALL))

/** Name of the statement of an `EXECUTE name` (USING clause already taken out). */
internal fun parseExecuteName(sql: String): String? =
    if (EXECUTE_IMMEDIATE_REGEX.containsMatchIn(sql)) {
        null
    } else {
        EXECUTE_REGEX
            .find(sql)
            ?.groupValues
            ?.get(1)
            ?.uppercase()
    }

/** Source of an `EXECUTE IMMEDIATE source`: `:hostVariable` or the text of the statement. */
internal fun parseExecuteImmediate(sql: String): String? = EXECUTE_IMMEDIATE_REGEX.find(sql)?.groupValues?.get(1)

/** Name of the cursor declared by a `DECLARE` statement, upper case; null if [sql] is not a DECLARE. */
internal fun parseDeclareName(sql: String): String? = parseDeclare(sql)?.name
