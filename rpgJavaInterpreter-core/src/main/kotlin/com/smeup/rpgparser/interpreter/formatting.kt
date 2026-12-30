package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.interpreter.DecEdit.*
import com.smeup.rpgparser.utils.isZero
import java.math.BigDecimal
import java.math.BigDecimal.ZERO
import java.text.DecimalFormat
import java.text.DecimalFormatSymbols
import java.util.*

internal fun DecimalValue.formatAs(
    format: String,
    type: Type,
    decedit: DecEdit,
    padChar: Char = ' ',
): StringValue {
    val t = (type as NumberType)
    var wrkTotalLength = 0
    val decValue = this.value
    var retValue = ""

    fun thousandSeparators(): Int {
        val quotient = t.entireDigits / 3
        val reminder = t.entireDigits % 3
        val ts = if (reminder == 0) quotient - 1 else quotient
        return if (ts < 0) 0 else ts
    }

    fun decimalSeparators() = if (t.decimalDigits > 0) 1 else 0

    fun getWrkTotalLength(): Int = t.decimalDigits + t.entireDigits

    fun getDecimalSeparator(): String =
        when (decedit) {
            DOT, ZERO_DOT -> "."
            COMMA, ZERO_COMMA -> ","
            else -> ""
        }

    fun standardDecimalFormat(
        type: NumberType,
        locale: Locale,
    ) = cachedDecimalFormat(decimalPattern(type), DecimalFormatSymbolsRepository.getSymbols(locale)).format(decValue.abs())

    fun getStandardFormat(): String =
        when (decedit) {
            COMMA -> {
                standardDecimalFormat(type, Locale.ITALY)
            }
            ZERO_COMMA -> {
                if (decValue.abs() < BigDecimal.ONE) {
                    buildString {
                        append("0")
                        append(standardDecimalFormat(type, Locale.ITALY))
                    }
                } else {
                    standardDecimalFormat(type, Locale.ITALY)
                }
            }
            ZERO_DOT -> {
                if (decValue.abs() < BigDecimal.ONE) {
                    buildString {
                        append("0")
                        append(standardDecimalFormat(type, Locale.US))
                    }
                } else {
                    standardDecimalFormat(type, Locale.US)
                }
            }
            DOT -> {
                standardDecimalFormat(type, Locale.US)
            }
        }

    fun italianDecimalFormatWithNoThousandsSeparator(type: NumberType) =
        plainDecimalFormat(decValue, type.decimalDigits, ',') ?: cachedDecimalFormat(
            buildString {
                append("#")
                append(decimalsFormatString(type))
            },
            DecimalFormatSymbolsRepository.italianSymbols,
        ).format(decValue.abs())

    fun usDecimalFormatWithNoThousandsSeparator(type: NumberType) =
        plainDecimalFormat(decValue, type.decimalDigits, '.') ?: cachedDecimalFormat(
            buildString {
                append("#")
                append(decimalsFormatString(type))
            },
            DecimalFormatSymbolsRepository.usSymbols,
        ).format(decValue.abs())

    fun getItalianFormat(): String =
        when (decedit) {
            COMMA -> {
                italianDecimalFormatWithNoThousandsSeparator(type)
            }
            ZERO_COMMA -> {
                if (decValue.abs() < BigDecimal.ONE) {
                    buildString {
                        append("0")
                        append(standardDecimalFormat(type, Locale.ITALY))
                    }
                } else {
                    italianDecimalFormatWithNoThousandsSeparator(type)
                }
            }
            ZERO_DOT -> {
                if (decValue.abs() < BigDecimal.ONE) {
                    buildString {
                        append("0")
                        append(standardDecimalFormat(type, Locale.US))
                    }
                } else {
                    usDecimalFormatWithNoThousandsSeparator(type)
                }
            }
            DOT -> {
                plainDecimalFormat(decValue, type.decimalDigits, '.') ?: cachedDecimalFormat(
                    buildString {
                        append("#")
                        append(decimalsFormatString(type))
                    },
                    DecimalFormatSymbolsRepository.usSymbols,
                ).format(decValue.abs())
            }
        }

    fun removeLeadingZeros() {
        if (decedit == DOT || decedit == COMMA) {
            val workValue = retValue
            var exec = false
            for (i in 0 until workValue.length) {
                if (workValue[i] != '0') {
                    retValue = workValue.substring(i)
                    exec = true
                    break
                }
            }
            if (!exec) {
                retValue = "0"
            }
        }
    }

    // The functions below correspond to the EDITC parameter, one function per value
    fun appendSign(
        cfgSign: String,
        cfgSignPosition: Boolean,
        cfgPadChar: Char,
    ) {
        if (decValue < ZERO) {
            if (cfgSignPosition) {
                retValue = cfgSign + retValue
            } else {
                retValue += cfgSign
            }
        } else {
            if (cfgSignPosition) {
                retValue = cfgPadChar.toString().repeat(cfgSign.length) + retValue
            } else {
                retValue += cfgPadChar.toString().repeat(cfgSign.length)
            }
        }
    }

    fun removeDecimalSeparator() {
        val decimalSeparator = getDecimalSeparator()
        retValue = retValue.replace(decimalSeparator, "")
    }

    fun addPadding(cfgPadChar: Char) {
        retValue = retValue.padStart(wrkTotalLength, cfgPadChar)
    }

    fun replaceZeroWithBlank() {
        if (decValue.isZero()) {
            retValue = " ".repeat(wrkTotalLength)
        }
    }

    fun f1(): String {
        // parse to local format
        retValue = getStandardFormat()

        // get total length
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += thousandSeparators()
        wrkTotalLength += decimalSeparators()

        // suppress leading zeros
        removeLeadingZeros()

        // padding start
        addPadding(padChar)

        return retValue
    }

    fun f2(): String {
        // parse to local format
        retValue = getStandardFormat()

        // get total length
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += thousandSeparators()
        wrkTotalLength += decimalSeparators()

        // suppress leading zeros
        removeLeadingZeros()

        // padding start
        addPadding(padChar)

        // replace 0 with blank
        replaceZeroWithBlank()

        return retValue
    }

    fun f3(): String {
        // parse to local format
        retValue = getItalianFormat()

        // get total length
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += decimalSeparators()

        // suppress leading zeros
        removeLeadingZeros()

        // padding start
        addPadding(padChar)

        return retValue
    }

    fun f4(): String {
        // parse to local format
        retValue = getItalianFormat()

        // get total length
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += decimalSeparators()

        // suppress leading zeros
        removeLeadingZeros()

        // padding start
        addPadding(padChar)

        // replace 0 with blank
        replaceZeroWithBlank()

        return retValue
    }

    fun fA(): String {
        // parse to local format
        retValue = getStandardFormat()

        // get total length
        val cfgSign = "CR"
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += thousandSeparators()
        wrkTotalLength += decimalSeparators()
        wrkTotalLength += cfgSign.length

        // suppress leading zeros, before the sign: the zero of a number without decimals must stay
        removeLeadingZeros()

        // append sign
        appendSign(cfgSign, false, padChar)

        // padding start
        addPadding(padChar)

        return retValue
    }

    fun fB(): String {
        // parse to local format
        retValue = getStandardFormat()

        // get total length
        val cfgSign = "CR"
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += thousandSeparators()
        wrkTotalLength += decimalSeparators()
        wrkTotalLength += cfgSign.length

        // append sign
        appendSign(cfgSign, false, padChar)

        // suppress leading zeros
        removeLeadingZeros()

        // padding start
        addPadding(padChar)

        // replace 0 with blank
        replaceZeroWithBlank()

        return retValue
    }

    fun fC(): String {
        // parse to local format
        retValue = getItalianFormat()

        // get total length
        val cfgSign = "CR"
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += decimalSeparators()
        wrkTotalLength += cfgSign.length

        // suppress leading zeros, before the sign: the zero of a number without decimals must stay
        removeLeadingZeros()

        // append sign
        appendSign(cfgSign, false, padChar)

        // padding start
        addPadding(padChar)

        return retValue
    }

    fun fD(): String {
        // parse to local format
        retValue = getItalianFormat()

        // get total length
        val cfgSign = "CR"
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += decimalSeparators()
        wrkTotalLength += cfgSign.length

        // append sign
        appendSign(cfgSign, false, padChar)

        // suppress leading zeros
        removeLeadingZeros()

        // padding start
        addPadding(padChar)

        // replace 0 with blank
        replaceZeroWithBlank()

        return retValue
    }

    fun fJ(): String {
        // parse to local format
        retValue = getStandardFormat()

        // get total length
        val cfgSign = "-"
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += thousandSeparators()
        wrkTotalLength += decimalSeparators()
        wrkTotalLength += cfgSign.length

        // suppress leading zeros, before the sign: the zero of a number without decimals must stay
        removeLeadingZeros()

        // append sign
        appendSign(cfgSign, false, padChar)

        // padding start
        addPadding(padChar)

        return retValue
    }

    fun fK(): String {
        // parse to local format
        retValue = getStandardFormat()

        // get total length
        val cfgSign = "-"
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += thousandSeparators()
        wrkTotalLength += decimalSeparators()
        wrkTotalLength += cfgSign.length

        // append sign
        appendSign(cfgSign, false, padChar)

        // suppress leading zeros
        removeLeadingZeros()

        // padding start
        addPadding(padChar)

        // replace 0 with blank
        replaceZeroWithBlank()

        return retValue
    }

    fun fL(): String {
        // parse to local format
        retValue = getItalianFormat()

        // get total length
        val cfgSign = "-"
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += decimalSeparators()
        wrkTotalLength += cfgSign.length

        // suppress leading zeros, before the sign: the zero of a number without decimals must stay
        removeLeadingZeros()

        // append sign
        appendSign(cfgSign, false, padChar)

        // padding start
        addPadding(padChar)

        return retValue
    }

    fun fM(): String {
        // parse to local format
        retValue = getItalianFormat()

        // get total length
        val cfgSign = "-"
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += decimalSeparators()
        wrkTotalLength += cfgSign.length

        // append sign
        appendSign(cfgSign, false, padChar)

        // suppress leading zeros
        removeLeadingZeros()

        // padding start
        addPadding(padChar)

        // replace 0 with blank
        replaceZeroWithBlank()

        return retValue
    }

    fun fN(): String {
        // parse to local format
        retValue = getStandardFormat()

        // get total length
        val cfgSign = "-"
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += thousandSeparators()
        wrkTotalLength += decimalSeparators()
        wrkTotalLength += cfgSign.length

        // append sign
        appendSign(cfgSign, true, padChar)

        // suppress leading zeros
        removeLeadingZeros()

        // padding start
        addPadding(padChar)

        return retValue
    }

    fun fO(): String {
        // parse to local format
        retValue = getStandardFormat()

        // get total length
        val cfgSign = "-"
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += thousandSeparators()
        wrkTotalLength += decimalSeparators()
        wrkTotalLength += cfgSign.length

        // append sign
        appendSign(cfgSign, true, padChar)

        // suppress leading zeros
        removeLeadingZeros()

        // padding start
        addPadding(padChar)

        // replace 0 with blank
        replaceZeroWithBlank()

        return retValue
    }

    fun fP(): String {
        // parse to local format
        retValue = getItalianFormat()

        // get total length
        val cfgSign = "-"
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += decimalSeparators()
        wrkTotalLength += cfgSign.length

        // append sign
        appendSign(cfgSign, true, padChar)

        // suppress leading zeros
        removeLeadingZeros()

        // padding start
        addPadding(padChar)

        return retValue
    }

    fun fQ(): String {
        // parse to local format
        retValue = getItalianFormat()

        // get total length
        val cfgSign = "-"
        wrkTotalLength = getWrkTotalLength()
        wrkTotalLength += decimalSeparators()
        wrkTotalLength += cfgSign.length

        // append sign
        appendSign(cfgSign, true, padChar)

        // suppress leading zeros
        removeLeadingZeros()

        // padding start
        addPadding(padChar)

        // replace 0 with blank
        replaceZeroWithBlank()

        return retValue
    }

    fun fX(): String {
        if (decValue < ZERO) {
            // All the digits, the sign in the zone of the last one as in a zoned field (verified on IBM i):
            // 0 is x'D0' ('}' in CCSID 37), 1-9 are J-R
            val digits =
                decValue
                    .abs()
                    .movePointRight(t.decimalDigits)
                    .toBigInteger()
                    .toString()
                    .padStart(getWrkTotalLength(), '0')
                    .takeLast(getWrkTotalLength())
            val last = digits.last()
            return digits.dropLast(1) + (if (last == '0') '}' else 'J' + (last - '1'))
        }

        // parse to local format
        retValue = getItalianFormat()

        // get total length
        wrkTotalLength = getWrkTotalLength()

        // remove the decimal separator
        removeDecimalSeparator()

        // padding start
        addPadding('0')

        return retValue
    }

    fun fY(): String {
        // The layout depends on the digits of the field (verified on IBM i for 3 to 9): the leading zeros of the
        // first group are blanks, except its last digit; no sign.
        val groups =
            when (getWrkTotalLength()) {
                3 -> listOf(2, 1)
                4 -> listOf(2, 2)
                5 -> listOf(2, 2, 1)
                6 -> listOf(2, 2, 2)
                7 -> listOf(3, 2, 2)
                8 -> listOf(2, 2, 4)
                9 -> listOf(3, 2, 4)
                else -> throw UnsupportedOperationException("Unsupported format for %EDITC: $format with ${getWrkTotalLength()} digits")
            }
        val digits =
            decValue
                .abs()
                .movePointRight(t.decimalDigits)
                .toBigInteger()
                .toString()
                .padStart(getWrkTotalLength(), '0')
                .takeLast(getWrkTotalLength())
        var from = 0
        val parts =
            groups.map { size ->
                digits.substring(from, from + size).also { from += size }
            }
        val first = parts[0].dropLast(1).replace(Regex("^0+")) { " ".repeat(it.value.length) } + parts[0].last()
        return (listOf(first) + parts.drop(1)).joinToString("/")
    }

    fun fZ(): String {
        // parse to local format
        retValue = getItalianFormat()

        // get total length
        wrkTotalLength = getWrkTotalLength()

        // remove the decimal separator
        removeDecimalSeparator()

        // suppress leading zeros
        removeLeadingZeros()

        // padding start
        addPadding(padChar)

        // replace 0 with blank
        replaceZeroWithBlank()

        return retValue
    }

    return when (format) {
        "1" -> StringValue(f1())
        "2" -> StringValue(f2())
        "3" -> StringValue(f3())
        "4" -> StringValue(f4())
        "A" -> StringValue(fA())
        "B" -> StringValue(fB())
        "C" -> StringValue(fC())
        "D" -> StringValue(fD())
        "X" -> StringValue(fX())
        "J" -> StringValue(fJ())
        "K" -> StringValue(fK())
        "L" -> StringValue(fL())
        "M" -> StringValue(fM())
        "N" -> StringValue(fN())
        "O" -> StringValue(fO())
        "P" -> StringValue(fP())
        "Q" -> StringValue(fQ())
        "Y" -> StringValue(fY())
        "Z" -> StringValue(fZ())
        else -> throw UnsupportedOperationException("Unsupported format for %EDITC: $format")
    }
}

internal fun DecimalValue.formatAsWord(
    format: String,
    type: Type,
): StringValue {
    fun isConst(formatChar: Char): Boolean =
        when (formatChar) {
            '0', '*' -> false // TODO
            ' ' -> false // TODO see if it's OK
            else -> true
        }

    // Zero suppression: every position to the left of the first significant digit is blank, edit word constants
    // included. It ends at the zero of the edit word (included: the digit there is blank too when it is a leading
    // zero) or, without a zero in the edit word, it applies to the whole word: the value zero is all blanks.
    fun CharArray.suppressLeadingZeroesAndConstants(stopPosition: Int): CharArray {
        val lastPosition = if (stopPosition > -1) stopPosition else lastIndex
        for (i in 0..lastPosition) {
            if (this[i] in '1'..'9') {
                break
            }
            this[i] = ' '
        }
        return this
    }

    fun String.handleSignum(decimalValue: DecimalValue): String =
        if (!decimalValue.isPositive() || this.count { it == '-' } > 1) {
            this
        } else {
            this.replaceFirst("-", " ")
        }

    if (type !is NumberType) throw UnsupportedOperationException("Unsupported type for %EDITW: $type")
    val firstZeroInFormat = format.indexOfFirst { it == '0' }
    val wholeNumberAsString =
        this
            .significantDigitsAsStringJustDigits(type)
            .padStart(format.length)
            .mapIndexed { i, c -> if ((firstZeroInFormat > -1 && i > firstZeroInFormat) && c == ' ') '0' else c }
            .reversed()
            .iterator()
    val reversedResult = " ".repeat(format.length).toCharArray()
    format.reversed().forEachIndexed { i, formatChar ->
        if (isConst(formatChar)) {
            reversedResult[i] = formatChar
        } else {
            if (wholeNumberAsString.hasNext()) {
                reversedResult[i] = wholeNumberAsString.next()
            }
        }
    }
    val result =
        reversedResult
            .reversedArray()
            .suppressLeadingZeroesAndConstants(firstZeroInFormat)
            .joinToString(separator = "")
            .handleSignum(this)

    return StringValue(result)
}

object DecimalFormatSymbolsRepository {
    val italianSymbols = DecimalFormatSymbols(Locale.ITALY)
    val usSymbols = DecimalFormatSymbols(Locale.US)

    // Built once per locale: the formats cached by cachedDecimalFormat are keyed by the identity of their symbols
    private val otherSymbols = java.util.concurrent.ConcurrentHashMap<Locale, DecimalFormatSymbols>()

    fun getSymbols(locale: Locale): DecimalFormatSymbols =
        when (locale) {
            Locale.ITALY -> italianSymbols
            Locale.US -> usSymbols
            else -> otherSymbols.computeIfAbsent(locale) { DecimalFormatSymbols(it) }
        }
}

// DecimalFormat is not thread safe: each thread keeps its own instances, by symbols and pattern
private val decimalFormats =
    ThreadLocal.withInitial { java.util.IdentityHashMap<DecimalFormatSymbols, HashMap<String, DecimalFormat>>() }

private val POWERS_OF_TEN =
    LongArray(19).also { p ->
        p[0] = 1
        for (i in 1 until p.size) p[i] = p[i - 1] * 10
    }

/**
 * What `DecimalFormat("#.00…")` (no thousands separator, [decimals] zeros after the separator) gives for the absolute
 * value of [value], built without DecimalFormat: the integer part (none when it is 0 and there are decimals), the
 * separator and the decimals. Null when the value has not exactly [decimals] decimals or more than 18 digits, because
 * then DecimalFormat rounds, and the caller uses it.
 */
internal fun plainDecimalFormat(
    value: BigDecimal,
    decimals: Int,
    separator: Char,
): String? {
    if (value.scale() != decimals || decimals > 18 || value.precision() > 18) return null
    val unscaled = value.unscaledValue().toLong()
    val digits = if (unscaled < 0) -unscaled else unscaled
    if (decimals == 0) return digits.toString()
    val power = POWERS_OF_TEN[decimals]
    val integerPart = digits / power
    val decimalPart = (digits % power).toString()
    return buildString(20 + decimals) {
        if (integerPart != 0L) append(integerPart)
        append(separator)
        for (i in decimalPart.length until decimals) append('0')
        append(decimalPart)
    }
}

/**
 * A [DecimalFormat] for [pattern] and [symbols], built once per thread: building one parses the pattern, which cost
 * more than the formatting itself when %EDITC runs in a loop. The instance is shared: callers must only format with it.
 */
private fun cachedDecimalFormat(
    pattern: String,
    symbols: DecimalFormatSymbols,
): DecimalFormat =
    decimalFormats
        .get()
        .getOrPut(symbols) { HashMap() }
        .getOrPut(pattern) { DecimalFormat(pattern, symbols) }

private fun decimalPattern(type: NumberType) =
    buildString {
        append("#,###")
        append(decimalsFormatString(type))
    }

fun decimalsFormatString(t: NumberType) =
    if (t.decimalDigits == 0) {
        ""
    } else {
        buildString {
            append(".")
            append("".padEnd(t.decimalDigits, '0'))
        }
    }

fun DecimalValue.significantDigitsAsStringJustDigits(t: NumberType): String = significantDigitsAsString(t).filter(Char::isDigit)

fun DecimalValue.significantDigitsAsString(t: NumberType): String = DecimalFormat(decimalsFormatString(t)).format(this.value)
