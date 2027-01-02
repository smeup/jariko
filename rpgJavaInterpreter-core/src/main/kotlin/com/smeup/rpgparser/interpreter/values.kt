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

import com.smeup.dspfparser.linesclassifier.DSPFValue
import com.smeup.rpgparser.parsing.ast.CompilationUnit
import com.smeup.rpgparser.parsing.parsetreetoast.*
import com.smeup.rpgparser.parsing.parsetreetoast.isInt
import com.smeup.rpgparser.parsing.parsetreetoast.toInt
import com.smeup.rpgparser.utils.asInt
import com.smeup.rpgparser.utils.repeatWithMaxSize
import kotlinx.serialization.Contextual
import kotlinx.serialization.KSerializer
import kotlinx.serialization.Serializable
import kotlinx.serialization.SerializationException
import kotlinx.serialization.descriptors.SerialDescriptor
import kotlinx.serialization.descriptors.buildClassSerialDescriptor
import kotlinx.serialization.descriptors.element
import kotlinx.serialization.encoding.CompositeDecoder
import kotlinx.serialization.encoding.Decoder
import kotlinx.serialization.encoding.Encoder
import kotlinx.serialization.encoding.decodeStructure
import kotlinx.serialization.encoding.encodeStructure
import java.math.BigDecimal
import java.nio.charset.Charset
import java.text.SimpleDateFormat
import java.time.LocalDate
import java.time.LocalDateTime
import java.time.format.DateTimeFormatter
import java.util.Date
import java.util.LinkedList

const val PAD_CHAR = ' '
const val PAD_STRING = PAD_CHAR.toString()

val DEFAULT_CHARSET = Charset.forName("Cp037")

interface Value :
    Comparable<Value>,
    DSPFValue {
    fun asInt(): IntValue = throw UnsupportedOperationException("${this.javaClass.simpleName} cannot be seen as an Int")

    fun asDecimal(): DecimalValue = throw UnsupportedOperationException("${this.javaClass.simpleName} cannot be seen as an Decimal")

    fun asString(): StringValue

    fun asBoolean(): BooleanValue = throw UnsupportedOperationException()

    fun asTimeStamp(): TimeStampValue =
        throw UnsupportedOperationException("${this.javaClass.simpleName} cannot be seen as an TimeStamp - $this")

    fun asUnlimitedString(): UnlimitedStringValue =
        throw UnsupportedOperationException("${this.javaClass.simpleName} cannot be seen as an UnlimitedString - $this")

    fun assignableTo(expectedType: Type): Boolean

    fun takeLast(n: Int): Value = TODO("'Value.takeLast' is not yet implemented for ${this.javaClass.simpleName}")

    fun takeFirst(n: Int): Value = TODO("'Value.takeFirst' is not yet implemented for ${this.javaClass.simpleName}")

    fun take(
        from: Int,
        to: Int,
    ): Value = TODO("'Value.take' is not yet implemented for ${this.javaClass.simpleName}")

    fun concatenate(other: Value): Value = TODO("Value.concatenate' is not yet implemented for ${this.javaClass.simpleName}")

    fun asArray(): ArrayValue = throw UnsupportedOperationException()

    fun render(): String = "Nope"

    fun copy(): Value

    fun toArray(
        nElements: Int,
        elementType: Type,
    ): Value {
        val elements = LinkedList<Value>()
        for (i in 1..nElements) {
            elements.add(coerce(this.copy(), elementType))
        }
        return ConcreteArrayValue(elements, elementType)
    }

    override operator fun compareTo(other: Value): Int = TODO("Cannot compare $this to $other")
}

abstract class NumberValue : Value {
    fun isNegative(): Boolean = bigDecimal < BigDecimal.ZERO

    fun abs(): NumberValue = if (isNegative()) negate() else this

    abstract fun negate(): NumberValue

    abstract fun increment(amount: Long): NumberValue

    abstract val bigDecimal: BigDecimal
}

interface AbstractStringValue : Value {
    fun getWrappedString(): String

    fun isBlank(): Boolean = getWrappedString().isBlank()
}

@Serializable(with = StringValueSerializer::class)
data class StringValue(
    var value: String,
    var varying: Boolean = false,
) : AbstractStringValue {
    override fun assignableTo(expectedType: Type): Boolean =
        when (expectedType) {
            is StringType -> expectedType.length >= value.length.toLong()
            is CharacterType -> expectedType.nChars >= value.length.toLong()
            is DataStructureType -> expectedType.elementSize == value.length // Check for >= ???
            is ArrayType -> expectedType.size == value.length // Check for >= ???
            else -> false
        }

    override fun takeLast(n: Int): Value = StringValue(value.takeLast(n))

    override fun takeFirst(n: Int): Value = StringValue(value.take(n))

    override fun concatenate(other: Value): Value {
        require(other is StringValue) {
            "Cannot concatenate $value to $other"
        }
        val stringBuilder = StringBuilder()
        val stringValue = stringBuilder.append(value).append(other.value).toString()
        return StringValue(stringValue)
    }

    companion object {
        fun blank(length: Int) = StringValue(" ".repeat(length))

        fun padded(
            value: String,
            size: Int,
        ) = StringValue(value.padEnd(size, ' '))
    }

    override fun equals(other: Any?): Boolean =
        when (other) {
            is StringValue -> this.value == other.value
            is HiValValue -> this == this.hiValue()
            is LowValValue -> this.isLowValue()
            else -> false
        }

    /** True when every position is x'00', as a character field holding *LOVAL. */
    fun isLowValue() = value.isNotEmpty() && value.all { it == '\u0000' }

    fun pad(size: Int) {
        value = value.padWithBlanks(size)
    }

    fun rightAdjusted(size: Int): StringValue {
        val gap = size - value.length

        // Truncate left if exceeding
        if (gap < 0) {
            return value.takeLast(value.length + gap).asValue()
        }

        // Pad left else-wise
        val paddedValue = " ".repeat(gap) + value
        return StringValue(paddedValue, varying)
    }

    fun trimEnd() {
        value = value.trimEnd()
    }

    override fun hashCode(): Int = value.hashCode()

    override fun asBoolean(): BooleanValue {
        if (value == "1") {
            return BooleanValue.TRUE
        }
        return BooleanValue.FALSE
    }

    override fun asUnlimitedString() = UnlimitedStringValue(value)

    override fun asInt() = value.toInt().asValue()

    override fun asDecimal() = value.toBigDecimal().asValue()

    override fun asTimeStamp(): TimeStampValue = TimeStampValue.of(value)

    fun setSubstring(
        startOffset: Int,
        endOffset: Int,
    ) {
        require(startOffset >= 0)
        require(startOffset <= value.length)
        require(endOffset >= startOffset)
        require(endOffset <= value.length) { "Asked startOffset=$startOffset, endOffset=$endOffset on string of length ${value.length}" }
        value = value.substring(startOffset, endOffset)
    }

    fun getSubstring(
        startOffset: Int,
        endOffset: Int,
    ): StringValue {
        require(startOffset >= 0)
        require(startOffset <= value.length)
        require(endOffset >= startOffset)
        require(endOffset <= value.length) { "Asked startOffset=$startOffset, endOffset=$endOffset on string of length ${value.length}" }
        val s = value.substring(startOffset, endOffset)
        return StringValue(s)
    }

    override fun take(
        from: Int,
        to: Int,
    ): Value = getSubstring(from - 1, to)

    override fun toString(): String = "StringValue[${value.length}]($value)"

    override fun asString() = this

    override fun render(): String = value

    override fun copy(): StringValue = this

    fun length(varying: Boolean = this.varying): Int {
        if (varying) {
            if (value.isEmpty()) {
                return 0
            }
        }
        return value.length
    }

    fun compare(
        other: StringValue,
        charset: Charset?,
        descend: Boolean = false,
    ): Int {
        require(charset != null)
        if (this == other) return 0
        // The same result without encoding both strings at every comparison, when each character is one byte
        singleByteCodes(charset)?.let { codes ->
            val result = compareByCodes(this.value, other.value, codes)
            if (result != SURROGATE_FOUND) return if (descend) -result else result
        }
        val bs1 = this.value.toByteArray(charset)
        val bs2 = other.value.toByteArray(charset)

        // It is possible to translate the character codes from the CP 037 charset to ISO 8859-1
        // character codes, so that translation  back to the CP 037 charset is an
        // exact value-preserving round-trip conversion.
        val s1 = String(bs1, Charsets.ISO_8859_1)
        val s2 = String(bs2, Charsets.ISO_8859_1)

        if (descend) {
            return s2.compareTo(s1)
        }
        return s1.compareTo(s2)
    }

    override operator fun compareTo(other: Value): Int =
        when (other) {
            is StringValue -> compare(other, DEFAULT_CHARSET)
            is HiValValue -> if (this == this.hiValue()) EQUAL else SMALLER
            is LowValValue -> if (this.isLowValue()) EQUAL else GREATER
            is BlanksValue -> if (this.isBlank()) EQUAL else SMALLER
            is BooleanValue -> if (this.value.isInt() && this.value.toInt() == other.value.toInt()) EQUAL else GREATER
            else -> super.compareTo(other)
        }

    override fun getWrappedString() = value
}

/**
 * Serializes a [StringValue] without its trailing blanks, plus its length when some were dropped.
 * Fixed-length fields and array elements are mostly blanks, and they were most of a saved program state.
 * Values serialized without `length` are read as they are.
 */
object StringValueSerializer : KSerializer<StringValue> {
    override val descriptor: SerialDescriptor =
        buildClassSerialDescriptor("com.smeup.rpgparser.interpreter.StringValue") {
            element<String>("value")
            element<Boolean>("varying", isOptional = true)
            element<Int>("length", isOptional = true)
        }

    override fun serialize(
        encoder: Encoder,
        value: StringValue,
    ) {
        encoder.encodeStructure(descriptor) {
            val trimmed = value.value.trimEnd(' ')
            encodeStringElement(descriptor, 0, trimmed)
            if (value.varying) encodeBooleanElement(descriptor, 1, true)
            if (trimmed.length != value.value.length) encodeIntElement(descriptor, 2, value.value.length)
        }
    }

    override fun deserialize(decoder: Decoder): StringValue =
        decoder.decodeStructure(descriptor) {
            var value: String? = null
            var varying = false
            var length: Int? = null
            while (true) {
                when (val index = decodeElementIndex(descriptor)) {
                    0 -> value = decodeStringElement(descriptor, 0)
                    1 -> varying = decodeBooleanElement(descriptor, 1)
                    2 -> length = decodeIntElement(descriptor, 2)
                    CompositeDecoder.DECODE_DONE -> break
                    else -> throw SerializationException("Unexpected element index $index")
                }
            }
            val content = value ?: throw SerializationException("Missing 'value'")
            StringValue(if (length != null) content.padEnd(length) else content, varying)
        }
}

@Serializable
data class UnlimitedStringValue(
    var value: String,
) : AbstractStringValue {
    override fun asString() = StringValue(value, false)

    override fun assignableTo(expectedType: Type): Boolean =
        when (expectedType) {
            is UnlimitedStringType -> true
            is StringType -> expectedType.length >= value.length.toLong()
            is CharacterType -> expectedType.nChars >= value.length.toLong()
            else -> false
        }

    override fun copy() = UnlimitedStringValue(value)

    override fun getWrappedString() = value

    override fun render(): String = value
}

@Serializable
data class IntValue(
    val value: Long,
) : NumberValue() {
    // IntValue is created for almost every numeric result: `by lazy` would allocate two delegates and two
    // lambdas per instance, so `digits` is computed on demand and `bigDecimal` is cached in a plain field.
    val digits: Int
        get() {
            // Maybe not the most efficient way but the simplest. Should be called very rarely anyway.
            val length = value.toString().length
            return if (value < 0) length - 1 else length
        }

    // Benign race: BigDecimal is immutable, so two threads at worst build two equal instances
    @kotlinx.serialization.Transient
    private var bigDecimalCache: BigDecimal? = null

    override val bigDecimal: BigDecimal
        get() = bigDecimalCache ?: BigDecimal(value).also { bigDecimalCache = it }

    override fun negate(): NumberValue = IntValue(-value)

    override fun increment(amount: Long): NumberValue = this + IntValue(amount)

    override fun assignableTo(expectedType: Type): Boolean {
        // TODO check decimals
        return when (expectedType) {
            is NumberType -> {
                expectedType.entireDigits >= bigDecimal.precision() && expectedType.holdsIntegerPartOf(bigDecimal)
            }
            is ArrayType -> {
                expectedType.element is NumberType
            } else -> {
                false
            }
        }
    }

    override fun asInt() = this

    // TODO Verify conversion
    override fun asDecimal(): DecimalValue = DecimalValue(bigDecimal)

    override fun takeFirst(n: Int): Value = IntValue(firstDigits(value, n))

    override fun takeLast(n: Int): Value = IntValue(lastDigits(value, n))

    private fun lastDigits(
        n: Long,
        digits: Int,
    ): Long = (n % Math.pow(10.0, digits.toDouble())).toLong()

    private fun firstDigits(
        n: Long,
        digits: Int,
    ): Long {
        var localNr = n
        if (n < 0) {
            localNr = n * -1
        }
        val div = Math.pow(10.0, digits.toDouble()).toInt()
        while (localNr / div > 0) {
            localNr /= 10
        }
        return localNr * java.lang.Long.signum(n)
    }

    override fun take(
        from: Int,
        to: Int,
    ): Value =
        firstDigits(value, to)
            .let { lastDigits(it, (to - from) + 1) }
            .let(::IntValue)

    override fun concatenate(other: Value): Value {
        require(other is IntValue) {
            "Cannot concatenate $value to $other"
        }
        val stringBuilder = StringBuilder()
        val stringValue = stringBuilder.append(value.toString()).append(other.value.toString()).toString()
        return IntValue((stringValue).toLong())
    }

    companion object {
        val ZERO = IntValue(0)
        val ONE = IntValue(1)

        fun sequenceOfNines(length: Int): IntValue {
            require(length >= 1)
            val ed = "9".repeat(length)
            return IntValue(ed.toLong())
        }
    }

    override fun render(): String = value.toString()

    override fun copy(): IntValue = this

    override operator fun compareTo(other: Value): Int =
        when (other) {
            is IntValue -> value.compareTo(other.value)
            is DecimalValue -> this.asDecimal().compareTo(other)
            is PointerValue -> value.compareTo(other.address)
            is ZeroValue -> value.compareTo(ZeroValue.asInt().value)
            is AllValue -> {
                val computedAll = other.toIntOfLength(this.digits)
                value.compareTo(computedAll)
            }
            else -> super.compareTo(other)
        }

    override fun asString(): StringValue = StringValue(render())

    override fun asBoolean(): BooleanValue = BooleanValue(value > 0)

    operator fun plus(other: IntValue) = fromExact(this.bigDecimal.plus(other.bigDecimal))

    operator fun minus(other: IntValue) = fromExact(this.bigDecimal.minus(other.bigDecimal))

    operator fun times(other: IntValue) = fromExact(this.bigDecimal.times(other.bigDecimal))

    /**
     * RPG computes intermediate results with up to 63 digits: when the result does not fit a Long it is
     * a DecimalValue with 0 decimals, and the target decides whether it can hold it.
     */
    private fun fromExact(result: BigDecimal): NumberValue =
        try {
            IntValue(result.longValueExact())
        } catch (e: ArithmeticException) {
            DecimalValue(result)
        }
}

@Serializable
data class PointerValue(
    val address: Long,
) : NumberValue() {
    companion object {
        val NULL = PointerValue(0)
    }

    override fun negate(): NumberValue = throw UnsupportedOperationException("Pointers cannot be negative")

    override fun increment(amount: Long): NumberValue = this + PointerValue(amount)

    override val bigDecimal: BigDecimal by lazy { BigDecimal(address) }

    override fun asString(): StringValue = StringValue(render())

    override fun compareTo(other: Value): Int =
        when (other) {
            is IntValue -> address.compareTo(other.value)
            is DecimalValue -> this.asDecimal().compareTo(other)
            is PointerValue -> address.compareTo(other.address)
            else -> super.compareTo(other)
        }

    override fun assignableTo(expectedType: Type): Boolean =
        when (expectedType) {
            is NumberType -> true
            is PointerType -> true
            else -> expectedType is ArrayType && expectedType.element is NumberType
        }

    override fun copy() = PointerValue(address)

    operator fun plus(other: PointerValue) = PointerValue(address + other.address)

    operator fun plus(other: IntValue) = PointerValue(address + other.value)

    operator fun minus(other: PointerValue) = PointerValue(address - other.address)

    operator fun minus(other: IntValue) = PointerValue(address - other.value)

    operator fun times(other: PointerValue) = PointerValue(address * other.address)

    operator fun times(other: IntValue) = PointerValue(address * other.value)
}

// Compiled once: DecimalValue.render runs at every decimal-to-string conversion while interpreting.
private val LEADING_ZEROS_PATTERN = Regex("^(-)?0+")

@Serializable
data class DecimalValue(
    @Contextual val value: BigDecimal,
) : NumberValue() {
    override val bigDecimal: BigDecimal
        get() = value

    override fun negate(): NumberValue = DecimalValue(-value)

    override fun increment(amount: Long): NumberValue = DecimalValue(value.add(BigDecimal(amount)))

    override fun asInt(): IntValue = IntValue(value.toLong())

    override fun asDecimal(): DecimalValue = this

    override fun assignableTo(expectedType: Type): Boolean =
        when (expectedType) {
            is NumberType -> {
                val expectedTypePrecision = expectedType.entireDigits + expectedType.decimalDigits
                expectedTypePrecision >= value.precision() && expectedType.holdsIntegerPartOf(value)
            }
            is ArrayType -> {
                expectedType.element is NumberType
            } else -> {
                false
            }
        }

    fun isPositive(): Boolean = value.signum() >= 0

    companion object {
        val ZERO = DecimalValue(BigDecimal.ZERO)
        val ONE = DecimalValue(BigDecimal.ONE)
    }

    override fun render(): String {
        // zeros followed by decimal point has not be rendered
        return value.toPlainString().let {
            if ((it.startsWith("0") || it.startsWith("-0")) && it.indexOf('.') != -1) {
                it.replace(LEADING_ZEROS_PATTERN, "$1")
            } else {
                it
            }
        }
    }

    override fun copy(): DecimalValue = this

    override operator fun compareTo(other: Value): Int =
        when (other) {
            is IntValue -> compareTo(other.asDecimal())
            is DecimalValue -> this.value.compareTo(other.value)
            is ZeroValue -> this.value.compareTo(getZero())
            else -> super.compareTo(other)
        }

    override fun equals(other: Any?): Boolean =
        when (other) {
            is DecimalValue -> this.value == other.value
            is ZeroValue -> this.value == getZero()
            else -> super.equals(other)
        }

    override fun asString(): StringValue = StringValue(value.toPlainString())

    /**
     * Generates a BigDecimal representation of zero with the same scale
     * as the current DecimalValue instance.
     *
     * @return A BigDecimal object representing zero with the scale derived
     *         from the "value" field of the DecimalValue instance.
     */
    fun getZero(): BigDecimal = "0.".plus("0".repeat(this.value.scale())).toBigDecimal()
}

@Serializable
data class BooleanValue(
    val value: Boolean,
) : Value {
    override fun assignableTo(expectedType: Type): Boolean = expectedType is BooleanType

    override fun asBoolean() = this

    override fun asString() = StringValue(formatNumeric())

    override fun asUnlimitedString() = UnlimitedStringValue(formatNumeric())

    companion object {
        val FALSE = BooleanValue(false)
        val TRUE = BooleanValue(true)

        operator fun invoke(value: Boolean) = if (value) TRUE else FALSE
    }

    override fun render(): String = value.toString()

    override fun copy(): BooleanValue = this

    override operator fun compareTo(other: Value): Int =
        when (other) {
            is BooleanValue -> value.compareTo(other.value)
            else -> super.compareTo(other)
        }

    private fun formatNumeric() = if (value) "1" else "0"
}

@Serializable
data class CharacterValue(
    val value: Array<Char>,
) : Value {
    override fun assignableTo(expectedType: Type): Boolean = expectedType is CharacterType

    override fun copy(): CharacterValue = this

    override fun equals(other: Any?): Boolean {
        if (this === other) return true
        if (javaClass != other?.javaClass) return false

        other as CharacterValue

        if (!value.contentEquals(other.value)) return false

        return true
    }

    override fun hashCode(): Int = value.contentHashCode()

    override fun asString(): StringValue = StringValue(value.toString())
}

@Serializable
data class TimeStampValue(
    @Contextual val value: LocalDateTime,
) : Value {
    val localDate: LocalDate by lazy {
        value.toLocalDate()
    }

    override fun assignableTo(expectedType: Type): Boolean = expectedType is TimeStampType

    override fun asTimeStamp() = this

    companion object {
        val DEFAULT_FORMAT = "yyyy-MM-dd-HH.mm.ss.SSSSSS"
        val DECIMAL_FORMAT = "yyyyMMddHHmmssSSSSSS"
        val LOVAL: TimeStampValue by lazy {
            TimeStampValue(LocalDateTime.parse("0001-01-01-00.00.00.000000", DateTimeFormatter.ofPattern(DEFAULT_FORMAT)))
        }

        fun of(value: String): TimeStampValue {
            // parse only Date
            return if (value.trim().length < 11) {
                TimeStampValue(
                    LocalDate
                        .parse(
                            value.trim(),
                            DateTimeFormatter.ofPattern(DEFAULT_FORMAT.substring(0, value.trim().length)),
                        ).atStartOfDay(),
                )
            } else {
                TimeStampValue(
                    LocalDateTime.parse(value.trim(), DateTimeFormatter.ofPattern(DEFAULT_FORMAT.substring(0, value.trim().length))),
                )
            }
        }

        fun now(): TimeStampValue = TimeStampValue(LocalDateTime.now())
    }

    override fun copy(): TimeStampValue = this

    override fun asString(): StringValue = StringValue(DateTimeFormatter.ofPattern(DEFAULT_FORMAT).format(value))

    fun format(pattern: String): StringValue {
        val formatter = DateTimeFormatter.ofPattern(pattern)
        return format(formatter)
    }

    fun format(formatter: DateTimeFormatter) = formatter.format(value).asValue()

    fun toDecimal() = format(DECIMAL_FORMAT).asDecimal()
}

/**
 * @param value in ISO format for easy conversion if is needed. (See MU022501)
 * @param format between MDY, DMY, YMD, JUL, ISO, USA, EUR, and JIS.
 *  See https://www.ibm.com/docs/en/i/7.5?topic=formats-date-data-type.
 */
@Serializable
data class DateValue(
    val value: Long,
    val format: DateFormat,
) : Value {
    private val isoDate: String by lazy {
        SimpleDateFormat("yyyy-MM-dd").format(Date(value))
    }

    override fun assignableTo(expectedType: Type): Boolean = expectedType is DateType

    override fun copy(): Value = this

    override fun asString(): StringValue = StringValue(adapt(format))

    /**
     * Adapts the value stored, in epoch time, to a specific format. This means the value
     *  of the object doesn't change, but a string is returned.
     * @param format for conversion, by those declared in DateFormat enum.
     * @return String with date formatted.
     */
    fun adapt(format: DateFormat): String =
        when (format) {
            DateFormat.JUL -> {
                LocalDate
                    .parse(isoDate)
                    .format(DateTimeFormatter.ISO_ORDINAL_DATE)
                    .let { "${it.substring(2, 4)}/${it.substring(5)}" }
            }
            DateFormat.ISO -> isoDate
        }

    fun format(pattern: String): StringValue {
        val formatter = DateTimeFormatter.ofPattern(pattern)
        return format(formatter)
    }

    fun format(formatter: DateTimeFormatter) = formatter.format(LocalDate.parse(isoDate)).asValue()

    fun toDecimal(asFormat: DateFormat = format): DecimalValue =
        when (asFormat) {
            DateFormat.JUL -> format("yyDDD").asDecimal()
            DateFormat.ISO -> format("yyyyMMdd").asDecimal()
        }
}

abstract class ArrayValue : Value {
    abstract fun arrayLength(): Int

    abstract fun elementSize(): Int

    fun totalSize() = elementSize() * arrayLength()

    abstract fun setElement(
        index: Int,
        value: Value,
    )

    abstract fun getElement(index: Int): Value

    fun elements(): List<Value> {
        // Read by index (LOOKUP, comparisons): an ArrayList, not a LinkedList that walks to every element
        val elements = ArrayList<Value>(arrayLength())
        for (i in 0 until (arrayLength())) {
            elements.add(getElement(i + 1))
        }
        return elements
    }

    override fun asString(): StringValue = StringValue(elements().map { it.asString() }.joinToString(""))

    override fun assignableTo(expectedType: Type): Boolean =
        when (expectedType) {
            is DataStructureType -> true // FIXME
            is ArrayType -> {
                elements().all {
                    it.assignableTo(expectedType.element)
                }
            }

            is StringType -> expectedType.length >= arrayLength() * elementSize()
            else -> false
        }

    override fun render(): String = "Array(${elements().size})"

    override fun asArray() = this

    fun areEquivalent(other: ArrayValue): Boolean {
        if (this.arrayLength() != other.arrayLength()) {
            return false
        }
        for (i in 1..this.arrayLength()) {
            if (this.getElement(i) != other.getElement(i)) {
                return false
            }
        }
        return true
    }

    override fun hashCode(): Int {
        var res = this.arrayLength()
        if (this.arrayLength() > 0) {
            res *= 7 * this.getElement(1).hashCode()
            res *= 3 * this.getElement(this.arrayLength()).hashCode()
        }
        return res
    }

    abstract val elementType: Type

    override fun copy(): ArrayValue = ConcreteArrayValue(this.elements().map { it.copy() }.toMutableList(), this.elementType)

    fun concatenateElementsFrom(index: Int): Value {
        var result: Value = getElement(index)
        for (i in (index + 1) until (arrayLength() + 1)) {
            result = result.concatenate(getElement(i))
        }
        return result
    }
}

@Serializable
data class ConcreteArrayValue(
    val elements: MutableList<Value>,
    override val elementType: Type,
) : ArrayValue() {
    init {
        require(elementType !is ArrayType) {
            "An array can't contain another array"
        }
    }

    override fun elementSize() = elementType.size

    override fun arrayLength() = elements.size

    override fun setElement(
        index: Int,
        value: Value,
    ) {
        if (index < 1) {
            throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable("Indexes should be >=1. Index asked: $index")
        }
        if (index > arrayLength()) {
            throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable(
                "Indexes should be less than array length. Index asked: $index, Array length: ${arrayLength()}.",
            )
        }
        require(value.assignableTo(elementType)) {
            "Cannot assign ${value::class.qualifiedName} to ${elementType::class.qualifiedName}"
        }
        when (elementType) {
            is StringType -> {
                val v =
                    when (value) {
                        is AbstractStringValue -> {
                            (value as StringValue).copy()
                        }
                        is DataStructValue -> {
                            value.asString().copy()
                        }
                        else -> TODO("'ConcreteArrayValue.setElement' doesn't implement $elementType")
                    }

                /*
                 * Setting the value based of varying flag and length of target.
                 */
                if (!elementType.varying && v.length() < elementType.length) {
                    v.pad(elementType.length)
                } else if (v.length() > elementType.length) {
                    v.setSubstring(0, elementType.length)
                }
                elements[index - 1] = v
            }
            else -> elements[index - 1] = value
        }
    }

    override fun getElement(index: Int): Value {
        if (index < 1) {
            throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable("Indexes should be >=1. Index asked: $index")
        }
        if (index > arrayLength()) {
            throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable(
                "Indexes should be less than array length. Index asked: $index, Array length: ${arrayLength()}.",
            )
        }
        return elements[index - 1]
    }

    override fun equals(other: Any?): Boolean =
        if (other is ArrayValue) {
            this.areEquivalent(other)
        } else {
            false
        }

    override fun take(
        from: Int,
        to: Int,
    ): Value = ConcreteArrayValue(elements.subList(from, to), this.elementType)

    fun takeAll(): Value {
        var result = elements[0]
        for (i in 1 until elements.size) {
            result = result.concatenate(elements[i])
        }
        return result
    }

    override fun takeLast(n: Int): Value = takeAll().takeLast(n)

    override fun takeFirst(n: Int): Value = takeAll().takeFirst(n)

    override fun asString(): StringValue = takeAll().asString()
}

@Serializable
object BlanksValue : Value {
    override fun toString(): String = "BlanksValue"

    override fun assignableTo(expectedType: Type): Boolean {
        // FIXME
        return true
    }

    override fun copy(): BlanksValue = this

    override fun asString(): StringValue = StringValue(this.toString())
}

@Serializable
object NullValue : Value {
    override fun toString(): String = "NullValue"

    override fun assignableTo(expectedType: Type): Boolean = true

    override fun copy(): NullValue = this

    override fun asString(): StringValue = StringValue(this.toString())
}

@Serializable
object HiValValue : Value {
    private val MAX_INT = IntValue(Long.MAX_VALUE)

    override fun asInt(): IntValue = MAX_INT

    override fun toString(): String = "HiValValue"

    override fun assignableTo(expectedType: Type): Boolean {
        // FIXME
        return true
    }

    override fun copy(): HiValValue = this

    override operator fun compareTo(other: Value): Int =
        when (other) {
            is StringValue -> if (other.hiValue() == other) EQUAL else GREATER
            // TODO: Is much generic. Provide atomic cases.
            else -> if (other is HiValValue) EQUAL else GREATER
        }

    override fun asString(): StringValue {
        TODO("'HiValValue.asString' is not yet implemented")
    }

    override fun equals(other: Any?): Boolean =
        when (other) {
            is StringValue -> other.hiValue() == other
            is HiValValue -> true
            else -> false
        }
}

@Serializable
object LowValValue : Value {
    override fun copy(): Value {
        TODO("not implemented")
    }

    override fun toString(): String = "LowValValue"

    override fun assignableTo(expectedType: Type): Boolean {
        // FIXME
        return true
    }

    override operator fun compareTo(other: Value): Int = if (other is LowValValue || (other is StringValue && other.isLowValue())) 0 else -1

    override fun asString(): StringValue {
        TODO("'LowValValue.asString' is not yet implemented")
    }

    override fun equals(other: Any?): Boolean =
        when (other) {
            is StringValue -> other.isLowValue()
            is LowValValue -> true
            else -> false
        }

    override fun hashCode(): Int = LowValValue::class.hashCode()
}

@Serializable
object StartValValue : Value {
    override fun toString() = "StartValValue"

    // FIXME
    override fun assignableTo(expectedType: Type) = true

    override fun copy(): StartValValue = this

    override operator fun compareTo(other: Value): Int = if (other is StartValValue) 0 else -1

    override fun asString() = "*START".asValue()
}

@Serializable
object EndValValue : Value {
    override fun toString() = "EndValValue"

    // FIXME
    override fun assignableTo(expectedType: Type) = true

    override fun copy(): EndValValue = this

    override operator fun compareTo(other: Value): Int = if (other is EndValValue) 0 else 1

    override fun asString() = "*END".asValue()
}

/**
 * Character/numeric fields: All zeros. The value is '0' or X'F0'. For numeric float fields: The value is '0 E0'.
 */
@Serializable
object ZeroValue : Value {
    const val STRING_REPRESENTATION = "0"

    override fun copy() = this

    override fun toString(): String = "ZeroValue"

    override fun assignableTo(expectedType: Type): Boolean {
        // FIXME
        return true
    }

    override fun asString() = STRING_REPRESENTATION.asValue()

    override fun asInt() = IntValue.ZERO

    override fun asDecimal() = DecimalValue.ZERO

    override fun asUnlimitedString() = UnlimitedStringValue(STRING_REPRESENTATION)

    // FIXME: Check if it also applies to booleans and if that is the case uncomment line below
    // override fun asBoolean() = BooleanValue.FALSE

    override operator fun compareTo(other: Value): Int =
        when (other) {
            is ZeroValue -> 0
            is IntValue -> 0.compareTo(other.value)
            is DecimalValue -> other.getZero().compareTo(other.asDecimal().value)
            else -> super.compareTo(other)
        }

    override fun equals(other: Any?): Boolean =
        when (other) {
            is ZeroValue -> true
            is DecimalValue -> other.getZero() == other.asDecimal().value
            else -> super.equals(other)
        }
}

@Serializable
class AllValue(
    val charsToRepeat: String,
) : Value {
    override fun assignableTo(expectedType: Type): Boolean {
        // FIXME
        return true
    }

    override fun copy(): AllValue = this

    override fun asString(): StringValue {
        TODO("'AllValue.asString' is not yet implemented")
    }

    fun toStringOfLength(length: Int): String = this.charsToRepeat.repeatWithMaxSize(length)

    fun toIntOfLength(length: Int): Int = toStringOfLength(length).asInt()

    override fun equals(other: Any?): Boolean {
        return when (other) {
            is AllValue -> return this.charsToRepeat == other.charsToRepeat
            else -> false
        }
    }
}

@Serializable
object IsoValue : Value {
    override fun copy() = this

    override fun toString(): String = "IsoValue"

    override fun assignableTo(expectedType: Type): Boolean = false

    override fun asString(): StringValue {
        TODO("'IsoValue.asString' is not yet implemented")
    }
}

@Serializable
object JulValue : Value {
    override fun copy() = this

    override fun toString(): String = "JulValue"

    override fun assignableTo(expectedType: Type): Boolean = false

    override fun asString(): StringValue {
        TODO("'JulValue.asString' is not yet implemented")
    }
}

private fun NumberType.isEncodedInDataStructure(): Boolean =
    isZonedOrPacked() ||
        rpgType == RpgType.INTEGER.rpgType ||
        rpgType == RpgType.UNSIGNED.rpgType ||
        rpgType == RpgType.BINARY.rpgType

/**
 * The container should always be a DS value
 * TODO: Serializable decorator is deactivated. See `ProjectedArrayValue to Json` test for reason.
 */
class ProjectedArrayValue(
    val container: DataStructValue,
    val field: FieldDefinition,
    val startOffset: Int,
    val step: Int,
    val arrayLength: Int,
) : ArrayValue() {
    override val elementType: Type
        get() = (this.field.type as ArrayType).element

    companion object {
        fun forData(
            containerValue: DataStructValue,
            data: FieldDefinition,
        ): ProjectedArrayValue {
            val stepSize = data.stepSize
            val arrayLength = data.declaredArrayInLine!!
            return ProjectedArrayValue(containerValue, data, data.startOffset, stepSize, arrayLength)
        }
    }

    override fun elementSize(): Int = elementType.size

    override fun arrayLength() = arrayLength

    override fun setElement(
        index: Int,
        value: Value,
    ) {
        if (index < 1) {
            throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable("Indexes should be >=1. Index asked: $index")
        }
        if (index > arrayLength()) {
            throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable(
                "Indexes should be less than array length. Index asked: $index, Array length: ${arrayLength()}.",
            )
        }
        require(value.assignableTo((field.type as ArrayType).element)) { "Assigning to field $field incompatible value $value" }
        val startIndex = (this.startOffset + this.step * (index - 1))
        val endIndex = (startIndex + this.field.elementSize())
        val elementType = this.field.type.element
        val coercedValue: StringValue =
            coerce(value, elementType).let {
                when {
                    // A varying element keeps its length before its data, as a varying subfield of a data structure
                    elementType is StringType && elementType.hasLengthPrefix() ->
                        elementType.toLengthPrefixed(it.asString().value)
                    // A numeric element must be stored encoded (zoned: leading zeros, sign in the last digit; packed: BCD,
                    // size/2+1 bytes; integer, unsigned and binary: their bytes): the plain digits would not be readable
                    // back and could be longer than the element (packed 20,6 is 11 bytes, its digits 20).
                    elementType is NumberType && elementType.isEncodedInDataStructure() ->
                        elementType.toDataStructureValue(it)
                    it is DecimalValue -> it.asStringWithoutComma()
                    else -> it.asString()
                }
            }
        container.setSubstring(startIndex, endIndex, coercedValue)
    }

    override fun getElement(index: Int): Value = element(index, checked = true)

    /**
     * The element as a MOVEA keeps it: it is not a read of its value, so bytes which are not a number are no error
     * (verified on IBM i, jariko issue 997).
     */
    fun getKeptElement(index: Int): Value = element(index, checked = false)

    private fun element(
        index: Int,
        checked: Boolean,
    ): Value {
        if (index < 1) {
            throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable("Indexes should be >=1. Index asked: $index")
        }
        if (index > arrayLength()) {
            throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable(
                "Indexes should be less than array length. Index asked: $index, Array length: ${arrayLength()}.",
            )
        }

        val startIndex = (this.startOffset + this.step * (index - 1))
        val endIndex = (startIndex + this.field.elementSize())
        val elementType = (this.field.type as ArrayType).element
        if (elementType is StringType && elementType.hasLengthPrefix()) {
            container.getLengthPrefixed(startIndex, elementType)?.let { return it }
        }
        val substringValue = container.getSubstring(startIndex, endIndex)
        if (checked) (elementType as? NumberType)?.let { DataStructValue.checkDecimalData(substringValue.value, it) }

        return coerce(substringValue, elementType)
    }

    override fun equals(other: Any?): Boolean =
        if (other is ArrayValue) {
            this.areEquivalent(other)
        } else {
            false
        }

    override fun asString(): StringValue = takeAll().asString()

    /**
     * Concatenates all elements of the array into a single `StringValue`, applying
     * type-specific formatting rules based on the element type.
     *
     * ### Behavior:
     * - **DecimalValue**:
     *   - If the element type is not `RpgType.PACKED`, each decimal is converted to its zoned representation using `encodeToZoned()`.
     *   - If the type *is* `PACKED`, it is encoded as packed and fitted to the element size (`toDataStructureValue`).
     * - **IntValue**:
     *   - Each integer value is converted to zoned decimal format using `encodeToZoned()`.
     * - **Other types**:
     *   - All elements are concatenated as-is without any transformation.
     *
     * The resulting value is built by concatenating all transformed elements into a single `StringValue`.
     *
     * @return A `StringValue` representing the concatenated and appropriately formatted elements of the array.
     */
    fun takeAll(): Value {
        var result = elements()[0]
        when (result) {
            is DecimalValue -> {
                /*
                 * More important: a decimal value as Packed has own format and business logic.
                 * So, in this case it is encoded as packed, fitted to the element size: the plain digits would have
                 * no fixed width (the elements would shift) and would not be what setElement stores.
                 */
                result =
                    if ((this.elementType as NumberType).rpgType != RpgType.PACKED.rpgType) {
                        StringValue(
                            encodeToZoned(
                                result.value,
                                (this.elementType as NumberType).numberOfDigits,
                                (this.elementType as NumberType).decimalDigits,
                            ),
                        )
                    } else {
                        (this.elementType as NumberType).toDataStructureValue(result)
                    }

                for (i in 1 until arrayLength()) {
                    val element = (elements()[i] as DecimalValue)

                    val itemResult =
                        if ((this.elementType as NumberType).rpgType != RpgType.PACKED.rpgType) {
                            StringValue(
                                encodeToZoned(
                                    element.value,
                                    (this.elementType as NumberType).numberOfDigits,
                                    (this.elementType as NumberType).decimalDigits,
                                ),
                            )
                        } else {
                            (this.elementType as NumberType).toDataStructureValue(element)
                        }
                    result = result.concatenate(itemResult)
                }
            }
            is IntValue -> {
                result =
                    StringValue(
                        encodeToZoned(
                            result.value.toBigDecimal(),
                            (this.elementType as NumberType).numberOfDigits,
                            (this.elementType as NumberType).decimalDigits,
                        ),
                    )
                for (i in 1 until arrayLength()) {
                    val itemResult =
                        StringValue(
                            encodeToZoned(
                                (elements()[i] as IntValue).value.toBigDecimal(),
                                (this.elementType as NumberType).numberOfDigits,
                                (this.elementType as NumberType).decimalDigits,
                            ),
                        )
                    result = result.concatenate(itemResult)
                }
            }
            else -> {
                for (i in 1 until arrayLength()) {
                    result = result.concatenate(elements()[i])
                }
            }
        }

        return result
    }

    override fun takeLast(n: Int): Value = takeAll().takeLast(n)

    override fun takeFirst(n: Int): Value = takeAll().takeFirst(n)

    override fun take(
        from: Int,
        to: Int,
    ): ProjectedArrayValue =
        // %SUBARR: the elements from index `from` (0 based) to `to` excluded, of this array wherever it starts
        ProjectedArrayValue(container, field, startOffset = startOffset + from * step, step, arrayLength = to - from)

    private fun DecimalValue.asStringWithoutComma(): StringValue = StringValue(value.toPlainString().replace(".", ""))
}

fun createArrayValue(
    elementType: Type,
    n: Int,
    creator: (Int) -> Value,
) = ConcreteArrayValue(Array(n, creator).toMutableList(), elementType)

fun List<Value>.asConcreteArrayValue(elementType: Type) =
    createArrayValue(elementType, size) {
        this[it + 1]
    }

fun blankString(length: Int) = StringValue(" ".repeat(length))

fun Long.asValue() = IntValue(this)

fun String.asValue() = StringValue(this)

private const val FORMAT_DATE_ISO = "yyyy-MM-dd-HH.mm.ss.SSS"

fun String.asIsoDate(): Date {
    val dateString =
        if (length >= FORMAT_DATE_ISO.length) {
            this.take(FORMAT_DATE_ISO.length)
        } else {
            // TODO
            this + "-00.00.00.000"
        }
    return SimpleDateFormat(FORMAT_DATE_ISO).parse(dateString)
}

/** The initial value of a data structure, or of each of its occurrences. */
fun createBlankFor(dataDefinition: DataDefinition): Value =
    when (val type = dataDefinition.type) {
        is OccurableDataStructureType ->
            OccurableDataStructValue.blank(occurs = type.occurs, type = type.dataStructureType).apply {
                // the occurrences start equal: initialise the first one and copy it
                value().initialise(dataDefinition)
                val first = value()
                for (occurrence in 2..occurs) {
                    pos(occurrence)
                    replaceCurrent(first.copyAs(type.dataStructureType))
                }
                pos(1)
            }
        is DataStructureType -> DataStructValue.blank(type).apply { initialise(dataDefinition) }
        else -> error("DataDefinition should be a DataStructureType")
    }

private fun DataStructValue.initialise(definition: DataDefinition) {
    // The bytes covered by the numeric subfields initialised so far
    var numericStart = Int.MAX_VALUE
    var numericEnd = Int.MIN_VALUE
    definition.fields.forEach {
        val type = it.type
        val numeric = type is NumberType || (type is ArrayType && type.element is NumberType)
        // A LIKEDS structure without INZ reuses the subfields of its model, but not their INZ
        val ownInz = it.inzWithoutValue && it.container.name == definition.name
        if (numeric && (definition.inz || it.initializationValue != null || ownInz)) {
            if (type is ArrayType) {
                val element = type.element as NumberType
                set(it, createArrayValue(element, type.nElements) { element.toRPGValue() })
            } else {
                set(it, (type as NumberType).toRPGValue())
            }
            numericStart = minOf(numericStart, it.startOffset)
            numericEnd = maxOf(numericEnd, it.endOfLastElement())
        }
        // On IBM i the subfields of an INZ data structure are initialised in declaration order: a character subfield
        // declared after a numeric one, over the same bytes, blanks them again
        if (definition.inz && type.isCharacter() && it.startOffset < numericEnd && it.endOfLastElement() > numericStart) {
            set(it, type.blankCharacters())
        }
        // A varying subfield of an INZ data structure is empty, as on IBM i: the blanks would be a length
        if (definition.inz) type.emptyVaryingOrNull()?.let { empty -> set(it, empty) }
    }
}

// endOffset of an array is the end of its first element
private fun FieldDefinition.endOfLastElement(): Int =
    (type as? ArrayType)?.let { startOffset + (it.nElements - 1) * stepSize + elementSize() } ?: endOffset

// A from/to character subfield is a CharacterType, whose blank is not the StringValue a DS expects
private fun Type.blankCharacters(): Value =
    when (this) {
        is CharacterType -> StringValue.blank(size)
        is ArrayType -> createArrayValue(element, nElements) { element.blankCharacters() }
        else -> blank()
    }

private fun Type.isCharacter(): Boolean =
    when (this) {
        is StringType, is CharacterType -> true
        is ArrayType -> element.isCharacter()
        else -> false
    }

/** An empty value for a varying field, or an array of them; null for any other type. */
internal fun Type.emptyVaryingOrNull(): Value? =
    when {
        this is StringType && hasLengthPrefix() -> StringValue("", varying = true)
        this is ArrayType && element is StringType && element.hasLengthPrefix() ->
            createArrayValue(element, nElements) { StringValue("", varying = true) }
        else -> null
    }

private fun NumberType.toRPGValue(): Value =
    when (rpgType) {
        RpgType.ZONED.rpgType, RpgType.PACKED.rpgType, "" -> DecimalValue.ZERO
        RpgType.BINARY.rpgType -> if (integer) IntValue.ZERO else DecimalValue.ZERO
        RpgType.INTEGER.rpgType, RpgType.UNSIGNED.rpgType -> IntValue.ZERO
        else -> TODO("Please handle RpgType $rpgType")
    }

fun Type.blank(): Value =
    when (this) {
        is ArrayType ->
            createArrayValue(this.element, this.nElements) {
                this.element.blank()
            }
        is DataStructureType -> DataStructValue.blank(this)
        is OccurableDataStructureType -> OccurableDataStructValue.blank(occurs = this.occurs, type = this.dataStructureType)
        is StringType -> {
            if (!this.varying) {
                StringValue.blank(this.size)
            } else {
                StringValue.blank(0)
            }
        }
        is NumberType -> IntValue(0)
        is PointerType -> PointerValue.NULL
        is BooleanType -> BooleanValue.FALSE
        is TimeStampType -> TimeStampValue.LOVAL
        is DateType -> BlanksValue
        // TODO check this during the process of revision of DB access
        is KListType -> throw UnsupportedOperationException("Blank value not supported for KList")
        is CharacterType -> CharacterValue(Array(this.nChars) { ' ' })
        is FigurativeType -> BlanksValue
        is LowValType, is HiValType, is StartValType, is EndValType -> TODO()
        is UnlimitedStringType -> UnlimitedStringValue("")
        is RecordFormatType -> BlanksValue
    }

/**
 * StringValue wrapper
 */
@Serializable
data class DataStructValue(
    @Contextual val value: DataStructValueBuilder,
    private val optionalExternalLen: Int? = null,
) : Value {
    /**
     * Constructor for a DataStructValue. This constructor does not implement any kind of optimization.
     * In general, it is recommended to use the other constructors.
     * Use `DataStructValue(value: String, type: DataStructureType)` instead.
     * @param value the value of the data structure
     */
    constructor(value: String) : this(StringBuilderWrapper(value = value))

    /**
     * Constructor for a DataStructValue. This constructor does not implement any kind of optimization.
     * In general, it is recommended to use the other constructors.
     * Use `DataStructValue(value: String, type: DataStructureType)` instead.
     * @param value the value of the data structure
     * @param len the length of the data structure
     */
    constructor(value: String, len: Int) : this(StringBuilderWrapper(value = value), len)

    /**
     * Constructor for a DataStructValue.
     * Under the hood, this constructor creates a DataStructValueBuilder with the given value and the total fields of the type.
     * This allows to use the better implementation of the DataStructValueBuilder based on the type.
     * @param value the value of the data structure
     * @param type the type of the data structure
     */
    constructor(value: String, type: DataStructureType) : this(DataStructValueBuilder.create(value = value, type = type))

    // We can't serialize a class with a var computed from another one because of a bug in the serialization plugin
    // See https://github.com/Kotlin/kotlinx.serialization/issues/133
    val len by lazy { optionalExternalLen ?: value.length }

    private val unlimitedStringField = mutableMapOf<String, Value>()

    override fun assignableTo(expectedType: Type): Boolean =
        when (expectedType) {
            // Check if the size of the value matches the expected size within the DS
            // TO REVIEW
            is DataStructureType -> true
            is StringType -> true
            else -> false
        }

    override fun copy() = DataStructValue(value.toString()).also { it.takeUnlimitedFields(this) }

    /** Copies the unlimited strings of [source], which are not in its bytes, over the ones with the same name. */
    internal fun takeUnlimitedFields(source: DataStructValue) {
        source.unlimitedStringField.forEach { entry -> unlimitedStringField[entry.key] = entry.value.copy() }
    }

    /**
     * A new data structure of the given [type] with this content, cut or padded with blanks to its size.
     */
    internal fun copyAs(type: DataStructureType): DataStructValue {
        val copy = DataStructValue(value.toString().take(type.size).padEnd(type.size), type)
        unlimitedStringField.forEach { entry ->
            copy.unlimitedStringField[entry.key] = entry.value.copy()
        }
        return copy
    }

    /**
     * A DataStructure could also be an array of data structures. In that case the field is seen as
     * an array itself, so setting the field value requires an array value. In cases in which we
     * want to set a field of a single instance of the data structure we can use this method.
     */
    fun setSingleField(
        field: FieldDefinition,
        value: Value,
    ) {
        try {
            val v = (field.type as ArrayType).element.toDataStructureValue(value)
            val startIndex = field.startOffset
            val endIndex = field.startOffset + field.elementSize()
            try {
                this.setSubstring(startIndex, endIndex, v)
            } catch (e: Exception) {
                throw RuntimeException(
                    "Issue arose while setting field ${field.name}. Indexes: $startIndex to $endIndex. Field size: ${field.size}. Value: $value",
                    e,
                )
            }
        } catch (e: Throwable) {
            throw RuntimeException("Issue arose while setting field ${field.name}. Value: $value", e)
        }
    }

    fun set(
        field: FieldDefinition,
        value: Value,
    ) {
        if (field.type is UnlimitedStringType) {
            unlimitedStringField[field.name] = value
        } else {
            if (value is ArrayValue && field.declaredArrayInLine != null && field.stepSize != field.elementSize()) {
                // The elements of an array overlaying a DIM field are not contiguous in the DS (as in the IBM i):
                // each element lives at the beginning of the corresponding element of the overlaid field
                val projectedArray = ProjectedArrayValue.forData(this, field)
                // An array overlaying each element of a DIM field can have more elements than the DS has room for
                val fitting = (this.value.length - field.startOffset - field.elementSize()) / field.stepSize + 1
                for (i in 1..minOf(projectedArray.arrayLength(), value.arrayLength(), fitting)) {
                    projectedArray.setElement(i, value.getElement(i))
                }
                return
            }
            val v = field.toDataStructureValue(value)
            val startIndex = field.startOffset
            val endIndex = field.startOffset + field.size
            try {
                this.setSubstring(startIndex, endIndex, v)
            } catch (e: Exception) {
                throw RuntimeException(
                    "Issue arose while setting field ${field.name}. Indexes: $startIndex to $endIndex. Field size: ${field.size}. Value: $value",
                    e,
                )
            }
        }
    }

    operator fun get(data: FieldDefinition): Value =
        when {
            data.type is UnlimitedStringType -> {
                // if there is no unlimited field I return a default value
                unlimitedStringField[data.name] ?: UnlimitedStringValue("")
            }
            data.declaredArrayInLine != null -> {
                ProjectedArrayValue.forData(this, data)
            }
            data.type is StringType && data.type.varying ->
                (if (data.type.hasLengthPrefix()) getLengthPrefixed(data.startOffset, data.type) else null)
                    ?: getVaryingFromLastNonBlank(data)
            else -> {
                val substring = this.getSubstring(data.startOffset, data.endOffset)
                if (data.type is NumberType) checkDecimalData(substring.value, data.type)
                coerce(substring, data.type)
            }
        }

    /**
     * The former reading of a varying subfield, when no length is stored (see storedLength): up to its last non blank
     * character, so an empty value reads as one blank.
     */
    private fun getVaryingFromLastNonBlank(data: FieldDefinition): StringValue {
        val rawValue = this.value.toString()

        // Buffer might be greater than the actual length, find the actual last char
        var endOffset = data.endOffset - 2
        while (endOffset > data.startOffset) {
            if (rawValue[endOffset] != ' ') {
                break
            }
            --endOffset
        }

        // endOffset is 0-based but we want it to be 1-based
        return this.getSubstring(data.startOffset, endOffset + 1)
    }

    /**
     * The value of a varying field stored at [start] with its length (see [toLengthPrefixed]), null if no length is
     * stored there.
     */
    internal fun getLengthPrefixed(
        start: Int,
        type: StringType,
    ): StringValue? {
        val n = type.storedLength(value.substring(start, start + VARYING_LENGTH_BYTES))
        if (n < 0) return null
        return StringValue(value.substring(start + VARYING_LENGTH_BYTES, start + VARYING_LENGTH_BYTES + n))
    }

    /**
     * See setSingleField
     */
    fun getSingleField(data: FieldDefinition): Value {
        require(data.type is ArrayType)
        val element = data.type.element
        if (element is StringType && element.hasLengthPrefix()) {
            getLengthPrefixed(data.startOffset, element)?.let { return it }
        }
        return coerce(this.getSubstring(data.startOffset, data.endOffset), element)
    }

    fun setSubstring(
        startOffset: Int,
        endOffset: Int,
        substringValue: StringValue,
    ) {
        require(startOffset >= 0)
        // Not clear this requirement
        if (startOffset >= value.length) {
            println()
        }
        require(startOffset <= value.length)
        require(endOffset >= startOffset)
        require(endOffset <= value.length) { "Asked startOffset=$startOffset, endOffset=$endOffset on string of length ${value.length}" }
        // require(endOffset - startOffset == substringValue.value.length) { "Setting value $substringValue, with length ${substringValue.value.length}, into field of length ${endOffset - startOffset}" }
        // changed to >= a small value fits in a bigger one
        require(endOffset - startOffset >= substringValue.value.length) {
            "Setting value $substringValue, with length ${substringValue.value.length}, into field of length ${endOffset - startOffset}"
        }
        substringValue.pad(endOffset - startOffset)
        value.replace(startOffset, endOffset, substringValue.value)
    }

    fun getSubstring(
        startOffset: Int,
        endOffset: Int,
    ): StringValue {
        require(startOffset >= 0)
        require(startOffset <= value.length)
        require(endOffset >= startOffset)
        require(endOffset <= value.length) { "Asked startOffset=$startOffset, endOffset=$endOffset on string of length ${value.length}" }
        val s = value.substring(startOffset, endOffset)
        return StringValue(s)
    }

    companion object {
        /**
         * Creates a blank `DataStructValue` with the specified length.
         * This function creates an instance of DataStructValue with no kind of optimization.
         * In general, it is recommended to use the function `blank(dataStructureType: DataStructureType)` instead.
         * @param length the length of the blank `DataStructValue`
         * @return a `DataStructValue` filled with spaces of the given length
         * @see blank(dataStructureType: DataStructureType)
         */
        fun blank(length: Int) = DataStructValue(" ".repeat(length))

        /**
         * Creates a blank `DataStructValue` with the specified `DataStructureType`.
         * It is the better choice to create a blank `DataStructValue` because the knowledge of the type allows
         * to use the better implementation of the `DataStructValueBuilder`.
         * @param type the `DataStructureType` of the blank `DataStructValue`
         * @return a `DataStructValue` filled with spaces
         */
        fun blank(type: DataStructureType) = DataStructValue(value = " ".repeat(type.size), type = type)

        /**
         * Create a new instance of DataStructValue
         * @param compilationUnit A compilation unit
         * @param dataStructName Name
         * @param values Initialization values
         * */
        fun createInstance(
            compilationUnit: CompilationUnit,
            dataStructName: String,
            values: Map<String, Value>,
        ): DataStructValue {
            val dataStructureDefinition = compilationUnit.getDataDefinition(dataStructName)
            val newInstance = blank(dataStructureDefinition.type as DataStructureType)
            values.forEach {
                newInstance.set(
                    field = dataStructureDefinition.getFieldByName(it.key),
                    value = it.value,
                )
            }
            return newInstance
        }

        internal fun fromFields(
            fields: Map<FieldType, Value>,
            type: DataStructureType,
        ): DataStructValue {
            val newInstance = blank(type = type)
            val fieldDefinitions = fields.map { it.key }.toFieldDefinitions()
            fields.onEachIndexed { index, entry -> newInstance.set(fieldDefinitions[index], entry.value) }
            return newInstance
        }

        /**
         * The bytes of a zoned or packed subfield must be a number, as on IBM i, or reading it is a decimal data
         * error, status 00907 (verified on IBM i, jariko issue 997), all blanks excepted. A value with a decimal point is not an encoding
         * but a number kept as text, as those read from a database, and is left to the coercion.
         */
        internal fun checkDecimalData(
            value: String,
            type: NumberType,
        ) {
            // A blank field still reads 0: IBM i raises the error, but jariko can hold blanks where IBM i has a number
            if (value.all { it == ' ' }) return
            val valid =
                when (type.rpgType) {
                    RpgType.ZONED.rpgType -> isZonedData(value) || type.isDecimalText(value)
                    RpgType.PACKED.rpgType -> isPackedData(value, type.numberOfDigits) || value.isNumberText()
                    else -> true
                }
            if (!valid) throw ProgramStatusCode.DECIMAL_DATA_ERROR.toThrowable("Cannot coerce sub-string `$value` to $type.")
        }

        // not isNumber(), whose pattern takes any character for the decimal point
        private fun String.isNumberText(): Boolean = trim().toBigDecimalOrNull() != null

        private fun NumberType.isDecimalText(value: String): Boolean = decimalDigits > 0 && value.contains('.') && value.isNumberText()
    }

    override fun toString(): String = "DataStructureValue[${value.length}]($value)"

    override fun asString() = StringValue(this.value.toString())

    // Use this method when need to compare to StringValue
    fun asStringValue(): String {
        val builder = StringBuilder()
        value.forEach {
            if (it.code < 32 || it.code > 128 || it in '0'..'9') {
                builder.append(' ')
            } else {
                builder.append(it)
            }
        }
        return builder.toString()
    }

    fun isBlank(): Boolean = this.value.isBlank()

    override fun equals(other: Any?): Boolean {
        // StringBuilder seems not implementing equals
        if (this === other) return true
        if (javaClass != other?.javaClass) return false

        other as DataStructValue

        if (optionalExternalLen != other.optionalExternalLen) return false
        if (len != other.len) return false
        if (value.toString() != (value.toString())) return false
        if (unlimitedStringField != other.unlimitedStringField) return false

        return true
    }

    override fun hashCode(): Int {
        var result = optionalExternalLen ?: 0
        result = 31 * result + len
        result = 31 * result + value.hashCode()
        result = 31 * result + unlimitedStringField.hashCode()
        return result
    }

    override fun takeFirst(n: Int): Value = getSubstring(0, if (n <= len) n else len)
}

fun Int.asValue() = IntValue(this.toLong())

fun Boolean.asValue() = BooleanValue(this)

fun BigDecimal.asValue() = DecimalValue(this)

fun areEquals(
    value1: Value,
    value2: Value,
): Boolean {
    // IF *INxx = '1' is run very often: compared without building the character of the indicator
    if (value1 is BooleanValue && value2 is StringValue) return value2.isCharacterOf(value1)
    if (value2 is BooleanValue && value1 is StringValue) return value1.isCharacterOf(value2)
    val operand1 = value1.asComparedWith(value2)
    val operand2 = value2.asComparedWith(value1)
    // only the blanks of a data structure are padding: its last bytes may be control characters of a packed number
    if ((operand1 !== value1 || operand2 !== value2) && operand1 is StringValue && operand2 is StringValue) {
        return operand1.value.trimEnd(' ') == operand2.value.trimEnd(' ')
    }
    return areOperandsEquals(operand1, operand2)
}

/** Equal to the character of the indicator, '0' or '1', padded with blanks. */
private fun StringValue.isCharacterOf(indicator: BooleanValue): Boolean {
    val characters = value
    // jariko reads as off an indicator subfield never written, blank on IBM i: off stays equal to blanks (issue 1183)
    if (!indicator.value && characters.isBlank()) return true
    if (characters.isEmpty() || characters[0] != if (indicator.value) '1' else '0') return false
    for (index in 1 until characters.length) {
        if (characters[index] != ' ') return false
    }
    return true
}

private fun areOperandsEquals(
    value1: Value,
    value2: Value,
): Boolean =
    equalsFigurative(value1, value2) ?: when {
        value1 is DecimalValue &&
            value2 is IntValue ||
            value1 is IntValue &&
            value2 is DecimalValue -> {
            // by value, as < and > do (compareTo): 2 is not equal to 2.50
            value1.compareTo(value2) == 0
        }

        value1 is AbstractStringValue && value2 is BooleanValue -> {
            value1.asBoolean().value == value2.value
        }

        value1 is BooleanValue && value2 is AbstractStringValue -> {
            value2.asBoolean().value == value1.value
        }

        value1 is DecimalValue && value2 is DecimalValue -> {
            // Convert everything to Decimal then compare
            value1.asDecimal().value.compareTo(value2.asDecimal().value) == 0
        }

        value1 is BlanksValue && value2 is AbstractStringValue -> value2.isBlank()
        value2 is BlanksValue && value1 is AbstractStringValue -> value1.isBlank()

        value1 is AbstractStringValue && value2 is AbstractStringValue -> {
            val v1 = value1.getWrappedString().trimEnd()
            val v2 = value2.getWrappedString().trimEnd()
            v1 == v2
        }

        value1 is DataStructValue && value2 is AbstractStringValue -> {
            val v1 = value1.asStringValue().trimEnd()

            val v2 = value2.getWrappedString().trimEnd()
            v1 == v2
        }
        value1 is AbstractStringValue && value2 is DataStructValue -> {
            val v1 = value1.getWrappedString().trimEnd()
            val v2 = value2.asStringValue().trimEnd()

            v1 == v2
        }
        // To be review
        value1 is ProjectedArrayValue && value2 is AbstractStringValue -> {
            value1.asArray().getElement(1) == value2
        }
        else -> value1 == value2
    }

@Serializable
object VoidValue : Value {
    override fun asString(): StringValue {
        TODO("'VoidValue.asString' is not yet implemented")
    }

    override fun assignableTo(expectedType: Type): Boolean {
        TODO("'VoidValue.assignableTo' is not yet implemented")
    }

    override fun copy(): Value {
        TODO("'VoidValue.copy' is not yet implemented")
    }
}

@Serializable
data class OccurableDataStructValue(
    val occurs: Int,
) : Value {
    private var _occurrence = 1
    val occurrence: Int
        get() = _occurrence

    private val values = mutableMapOf<Int, DataStructValue>()

    companion object {
        /**
         * Create a blank instance of DS
         * @param occurs The occurrences number
         * @param type The data structure type
         * */
        fun blank(
            occurs: Int,
            type: DataStructureType,
        ): OccurableDataStructValue =
            OccurableDataStructValue(occurs).apply {
                for (index in 1..occurs) {
                    values[index] = DataStructValue.blank(type)
                }
            }
    }

    override fun asString(): StringValue = value().asString()

    /**
     * @param occurrence The occurrence (base 1)
     * @return The occurrence value at index
     * */
    operator fun get(occurrence: Int) = values[occurrence]!!

    /**
     * @return the current value
     * */
    fun value() = get(occurrence)

    /**
     * Replaces the current occurrence
     * */
    internal fun replaceCurrent(value: DataStructValue) {
        values[occurrence] = value
    }

    /**
     * Move the pointer to the index
     * @param occurrence index position base 1
     * */
    fun pos(occurrence: Int) {
        if (occurrence > occurs) {
            throw ArrayIndexOutOfBoundsException("occurrence value: $occurrence cannot be greater than occurs: $occurs")
        }
        if (occurrence <= 0) {
            throw ArrayIndexOutOfBoundsException("occurrence value: $occurrence must be be greater or equals than 1")
        }
        this._occurrence = occurrence
    }

    /**
     * Initialize a specified field in all the occurrencies
     */
    fun initializeField(
        field: FieldDefinition,
        value: Value,
    ) {
        this.values.forEach {
            it.value.set(field, value)
        }
    }

    override fun assignableTo(expectedType: Type): Boolean = expectedType is OccurableDataStructureType && occurs == expectedType.occurs

    override fun copy(): Value =
        OccurableDataStructValue(occurs).apply {
            this.values.putAll(values.mapValues { it.value.copy() })
        }
}

internal fun List<FieldType>.toFieldDefinitions(): List<FieldDefinition> {
    var start = 0
    val definitions =
        this.map {
            val newOffset = start + it.type.size
            val fieldDef =
                FieldDefinition(
                    name = it.name,
                    type = it.type,
                    calculatedStartOffset = start,
                    calculatedEndOffset = start + newOffset,
                )
            start = newOffset
            fieldDef
        }
    return definitions
}

private fun NumberType.isZonedOrPacked() = rpgType == RpgType.ZONED.rpgType || rpgType == RpgType.PACKED.rpgType || rpgType == ""

/**
 * This string followed by blanks up to [length] characters; unchanged when it is already that long.
 * Same result as `padEnd(length, ' ')`, which appends the blanks one at a time: fixed-length RPG fields of thousands
 * of characters are padded at every assignment.
 */
internal fun String.padWithBlanks(length: Int): String {
    if (this.length >= length) return this
    // A StringBuilder keeps one byte per character for Latin-1 text, where a CharArray takes two and is then copied
    val builder = StringBuilder(length).append(this)
    var missing = length - this.length
    while (missing > 0) {
        val chunk = minOf(missing, BLANKS.length)
        builder.append(BLANKS, 0, chunk)
        missing -= chunk
    }
    return builder.toString()
}

private val BLANKS = " ".repeat(1024)

/** [compareByCodes] meets a surrogate character, which a single-byte charset encodes with its pair as one byte. */
private const val SURROGATE_FOUND = Int.MIN_VALUE

/**
 * [StringValue.compare] of characters [aFrom, aTo) of [a] and [bFrom, bTo) of [b], without making strings of them when
 * [charset] encodes each character as one byte: only its sign is the same.
 */
internal fun compareChars(
    a: CharArray,
    aFrom: Int,
    aTo: Int,
    b: CharArray,
    bFrom: Int,
    bTo: Int,
    charset: Charset,
): Int =
    compareCharsBy(aTo - aFrom, bTo - bFrom, { a[aFrom + it] }, { b[bFrom + it] }, charset) {
        StringValue(String(a, aFrom, aTo - aFrom)).compare(StringValue(String(b, bFrom, bTo - bFrom)), charset)
    }

/** [compareChars] of the string [a] and characters [bFrom, bTo) of [b]. */
internal fun compareChars(
    a: String,
    b: CharArray,
    bFrom: Int,
    bTo: Int,
    charset: Charset,
): Int =
    compareCharsBy(a.length, bTo - bFrom, { a[it] }, { b[bFrom + it] }, charset) {
        StringValue(a).compare(StringValue(String(b, bFrom, bTo - bFrom)), charset)
    }

/**
 * [compareChars] with the shorter of the two padded with blanks to the length of the longer one, as stringComparison
 * compares strings of different lengths.
 */
internal fun compareCharsPadded(
    a: CharArray,
    aFrom: Int,
    aTo: Int,
    b: CharArray,
    bFrom: Int,
    bTo: Int,
    charset: Charset,
): Int {
    val aLength = aTo - aFrom
    val bLength = bTo - bFrom
    val length = maxOf(aLength, bLength)
    return compareCharsBy(
        length,
        length,
        { if (it < aLength) a[aFrom + it] else ' ' },
        { if (it < bLength) b[bFrom + it] else ' ' },
        charset,
    ) {
        StringValue(String(a, aFrom, aLength).padEnd(length)).compare(StringValue(String(b, bFrom, bLength).padEnd(length)), charset)
    }
}

/** [compareCharsPadded] of the string [a] and characters [bFrom, bTo) of [b]. */
internal fun compareCharsPadded(
    a: String,
    b: CharArray,
    bFrom: Int,
    bTo: Int,
    charset: Charset,
): Int {
    val aLength = a.length
    val bLength = bTo - bFrom
    val length = maxOf(aLength, bLength)
    return compareCharsBy(
        length,
        length,
        { if (it < aLength) a[it] else ' ' },
        { if (it < bLength) b[bFrom + it] else ' ' },
        charset,
    ) {
        StringValue(a.padEnd(length)).compare(StringValue(String(b, bFrom, bLength).padEnd(length)), charset)
    }
}

/**
 * The single-byte path of [StringValue.compare] (see compareByCodes) on characters read by [aAt] and [bAt]; [encoded]
 * when the charset is not single-byte or a surrogate needs the encoding.
 */
private inline fun compareCharsBy(
    aLength: Int,
    bLength: Int,
    aAt: (Int) -> Char,
    bAt: (Int) -> Char,
    charset: Charset,
    encoded: () -> Int,
): Int {
    val codes = singleByteCodes(charset) ?: return encoded()
    val n = minOf(aLength, bLength)
    for (i in 0 until n) {
        val ca = aAt(i)
        val cb = bAt(i)
        if (ca != cb) {
            if (Character.isSurrogate(ca) || Character.isSurrogate(cb)) return encoded()
            val d = codes[ca.code] - codes[cb.code]
            if (d != 0) return d
        }
    }
    for (i in n until maxOf(aLength, bLength)) {
        if (Character.isSurrogate(if (aLength > n) aAt(i) else bAt(i))) return encoded()
    }
    return aLength - bLength
}

/** For each character, its byte in a charset that encodes every character as one byte, as an unsigned value. */
private val singleByteCodeTables = java.util.concurrent.ConcurrentHashMap<Charset, java.util.Optional<IntArray>>()

/** The last charset asked for, with its byte codes: a comparison does not hash the charset every time. */
private class CharsetCodes(
    val charset: Charset,
    val codes: IntArray?,
)

@Volatile
private var lastCharsetCodes: CharsetCodes? = null

/** The byte codes of [charset] by character, or null when the charset is not single-byte. */
private fun singleByteCodes(charset: Charset): IntArray? {
    val last = lastCharsetCodes
    if (last != null && last.charset === charset) return last.codes
    val codes = singleByteCodeTable(charset)
    lastCharsetCodes = CharsetCodes(charset, codes)
    return codes
}

private fun singleByteCodeTable(charset: Charset): IntArray? =
    singleByteCodeTables
        .computeIfAbsent(charset) {
            val chars = StringBuilder(0x10000)
            for (c in 0 until 0x10000) if (!Character.isSurrogate(c.toChar())) chars.append(c.toChar())
            val text = chars.toString()
            // Encoded as String.toByteArray encodes it, unmappable characters included
            val bytes = text.toByteArray(it)
            if (bytes.size != text.length) {
                java.util.Optional.empty()
            } else {
                val codes = IntArray(0x10000)
                for (i in text.indices) codes[text[i].code] = bytes[i].toInt() and 0xFF
                java.util.Optional.of(codes)
            }
        }.orElse(null)

/**
 * The comparison of the two strings encoded with a single-byte charset and read back as ISO-8859-1, as
 * [StringValue.compare] does, from the byte code of each character; [SURROGATE_FOUND] when a string holds a surrogate.
 */
private fun compareByCodes(
    a: String,
    b: String,
    codes: IntArray,
): Int {
    // One pass. Equal characters have equal codes, also when they are surrogates: the encoded prefixes are then equal
    // and as long, so the first different character gives the result. A surrogate that differs, or one in the tail of
    // the longer string (it changes the encoded length), needs the encoding
    val n = minOf(a.length, b.length)
    for (i in 0 until n) {
        val ca = a[i]
        val cb = b[i]
        if (ca != cb) {
            if (Character.isSurrogate(ca) || Character.isSurrogate(cb)) return SURROGATE_FOUND
            val d = codes[ca.code] - codes[cb.code]
            if (d != 0) return d
        }
    }
    val longer = if (a.length > n) a else b
    for (i in n until longer.length) if (Character.isSurrogate(longer[i])) return SURROGATE_FOUND
    return a.length - b.length
}
