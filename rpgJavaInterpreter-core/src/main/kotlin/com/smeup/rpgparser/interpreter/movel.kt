package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.parsing.ast.*
import com.smeup.rpgparser.parsing.parsetreetoast.DateFormat
import com.smeup.rpgparser.parsing.parsetreetoast.RpgType
import com.smeup.rpgparser.parsing.parsetreetoast.isDecimal
import com.smeup.rpgparser.parsing.parsetreetoast.isInt
import com.smeup.rpgparser.parsing.parsetreetoast.toDecimal
import java.math.BigDecimal
import java.math.RoundingMode
import java.time.LocalDate
import java.time.LocalDateTime
import java.util.Date
import kotlin.math.min

private fun clear(
    value: String,
    type: Type,
): String =
    when (type) {
        is NumberType -> "0".repeat(type.numberOfDigits)
        is StringType -> {
            if (type.varying) {
                // return the actual length of the string
                " ".repeat(value.length)
            } else {
                " ".repeat(type.size)
            }
        }

        is UnlimitedStringType -> " ".repeat(value.length)

        else -> " ".repeat(type.size)
    }

/**
 * Performs RPGLE `MOVEL` operation by assigning `value` (Factor 2) to `target`,
 * handling both scalar and array types for `value`.
 *
 * If `value` is of type `ArrayType`, it delegates to `movelFactorAsArray` to handle array
 * operations. If `value` is a scalar, it delegates to `movelFactorAsScalar`. For figurative constants,
 * it directly assigns the evaluated constant to the `target`.
 *
 * @param operationExtender Optional modifier specifying an extender for the `MOVEL` operation.
 *        When non-null, enables the "clear" functionality, which clears existing target values
 *        before assignment.
 * @param target The target `AssignableExpression` where the result of the `MOVEL` operation
 *        will be assigned.
 * @param value The `Expression` representing Factor 2 in RPGLE. This can be a figurative constant,
 *        scalar, or array.
 * @param dataAttributes Optional `Expression` containing additional attributes, in example for date format.
 *        Can be null.
 * @param interpreterCore The `InterpreterCore` instance handling expression evaluation and assignment.
 *
 * @return The result `Value` of the `MOVEL` operation after assigning `value` to `target`.
 *
 * @throws IllegalArgumentException if the type of `target` or `value` does not support the `MOVEL` operation.
 */
fun movel(
    operationExtender: String?,
    target: AssignableExpression,
    value: Expression,
    dataAttributes: Expression?,
    interpreterCore: InterpreterCore,
): Value =
    if (value !is FigurativeConstantRef) {
        if (value.type() is ArrayType) {
            movelFactorAsArray(operationExtender, target, value, dataAttributes, interpreterCore)
        } else {
            movelFactorAsScalar(operationExtender, target, value, dataAttributes, interpreterCore)
        }
    } else {
        interpreterCore.assign(target, figurativeConstantFor(target, value, interpreterCore))
    }

/**
 * Handles `MOVEL` operation when `source` (Factor 2) is an array type, assigning its elements
 * to `target` (Result). Elements are transferred up to the minimum length between `source` and
 * `target` arrays, applying any `operationExtender` if specified.
 *
 * @param operationExtender Optional modifier specifying an extender for the `MOVEL` operation.
 *        When non-null, enables the "clear" functionality, which clears existing target values
 *        before assignment.
 * @param target The `AssignableExpression` target array where elements from `source` will be
 *        assigned.
 * @param source The `Expression` source array (Factor 2) providing elements to transfer to `target`.
 * @param dataAttributes Optional `Expression` containing additional attributes, in example for date format.
 *        Can be null.
 * @param interpreterCore The `InterpreterCore` instance for evaluating, retrieving, and assigning
 *        expressions.
 *
 * @return The resulting `Value` after assigning elements from `source` to `target`.
 *
 * @throws UnsupportedOperationException If `target` is not an array type or if `source` and `target`
 *         have incompatible types for `MOVEL` operation.
 */
fun movelFactorAsArray(
    operationExtender: String?,
    target: AssignableExpression,
    source: Expression,
    dataAttributes: Expression?,
    interpreterCore: InterpreterCore,
    isMove: Boolean = false,
): Value =
    when (target.type()) {
        is ArrayType -> {
            val arraySourceValue: ArrayValue = interpreterCore.eval(source) as ArrayValue
            val arrayTargetValue: ArrayValue = interpreterCore.eval(target) as ArrayValue
            val arraySourceType: Type = (source.type() as ArrayType).element
            val arrayTargetType: Type = (target.type() as ArrayType).element

            val maxSize = min(arraySourceValue.arrayLength(), arrayTargetValue.arrayLength())
            for (i in 1 until maxSize + 1) {
                val sourceElement = arraySourceValue.getElement(i)
                val targetElement = arrayTargetValue.getElement(i)
                // each element follows the sign rules of a scalar MOVEL
                val moveSource =
                    MoveSource(
                        valueToString(sourceElement, arraySourceType),
                        sourceElement is NumberValue && sourceElement.isNegative(),
                    )
                arrayTargetValue.setElement(
                    i,
                    moveSource.charsFor(arrayTargetType),
                    valueToString(targetElement, arrayTargetType),
                    arrayTargetType,
                    operationExtender,
                    moveSource,
                    targetElement,
                    isMove,
                )
            }
            interpreterCore.assign(target, arrayTargetValue)
        }
        else -> {
            throw UnsupportedOperationException(
                "Not implemented MOVEL/MOVEL(P) statement between Factor 2 as ${source.type()} to Result as ${target.type()}.",
            )
        }
    }

/**
 * True when the source is an empty varying field and the target one or more indicators: MOVE and MOVEL without (P)
 * leave them as they are (verified on IBM i, jariko issue 1137).
 */
private fun movesNothingIntoIndicators(
    target: AssignableExpression,
    value: Expression,
    source: MoveSource,
    interpreterCore: InterpreterCore,
): Boolean {
    // a blank source gives "0" for a single indicator: only then, or with no characters, is the source read again
    if (source.chars.isNotEmpty() && source.chars != "0") return false
    val type = target.type()
    val indicators = target is GlobalIndicatorExpr || type is BooleanType || (type is ArrayType && type.element is BooleanType)
    return indicators && (interpreterCore.eval(value) as? StringValue)?.value?.isEmpty() == true
}

/**
 * Performs `MOVEL` operation when `value` (Factor 2) is a scalar, assigning it to `target`.
 * Handles specific transformations if `value` is a date type, and applies the value to each
 * element if `target` is an array. If `operationExtender` is specified, enables clearing
 * behavior during assignment.
 *
 * @param operationExtender Optional modifier specifying an extender for the `MOVEL` operation.
 *        When non-null, enables the "clear" functionality, which clears existing target values
 *        before assignment.
 * @param target The `AssignableExpression` where the transformed `value` will be assigned.
 * @param value The scalar `Expression` (Factor 2) to be moved to `target`.
 * @param dataAttributes Optional `Expression` containing additional attributes, in example for date format.
 *        Can be null.
 * @param interpreterCore The `InterpreterCore` instance used for expression evaluation and assignment.
 *
 * @return The resulting `Value` after the `MOVEL` operation, representing the assigned target value.
 *
 * @throws UnsupportedOperationException if `target` is of an incompatible type for `MOVEL`.
 */
fun movelFactorAsScalar(
    operationExtender: String?,
    target: AssignableExpression,
    value: Expression,
    dataAttributes: Expression?,
    interpreterCore: InterpreterCore,
): Value {
    moveIntoDateOrTimestamp(target, value, dataAttributes, interpreterCore, temporalSourceOnly = true)?.let { return it }
    val source = getStringOfValueBaseOfTarget(target, interpreterCore, value, dataAttributes)
    if (operationExtender == null && movesNothingIntoIndicators(target, value, source, interpreterCore)) return interpreterCore.eval(target)
    // *IN evaluates to a string, not to an array: MOVEL gives every indicator the leftmost character
    if (target is GlobalIndicatorExpr) return interpreterCore.assign(target, BooleanValue(source.chars.take(1) == "1"))
    val valueToMove: String = source.chars
    return when (target.type()) {
        is ArrayType -> {
            // For each element of array apply MOVEL
            val arrayValue: ArrayValue = interpreterCore.eval(target) as ArrayValue
            val valueToApplyMoveElementType: Type = (target.type() as ArrayType).element
            arrayValue.elements().forEachIndexed { index, el ->
                arrayValue.setElement(
                    index + 1,
                    source.charsFor(valueToApplyMoveElementType),
                    valueToString(el, valueToApplyMoveElementType),
                    valueToApplyMoveElementType,
                    operationExtender,
                    source,
                    el,
                )
            }
            interpreterCore.assign(target, arrayValue)
        }
        else -> {
            return interpreterCore.assign(
                target,
                moveString(
                    valueToMove,
                    interpreterCore.eval(target),
                    target.type(),
                    left = true,
                    clear = operationExtender != null,
                    negative = source.negative,
                ),
            )
        }
    }
}

fun move(
    operationExtender: String?,
    target: AssignableExpression,
    value: Expression,
    interpreterCore: InterpreterCore,
    dataAttributes: Expression? = null,
): Value {
    if (value !is FigurativeConstantRef) {
        if (value.type() is ArrayType) {
            if (target.type() is ArrayType) {
                // element by element, up to the length of the shorter array
                return movelFactorAsArray(operationExtender, target, value, null, interpreterCore, isMove = true)
            }
            throw UnsupportedOperationException(
                "Not implemented MOVE/MOVE(P) statement between Factor 2 as ${value.type()} to Result as ${target.type()}.",
            )
        }
        moveIntoDateOrTimestamp(target, value, dataAttributes, interpreterCore)?.let { return it }
        val source = getStringOfValueBaseOfTarget(target, interpreterCore, value, dataAttributes)
        if (operationExtender == null && movesNothingIntoIndicators(target, value, source, interpreterCore)) {
            return interpreterCore.eval(target)
        }
        // *IN evaluates to a string, not to an array: MOVE gives every indicator the rightmost character
        if (target is GlobalIndicatorExpr) return interpreterCore.assign(target, BooleanValue(source.chars.takeLast(1) == "1"))
        val valueToMove: String = source.chars
        if (target.type() is ArrayType) {
            // for each element of array apply move
            val arrayValue: ArrayValue = interpreterCore.eval(target) as ArrayValue
            val valueToApplyMoveElementType: Type = (target.type() as ArrayType).element
            arrayValue.elements().forEachIndexed { index, el ->
                arrayValue.setElement(
                    index + 1,
                    stringToValue(
                        move(
                            source.charsFor(valueToApplyMoveElementType),
                            valueToString(el, valueToApplyMoveElementType),
                            valueToApplyMoveElementType,
                            operationExtender != null,
                        ),
                        valueToApplyMoveElementType,
                    ).withSignOfMove(
                        source,
                        el,
                        valueToApplyMoveElementType,
                        isMove = true,
                        cleared = operationExtender != null,
                        targetLength = valueToString(el, valueToApplyMoveElementType).length,
                    ),
                )
            }
            return interpreterCore.assign(target, arrayValue)
        } else {
            return interpreterCore.assign(
                target,
                moveString(
                    valueToMove,
                    interpreterCore.eval(target),
                    target.type(),
                    left = false,
                    clear = operationExtender != null,
                    negative = source.negative,
                ),
            )
        }
    } else {
        return interpreterCore.assign(target, figurativeConstantFor(target, value, interpreterCore))
    }
}

/**
 * The value a MOVE ([left] false) or a MOVEL of a scalar gives a target of [targetType] that holds [current]:
 * [valueToMove], the digits or characters of the source, written over the right (MOVE) or the left (MOVEL) of the
 * string of the target, cleared first when [clear] (the P extender), then converted back to the target type. A
 * [negative] source moves its sign as RPG does (see charsFor and withSignOfMove).
 */
fun moveString(
    valueToMove: String,
    current: Value,
    targetType: Type,
    left: Boolean,
    clear: Boolean,
    negative: Boolean = false,
): Value {
    val source = MoveSource(valueToMove, negative)
    val valueToApplyMove: String = valueToString(current, targetType)
    val chars = source.charsFor(targetType)
    val moved =
        if (left) {
            movel(chars, valueToApplyMove, targetType, clear)
        } else {
            move(chars, valueToApplyMove, targetType, clear)
        }
    return stringToValue(moved, targetType)
        .withSignOfMove(source, current, targetType, isMove = !left, cleared = clear, targetLength = valueToApplyMove.length)
}

/**
 * The value of a figurative constant moved into `target`. MOVE and MOVEL into a varying character field, or into the
 * elements of a varying array, fill the current length and keep it, as on IBM i (EVAL fills the whole declared length
 * instead).
 */
private fun figurativeConstantFor(
    target: AssignableExpression,
    value: Expression,
    interpreterCore: InterpreterCore,
): Value {
    indicatorConstantFill(value, target.type()) { interpreterCore.eval(target) }?.let { return it }
    val figurative = interpreterCore.eval(value)
    // UDATE, UYEAR, UMONTH and UDAY are numbers, not figurative constants: not covered here
    if (value is UDateRefExpr || value is UYearRefExpr || value is UMonthRefExpr || value is UDayRefExpr) return figurative
    val targetType = target.type()
    return when {
        targetType is StringType && targetType.varying -> {
            fillCurrentLength(figurative, interpreterCore.eval(target))
        }
        targetType is ArrayType && (targetType.element as? StringType)?.varying == true -> {
            val array = interpreterCore.eval(target) as ArrayValue
            val elements = MutableList(array.arrayLength()) { fillCurrentLength(figurative, array.getElement(it + 1)) }
            ConcreteArrayValue(elements, targetType.element)
        }
        else -> figurative
    }
}

/**
 * The value that *ON or *OFF ([constant]) gives a target of [type]: as *ALL'1' and *ALL'0' it fills the field, every
 * element of an array and every byte of a data structure. MOVE and MOVEL give [current], the value of the target, so
 * that a varying field keeps its current length; EVAL and INZ, without it, fill the declared length.
 *
 * Returns null when [constant] is not *ON or *OFF (the value of an indicator is one character) or for any other type
 * of target, as an indicator.
 */
internal fun indicatorConstantFill(
    constant: Expression,
    type: Type,
    current: (() -> Value)? = null,
): Value? {
    val char =
        when (constant) {
            is OnRefExpr -> "1"
            is OffRefExpr -> "0"
            else -> return null
        }
    // the indicators keep their value: nothing to read or build for *IN and the other indicator arrays
    if (type is ArrayType && type.element is BooleanType) return null
    // only a varying field and an array need the value of the target: it can have none yet
    val needsCurrent = type is ArrayType || (type is StringType && type.varying)
    return fillWithCharacter(char, type, if (needsCurrent) current?.invoke() else null)
}

private fun fillWithCharacter(
    char: String,
    type: Type,
    current: Value?,
): Value? =
    when (type) {
        is StringType ->
            if (type.varying) {
                StringValue(char.repeat(current?.asString()?.value?.length ?: type.length), true)
            } else {
                StringValue(char.repeat(type.length))
            }
        is CharacterType -> StringValue(char.repeat(type.size))
        is NumberType -> coerce(AllValue(char), type)
        is DataStructureType -> StringValue(char.repeat(type.size))
        is OccurableDataStructureType -> StringValue(char.repeat(type.dataStructureType.size))
        is ArrayType -> {
            val array = current as? ArrayValue
            val elements =
                MutableList(array?.arrayLength() ?: type.nElements) {
                    fillWithCharacter(char, type.element, array?.getElement(it + 1))
                }
            if (elements.any { it == null }) null else ConcreteArrayValue(elements.filterNotNull().toMutableList(), type.element)
        }
        else -> null
    }

/** A varying string with the length of `current`, filled with the figurative constant. */
internal fun fillCurrentLength(
    figurative: Value,
    current: Value,
): Value {
    val length = current.asString().value.length
    val chars =
        if (figurative is BooleanValue) {
            // *ON and *OFF
            figurative.asString().value.repeat(length)
        } else {
            coerce(figurative, StringType(length, false)).asString().value
        }
    return StringValue(chars, true)
}

/**
 * What MOVE/MOVEL moves: the characters (for a number its digits, without sign) and, for a negative number,
 * its sign, which in RPG travels with the rightmost digit.
 */
private class MoveSource(
    val chars: String,
    val negative: Boolean = false,
)

private fun getStringOfValueBaseOfTarget(
    target: AssignableExpression,
    interpreterCore: InterpreterCore,
    value: Expression,
    dataAttributes: Expression? = null,
): MoveSource =
    when (target.type()) {
        is BooleanType -> {
            val valueInterpreted: String = (interpreterCore.eval(value)).asString().value
            MoveSource(
                when {
                    (valueInterpreted.isInt() && valueInterpreted.toInt() in 0..1) -> valueInterpreted
                    (valueInterpreted.isDecimal() && valueInterpreted.toDecimal() in 0.0..1.0) -> "0"
                    valueInterpreted.isBlank() -> "0"
                    else -> throw UnsupportedOperationException("MOVE/MOVEL for ${target.type()} have to be 0, 1 or blank")
                },
            )
        }
        is DataStructureType -> {
            val sourceType = value.type()
            val evaluated = interpreterCore.eval(value)
            // A varying source gives its data, not the length that a data structure keeps before it (verified on IBM i, jariko issue 971)
            MoveSource(if (sourceType is StringType) evaluated.asString().value else sourceType.toDataStructureValue(evaluated).value)
        }
        else -> {
            val evaluated = interpreterCore.eval(value)
            if (evaluated is DateValue) {
                MoveSource(dateCharsToMove(evaluated, dataAttributes, target.type()))
            } else {
                MoveSource(valueToString(evaluated, value.type()), evaluated is NumberValue && evaluated.isNegative())
            }
        }
    }

/**
 * The characters of a date moved by MOVE/MOVEL: in the format given by factor 1 (*ISO, *JUL) or in the one of the
 * date, and, into a number, only its digits: 2024-12-31 gives 20241231 and 24/366 gives 24366.
 */
internal fun dateCharsToMove(
    date: DateValue,
    dataAttributes: Expression?,
    targetType: Type,
): String {
    val chars =
        when (dataAttributes) {
            null -> date.adapt(date.format)
            is IsoFormatExpr -> date.adapt(DateFormat.ISO)
            is JulFormatExpr -> date.adapt(DateFormat.JUL)
            else -> throw UnsupportedOperationException("Unable to convert to $dataAttributes")
        }
    return if (targetType is NumberType) chars.filter { it.isDigit() } else chars
}

/**
 * A negative number moved into a character field is moved in zoned form: the sign is in the last character,
 * the same encoding used for the zoned fields of a data structure.
 */
private fun MoveSource.charsFor(targetType: Type): String =
    if (negative && chars.isNotEmpty() && (targetType is StringType || targetType is CharacterType)) {
        chars.dropLast(1) + negativeZonedDigit(chars.last())
    } else {
        chars
    }

/**
 * The numeric result of a MOVE/MOVEL with its sign: the one of the source when its rightmost digit is moved (MOVE
 * always, MOVEL when the source covers the whole target), otherwise the one the target already had, which is lost with
 * its digits when the target is [cleared] (the P extender; verified on IBM i, jariko issue 1099). An empty source moves
 * nothing, not even a sign. The sign of a character source is in its last character, also when MOVEL cuts it off:
 * negative when its zone is x'D', as in `J`, positive otherwise, as in `-` (verified on IBM i, jariko issue 1084).
 * A result that an integer or unsigned [targetType] does not hold is status 00103.
 */
private fun Value.withSignOfMove(
    source: MoveSource,
    target: Value,
    targetType: Type,
    isMove: Boolean,
    cleared: Boolean,
    targetLength: Int,
): Value {
    if (this !is NumberValue) return this
    val coversRightmostDigit = source.chars.isNotEmpty() && (isMove || source.chars.length >= targetLength)
    val negative =
        if (coversRightmostDigit) {
            source.negative || source.chars.last().ebcdicByte() ushr 4 == 0x0D
        } else {
            !cleared && target is NumberValue && target.isNegative()
        }
    val result = if (negative) negate() else this
    if (targetType is NumberType &&
        (targetType.rpgType == RpgType.INTEGER.rpgType || targetType.rpgType == RpgType.UNSIGNED.rpgType) &&
        !targetType.holdsIntegerPartOf(result.bigDecimal)
    ) {
        throw ProgramStatusCode.INTERMEDIATE_RESULT_TOO_SMALL.toThrowable("${result.render()} does not fit in a field of type $targetType")
    }
    return result
}

private fun movel(
    valueToMove: String,
    valueToApplyMove: String,
    valueToApplyMoveType: Type,
    withClear: Boolean = false,
): String =
    if (valueToApplyMoveType is UnlimitedStringType) {
        valueToMove
    } else if (valueToMove.length <= valueToApplyMove.length) {
        var result: String = valueToApplyMove
        if (withClear) {
            result = clear(result, valueToApplyMoveType)
        }
        // overwrite valueToMove from left to right to valueToApplyMove
        if (valueToApplyMoveType is BooleanType) {
            valueToMove
        } else {
            valueToMove + result.substring(valueToMove.length)
        }
    } else {
        // overwrite valueToMove to valueToApplyMove
        valueToMove.substring(0, valueToApplyMove.length)
    }

private fun move(
    valueToMove: String,
    valueToApplyMove: String,
    valueToApplyMoveType: Type,
    withClear: Boolean = false,
): String =
    if (valueToMove.length <= valueToApplyMove.length) {
        var result: String = valueToApplyMove
        if (withClear) {
            result = clear(result, valueToApplyMoveType)
        }
        // overwrite valueToMove from left to right to valueToApplyMove
        if (valueToApplyMoveType is BooleanType) {
            valueToMove
        } else {
            result.substring(0, result.length - valueToMove.length) + valueToMove
        }
    } else {
        // overwrite valueToMove to valueToApplyMove
        valueToMove.substring(valueToMove.length - valueToApplyMove.length)
    }

internal fun valueToString(
    value: Value,
    type: Type,
): String {
    // the sign of a number is not part of its digits, MOVE/MOVEL handle it apart
    var s = (if (value is NumberValue && value.isNegative()) value.negate() else value).asString().value
    return when (type) {
        is StringType -> {
            return if (type.varying) {
                s
            } else {
                s + " ".repeat(type.length - s.length)
            }
        }

        is UnlimitedStringType -> return s

        is CharacterType -> return s

        is NumberType -> {
            if (value is NumberValue) {
                if (value is IntValue) {
                    val zeros = "0".repeat(type.numberOfDigits - s.length)
                    zeros + s
                } else {
                    s =
                        if (type.rpgType == RpgType.BINARY.rpgType && type.decimal) {
                            // exactly the digits of the field: all the decimals, no leading 0 when there are no integer digits
                            BigDecimal(s).setScale(type.decimalDigits, RoundingMode.DOWN).unscaledValue().toString()
                        } else {
                            s.replace(".", "")
                        }
                    val zeros = "0".repeat(type.numberOfDigits - s.length)
                    zeros + s
                }
            } else {
                throw UnsupportedOperationException("MOVE/MOVEL not supported for the type: $type")
            }
        }

        is BooleanType -> return s

        is DataStructureType -> return s

        else -> throw UnsupportedOperationException("MOVE/MOVEL not supported for the type: $type")
    }
}

/** The EBCDIC byte of each of the first 256 characters. */
private val EBCDIC_BYTES = String(CharArray(256) { it.toChar() }).toByteArray(DEFAULT_CHARSET)

/** The EBCDIC byte of this character; x'FF' for one out of the code page, as those of *HIVAL. */
internal fun Char.ebcdicByte(): Int = if (code < EBCDIC_BYTES.size) EBCDIC_BYTES[code].toInt() and 0xFF else 0xFF

/**
 * The digits that [chars] give to a numeric field: each character gives the low half of its EBCDIC byte, so `A` is 1,
 * `X` is 7, a blank and `-` are 0. A character whose low half is not a digit, as `.` and `,`, is a decimal data error,
 * status 00907 (verified on IBM i, jariko issue 1084).
 */
private fun digitsOf(chars: String): String {
    if (chars.all { it in '0'..'9' }) return chars
    val digits = CharArray(chars.length)
    for (i in chars.indices) {
        val digit = chars[i].ebcdicByte() and 0x0F
        if (digit > 9) throw ProgramStatusCode.DECIMAL_DATA_ERROR.toThrowable("'${chars[i]}' moved into a numeric field")
        digits[i] = '0' + digit
    }
    return String(digits)
}

/** The number without decimals of more than 18 [digits]. */
private fun wholeNumberOf(digits: String): NumberValue = digits.toLongOrNull()?.let { IntValue(it) } ?: DecimalValue(BigDecimal(digits))

private fun stringToValue(
    value: String,
    type: Type,
): Value {
    when (type) {
        is StringType -> {
            return if (type.varying) {
                StringValue(value, true)
            } else {
                var newValue = value
                if (value.length < type.length) {
                    // fill with blank space
                    newValue += " ".repeat(type.length - value.length)
                }
                StringValue(newValue, false)
            }
        }

        is UnlimitedStringType -> return UnlimitedStringValue(value)

        is CharacterType -> return StringValue(value)

        is NumberType -> {
            val digits = digitsOf(value)
            return if (type.integer) {
                // integer: up to 18 digits a Long holds the value
                if (digits.length <= 18) digits.toLong().asValue() else wholeNumberOf(digits)
            } else {
                // decimal
                val integerPart = digits.substring(0, type.entireDigits)
                val decimalPart = digits.substring(type.entireDigits, digits.length)
                DecimalValue(BigDecimal("$integerPart.$decimalPart"))
            }
        }

        is BooleanType -> return BooleanValue(value == "1")

        is DataStructureType -> {
            return DataStructValue(value)
        }

        else -> throw UnsupportedOperationException("MOVE/MOVEL not supported for the type: $type")
    }
}

/**
 * Sets an element in the `ArrayValue` array at the specified `index`, transforming
 * `sourceValueAsString` and applying it to the target based on `MOVEL` operation rules and
 * `targetType`. If `operationExtender` is provided, it enables the "clear" functionality in the
 * `MOVEL` operation, allowing existing values to be cleared before setting the new value.
 *
 * @param index The position in the array where the element will be set.
 * @param sourceValueAsString The new source value as a string to be assigned after transformation.
 * @param targetValueAsString The current value at `index`, used as a basis for `MOVEL` transformation.
 * @param targetType The `Type` of the target element, ensuring type compatibility during the assignment.
 * @param operationExtender Optional flag that, if non-null, enables the "clear" functionality within
 *        `MOVEL`, allowing `targetValueAsString` to be cleared before `sourceValueAsString` is assigned.
 *
 * @throws IndexOutOfBoundsException if `index` is outside the bounds of the array.
 */
private fun ArrayValue.setElement(
    index: Int,
    sourceValueAsString: String,
    targetValueAsString: String,
    targetType: Type,
    operationExtender: String?,
    source: MoveSource? = null,
    current: Value? = null,
    isMove: Boolean = false,
) {
    val moved =
        stringToValue(
            if (isMove) {
                move(sourceValueAsString, targetValueAsString, targetType, operationExtender != null)
            } else {
                movel(sourceValueAsString, targetValueAsString, targetType, operationExtender != null)
            },
            targetType,
        )
    this.setElement(
        index,
        if (source != null && current != null) {
            moved.withSignOfMove(
                source,
                current,
                targetType,
                isMove = isMove,
                cleared = operationExtender != null,
                targetLength = targetValueAsString.length,
            )
        } else {
            moved
        },
    )
}

/**
 * MOVE into a date, from a number, a string (as the digits of the date in the format of Factor 1, or of the date),
 * another date or a timestamp, and MOVE of a date into a timestamp, which replaces its date and keeps its time.
 * Returns null when the target is neither a date nor a timestamp, or the source is not one of these. MOVEL only
 * accepts a date or a timestamp as source: the others were not checked on IBM i.
 */
private fun moveIntoDateOrTimestamp(
    target: AssignableExpression,
    value: Expression,
    dataAttributes: Expression?,
    interpreterCore: InterpreterCore,
    temporalSourceOnly: Boolean = false,
): Value? {
    // decided on the declared types, before evaluating: the source is evaluated once, by the path that uses it
    val sourceType = value.type()
    val sourceIsTemporal = sourceType is DateType || sourceType is TimeStampType
    val targetType = target.type()
    if (targetType is DateType && (sourceIsTemporal || !temporalSourceOnly)) {
        return interpreterCore.assign(target, dateMovedInto(interpreterCore.eval(value), dataAttributes, targetType.format))
    }
    if (targetType is TimeStampType && sourceType is DateType) {
        val source = interpreterCore.eval(value) as DateValue
        return interpreterCore.assign(target, timeStampWithDateOf(source, interpreterCore.eval(target) as TimeStampValue))
    }
    return null
}

/**
 * The date that MOVE (and MOVEL of a date or a timestamp) gives a date of [targetFormat]: the date of a date or a
 * timestamp, or the one the digits of a number or a string give in the format of Factor 1 ([dataAttributes]) or else
 * of the target.
 */
internal fun dateMovedInto(
    source: Value,
    dataAttributes: Expression?,
    targetFormat: DateFormat,
): DateValue {
    val date =
        when (source) {
            is DateValue -> source.localDate()
            is TimeStampValue -> source.localDate
            else -> dateOfDigits(source, dataAttributes, targetFormat)
        }
    return DateValue(date.asMillisOfDateType(), targetFormat)
}

/** MOVE or MOVEL of the date [source] into a timestamp that holds [current]: its date replaced, its time kept. */
internal fun timeStampWithDateOf(
    source: DateValue,
    current: TimeStampValue,
): TimeStampValue = TimeStampValue(LocalDateTime.of(source.localDate(), current.value.toLocalTime()))

private fun DateValue.localDate(): LocalDate {
    val date = Date(value)
    return LocalDate.of(date.year + 1900, date.month + 1, date.date)
}

// the millis of a date are those of java.util.Date(y, m, d), as for a date literal
private fun LocalDate.asMillisOfDateType(): Long = Date(year - 1900, monthValue - 1, dayOfMonth).time

private fun dateOfDigits(
    source: Value,
    dataAttributes: Expression?,
    targetFormat: DateFormat,
): LocalDate {
    val format =
        when (dataAttributes) {
            null -> targetFormat
            is IsoFormatExpr -> DateFormat.ISO
            is JulFormatExpr -> DateFormat.JUL
            else -> throw UnsupportedOperationException("Unable to convert to $dataAttributes")
        }
    val expectedDigits = if (format == DateFormat.ISO) 8 else 5
    val digits =
        if (source is NumberValue) {
            // the leading zeros of a number are those of its field: 5001 in *JUL is 05001
            source.bigDecimal
                .abs()
                .toBigInteger()
                .toString()
                .padStart(expectedDigits, '0')
        } else {
            source
                .asString()
                .value
                .trim()
                .filter { it.isDigit() }
        }
    return when (format) {
        DateFormat.ISO -> {
            require(digits.length == 8) { "A date in *ISO format needs 8 digits, got '$digits'" }
            LocalDate.of(digits.substring(0, 4).toInt(), digits.substring(4, 6).toInt(), digits.substring(6, 8).toInt())
        }
        DateFormat.JUL -> {
            require(digits.length == 5) { "A date in *JUL format needs 5 digits, got '$digits'" }
            val yy = digits.substring(0, 2).toInt()
            // the range of *JUL is 1940-2039
            LocalDate.ofYearDay(if (yy >= 40) 1900 + yy else 2000 + yy, digits.substring(2, 5).toInt())
        }
    }
}
