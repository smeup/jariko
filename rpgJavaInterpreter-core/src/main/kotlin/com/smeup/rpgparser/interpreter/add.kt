/*
 * Copyright 2019 Sme.UP S.p.A.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      https://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 */

package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.parsing.ast.Expression
import com.smeup.rpgparser.parsing.parsetreetoast.RpgType
import com.strumenta.kolasu.model.Position
import java.math.BigDecimal
import java.math.RoundingMode

/**
 * Adds two numerical expressions and returns the resulting value.
 *
 * @param addendOneExpr the first expression to be evaluated and added
 * @param addendTwoExpr the second expression to be evaluated and added
 * @param interpreterCore the interpreter core used to evaluate the expressions
 * @param position the position in the code where this operation occurs, can be null
 * @return the result of the addition as a Value; throws an exception if the addition cannot be performed
 */
fun add(
    addendOneExpr: Expression,
    addendTwoExpr: Expression,
    interpreterCore: InterpreterCore,
    position: Position? = null,
): Value {
    val addendOneValue: Value = interpreterCore.eval(addendOneExpr)
    require(
        addendOneValue is NumberValue ||
            (addendOneValue is ArrayValue && addendOneValue.elementType is NumberType) ||
            addendOneValue is ZeroValue,
    ) {
        "$addendOneValue should be a number"
    }
    val addendTwoValue: Value = interpreterCore.eval(addendTwoExpr)
    require(addendTwoValue is NumberValue || (addendTwoValue is ArrayValue && addendTwoValue.elementType is NumberType)) {
        "$addendTwoValue should be a number"
    }

    return addValues(addendOneValue, addendTwoValue, position)
}

/**
 * The sum [add] gives of the values of its two addends, already checked: two arrays element by element (up to the
 * shorter), a number added to each element of an array, or two numbers. Used by the native runtime too.
 */
internal fun addValues(
    addendOneValue: Value,
    addendTwoValue: Value,
    position: Position? = null,
): Value {
    if (addendOneValue is NumberValue && addendTwoValue is ArrayValue) {
        throw UnsupportedOperationException("Cannot add an Array to a Standalone. At: $position")
    }

    return when {
        addendOneValue is ArrayValue && addendTwoValue is ArrayValue -> makeArrayValue(addendOneValue, addendTwoValue, position)
        addendTwoValue is NumberValue && addendOneValue is ArrayValue -> makeArrayValue(addendTwoValue, addendOneValue, position)
        else -> makeStandaloneValue(addendOneValue, addendTwoValue, position)
    }
}

/**
 * Combines the values of two `Value` objects into a single `Value`,
 * performing addition based on their types.
 *
 * @param addendOneValue the first `Value` to be added; must be of type `IntValue` or `DecimalValue`
 * @param addendTwoValue the second `Value` to be added; must be of type `IntValue` or `DecimalValue`
 * @param position optional `Position` for contextual information during operation; used in exception message if applicable
 * @return a newly created `Value` resulting from the addition of `addendOneValue` and `addendTwoValue`,
 *         which will be either an `IntValue` or a `DecimalValue` depending on the input types
 * @throws UnsupportedOperationException if the provided `Value` types cannot be summed or are unsupported
 */
private fun makeStandaloneValue(
    addendOneValue: Value,
    addendTwoValue: Value,
    position: Position?,
): Value =
    when {
        addendOneValue is ZeroValue -> addendTwoValue
        addendOneValue is IntValue && addendTwoValue is IntValue ->
            IntValue(
                addendOneValue.asInt().value.plus(addendTwoValue.asInt().value),
            )
        addendOneValue is IntValue && addendTwoValue is DecimalValue ->
            DecimalValue(
                addendOneValue.asDecimal().value.plus(addendTwoValue.value),
            )
        addendOneValue is DecimalValue && addendTwoValue is IntValue ->
            DecimalValue(
                addendOneValue.value.plus(addendTwoValue.asDecimal().value),
            )
        addendOneValue is DecimalValue && addendTwoValue is DecimalValue -> DecimalValue(addendOneValue.value.plus(addendTwoValue.value))
        else -> throw UnsupportedOperationException("I do not know how to sum $addendOneValue and $addendTwoValue at $position")
    }

/**
 * Creates a new `ArrayValue` by combining the elements of two input `ArrayValue` objects.
 * The operation is element-wise and applies up to the minimum size of the two arrays.
 *
 * @param addendOneValue the first `ArrayValue` instance whose elements will be processed
 * @param addendTwoValue the second `ArrayValue` instance whose elements will be combined
 * @param position an optional `Position` object providing context for error reporting
 * @return a new `ArrayValue` containing the combined elements
 */
private fun makeArrayValue(
    addendOneValue: ArrayValue,
    addendTwoValue: ArrayValue,
    position: Position?,
): ArrayValue {
    val minSize = minOf(addendOneValue.arrayLength(), addendTwoValue.arrayLength())
    val newArrayValue = addendTwoValue.copy()

    1
        .rangeTo(minSize)
        .forEach { index ->
            newArrayValue.setElement(
                index,
                makeStandaloneValue(addendOneValue.getElement(index), newArrayValue.getElement(index), position),
            )
        }

    return newArrayValue
}

/**
 * Creates a new `ArrayValue` by applying an additive operation to each element of the provided array
 * with the given `NumberValue`.
 *
 * @param addendOneValue the `NumberValue` to be added to each element of the `ArrayValue`
 * @param addendTwoValue the `ArrayValue` whose elements will be modified
 * @param position an optional `Position` used for contextual information during the operation, such as in exception messages
 * @return an updated `ArrayValue` where each of its elements has been modified by adding `addendOneValue`
 *         using the `makeSingleValue` operation
 */
private fun makeArrayValue(
    addendOneValue: NumberValue,
    addendTwoValue: ArrayValue,
    position: Position?,
): ArrayValue {
    val newArrayValue = addendTwoValue.copy()

    addendTwoValue.elements().forEachIndexed { index, _ ->
        newArrayValue.setElement(
            index + 1,
            makeStandaloneValue(addendOneValue, newArrayValue.getElement(index + 1), position),
        )
    }

    return newArrayValue
}

/**
 * Fixed-form arithmetic operations (ADD, SUB, Z-ADD, Z-SUB) do not raise an error when the result has more integer
 * digits than the target: on IBM i the high-order digits are dropped (only EVAL raises a status error).
 * Integer and unsigned targets are left alone: there an overflow is an error on IBM i too (MCH1210), while binary
 * targets truncate by digits as zoned and packed ones.
 */
internal fun Value.truncatedToIntegerDigitsOf(targetType: Type): Value {
    if (this !is NumberValue || targetType !is NumberType) {
        return this
    }
    val rpgType = targetType.rpgType
    if (rpgType == RpgType.INTEGER.rpgType || rpgType == RpgType.UNSIGNED.rpgType) {
        return this
    }
    val entireDigits = targetType.entireDigits
    // Hot path (every fixed-form arithmetic operation): a Long that fits needs neither BigDecimal nor a power of ten
    if (this is IntValue && entireDigits < LONG_POWERS_OF_TEN.size) {
        val limit = LONG_POWERS_OF_TEN[entireDigits]
        if (value > -limit && value < limit) {
            return this
        }
    }
    val modulus = BIG_POWERS_OF_TEN.getOrElse(entireDigits) { BigDecimal.TEN.pow(entireDigits) }
    val number = bigDecimal
    if (number.abs() < modulus) {
        return this
    }
    return DecimalValue(number.remainder(modulus))
}

/**
 * The value ADD, SUB, Z-ADD and Z-SUB assign to a result of type [targetType]: rounded with (H), see [halfAdjustedTo],
 * and then without the high-order digits that do not fit, see [truncatedToIntegerDigitsOf]. In this order: 99.5 into a
 * 2 0 is 100, then 0 (verified on IBM i, jariko issue 1085).
 */
internal fun Value.fixedResultFor(
    targetType: Type,
    halfAdjust: Boolean,
): Value = (if (halfAdjust) halfAdjustedTo(targetType) else this).truncatedToIntegerDigitsOf(targetType)

/**
 * ADD, SUB, Z-ADD and Z-SUB with (H): a decimal value rounded half up, away from zero, to the decimals of the result. An
 * unsigned result refuses a negative value also when it would round to zero, as -0.4: it is rounded to the next integer
 * away from zero, so it stays negative and the assignment raises the error. For a whole array the value, or each of its
 * elements, is rounded to the array element and also loses the high-order digits here, because
 * [truncatedToIntegerDigitsOf] leaves arrays alone (verified on IBM i, jariko issue 1085).
 */
private fun Value.halfAdjustedTo(targetType: Type): Value =
    when (targetType) {
        is NumberType ->
            if (this is DecimalValue) {
                val refused = value.signum() < 0 && targetType.rpgType == RpgType.UNSIGNED.rpgType
                DecimalValue(value.setScale(targetType.decimalDigits, if (refused) RoundingMode.UP else RoundingMode.HALF_UP))
            } else {
                this
            }
        is ArrayType -> {
            val element = targetType.element
            if (this is ArrayValue) {
                createArrayValue(element, arrayLength()) { getElement(it + 1).fixedResultFor(element, true) }
            } else {
                fixedResultFor(element, true)
            }
        }
        else -> this
    }

// 10^0 .. 10^18 fit a Long
private val LONG_POWERS_OF_TEN =
    LongArray(19).also { powers ->
        powers[0] = 1L
        for (i in 1 until powers.size) powers[i] = powers[i - 1] * 10
    }

private val BIG_POWERS_OF_TEN = Array(64) { BigDecimal.TEN.pow(it) }
