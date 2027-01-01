package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.parsing.ast.ArrayAccessExpr
import com.smeup.rpgparser.parsing.ast.DataRefExpr
import com.smeup.rpgparser.parsing.ast.Expression
import com.smeup.rpgparser.parsing.ast.OffRefExpr
import com.smeup.rpgparser.parsing.ast.OnRefExpr
import com.smeup.rpgparser.parsing.ast.QualifiedAccessExpr
import com.smeup.rpgparser.parsing.parsetreetoast.RpgType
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
): Comparison {
    val operand1 = value1.asComparedWith(value2)
    val operand2 = value2.asComparedWith(value1)
    return compareOperandValues(operand1, operand2, charset)
}

private fun compareOperandValues(
    value1: Value,
    value2: Value,
    charset: Charset,
): Comparison =
    compareWithFigurative(value1, value2, charset) ?: when {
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
 * A whole data structure compared with a figurative constant, a string or another data structure is a character
 * field holding all of its content, digits included (verified on IBM i, jariko issue 1032). With OCCURS it is the
 * current occurrence.
 */
fun Value.asComparedWith(other: Value): Value {
    // against a string, a data structure, *ZEROS, *BLANKS and *ALL'x' an indicator is the character '0' or '1'
    // (verified on IBM i, jariko issues 1044 and 1110)
    if (this is BooleanValue && (other.isCharacters() || other is ZeroValue || other is BlanksValue || other is AllValue)) {
        return asString()
    }
    val structure = asDataStructure() ?: return this
    return if (other.isCharacters() || other is BooleanValue || other.isFigurativeConstant()) {
        StringValue(structure.value.toString())
    } else {
        this
    }
}

@PublishedApi
internal fun Value.isCharacters(): Boolean = this is StringValue || asDataStructure() != null

/**
 * The order (< and >) of a data structure holding packed, binary or integer numbers is not supported: jariko keeps
 * their bytes as characters and cannot tell them from text when it compares them with the job charset, so the answer
 * could be wrong. A subfield which holds only blanks is text.
 */
fun checkOrderable(
    expression: Expression,
    value: Value,
) {
    val definition = (expression as? DataRefExpr)?.variable?.referred as? DataDefinition ?: return
    val content = value.asDataStructure()?.value?.toString() ?: return
    val numericBytes =
        definition.fields.any { field ->
            val type = field.type.let { if (it is ArrayType) it.element else it }
            type is NumberType &&
                type.rpgType != RpgType.ZONED.rpgType &&
                content.substring(field.startOffset, field.endOffset).any { it != ' ' }
        }
    if (numericBytes) {
        TODO("Cannot compare the order of ${definition.name}: it holds packed, binary or integer numbers")
    }
}

private fun Value.asDataStructure(): DataStructValue? =
    when (this) {
        is DataStructValue -> this
        is OccurableDataStructValue -> value()
        else -> null
    }

/**
 * A figurative constant compared with a string has the length of the string, and so the two are equal when the
 * string is empty (verified on IBM i, jariko issue 1001). Null when the two values are not such a pair.
 */
private fun compareWithFigurative(
    value1: Value,
    value2: Value,
    charset: Charset,
): Comparison? =
    when {
        value1 is StringValue && value2.isFigurativeConstant() -> compareStringWith(value1, value2, charset)
        value2 is StringValue && value1.isFigurativeConstant() -> -compareStringWith(value2, value1, charset)
        else -> null
    }

private fun compareStringWith(
    string: StringValue,
    figurative: Value,
    charset: Charset,
): Comparison {
    // equal values, the most frequent case of a blank field, do not need the filled constant
    if (equalsFigurative(string, figurative) == true) return EQUAL
    val length = string.value.length
    return when (figurative) {
        is BlanksValue -> stringComparison(string, StringValue(" ".repeat(length)), charset)
        is ZeroValue -> stringComparison(string, StringValue("0".repeat(length)), charset)
        is AllValue -> stringComparison(string, StringValue(figurative.toStringOfLength(length)), charset)
        // *HIVAL and *LOVAL have no character of the charset: the string compares itself with them
        else -> string.compareTo(figurative)
    }
}

/**
 * Equality of a string with a figurative constant, without building the filled constant. Null when the two values
 * are not such a pair, or for *HIVAL and *LOVAL against a string which is not empty.
 */
fun equalsFigurative(
    value1: Value,
    value2: Value,
): Boolean? {
    val string = value1 as? StringValue ?: value2 as? StringValue ?: return null
    val figurative = if (string === value1) value2 else value1
    if (!figurative.isFigurativeConstant()) return null
    val chars = string.value
    return when (figurative) {
        is BlanksValue -> chars.all { it == ' ' }
        is ZeroValue -> chars.all { it == '0' }
        is AllValue -> {
            val pattern = figurative.charsToRepeat
            chars.indices.all { chars[it] == pattern[it % pattern.length] }
        }
        else -> if (chars.isEmpty()) true else null
    }
}

private val ALL_ON = AllValue("1")
private val ALL_OFF = AllValue("0")

/**
 * The value to compare for the operand written as `expression`. *ON and *OFF have the value of an indicator: against
 * a string they are *ALL'1' and *ALL'0', and only the expression tells them from an indicator field.
 */
fun Value.asOperandOf(
    expression: Expression,
    other: Value,
): Value = asOperandOf(expression) { other }

/** As above, reading the other operand only when the expression is *ON or *OFF. */
inline fun Value.asOperandOf(
    expression: Expression,
    other: () -> Value,
): Value =
    if ((expression is OnRefExpr || expression is OffRefExpr) && other().isCharacters()) {
        indicatorConstantOfString(expression)
    } else {
        this
    }

/**
 * *HIVAL and *LOVAL against a number are the highest and lowest value of the field compared, which only its type
 * gives (verified on IBM i, jariko issue 1097). `other` and `otherExpression` are the other operand. Against anything
 * else, an arithmetic expression included, the constant stays as it is.
 */
fun Value.asLimitOf(
    other: Value,
    otherExpression: Expression,
): Value {
    if (this !is HiValValue && this !is LowValValue) return this
    if (other !is NumberValue) return this
    if (otherExpression !is DataRefExpr && otherExpression !is ArrayAccessExpr && otherExpression !is QualifiedAccessExpr) {
        return this
    }
    val type = otherExpression.type() as? NumberType ?: return this
    return if (this is HiValValue) type.hiValue() else type.lowValue()
}

fun indicatorConstantOfString(expression: Expression): Value = if (expression is OnRefExpr) ALL_ON else ALL_OFF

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
    checkOrderable(left, value1)
    checkOrderable(right, value2)
    return compare(
        value1.asOperandOf(left, value2).asLimitOf(value2, right),
        value2.asOperandOf(right, value1).asLimitOf(value1, left),
        charset,
    )
}
