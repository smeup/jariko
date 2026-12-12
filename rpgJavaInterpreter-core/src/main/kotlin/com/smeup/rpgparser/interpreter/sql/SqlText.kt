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
    VALUES,
    WITH,
    OTHER,
}

internal fun classify(sql: String): SqlKind {
    val first = sql.trimStart().takeWhile { it.isLetter() }.uppercase()
    return SqlKind.values().firstOrNull { it.name == first && it != SqlKind.OTHER } ?: SqlKind.OTHER
}

/**
 * SQL with every host variable replaced by `?`; [hostVariables] are the names, in order of appearance, upper case.
 * [indicators] has the same size: the name of the indicator variable of `:host:indicator`, or null.
 */
internal data class ParsedSql(
    val sql: String,
    val hostVariables: List<String>,
    val indicators: List<String?> = hostVariables.map { null },
)

private fun isHostVarStart(c: Char) = c.isLetter() || c in "£§@#\$_"

private fun isHostVarPart(c: Char) = c.isLetterOrDigit() || c in "£§@#\$_"

/** A host variable found in the text: `:name` or `:name:indicator`, which ends at [end] (excluded). */
private class HostRef(
    val name: String,
    val indicator: String?,
    val end: Int,
)

// Name (with the `ds.field` form) starting at [start]: the index after it
private fun scanName(
    sql: String,
    start: Int,
): Int {
    var j = start
    while (j < sql.length && (isHostVarPart(sql[j]) || (sql[j] == '.' && j + 1 < sql.length && isHostVarStart(sql[j + 1])))) j++
    return j
}

/** The host variable starting with the `:` at [colon], or null if it is not one (`::`, `: `...). */
private fun scanHostRef(
    sql: String,
    colon: Int,
): HostRef? {
    if (colon + 1 >= sql.length || !isHostVarStart(sql[colon + 1])) return null
    val nameEnd = scanName(sql, colon + 1)
    val name = sql.substring(colon + 1, nameEnd).uppercase()
    // :host:indicator
    if (nameEnd + 1 < sql.length && sql[nameEnd] == ':' && isHostVarStart(sql[nameEnd + 1])) {
        val indicatorEnd = scanName(sql, nameEnd + 1)
        return HostRef(name, sql.substring(nameEnd + 1, indicatorEnd).uppercase(), indicatorEnd)
    }
    return HostRef(name, null, nameEnd)
}

/**
 * Replaces the host variables (`:name`, `:ds.field`, `:name:indicator`) with `?`.
 * Quoted literals and identifiers are left untouched, and so is the PostgreSQL cast `::`.
 */
internal fun parseHostVariables(sql: String): ParsedSql {
    val out = StringBuilder()
    val names = mutableListOf<String>()
    val indicators = mutableListOf<String?>()
    var i = 0
    while (i < sql.length) {
        val c = sql[i]
        val ref = if (c == ':') scanHostRef(sql, i) else null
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
            ref != null -> {
                names.add(ref.name)
                indicators.add(ref.indicator)
                out.append('?')
                i = ref.end
            }
            else -> {
                out.append(c)
                i++
            }
        }
    }
    return ParsedSql(out.toString(), names, indicators)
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

/** A statement whose `INTO :a, :b` clause has been taken out; [intoIndicators] as [ParsedSql.indicators]. */
internal data class SqlWithInto(
    val sql: String,
    val intoVariables: List<String>,
    val intoIndicators: List<String?> = intoVariables.map { null },
)

/**
 * Takes the `INTO :host1, :host2:indicator2` clause out of [sql] (SELECT INTO / FETCH INTO).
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
                val indicators = mutableListOf<String?>()
                while (j < sql.length && sql[j] == ':') {
                    val ref = scanHostRef(sql, j) ?: break
                    names.add(ref.name)
                    indicators.add(ref.indicator)
                    j = ref.end
                    while (j < sql.length && sql[j].isWhitespace()) j++
                    if (j < sql.length && sql[j] == ',') {
                        j++
                        while (j < sql.length && sql[j].isWhitespace()) j++
                    } else {
                        break
                    }
                }
                if (names.isEmpty()) return null
                val rest = sql.substring(j)
                val head = sql.substring(0, i).trimEnd()
                return SqlWithInto(if (rest.isBlank()) head else "$head $rest", names, indicators)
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

private val TABLE_REGEX = Regex("""\b(?:FROM|UPDATE|JOIN|INTO(?!\s+:))\s+([^\s,;()]+)""", RegexOption.IGNORE_CASE)

/**
 * Name used to resolve the connection of a statement: the first table it names, without library/schema qualifier or quotes.
 * `*` (the catch-all of the connection configuration) if the statement names no table.
 */
internal fun firstTableName(sql: String): String {
    // A FROM inside parentheses (EXTRACT(YEAR FROM d), TRIM(BOTH ' ' FROM x), a subquery of the select list) does not
    // name the table of the statement: look at the text outside the parentheses first
    val raw =
        TABLE_REGEX.find(maskParenthesesAndLiterals(sql))?.groupValues?.get(1)
            ?: TABLE_REGEX.find(sql)?.groupValues?.get(1)
            ?: return "*"
    if (raw.startsWith(":") || raw == "?") return "*"
    val unqualified = raw.substringAfterLast('.').substringAfterLast('/').trim('"')
    return unqualified.uppercase().ifBlank { "*" }
}

// The same text, with the content of the parentheses and of the string literals replaced by blanks
private fun maskParenthesesAndLiterals(sql: String): String {
    val out = StringBuilder(sql.length)
    var depth = 0
    var i = 0
    while (i < sql.length) {
        val c = sql[i]
        if (c == '\'') {
            val end = skipQuoted(sql, i)
            repeat(end - i) { out.append(' ') }
            i = end
            continue
        }
        when {
            // The parentheses stay: a FROM followed by one is a derived table, which names no table of its own
            c == '(' -> {
                depth++
                out.append('(')
            }
            c == ')' && depth > 0 -> {
                depth--
                out.append(')')
            }
            depth > 0 -> out.append(' ')
            else -> out.append(c)
        }
        i++
    }
    return out.toString()
}

private val CLOSQLCSR_REGEX = Regex("""\bCLOSQLCSR\s*=\s*\*([A-Za-z]+)""", RegexOption.IGNORE_CASE)

/**
 * `SET OPTION CLOSQLCSR = *ENDMOD | *ENDPGM | *ENDACTGRP | ...`: the option as written (without the `*`, upper case),
 * or null if the statement does not set it.
 */
internal fun parseCloseCursorOption(sql: String): String? =
    CLOSQLCSR_REGEX
        .find(sql)
        ?.groupValues
        ?.get(1)
        ?.uppercase()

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
    /** The body ends with `FOR UPDATE [OF ...]`: the cursor can be used with `DELETE ... WHERE CURRENT OF`. */
    val forUpdate: Boolean = false,
)

private val FOR_UPDATE_REGEX = Regex("""\s+FOR\s+UPDATE(?:\s+OF\s+.+)?\s*$""", setOf(RegexOption.IGNORE_CASE, RegexOption.DOT_MATCHES_ALL))

internal fun parseDeclare(sql: String): DeclareSpec? =
    DECLARE_REGEX.find(sql)?.let {
        val body = it.groupValues[2].replace(FOR_READ_ONLY_REGEX, "")
        DeclareSpec(it.groupValues[1].uppercase(), body, FOR_UPDATE_REGEX.containsMatchIn(body))
    }

private val DELETE_CURRENT_OF_REGEX =
    Regex(
        """^\s*DELETE\s+FROM\s+\S+(?:\s+(?:AS\s+)?[$NAME_CHARS]+)?\s+WHERE\s+CURRENT\s+OF\s+([$NAME_CHARS]+)\s*;?\s*$""",
        RegexOption.IGNORE_CASE,
    )

/** The cursor of `DELETE FROM table WHERE CURRENT OF cursor`, upper case; null if [sql] is another statement. */
internal fun parseDeleteCurrentOf(sql: String): String? =
    DELETE_CURRENT_OF_REGEX
        .find(sql)
        ?.groupValues
        ?.get(1)
        ?.uppercase()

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

private val USING_REGEX = Regex("""\s+USING\s+((?::[$NAME_CHARS.]+(?::[$NAME_CHARS.]+)?\s*,?\s*)+)\s*$""", RegexOption.IGNORE_CASE)

/** A statement whose trailing `USING :a, :b:indicator` clause has been taken out. */
internal data class SqlWithUsing(
    val sql: String,
    val usingVariables: List<String>,
    val usingIndicators: List<String?> = usingVariables.map { null },
)

internal fun extractUsingClause(sql: String): SqlWithUsing {
    val match = USING_REGEX.find(sql) ?: return SqlWithUsing(sql, emptyList())
    val refs =
        match.groupValues[1]
            .split(',')
            .map { it.trim() }
            .filter { it.isNotEmpty() }
    val names = refs.map { it.removePrefix(":").substringBefore(':').uppercase() }
    val indicators =
        refs.map { ref ->
            ref
                .removePrefix(":")
                .substringAfter(':', "")
                .uppercase()
                .ifEmpty { null }
        }
    return SqlWithUsing(sql.substring(0, match.range.first), names, indicators)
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

private val INSERT_VALUES_MARKER_REGEX =
    Regex("""^\s*INSERT\s+INTO\s+(\S+)\s+VALUES\s*\(\s*\?\s*\)\s*;?\s*$""", RegexOption.IGNORE_CASE)

/** The table of `INSERT INTO table VALUES(?)`, as written; null if [sql] is another statement. */
internal fun parseInsertValuesMarker(sql: String): String? = INSERT_VALUES_MARKER_REGEX.find(sql)?.groupValues?.get(1)

private val UPDATE_SET_ROW_REGEX =
    Regex(
        """^\s*UPDATE\s+(\S+?)(?:\s+(?:AS\s+)?([$NAME_CHARS]+))?\s+SET\s+ROW\s*=\s*\?(.*)$""",
        setOf(RegexOption.IGNORE_CASE, RegexOption.DOT_MATCHES_ALL),
    )

/** `UPDATE table [AS alias] SET ROW = ? rest`: [rest] is what follows the marker (WHERE ...). */
internal data class UpdateSetRow(
    val table: String,
    val alias: String?,
    val rest: String,
)

internal fun parseUpdateSetRow(sql: String): UpdateSetRow? =
    UPDATE_SET_ROW_REGEX.find(sql)?.let {
        UpdateSetRow(it.groupValues[1], it.groupValues[2].ifEmpty { null }, it.groupValues[3])
    }
