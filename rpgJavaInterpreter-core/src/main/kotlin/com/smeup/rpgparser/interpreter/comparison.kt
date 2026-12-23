package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.parsing.ast.Expression
import com.smeup.rpgparser.parsing.ast.OffRefExpr
import com.smeup.rpgparser.parsing.ast.OnRefExpr
import com.smeup.rpgparser.utils.ComparisonOperator
import java.nio.charset.Charset

typealias Comparison = Int

const val EQUAL = 0
const val SMALLER = -1
const val GREATER = 1

fun isEqualOrSmaller(
    value1: Value,
    value2: Value,
    charset: Charset,
): Boolean {
    val cmp = compare(value1, value2, charset)
    return cmp == SMALLER || cmp == EQUAL
}

fun isEqualOrGreater(
    value1: Value,
    value2: Value,
    charset: Charset,
): Boolean {
    val cmp = compare(value1, value2, charset)
    return cmp == GREATER || cmp == EQUAL
}

fun isGreaterThan(
    value1: Value,
    value2: Value,
    charset: Charset,
): Boolean {
    val cmp = compare(value1, value2, charset)
    return cmp == GREATER
}

fun isSmallerThan(
    value1: Value,
    value2: Value,
    charset: Charset,
): Boolean {
    val cmp = compare(value1, value2, charset)
    return cmp == SMALLER
}

fun compare(
    value1: Value,
    value2: Value,
    charset: Charset,
): Comparison =
    when {
        isEmptyAgainstFigurative(value1, value2) -> EQUAL
        value1 is StringValue && value2 is StringValue -> stringComparison(value1, value2, charset)
        value1 is UnlimitedStringValue && value2 is UnlimitedStringValue ->
            stringComparison(
                StringValue(value1.toString()),
                StringValue(value2.toString()),
                charset,
            )
        else -> value1.compareTo(value2)
    }

/**
 * True when one value is a string of length 0, as a varying field can be, and the other a figurative constant: the
 * two are equal, on either side of the operator (verified on IBM i, jariko issue 1001).
 */
fun isEmptyAgainstFigurative(
    value1: Value,
    value2: Value,
): Boolean =
    (value1 is StringValue && value1.value.isEmpty() && value2.isFigurativeConstant()) ||
        (value2 is StringValue && value2.value.isEmpty() && value1.isFigurativeConstant())

/**
 * The value to compare for the operand written as `expression`. *ON and *OFF have the value of an indicator, which a
 * string of length 0 is not equal to: only the expression tells the constants apart.
 */
fun Value.asOperandOf(
    expression: Expression,
    other: Value,
): Value =
    if ((expression is OnRefExpr || expression is OffRefExpr) && other is StringValue && other.value.isEmpty()) {
        ZeroValue
    } else {
        this
    }

fun Value.isFigurativeConstant(): Boolean =
    this is BlanksValue || this is ZeroValue || this is HiValValue || this is LowValValue || this is AllValue

fun stringComparison(
    value1: StringValue,
    value2: StringValue,
    charset: Charset,
): Comparison {
    val s1 = value1.value
    val s2 = value2.value
    if (s1 == s2) {
        return EQUAL
    }
    // The shorter string is padded with blanks to the length of the longer one
    val cmp =
        when {
            s1.length < s2.length -> StringValue(s1.padEnd(s2.length)).compare(value2, charset)
            s1.length > s2.length -> value1.compare(StringValue(s2.padEnd(s1.length)), charset)
            else -> value1.compare(value2, charset)
        }
    return when {
        cmp < 0 -> SMALLER
        cmp > 0 -> GREATER
        else -> EQUAL
    }
}

data class ComparisonResult(
    val isVerified: Boolean,
    val comparison: Comparison,
)

fun ComparisonOperator?.verify(
    factor1: Expression,
    factor2: Expression,
    interpreter: InterpreterCore,
    charset: Charset,
): ComparisonResult =
    when (val comparison = interpreter.compareExpressions(factor1, factor2, charset)) {
        EQUAL ->
            ComparisonResult(
                this == null || this == ComparisonOperator.EQ || this == ComparisonOperator.GE || this == ComparisonOperator.LE,
                comparison,
            )
        SMALLER ->
            ComparisonResult(
                this == null || this == ComparisonOperator.LE || this == ComparisonOperator.LT || this == ComparisonOperator.NE,
                comparison,
            )
        else ->
            ComparisonResult(
                this == null || this == ComparisonOperator.GE || this == ComparisonOperator.GT || this == ComparisonOperator.NE,
                comparison,
            )
    }

fun InterpreterCore.compareExpressions(
    left: Expression,
    right: Expression,
    charset: Charset,
): Comparison {
    val value1 = eval(left)
    val value2 = eval(right)
    return compare(value1.asOperandOf(left, value2), value2.asOperandOf(right, value1), charset)
}
