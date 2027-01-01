package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.parsing.ast.*
import com.smeup.rpgparser.utils.repeatWithMaxSize
import kotlin.math.pow

fun movea(
    operationExtenter: String?,
    target: AssignableExpression,
    valueExpression: Expression,
    interpreterCore: InterpreterCore,
): Value =
    when (target) {
        is DataRefExpr -> {
            moveaFullArray(operationExtenter, target, valueExpression, 1, interpreterCore)
        }
        is GlobalIndicatorExpr -> {
            moveaIntoIndicators(operationExtenter, target, valueExpression, ALL_PREDEFINED_INDEXES.first, interpreterCore)
        }
        is IndicatorExpr -> {
            val start =
                target.indexExpression?.let {
                    interpreterCore
                        .eval(it)
                        .asInt()
                        .value
                        .toInt()
                } ?: target.index
            if (start !in ALL_PREDEFINED_INDEXES) {
                throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable("MOVEA into *IN($start)")
            }
            moveaIntoIndicators(operationExtenter, target, valueExpression, start, interpreterCore)
        }
        else -> {
            require(target is ArrayAccessExpr) {
                "Result must be an Array element"
            }
            moveaFullArray(
                operationExtenter,
                target.array as DataRefExpr,
                valueExpression,
                interpreterCore
                    .eval(target.index)
                    .asInt()
                    .value
                    .toInt(),
                interpreterCore,
            )
        }
    }

/**
 * MOVEA into *IN or *IN(nn): the characters of the source set one indicator each from [start] ('1' on, anything else
 * off) and leave the others, which (P) sets off; the characters of *ALL'..' go on up to the last indicator, and the
 * other figurative constants set all of them (verified on IBM i, jariko issues 919, 990 and 1180).
 */
private fun moveaIntoIndicators(
    operationExtenter: String?,
    target: AssignableExpression,
    valueExpression: Expression,
    start: Int,
    interpreterCore: InterpreterCore,
): Value {
    val count = ALL_PREDEFINED_INDEXES.last - start + 1
    val characters =
        if (valueExpression is FigurativeConstantRef) {
            val value = interpreterCore.eval(valueExpression)
            if (value !is AllValue) {
                if (target is GlobalIndicatorExpr) {
                    interpreterCore.assign(target, value)
                } else {
                    for (index in start..ALL_PREDEFINED_INDEXES.last) {
                        interpreterCore.assign(IndicatorExpr(index), value)
                    }
                }
                return value
            }
            value.charsToRepeat.repeatWithMaxSize(count)
        } else {
            charactersOfSource(interpreterCore, valueExpression)
        }
    for (offset in 0 until count) {
        if (offset < characters.length) {
            interpreterCore.assign(IndicatorExpr(start + offset), BooleanValue(characters[offset] == '1'))
        } else if (operationExtenter != null) {
            interpreterCore.assign(IndicatorExpr(start + offset), BooleanValue.FALSE)
        }
    }
    return StringValue(characters)
}

private fun moveaFullArray(
    operationExtenter: String?,
    target: DataRefExpr,
    value: Expression,
    startIndex: Int,
    interpreterCore: InterpreterCore,
): Value {
    val targetType = target.type()
    require(targetType is ArrayType || targetType is StringType || targetType is DataStructureType) {
        "Result must be an Array, String or a DS"
    }
    return if (value is FigurativeConstantRef) {
        if (targetType is ArrayType) {
            moveaFigurativeIntoArray(target, targetType, interpreterCore.eval(value), startIndex, interpreterCore)
        } else {
            interpreterCore.assign(target, interpreterCore.eval(value))
        }
    } else if (targetType is ArrayType && targetType.element is BooleanType) {
        moveaIntoIndicatorArray(operationExtenter, target, value, startIndex, interpreterCore)
    } else {
        val type =
            if (targetType is ArrayType) {
                targetType.element
            } else {
                targetType
            }
        val computedValue =
            when (type) {
                is StringType -> moveaString(operationExtenter, target, startIndex, interpreterCore, value)
                is NumberType -> moveaNumber(operationExtenter, target, startIndex, interpreterCore, value)
                is DataStructureType -> moveaDataStructure(operationExtenter, target, startIndex, interpreterCore, value)
                else -> TODO()
            }
        interpreterCore.assign(target, computedValue)
    }
}

/**
 * A character source sets one indicator of the array per character from the element [startIndex] ('1' on) and leaves
 * the others, which (P) sets off; an array source goes element by element (verified on IBM i, jariko issue 990).
 */
private fun moveaIntoIndicatorArray(
    operationExtenter: String?,
    target: DataRefExpr,
    value: Expression,
    startIndex: Int,
    interpreterCore: InterpreterCore,
): Value {
    val current = interpreterCore.eval(target).asArray()
    if (startIndex !in 1..current.arrayLength()) {
        throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable("MOVEA from element $startIndex of ${current.arrayLength()}")
    }
    val characters = charactersOfSource(interpreterCore, value)
    val inDataStructure = current is ProjectedArrayValue
    val array = if (inDataStructure) current else current.copy()
    for (index in startIndex..array.arrayLength()) {
        val offset = index - startIndex
        if (offset < characters.length) {
            array.setElement(index, BooleanValue(characters[offset] == '1'))
        } else if (operationExtenter != null) {
            array.setElement(index, BooleanValue.FALSE)
        }
    }
    return if (inDataStructure) array else interpreterCore.assign(target, array)
}

/** The characters MOVEA reads from a source: the elements of an array are read from the given one to the last one. */
private fun charactersOfSource(
    interpreterCore: InterpreterCore,
    value: Expression,
): String {
    if (value is ArrayAccessExpr) {
        val array = interpreterCore.eval(value.array).asArray()
        val index =
            interpreterCore
                .eval(value.index)
                .asInt()
                .value
                .toInt()
        // an index past the end still goes through that element, to raise "array index not valid"
        return (index..maxOf(index, array.arrayLength())).joinToString("") { array.getElement(it).asString().value }
    }
    val source = valueFromSourceExpression(interpreterCore, value)
    return if (source is ArrayValue) {
        source.elements().joinToString("") { it.asString().value }
    } else {
        source.asString().value
    }
}

/**
 * A figurative constant fills the array from the element [startIndex] to the last one and leaves the previous ones
 * unchanged. The characters of *ALL'..' go on from one element to the next, *ON and *OFF set every character
 * (verified on IBM i, jariko issue 962).
 */
private fun moveaFigurativeIntoArray(
    target: DataRefExpr,
    targetType: ArrayType,
    value: Value,
    startIndex: Int,
    interpreterCore: InterpreterCore,
): Value {
    val current = interpreterCore.eval(target).asArray()
    // An array in a data structure is written in place, element by element: the bytes of the elements before the start
    // must not be decoded and written back. A standalone array may be shared, so a copy of it is filled and assigned
    val inDataStructure = current is ProjectedArrayValue
    val array = if (inDataStructure) current else current.copy()
    // a start past the end still goes through the start element, to raise "array index not valid"
    val indexes = startIndex..maxOf(startIndex, array.arrayLength())
    val element = targetType.element
    if (element is StringType || element is CharacterType) {
        val length = element.size
        if (value is AllValue || value is BooleanValue) {
            val pattern = if (value is AllValue) value.charsToRepeat else value.asString().value
            val characters = pattern.repeatWithMaxSize(length * indexes.count())
            indexes.forEach {
                val start = (it - startIndex) * length
                array.setElement(it, StringValue(characters.substring(start, start + length)))
            }
        } else {
            val elementValue = coerce(value, StringType(length))
            indexes.forEach { array.setElement(it, elementValue) }
        }
    } else if (element is BooleanType && value is AllValue) {
        // one character of *ALL'..' for each indicator (verified on IBM i, jariko issue 990)
        val characters = value.charsToRepeat.repeatWithMaxSize(indexes.count())
        indexes.forEach { array.setElement(it, BooleanValue(characters[it - startIndex] == '1')) }
    } else {
        val elementValue = coerce(value, element)
        indexes.forEach { array.setElement(it, elementValue) }
    }
    return if (inDataStructure) array else interpreterCore.assign(target, array)
}

private fun moveaNumber(
    operationExtenter: String?,
    target: DataRefExpr,
    startIndex: Int,
    interpreterCore: InterpreterCore,
    value: Expression,
): ConcreteArrayValue {
    if (value is DataRefExpr && value.variable.referred?.type is DataStructureType) {
        throw IllegalStateException("You cannot move a DS into a numeric array: ${value.render()} (${value.position})")
    }

    val targetArray = interpreterCore.get(target.variable.referred!!).asArray()
    val newValue = interpreterCore.toArray(value, targetArray.elementType)

    fun kept(index: Int) = (targetArray as? ProjectedArrayValue)?.getKeptElement(index) ?: targetArray.getElement(index)
    val arrayValue =
        createArrayValue(baseType(target.type()), target.type().numberOfElements()) {
            if (it < (startIndex - 1)) {
                kept(it + 1)
            } else {
                val newValueIndex = it - startIndex + 1
                var elementValue =
                    if (newValueIndex < newValue.arrayLength()) {
                        newValue.getElement(newValueIndex + 1)
                    } else {
                        if (operationExtenter == null) {
                            kept(it + 1)
                        } else {
                            IntValue.ZERO
                        }
                    }

                if (newValue.elementType is NumberType && targetArray.elementType is NumberType) {
                    numberCoercing(elementValue, targetArray.elementType as NumberType, newValue.elementType as NumberType)
                } else {
                    elementValue
                }
            }
        }
    return arrayValue
}

/**
 * Moves data into a Data Structure.
 *
 * This function takes a portion of a string value (provided as an `Expression`) and inserts it into a
 * `DataStructValue` at a specified position.  It handles cases where the input string is longer than
 * the available space in the target Data Structure by truncating the input string.
 *
 * The function performs the following steps:
 * 1. Evaluates the `target` `DataRefExpr` to obtain the `DataStructValue` to modify.
 * 2. Evaluates the `value` `Expression` to obtain the string value to insert (converting if necessary).
 * 3. Checks for a specific type mismatch: If the `value` is a `DataRefExpr` referring to an array of numbers,
 *    an `IllegalStateException` is thrown. This likely represents a domain-specific constraint.
 * 4. Determines the end index for the substring to be inserted, taking into account the length of the
 *    input string and the available space in the target `DataStructValue`.
 * 5. Extracts the appropriate substring from the input string.
 * 6. Uses the `setSubstring` method of the `DataStructValue` to insert the substring at the correct position.
 * 7. Returns the modified `DataStructValue`.
 *
 * @param operationExtender (Optional) A string representing an operation extender.  Its purpose is not clear from the code and requires further context.
 * @param target The `DataRefExpr` representing the target `DataStructValue` to modify.
 * @param startIndex The starting index (1-based) within the `DataStructValue` where the substring should be inserted.
 * @param interpreterCore The `InterpreterCore` instance used to evaluate expressions.
 * @param value The `Expression` representing the string value to be inserted.
 * @return The modified `DataStructValue`.
 * @throws IllegalStateException If the `value` is a `DataRefExpr` referring to an array of numbers.
 * @see DataStructValue.setSubstring
 */
private fun moveaDataStructure(
    operationExtender: String?,
    target: DataRefExpr,
    startIndex: Int,
    interpreterCore: InterpreterCore,
    value: Expression,
): DataStructValue {
    if (value is DataRefExpr &&
        value.variable.referred?.type is ArrayType &&
        (value.variable.referred?.type as ArrayType).element is NumberType
    ) {
        throw IllegalStateException("You cannot move a numeric array into a DS: ${value.render()} (${value.position})")
    }

    val targetValue: DataStructValue = interpreterCore.eval(target) as DataStructValue
    var newValue: StringValue = valueFromSourceExpression(interpreterCore, value).asString()
    // (P) blanks what the value moved leaves free (verified on IBM i, jariko issue 1109)
    if (operationExtender != null && newValue.length() < targetValue.len) {
        newValue = StringValue(newValue.value.padEnd(targetValue.len))
    }
    var endIndex: Int = newValue.length()

    if (endIndex > targetValue.len) {
        endIndex = targetValue.len
        newValue = newValue.getSubstring(startIndex - 1, endIndex)
    }

    targetValue.setSubstring(startIndex - 1, endIndex, newValue)
    return targetValue
}

private fun InterpreterCore.toArray(
    expression: Expression,
    targetType: Type,
): ArrayValue =
    when (expression) {
        is ArrayAccessExpr -> {
            val arrayValueRaw = eval(expression.array)
            val arrayValue =
                arrayValueRaw as? ArrayValue
                    ?: throw IllegalStateException(
                        "Array access to something that does not look like an array: ${expression.render()} (${expression.position})",
                    )
            val indexValue = eval(expression.index).asInt().value.toInt()
            arrayValue
                .elements()
                .slice((indexValue - 1)..arrayValue.arrayLength())
                .asConcreteArrayValue(arrayValue.elementType)
        }
        is DataRefExpr -> {
            if (expression.type() is ArrayType) {
                eval(expression) as ArrayValue
            } else {
                ConcreteArrayValue(mutableListOf(eval(expression)), expression.type())
            }
        }
        is IntLiteral -> {
            val value = eval(expression)
            if (targetType is NumberType && targetType.decimalDigits > 0) {
                val decimalValue =
                    DecimalValue(
                        (value as IntValue)
                            .value
                            .toDouble()
                            .div((10).pow(targetType.decimalDigits))
                            .toBigDecimal(),
                    )
                ConcreteArrayValue(mutableListOf(decimalValue), targetType)
            } else {
                ConcreteArrayValue(mutableListOf(value), targetType)
            }
        }
        else -> ConcreteArrayValue(mutableListOf(eval(expression)), expression.type())
    }

private fun moveaString(
    operationExtenter: String?,
    target: DataRefExpr,
    startIndex: Int,
    interpreterCore: InterpreterCore,
    value: Expression,
): Value {
    // status as for an array index out of range, with nothing moved (verified on IBM i, jariko issue 1108)
    if (target.type() is ArrayType && startIndex !in 1..target.type().numberOfElements()) {
        throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable("MOVEA from element $startIndex of ${target.type().numberOfElements()}")
    }
    val targetType = target.type()
    // a VARYING field that is not an array keeps its current length (verified on IBM i, jariko issue 1109)
    val realSize =
        if (targetType is StringType && targetType.varying) {
            interpreterCore
                .get(target.variable.referred!!)
                .asString()
                .value.length
        } else {
            targetType.elementSize() * (targetType.numberOfElements() - startIndex + 1)
        }
    var newValue = valueFromSourceExpression(interpreterCore, value).takeFirst(realSize).asString()
    if (newValue.value.length < realSize) {
        val other =
            if (operationExtenter == null) {
                interpreterCore.get(target.variable.referred!!).takeLast((realSize - newValue.value.length))
            } else {
                // (P) blanks what the value moved leaves free: a VARYING one is shorter than its declared length
                StringValue(" ".repeat(realSize - newValue.value.length))
            }
        newValue = newValue.concatenate(other).asString()
    }
    if (target.type() is ArrayType) {
        return createArrayValue(baseType(target.type()), target.type().numberOfElements()) {
            if (it < (startIndex - 1)) {
                interpreterCore.get(target.variable.referred!!).asArray().getElement(it + 1)
            } else {
                val index = it - startIndex + 1
                val startValue = (index * target.type().elementSize()) + 1
                newValue.take(startValue, startValue + target.type().elementSize() - 1)
            }
        }
    } else {
        return newValue
    }
}

private fun valueFromSourceExpression(
    interpreterCore: InterpreterCore,
    valueExpression: Expression,
): Value =
    if (valueExpression is IndicatorExpr) {
        indicatorsFrom(interpreterCore, valueExpression)
    } else if (valueExpression is ArrayAccessExpr) {
        val arrayValueRaw = interpreterCore.eval(valueExpression.array) as ArrayValue
        val index = (interpreterCore.eval(valueExpression.index) as NumberValue).bigDecimal.toInt()
        arrayValueRaw.concatenateElementsFrom(index)
    } else {
        interpreterCore.eval(valueExpression)
    }

/**
 * An indicator moved by MOVEA, a character each. *IN(nn) is an element of an array: the indicators from nn to the last
 * one are moved. *INnn is one indicator (verified on IBM i, jariko issue 1109).
 */
private fun indicatorsFrom(
    interpreterCore: InterpreterCore,
    indicator: IndicatorExpr,
): StringValue {
    val start =
        indicator.indexExpression?.let {
            interpreterCore
                .eval(it)
                .asInt()
                .value
                .toInt()
        } ?: indicator.index
    if (indicator.arrayElement && start !in ALL_PREDEFINED_INDEXES) {
        throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable("MOVEA from *IN($start)")
    }
    val end = if (indicator.arrayElement) ALL_PREDEFINED_INDEXES.last else start
    val characters =
        (start..end).joinToString("") {
            if (interpreterCore.eval(IndicatorExpr(it)).asBoolean().value) "1" else "0"
        }
    return StringValue(characters)
}

/**
 * Coerces `sourceValue` to match `targetType` based on specified numeric conversion rules, especially
 * for conversions between decimal and integer types with varying decimal precision. This function
 * validates that the number of digits between `sourceType` and `targetType` are equal before performing
 * the conversion.
 *
 * @param sourceValue The `Value` to be coerced, generally a numeric type such as `DecimalValue` or `IntValue`.
 * @param targetType The target `NumberType` for the coercion, used to guide the conversion, particularly
 *                   regarding the number of decimal places.
 * @param sourceType The `NumberType` representing the original type of `sourceValue`, assisting in determining
 *                   the required scale and format for conversion.
 *
 * @return The resulting `Value` after coercion, transformed to align with `targetType`.
 *
 * @throws IllegalStateException if the total number of digits between `sourceType` and `targetType`
 *                               do not match, indicating incompatible numeric sizes for conversion.
 * @throws ClassCastException if `sourceValue` is not a `DecimalValue` or `IntValue`, or if `targetType`
 *                            or `sourceType` are not of numeric types.
 */
private fun numberCoercing(
    sourceValue: Value,
    targetType: NumberType,
    sourceType: NumberType,
): Value {
    // Number of digits between source and target must be equals.
    if (sourceType.numberOfDigits != targetType.numberOfDigits) {
        throw IllegalStateException("Factor 2 and Result with different type and size.")
    }

    return when {
        // Proper conversion between a left side as decimal to right side as integer
        sourceValue is DecimalValue && targetType.decimalDigits == 0 ->
            DecimalValue(sourceValue.value * 10.0.pow(targetType.entireDigits - sourceType.entireDigits).toBigDecimal())
        // Or integer to decimal
        sourceValue is IntValue && targetType.decimalDigits > 0 ->
            DecimalValue((sourceValue.value / 10.0.pow(targetType.decimalDigits)).toBigDecimal())
        else -> sourceValue
    }
}
