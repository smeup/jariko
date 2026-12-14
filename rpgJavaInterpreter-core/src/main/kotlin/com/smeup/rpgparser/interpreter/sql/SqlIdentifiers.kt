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

import java.sql.Connection
import java.util.Collections
import java.util.WeakHashMap
import java.util.concurrent.ConcurrentHashMap

// DB2 for i folds the unquoted identifiers of a statement to upper case; PostgreSQL folds them to lower case. The tables
// and columns created through Reload on PostgreSQL are quoted upper case ("MUDB010F"), so a statement written for DB2
// (`FROM MUDB010F`) must have its identifiers quoted in upper case before it is sent to PostgreSQL.

private fun wordSet(words: String) = words.trim().split(Regex("\\s+")).toSet()

/** Column Reload uses on PostgreSQL for the relative record number, the counterpart of the DB2 function `RRN(table)`. */
private const val RRN_COLUMN = "__RNN"

private val foldsToLowerCase: MutableMap<Connection, Boolean> = Collections.synchronizedMap(WeakHashMap())

/** True if the unquoted identifiers of [connection] are folded to lower case (PostgreSQL). */
internal fun foldsToLowerCase(connection: Connection): Boolean =
    foldsToLowerCase.getOrPut(connection) {
        runCatching { connection.metaData.databaseProductName.equals("PostgreSQL", ignoreCase = true) }.getOrDefault(false)
    }

private const val MAX_CACHED_STATEMENTS = 4096
private val quotedStatements = ConcurrentHashMap<String, String>()

/** The statement as the connection wants it: identifiers quoted in upper case if the database folds them to lower case. */
internal fun forConnection(
    connection: Connection,
    sql: String,
): String {
    if (!foldsToLowerCase(connection)) return sql
    quotedStatements[sql]?.let { return it }
    if (quotedStatements.size >= MAX_CACHED_STATEMENTS) quotedStatements.clear()
    return quoteIdentifiers(sql).also { quotedStatements[sql] = it }
}

/** Words that are never identifiers. */
private val KEYWORDS =
    wordSet(
        """
            ALL AND ANY AS ASC BETWEEN BOTH BY CASE CAST COMMIT CROSS CURRENT CURRENT_DATE CURRENT_TIME CURRENT_TIMESTAMP
            CURSOR DECLARE DEFAULT DELETE DESC DISTINCT ELSE END ESCAPE EXCEPT EXISTS FALSE FETCH FIRST FOR FROM FULL
            GROUP HAVING IN INNER INSERT INTERSECT INTO IS JOIN LEADING LEFT LIKE LIMIT NEXT NOT NULL OF OFFSET ON ONLY
            OPEN OR ORDER OUTER READ RIGHT ROLLBACK ROW ROWS SELECT SET SOME THEN TRAILING TRUE UNION UNIQUE UPDATE USING
            VALUES WHEN WHERE WITH
        """,
    )

/** Names of functions: kept as they are only when followed by `(`, so a column with the same name is still quoted. */
private val FUNCTIONS =
    wordSet(
        """
            ABS AVG BIGINT CAST CEIL CEILING CHAR COALESCE CONCAT COUNT DATE DAY DAYS DEC DECIMAL DIGITS DOUBLE EXTRACT
            FLOAT FLOOR HOUR IFNULL INT INTEGER LCASE LEFT LENGTH LOCATE LOWER LTRIM MAX MIN MINUTE MOD MONTH
            MULTIPLY_ALT NULLIF NUMERIC POSITION POSSTR POWER RAND RANDOM REAL REPLACE RIGHT ROUND RTRIM SECOND SMALLINT
            SQRT STRIP SUBSTR SUBSTRING SUM TIME TIMESTAMP TO_CHAR TO_DATE TRANSLATE TRIM TRUNC TRUNCATE UCASE UPPER
            VALUE VARCHAR VARCHAR_FORMAT YEAR
        """,
    )

/** Data types that follow `AS` in a CAST without parentheses. */
private val TYPES = wordSet("INT INTEGER BIGINT SMALLINT DATE TIME TIMESTAMP REAL DOUBLE PRECISION FLOAT TEXT")

private fun isWordStart(c: Char) = c.isLetter() || c in "£§@#\$_"

private fun isWordPart(c: Char) = c.isLetterOrDigit() || c in "£§@#\$_"

private fun quote(name: String) = "\"" + name.uppercase().replace("\"", "\"\"") + "\""

/*
 * A numeric host variable is bound as NUMERIC: compared with the BIGINT `__RNN` it makes PostgreSQL cast the column
 * (`"__RNN"::numeric = $1`) and scan the whole table instead of using its primary key. The marker compared with RRN(t)
 * is therefore cast to BIGINT, so the comparison stays on the column type and uses the index.
 */
private const val BIGINT_MARKER = "CAST(? AS BIGINT)"
private val MARKER_BEFORE_RRN = Regex("\\?(\\s*(?:=|<>|!=|<=|>=|<|>)\\s*)$")
private val MARKER_AFTER_RRN = Regex("\\s*(?:=|<>|!=|<=|>=|<|>)\\s*\\?")

/** `? = RRN(t)`: the marker already written to [out] just before RRN becomes a BIGINT one. */
private fun castMarkerBefore(out: StringBuilder) {
    val match = MARKER_BEFORE_RRN.find(out) ?: return
    out.replace(match.range.first, match.range.last + 1, BIGINT_MARKER + match.groupValues[1])
}

/** `RRN(t) = ?`: writes the comparison with a BIGINT marker and returns the index after it, else returns [from]. */
private fun castMarkerAfter(
    sql: String,
    from: Int,
    out: StringBuilder,
): Int {
    val match = MARKER_AFTER_RRN.matchAt(sql, from) ?: return from
    out.append(match.value, 0, match.value.length - 1).append(BIGINT_MARKER)
    return match.range.last + 1
}

/**
 * Quotes in upper case every unquoted identifier of [sql] (tables, columns, aliases, qualifiers), leaving as they are the
 * keywords, the functions, the literals, the quoted identifiers, the numbers and the `::` casts. `RRN(t)` becomes `"T"."__RNN"`.
 */
internal fun quoteIdentifiers(sql: String): String {
    val out = StringBuilder(sql.length + 16)
    var previousWord = ""
    var extractOpen = false
    var i = 0
    while (i < sql.length) {
        val c = sql[i]
        when {
            c == '\'' || c == '"' -> {
                val end = skipQuotedText(sql, i)
                out.append(sql, i, end)
                i = end
                previousWord = ""
            }
            c == ':' && i + 1 < sql.length && sql[i + 1] == ':' -> {
                // cast to a type: `::numeric`
                out.append("::")
                i += 2
                while (i < sql.length && (isWordPart(sql[i]) || sql[i] == ' ' && sql.startsWith("PRECISION", i + 1, true))) {
                    out.append(sql[i++])
                }
                previousWord = ""
            }
            c.isDigit() -> {
                // number (also 1.5 and 1e10): not an identifier
                while (i < sql.length && (sql[i].isLetterOrDigit() || sql[i] == '.')) out.append(sql[i++])
                previousWord = ""
            }
            isWordStart(c) -> {
                var end = i + 1
                while (end < sql.length && isWordPart(sql[end])) end++
                val word = sql.substring(i, end)
                val upper = word.uppercase()
                val next = sql.indexOfFirst(end) { !it.isWhitespace() }
                val followedByParenthesis = next >= 0 && sql[next] == '('
                val qualified = (next >= 0 && sql[next] == '.') || (i > 0 && sql[i - 1] == '.')
                when {
                    upper == "RRN" && followedByParenthesis -> {
                        val close = sql.indexOf(')', next)
                        val target = if (close > next) sql.substring(next + 1, close).trim() else ""
                        if (target.isNotEmpty() && target.all { isWordPart(it) }) {
                            castMarkerBefore(out)
                            out.append(quote(target)).append('.').append(quote(RRN_COLUMN))
                            end = castMarkerAfter(sql, close + 1, out)
                        } else {
                            out.append(word)
                        }
                    }
                    extractOpen -> out.append(word) // EXTRACT(YEAR FROM x): the field is not an identifier
                    !qualified && upper in KEYWORDS -> out.append(word)
                    !qualified && followedByParenthesis && upper in FUNCTIONS -> out.append(word)
                    !qualified && previousWord == "AS" && upper in TYPES -> out.append(word)
                    // typed literal: DATE '2020-03-04'
                    !qualified && upper in TYPES && next >= 0 && sql[next] == '\'' -> out.append(word)
                    else -> out.append(quote(word))
                }
                extractOpen = upper == "EXTRACT" && followedByParenthesis
                previousWord = upper
                i = end
            }
            else -> {
                out.append(c)
                if (!c.isWhitespace()) previousWord = ""
                i++
            }
        }
    }
    return out.toString()
}

private inline fun String.indexOfFirst(
    from: Int,
    predicate: (Char) -> Boolean,
): Int {
    var i = from
    while (i < length) {
        if (predicate(this[i])) return i
        i++
    }
    return -1
}

/** Index just after the closing quote of the literal or quoted identifier starting at [start]; a doubled quote is an escaped one. */
private fun skipQuotedText(
    sql: String,
    start: Int,
): Int {
    val quote = sql[start]
    var i = start + 1
    while (i < sql.length) {
        if (sql[i] == quote) {
            if (i + 1 < sql.length && sql[i + 1] == quote) {
                i += 2
                continue
            }
            return i + 1
        }
        i++
    }
    return sql.length
}
