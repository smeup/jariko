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

package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.parsing.parsetreetoast.DateFormat
import com.smeup.rpgparser.parsing.parsetreetoast.RpgType
import com.smeup.rpgparser.parsing.parsetreetoast.isFloatingPointNumber
import com.smeup.rpgparser.parsing.parsetreetoast.isNumber
import com.smeup.rpgparser.utils.repeatWithMaxSize
import java.math.BigDecimal
import java.math.BigInteger
import java.math.RoundingMode
import java.util.Date

/**
 * CLEAR of a data structure: as on IBM i, each subfield is set to the default value of its type, in the order of
 * declaration, so a subfield overlapping an earlier one wins: zero in its own encoding for numbers (zoned, packed,
 * binary, integer), '0' for indicators, blanks for characters.
 * The structure has already been filled with blanks, so character subfields (and arrays of them) are written only
 * after one of the others, to restore the blanks of an overlay.
 * Date, time and timestamp subfields are not handled: a structure cannot store them yet (jariko #1157).
 */
internal fun DataStructValue.clearFields(fields: List<FieldDefinition>) {
    var written = false
    fields.forEach { field ->
        val type = field.type
        val emptyVarying = type.emptyVaryingOrNull()
        val elementType = if (type is ArrayType) type.element else type
        when {
            // A varying subfield is left empty: its length is stored in the structure (see toLengthPrefixed)
            emptyVarying != null -> {
                set(field, emptyVarying)
                written = true
            }
            elementType is NumberType || elementType is BooleanType -> {
                set(field, coerceBlanks(type))
                written = true
            }
            written && type is ArrayType && (elementType is StringType || elementType is CharacterType) -> blankArray(field)
            written && (type is StringType || type is CharacterType) -> set(field, coerceBlanks(type))
        }
    }
}

/**
 * Blanks a character array in one write. An array declared with from/to positions has a size which does not match
 * them (jariko #1159), so the write stops at its end position. Elements which are not contiguous are set one by one.
 */
private fun DataStructValue.blankArray(field: FieldDefinition) {
    if (field.declaredArrayInLine != null && field.stepSize != field.elementSize()) {
        set(field, coerceBlanks(field.type))
    } else {
        val end = minOf(field.startOffset + field.size, field.explicitEndOffset ?: len)
        setSubstring(field.startOffset, end, StringValue(" ".repeat(end - field.startOffset)))
    }
}

private fun coerceBlanks(type: Type): Value =
    when (type) {
        is StringType -> {
            blankString(type.length)
        }
        is ArrayType -> {
            createArrayValue(type.element, type.nElements) {
                coerceBlanks(type.element)
            }
        }
        is NumberType -> {
            // I use this method in order to create a BigDecimal with the correct number of digits
            coerce(DecimalValue.ZERO, type)
        }
        is DataStructureType -> {
            type.blank()
        }
        is OccurableDataStructureType -> {
            type.blank()
        }
        is BooleanType -> {
            BooleanValue.FALSE
        }
        is CharacterType -> {
            blankString(type.nChars)
            // TODO Use CharacterValue(Array(this.nChars) { ' ' })
        }
        is UnlimitedStringType -> {
            UnlimitedStringValue("")
        }
        is RecordFormatType -> {
            type.blank()
        }
        is TimeStampType -> {
            TimeStampValue.LOVAL
        }
        is DateType -> {
            // the lowest date of the format, as for a timestamp: 0001-01-01 for *ISO, 1940-01-01 for *JUL (range 1940-2039)
            val year = if (type.format == DateFormat.JUL) 1940 else 1
            DateValue(Date(year - 1900, 0, 1).time, type.format)
        }
        else -> TODO("Converting BlanksValue to $type")
    }

// TODO: is it correct?
private fun String.toNumberSize(size: Int): String {
    var result = this
    while (result.length < size) {
        result = "0" + result
    }
    return result
}

private fun coerceString(
    value: StringValue,
    type: Type,
): Value {
    return when (type) {
        is StringType -> {
            if (value.value.length > type.length) {
                return StringValue(value.value.substring(0, type.length))
            }
            return when (type.varying) {
                // If varying, can be empty (length=0)
                true -> StringValue(value.value, true)
                // If not varying, cannot be empty but must be sized ad type.length
                else ->
                    if (value.value.isEmpty()) {
                        StringValue("".padWithBlanks(type.length), false)
                    } else {
                        StringValue(value.value.padWithBlanks(type.size), false)
                    }
            }

            // return StringValue(value.value, type.varying)
        }
        is ArrayType -> {
            if (type.element is StringType || type.element is CharacterType || type.element is BooleanType) {
                // every element of a string or indicator array gets the string, cut or padded as a single field of its type
                createArrayValue(type.element, type.nElements) {
                    coerceString(value, type.element)
                }
            } else {
                createArrayValue(type.element, type.nElements) {
                    type.element.blank()
                }
            }
        }

        is NumberType -> {
            if (type.rpgType == RpgType.BINARY.rpgType && type.decimal) {
                // the bytes can be all whitespace characters: decode them before any check on blanks
                val unscaled = decodeBinary(value.value.toNumberSize(type.size), type.size)
                DecimalValue(unscaled.movePointLeft(type.decimalDigits))
            } else if (type.integer) {
                when {
                    // TODO commented out see #45
                    // value.isBlank() -> IntValue.ZERO
                    type.rpgType == RpgType.BINARY.rpgType -> {
                        val intValue = decodeBinary(value.value.toNumberSize(type.size), type.size)
                        IntValue(intValue.longValueExact())
                    }
                    type.rpgType == RpgType.INTEGER.rpgType -> {
                        val intValue = decodeInteger(value.value.toNumberSize(type.size), type.size)
                        IntValue(intValue.longValueExact())
                    }
                    type.rpgType == RpgType.UNSIGNED.rpgType -> {
                        val intValue = decodeUnsigned(value.value.toNumberSize(type.size), type.size)
                        // an unsigned of 8 bytes can be larger than a Long
                        if (intValue > Long.MAX_VALUE.toBigDecimal()) DecimalValue(intValue) else IntValue(intValue.longValueExact())
                    }
                    type.rpgType == RpgType.ZONED.rpgType -> {
                        if (!value.isBlank()) {
                            wholeNumber(decodeFromZoned(value.value.trim(), type.numberOfDigits, type.decimalDigits))
                        } else {
                            DecimalValue(BigDecimal.ZERO)
                        }
                    }
                    else -> {
                        val withoutPadding = value.value.trimEnd(' ')
                        if (withoutPadding.isNotEmpty()) {
                            if (withoutPadding.isNumber()) {
                                IntValue(withoutPadding.toLong())
                            } else {
                                // A Packed could end with a char. Consider MUDRNRAPU00115.
                                // Trim only the blank padding: the last byte of a packed with an odd number of digits can be a
                                // whitespace character (0x0D, 0x1D, 0x1F: digit 0/1 + sign nibble) that must not be removed.
                                wholeNumber(decodeFromPacked(withoutPadding, type.numberOfDigits, type.decimalDigits))
                            }
                        } else {
                            IntValue(0)
                        }
                    }
                }
            } else {
                if (!value.isBlank()) {
                    when {
                        type.rpgType == RpgType.ZONED.rpgType -> {
                            val zoned = value.value.trim()
                            if (zoned.contains('.') && zoned.isNumber()) {
                                // A DB number already expressed with the decimal point (e.g. 1028731.329200000), not a zoned encoding
                                DecimalValue(zoned.toBigDecimal())
                            } else {
                                DecimalValue(decodeFromZoned(zoned, type.numberOfDigits, type.decimalDigits))
                            }
                        }
                        else -> {
                            /*
                             * This logic covers:
                             * - a DB number which corresponds to the type;
                             * - a Packed number to decode;
                             * - a Packed number not encoded. In this case could be extracted from DS field declared as array.
                             *
                             *  For example, during the execution of `MUDRNRAPU00254`, we have:
                             *   NumberType(entireDigits=21, decimalDigits=9, rpgType=P)
                             *  and:
                             *   StringValue[11](1.000000000)
                             */
                            val decimalValue = value.value.trim()
                            val isFloatWithNotation = decimalValue.isFloatingPointNumber() && decimalValue.contains("e", ignoreCase = true)
                            if (decimalValue.isNumber() || isFloatWithNotation) {
                                val isDecimal = decimalValue.lastIndexOf('.') != -1
                                if (isDecimal || isFloatWithNotation) {
                                    return DecimalValue(decimalValue.toBigDecimal())
                                }

                                val numberPaddedLeft = decimalValue.padStart(type.entireDigits, '0')
                                val numberWithDot =
                                    StringBuilder(numberPaddedLeft)
                                        .apply {
                                            insert(numberPaddedLeft.length - type.decimalDigits, ".")
                                        }.toString()

                                DecimalValue(numberWithDot.toBigDecimal())
                            } else {
                                // A Packed could end with a char. Consider MUDRNRAPU00115.
                                // Trim only the blank padding: the last byte of a packed with an odd number of digits can be a
                                // whitespace character (0x0D, 0x1D, 0x1F: digit 0/1 + sign nibble) that must not be removed.
                                val packedValue = decodeFromPacked(value.value.trimEnd(' '), type.numberOfDigits, type.decimalDigits)
                                DecimalValue(packedValue)
                            }
                        }
                    }
                } else {
                    DecimalValue(BigDecimal.ZERO)
                }
            }
        }
        is BooleanType -> {
            if ("1" == value.value.trim()) {
                BooleanValue.TRUE
            } else {
                BooleanValue.FALSE
            }
        }
        is DataStructureType -> {
            if (value.isBlank()) {
                type.blank()
            } else {
                // fixed length: a longer value is cut, a shorter one is padded with blanks
                DataStructValue(value.value.take(type.elementSize).padEnd(type.elementSize))
            }
        }
        is CharacterType -> {
            // fixed length, as a not varying StringType: a longer value is cut, a shorter one is padded with blanks
            return StringValue(
                if (value.value.length > type.nChars) value.value.substring(0, type.nChars) else value.value.padWithBlanks(type.nChars),
            )
        }
        is UnlimitedStringType -> {
            return UnlimitedStringValue(value.value)
        }
        is TimeStampType -> TimeStampValue.of(value.value)
        else -> TODO("Converting String to $type")
    }
}

private fun coerceBoolean(
    value: BooleanValue,
    type: Type,
): Value {
    // TODO: Add more coercion rules
    return when (type) {
        is BooleanType -> value
        is StringType -> value.asString()
        is UnlimitedStringType -> value.asUnlimitedString()
        is ArrayType -> {
            val coercedValue = coerce(value, type.element)
            ConcreteArrayValue(MutableList(type.nElements) { coercedValue }, type.element)
        }
        else -> TODO("Converting BooleanValue to $type")
    }
}

fun coerce(
    value: Value,
    type: Type,
): Value {
    // TODO to be completed
    return when (value) {
        is BlanksValue -> {
            coerceBlanks(type)
        }
        is ZeroValue -> {
            // *ZEROS is the zero of the target: .00 for a number with decimals, a string of zeros for a character
            when (type) {
                is NumberType -> coerce(DecimalValue.ZERO, type)
                is StringType -> StringValue("0".repeat(type.length), type.varying)
                is CharacterType -> StringValue("0".repeat(type.nChars))
                // every element of the array: an integer, unsigned or binary array subfield is not zero when blank
                is ArrayType ->
                    if (type.element is NumberType ||
                        type.element is BooleanType ||
                        type.element is StringType ||
                        type.element is CharacterType
                    ) {
                        createArrayValue(type.element, type.nElements) { coerce(value, type.element) }
                    } else {
                        value
                    }
                // *ZEROS sets an indicator off
                is BooleanType -> BooleanValue.FALSE
                // a data structure is filled byte by byte, whatever its subfields are
                is DataStructureType -> coerce(StringValue("0".repeat(type.size)), type)
                else -> value
            }
        }
        is StringValue -> {
            coerceString(value, type)
        }
        is ArrayValue -> {
            return when (type) {
                is StringType -> {
                    val result = value.asString()
                    if (result.length() > type.length) {
                        result.setSubstring(0, type.length)
                    }
                    StringValue(
                        result.value.padEnd(type.length, ' '),
                        type.varying,
                    )
                }
                is ArrayType -> {
                    if (value.elements().size > type.nElements) {
                        // coerce elements and truncate array
                        val values: MutableList<Value> = mutableListOf()
                        for (i in 1..type.numberOfElements()) {
                            values.add(coerce(value.getElement(i), type.element))
                        }
                        ConcreteArrayValue(values, type.element)
                    } else {
                        if (value.elements().size == type.nElements) {
                            // coerce elements and set new type creating new instance
                            val values: MutableList<Value> =
                                value
                                    .elements()
                                    .map {
                                        coerce(it, type.element)
                                    }.toMutableList()
                            ConcreteArrayValue(values, type.element)
                        } else {
                            // create an array blank and set element
                            val array = coerceBlanks(type) as ConcreteArrayValue
                            value.elements().forEachIndexed { i, v ->
                                array.setElement(i + 1, coerce(v, type.element))
                            }
                            array
                        }
                    }
                }
                else -> TODO("Converting ArrayValue to $type")
            }
        }

        is DecimalValue -> {
            when (type) {
                is NumberType -> {
                    // TODO verify the Rounding mode
                    if (type.decimalDigits < value.value.scale()) {
                        val roundingMode = if (value.isPositive()) RoundingMode.FLOOR else RoundingMode.CEILING
                        return DecimalValue(value.value.setScale(type.decimalDigits, roundingMode))
                    } else {
                        return DecimalValue(value.value.setScale(type.decimalDigits))
                    }
                }
                is ArrayType -> {
                    val coercedValue = coerce(value, type.element)
                    ConcreteArrayValue(MutableList(type.nElements) { coercedValue }, type.element)
                }
                is DataStructureType -> {
                    val coercedValue =
                        value.value
                            .toString()
                            .replace(".", "")
                            .padStart(type.size, '0')
                    DataStructValue(coercedValue, type)
                }
                else -> TODO("Converting DecimalValue to $type")
            }
        }

        is HiValValue -> {
            return type.hiValue()
        }
        is LowValValue -> {
            return type.lowValue()
        }
        is AllValue -> {
            when (type) {
                is NumberType -> {
                    return computeAllValue(value.charsToRepeat, type)
                        ?: coerce(StringValue(value.charsToRepeat.repeatWithMaxSize(type.size)), type)
                }
                is StringType -> {
                    return StringValue(value.charsToRepeat.repeatWithMaxSize(type.length))
                }
                // a subfield of type A
                is CharacterType -> {
                    return StringValue(value.charsToRepeat.repeatWithMaxSize(type.nChars))
                }
                is ArrayType -> {
                    // every element gets the constant from its first character, as a single field of its type
                    return createArrayValue(type.element, type.nElements) { allElement(value, type.element) }
                }
                is BooleanType -> {
                    // *ALL'10' sets an indicator on
                    if (value.charsToRepeat.startsWith("1")) BooleanValue.TRUE else BooleanValue.FALSE
                }
                is DataStructureType -> coerce(StringValue(value.charsToRepeat.repeatWithMaxSize(type.size)), type)
                else -> TODO("Converting $value to $type")
            }
        }
        is IntValue -> {
            when (type) {
                is StringType -> StringValue(value.value.toString(), varying = type.varying)
                is DateType -> DateValue(value.value, type.format)
                // a whole number gets the decimals of the type, as a DecimalValue does: 20 in a 7 1 field is 20.0
                is NumberType ->
                    if (type.decimalDigits >
                        0
                    ) {
                        DecimalValue(value.value.toBigDecimal().setScale(type.decimalDigits))
                    } else {
                        value
                    }
                is ArrayType -> {
                    val coercedValue = coerce(value, type.element)
                    ConcreteArrayValue(MutableList(type.nElements) { coercedValue }, type.element)
                }
                is DataStructureType -> {
                    val coercedValue = value.value.toString().padStart(type.size, '0')
                    DataStructValue(coercedValue, type)
                }
                else -> value
            }
        }
        // a date takes the format of the field it is assigned to: the same day, shown as *JUL or *ISO by the target
        is DateValue -> if (type is DateType && type.format != value.format) DateValue(value.value, type.format) else value
        is BooleanValue -> coerceBoolean(value, type)
        is UnlimitedStringValue -> coerceString(value.value.asValue(), type)
        is DataStructValue -> coerceDataStruct(value, type)
        else -> value
    }
}

/** An element of an array filled by *ALL'..' (verified on IBM i, jariko issues 961, 1070 and 1137). */
private fun allElement(
    value: AllValue,
    type: Type,
): Value =
    when (type) {
        is StringType -> StringValue(value.charsToRepeat.repeatWithMaxSize(type.length), type.varying)
        // *ALL'10' sets every indicator of an array on
        is BooleanType -> BooleanValue(value.charsToRepeat.startsWith("1"))
        else -> coerce(value, type)
    }

/**
 * Coerces a given DataStructValue to a target type.
 *
 * This method handles type conversions for a DataStructValue into its corresponding
 * target type while enforcing rules such as length constraints for string types.
 *
 * @param value the DataStructValue to be coerced
 * @param type the target Type to which the value is coerced
 * @return a Value instance after applying the necessary transformations
 */
private fun coerceDataStruct(
    value: DataStructValue,
    type: Type,
): Value =
    when (type) {
        is StringType -> {
            val valueAsString: StringValue = value.asString().copy()
            // A varying field gets the length of the data structure, it is not padded to its declared length: the
            // padding would be in its length, and so in a following + (verified on IBM i, jariko issue 896)
            if (valueAsString.length() > type.length) {
                valueAsString.setSubstring(0, type.length)
            }

            valueAsString
        }
        is DataStructureType -> if (value.len > type.elementSize) value.copyAs(type) else value
        is NumberType -> {
            val valueAsStringValue = value.getSubstring(0, value.len)
            coerceString(valueAsStringValue, type)
        }
        else -> TODO("Converting DataStructValue to $type")
    }

fun Type.lowValue(): Value =
    when (this) {
        is NumberType -> computeLowValue(this)
        is StringType -> computeLowValue(this)
        is ArrayType -> createArrayValue(this.element, this.nElements) { coerce(LowValValue, this.element) }
        is DataStructureType -> {
            val fields = this.fields.associateWith { field -> field.type.lowValue() }
            DataStructValue.fromFields(fields = fields, type = this)
        }
        is BooleanType -> BooleanValue.FALSE
        is RecordFormatType -> BlanksValue
        else -> TODO("Converting LowValValue to $this")
    }

fun Type.hiValue(): Value =
    when (this) {
        is NumberType -> computeHiValue(this)
        is StringType -> computeHiValue(this)
        is ArrayType -> createArrayValue(this.element, this.nElements) { coerce(HiValValue, this.element) }
        is DataStructureType -> {
            val fields = this.fields.associateWith { field -> field.type.hiValue() }
            DataStructValue.fromFields(fields = fields, type = this)
        }
        is BooleanType -> BooleanValue.TRUE
        is RecordFormatType -> BlanksValue
        else -> TODO("Converting HiValValue to $this")
    }

fun Value.hiValue(): Value =
    when (this) {
        is StringValue -> StringValue(hiValueString(this.value.length))
        else -> TODO("Converting HiValValue to $this")
    }

/** The number without decimals [value]: an IntValue, or a DecimalValue when it does not fit a Long. */
private fun wholeNumber(value: BigInteger): NumberValue =
    if (value.bitLength() < Long.SIZE_BITS) IntValue(value.toLong()) else DecimalValue(BigDecimal(value))

/** The number without decimals [value], read from the bytes of a field: 18 digits always fit a Long. */
private fun wholeNumber(value: BigDecimal): NumberValue =
    if (value.precision() <= 18) IntValue(value.longValueExact()) else wholeNumber(value.toBigIntegerExact())

/**
 * The value of *ALL'x' in a number: [chars] repeated to the digits of the field, decimals included. An integer or
 * unsigned field has the digits of its largest value, one less when the number would not fit: *ALL'9' is 99 in a 3I 0
 * and *ALL'1' is 111. A character that is not a digit, which only MOVE and MOVEL accept, gives the digit of its EBCDIC
 * code and no sign: 'A' and 'J' are 1 (verified on IBM i, jariko issue 1003). Null when a character has no such digit:
 * not verified on IBM i.
 */
private fun computeAllValue(
    chars: String,
    type: NumberType,
): Value? {
    if (chars.isEmpty()) return null
    val digits = chars.toByteArray(DEFAULT_CHARSET).map { it.toInt() and 0x0F }
    if (digits.any { it > 9 }) return null
    val pattern = digits.joinToString("")
    if (type.rpgType == RpgType.INTEGER.rpgType || type.rpgType == RpgType.UNSIGNED.rpgType) {
        val max = (computeHiValue(type) as NumberValue).bigDecimal.toBigInteger()
        val number = BigInteger(pattern.repeatWithMaxSize(max.toString().length))
        return wholeNumber(if (number > max) number / BigInteger.TEN else number)
    }
    val number = BigInteger(pattern.repeatWithMaxSize(type.numberOfDigits))
    return if (type.decimalDigits == 0) wholeNumber(number) else DecimalValue(BigDecimal(number, type.decimalDigits))
}

private fun computeHiValue(type: NumberType): Value {
    // Packed, Zone and Binary with decimals
    if ((type.rpgType == RpgType.BINARY.rpgType && type.decimal) ||
        type.rpgType == RpgType.PACKED.rpgType ||
        type.rpgType == RpgType.ZONED.rpgType ||
        type.rpgType == ""
    ) {
        return if (type.decimalDigits == 0) {
            val ed = "9".repeat(type.entireDigits)
            // up to 18 digits a Long holds the value
            if (type.entireDigits <= 18) IntValue(ed.toLong()) else DecimalValue(ed.toBigDecimal())
        } else {
            val ed = "9".repeat(type.entireDigits)
            val dd = "9".repeat(type.decimalDigits)
            DecimalValue(("$ed.$dd".toBigDecimal()))
        }
    }
    // Integer
    if (type.rpgType == RpgType.INTEGER.rpgType) {
        return when (type.entireDigits) {
            1, 3 -> IntValue(Byte.MAX_VALUE.toLong())
            5 -> IntValue(Short.MAX_VALUE.toLong())
            10 -> IntValue(Int.MAX_VALUE.toLong())
            else -> IntValue(Long.MAX_VALUE)
        }
    }
    // Unsigned
    if (type.rpgType == RpgType.UNSIGNED.rpgType) {
        return when (type.entireDigits) {
            1 -> IntValue(UByte.MAX_VALUE.toLong())
            2 -> IntValue(UByte.MAX_VALUE.toLong())
            3 -> IntValue(UByte.MAX_VALUE.toLong())
            4 -> IntValue(UShort.MAX_VALUE.toLong())
            5 -> IntValue(UShort.MAX_VALUE.toLong())
            10 -> IntValue(UInt.MAX_VALUE.toLong())
            20 -> wholeNumber(BigInteger(ULong.MAX_VALUE.toString()))
            else -> TODO("Number with ${type.entireDigits} digit is too big for IntValue")
        }
    }
    // Binary
    if (type.rpgType == RpgType.BINARY.rpgType) {
        val ed = "9".repeat(type.entireDigits)
        return IntValue(ed.toLong())
    }
    TODO("Type ${type.rpgType} with ${type.entireDigits} digit is not valid")
}

private fun computeLowValue(type: NumberType): Value {
    // Packed, Zone and Binary with decimals
    if ((type.rpgType == RpgType.BINARY.rpgType && type.decimal) ||
        type.rpgType == RpgType.PACKED.rpgType ||
        type.rpgType == RpgType.ZONED.rpgType ||
        type.rpgType.isNullOrBlank()
    ) {
        return if (type.decimalDigits == 0) {
            val ed = "9".repeat(type.entireDigits)
            // up to 18 digits a Long holds the value
            if (type.entireDigits <= 18) IntValue("-$ed".toLong()) else DecimalValue("-$ed".toBigDecimal())
        } else {
            val ed = "9".repeat(type.entireDigits)
            val dd = "9".repeat(type.decimalDigits)
            DecimalValue(("-$ed.$dd".toBigDecimal()))
        }
    }
    // Integer
    if (type.rpgType == RpgType.INTEGER.rpgType) {
        return when (type.entireDigits) {
            3 -> IntValue(Byte.MIN_VALUE.toLong())
            5 -> IntValue(Short.MIN_VALUE.toLong())
            10 -> IntValue(Int.MIN_VALUE.toLong())
            else -> IntValue(Long.MIN_VALUE)
        }
    }
    // Unsigned
    if (type.rpgType == RpgType.UNSIGNED.rpgType) {
        return IntValue.ZERO
    }
    // Binary
    if (type.rpgType == RpgType.BINARY.rpgType) {
        val ed = "9".repeat(type.entireDigits)
        return IntValue("-$ed".toLong())
    }
    TODO("Type '${type.rpgType}' with ${type.entireDigits} digit is not valid")
}

private fun computeHiValue(type: StringType): Value = StringValue(hiValueString(type.length))

private fun computeLowValue(type: StringType): Value = StringValue(lowValueString(type.length))

// TODO
private fun hiValueString(size: Int) = "\uFFFF".repeat(size)

// x'00' in every position (verified on IBM i, jariko issue 959): the field is equal to *LOVAL and not to *BLANKS
private fun lowValueString(size: Int) = "\u0000".repeat(size)

/** The length in bytes of a fixed length character type or data structure, null for the other types. */
private fun Type.fixedBytes(): Int? =
    when (this) {
        is StringType -> if (varying) null else length
        is CharacterType -> nChars
        is DataStructureType -> elementSize
        else -> null
    }

/**
 * The value to write back to a caller variable of [callerType] after a call. A parameter is passed by reference: when
 * it is shorter than the variable, the callee changes only its own bytes and the following ones of [current] stay.
 * [paramType] is the type of the parameter of an RPG callee, null for the other ones, which may give back more than
 * they declare: of them only a data structure which is not longer than its parameter is completed.
 */
internal fun keepBytesAfterParameter(
    returned: Value,
    declaredType: Type,
    fromRpg: Boolean,
    current: () -> Value,
    callerType: Type,
): Value {
    val paramLength = declaredType.fixedBytes() ?: return returned
    val callerLength = callerType.fixedBytes() ?: return returned
    // nothing to keep: do not even read the variable
    if (paramLength >= callerLength) return returned
    if (!fromRpg) {
        // only bytes can be completed: a figurative constant, as *BLANKS, fills the whole variable by itself
        val isDataStructure = returned is DataStructValue || (declaredType is DataStructureType && returned is AbstractStringValue)
        if (!isDataStructure || returned.asString().value.length > paramLength) return returned
    }
    val head =
        returned
            .asString()
            .value
            .padEnd(paramLength)
            .substring(0, paramLength)
    val value = current()
    // a copy of the data structure keeps what is not in its bytes, as the unlimited strings, and the way it is stored
    if (value is DataStructValue && callerType is DataStructureType) {
        return value.copyAs(callerType).apply {
            setSubstring(0, paramLength, StringValue(head))
            if (returned is DataStructValue) takeUnlimitedFields(returned)
        }
    }
    val tail =
        value
            .asString()
            .value
            .padEnd(callerLength)
            .substring(paramLength, callerLength)
    return coerce(StringValue(head + tail), callerType)
}
