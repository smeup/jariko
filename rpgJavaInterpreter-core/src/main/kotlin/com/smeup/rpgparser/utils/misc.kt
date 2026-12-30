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

package com.smeup.rpgparser.utils

import com.smeup.rpgparser.execution.ParsingProgram
import com.smeup.rpgparser.parsing.ast.CompilationUnit
import com.smeup.rpgparser.parsing.ast.TagStmt
import com.smeup.rpgparser.parsing.ast.UnwrappedStatementData
import com.strumenta.kolasu.model.Node
import com.strumenta.kolasu.model.ancestor
import java.math.BigDecimal
import java.util.*
import kotlin.system.measureTimeMillis
import kotlin.time.Duration
import kotlin.time.measureTime

/**
 * Measure the execution of a code block and extract its output
 */
fun <T> measured(block: () -> T): Pair<Duration, T> {
    val output: T
    val duration = measureTime { output = block() }
    return duration to output
}

fun measureAndPrint(block: () -> Unit) {
    val timeElapsed = measureAndCatch(block)
    println("Function executed in $timeElapsed milliseconds")
}

inline fun measureAndCatch(block: () -> Unit): Long =
    measureTimeMillis {
        try {
            block()
        } catch (t: Throwable) {
            t.printStackTrace()
        }
    }

fun List<String>.chunkAs(
    elementsPerLine: Int,
    elmentSize: Int,
): List<String> {
    if (elementsPerLine == 1) {
        return this
    }
    return this
        .map {
            it.chunked(elmentSize).take(elementsPerLine)
        }.flatten()
}

fun <T> List<T>.resizeTo(
    n: Int,
    defaultValue: T,
): List<T> {
    if (this.size > n) {
        return this.take(n)
    }
    if (this.size < n) {
        return this + MutableList(n - this.size) { defaultValue }
    }
    return this
}

fun String.divideAtIndex(i: Int): Pair<String, String> {
    if (i + 1 >= this.length) {
        return Pair(this, "")
    }

    if (i < 0) {
        return Pair("", this)
    }

    val intRange = IntRange(i, this.length - 1)
    return Pair(this.take(i), this.slice(intRange))
}

fun String?.isEmptyTrim() = this == null || this.trim().isEmpty()

fun String.substringOfLength(l: Int?): String = if (l != null) take(l) else this

inline fun String?.runIfNotEmpty(code: String.() -> Unit) {
    if (!this.isEmptyTrim()) this?.code()
}

fun String.asLong(): Long = this.trim().toLong()

fun String.asInt(): Int = this.trim().toInt()

fun String?.asIntOrNull(): Int? =
    try {
        this?.trim()?.toInt()
    } catch (e: Exception) {
        null
    }

fun String?.asDouble(): Double {
    if (this == null) {
        return 0.0
    }
    try {
        return java.lang.Double.parseDouble(this)
    } catch (e: Exception) {
        return 0.0
    }
}

fun String.asBigDecimal(): BigDecimal? =
    try {
        BigDecimal(this.trim().replace(',', '.'))
    } catch (e: Exception) {
        null
    }

/**
 * The number written in this string, as %INT, %INTH and %DEC read it, or null when it is not one: blanks are ignored
 * anywhere, even between digits; one sign, before or after the digits; one decimal point or comma; at least a digit.
 * Anything else, as an exponent, a tab or a null character, is not a number (verified on IBM i, jariko issue 1087).
 */
internal fun String.parseRpgNumber(): BigDecimal? {
    val number = StringBuilder(length + 1)
    var sign = ' '
    var digits = false
    var point = false
    var closed = false
    for (char in this) {
        if (char == ' ') continue
        // nothing follows a trailing sign
        if (closed) return null
        when (char) {
            in '0'..'9' -> digits = true
            '.', ',' -> if (point) return null else point = true
            '+', '-' -> {
                if (sign != ' ') return null
                sign = char
                closed = number.isNotEmpty()
                continue
            }
            else -> return null
        }
        number.append(if (char == ',') '.' else char)
    }
    if (!digits) return null
    val value = BigDecimal(number.toString())
    return if (sign == '-') value.negate() else value
}

fun Int.ceilDiv(divisor: Int): Int = this / divisor + if (this % divisor > 0) 1 else 0

fun BigDecimal?.isZero() = this != null && BigDecimal.ZERO.compareTo(this) == 0

fun Any?.asNonNullString(): String = this?.toString() ?: ""

fun String.repeatWithMaxSize(l: Int): String {
    val repetitions = l.ceilDiv(this.length)
    return this.repeat(repetitions).take(l)
}

/**
 * Insert line numbers in a string
 * @param padChars Line number will be inserted in a range of source line between 0 and padChars
 * */
fun String.insLineNumber(
    padChars: Int,
    filter: (lineNumber: Int) -> Boolean,
): String =
    StringBuffer().let { sb ->
        lines().forEachIndexed { index, line ->
            if (filter.invoke(index + 1)) {
                line.padEnd(padChars).let { currentLine ->
                    sb.append("${index + 1}".padEnd(padChars)).append(currentLine.substring(padChars)).append("\n")
                }
            }
        }
        sb.toString()
    }

/**
 * Push parsingProgram in a stack if it is not already present
 * @param parsingProgram The element to push
 * */
internal fun Stack<ParsingProgram>.pushIfNotAlreadyPresent(parsingProgram: ParsingProgram) {
    if (this.isEmpty() || this.peek() != parsingProgram) {
        this.push(parsingProgram)
    }
}

/**
 * Pop a value from a stack if it is present
 * @return The element popped or null if the stack is empty
 * */
internal fun <T> Stack<T>.popIfPresent(): T? =
    if (this.isNotEmpty()) {
        this.pop()
    } else {
        null
    }

/**
 * Peek a value from a [Stack] if it is present
 * @return The element peeked or null if the stack is empty
 */
internal fun <T> Stack<T>.peekOrNull(): T? =
    if (isNotEmpty()) {
        this.peek()
    } else {
        null
    }

/**
 * Get the [CompilationUnit] that contains the current [Node]
 */
internal fun Node.getContainingCompilationUnit() = ancestor(CompilationUnit::class.java)

internal fun List<UnwrappedStatementData>.indexOfTag(tag: String) =
    indexOfFirst {
        it.statement is TagStmt && (it.statement as TagStmt).tag.lowercase() == tag.lowercase()
    }

internal inline fun <T, R> Iterable<T>.mapNotNullOrError(transform: (T) -> R?): List<R> =
    this.mapNotNull {
        kotlin.runCatching { transform(it) }.getOrNull()
    }

/**
 * Recursively get the root cause of a Throwable
 */
internal fun getRootCause(t: Throwable): Throwable {
    if (t.cause != null && t.cause != t) {
        return getRootCause(t.cause!!)
    }
    return t
}
