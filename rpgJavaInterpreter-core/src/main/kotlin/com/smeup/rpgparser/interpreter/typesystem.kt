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

import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.parsing.ast.*
import com.smeup.rpgparser.parsing.parsetreetoast.DateFormat
import com.smeup.rpgparser.parsing.parsetreetoast.RpgType
import com.smeup.rpgparser.parsing.parsetreetoast.error
import com.smeup.rpgparser.parsing.parsetreetoast.todo
import com.strumenta.kolasu.model.specificProcess
import kotlinx.serialization.Serializable
import java.math.BigDecimal
import java.math.RoundingMode
import kotlin.math.ceil
import kotlin.math.max

// Supported data types:
// * Character Format
// * Numeric Data Type
// * UCS-2 Format
// * Date Data Type
// * Time Data Type
// * Timestamp Data Type
// * Object Data Type
// * Basing Pointer Data Type
// * Procedure Pointer Data Type

@Serializable
sealed class Type {
    open fun numberOfElements(): Int = 1

    open fun elementSize(): Int = size

    open fun canBeAssigned(value: Value): Boolean = value.assignableTo(this)

    open fun canBeAssigned(type: Type): Boolean = this == type

    abstract val size: Int

    fun toArray(nElements: Int) = ArrayType(this, nElements)

    fun isArray() = this is ArrayType

    open fun asArray(): ArrayType = throw IllegalStateException("Not an ArrayType")

    open fun hasVariableSize() = false

    open fun isNumeric() = false
}

@Serializable
object FigurativeType : Type() {
    override val size: Int
        get() = 0

    override fun canBeAssigned(value: Value): Boolean = true
}

@Serializable
object RecordFormatType : Type() {
    override val size: Int
        get() = 0

    override fun canBeAssigned(value: Value) = value is BlanksValue

    override fun toString(): String = "RecordFormatType"
}

@Serializable
object KListType : Type() {
    override val size: Int
        get() = 0

    override fun canBeAssigned(value: Value): Boolean = false
}

/**
 * Represents a data structure with a qualification state, extending the `Type` class.
 *
 * `QualifiedDataStructure` is a sealed class that serves as a base for data structures
 * which may or may not be qualified. Subclasses of this sealed class must provide an
 * implementation of the `isQualified` property to indicate whether the data structure is qualified.
 *
 * For now, a data structure is qualified when has:
 * - `QUALIFIED` keyword;
 * - `LIKEDS` keyword, even if the parent data structure is not qualified
 *    See https://www.ibm.com/docs/en/i/7.4?topic=keywords-likedsdata-structure-name.
 *
 * @property isQualified a boolean property that indicates if the data structure is qualified
 */
@Serializable
sealed class AbstractDataStructureType : Type() {
    abstract val isQualified: Boolean
}

@Serializable
data class DataStructureType(
    var fields: List<FieldType>,
    val elementSize: Int,
    override val isQualified: Boolean = false,
) : AbstractDataStructureType() {
    override val size: Int
        get() = elementSize
}

/**
 * This type models a DS with OCCURS keyword
 * @param dataStructureType DS type
 * @param occurs Occurrences number
 * */
@Serializable
data class OccurableDataStructureType(
    val dataStructureType: DataStructureType,
    val occurs: Int,
    override val isQualified: Boolean = false,
) : AbstractDataStructureType() {
    override val size: Int
        get() = dataStructureType.size
}

@Serializable
data class StringType(
    val length: Int,
    val varying: Boolean = false,
) : Type() {
    override val size: Int
        get() = if (varying) length + 2 else length // varying type get 2 additional bytes containing the size of the data

    /**
     * Creates an instance of StringType in according to [FeatureFlag.UnlimitedStringTypeFlag]
     * */
    internal companion object {
        internal fun createInstance(
            length: Int,
            varying: Boolean = false,
        ): Type =
            MainExecutionContext.getSystemInterface()?.let {
                it.getFeaturesFactory().createStringType {
                    StringType(length = length, varying = varying)
                }
            } ?: StringType(length = length, varying = varying)
    }

    override fun hasVariableSize(): Boolean = varying
}

@Serializable
object UnlimitedStringType : Type() {
    override val size: Int
        get() = -1
}

@Serializable
object BooleanType : Type() {
    override val size: Int
        get() = 1

    override fun toString() = this.javaClass.simpleName
}

@Serializable
object HiValType : Type() {
    override val size: Int
        get() = throw IllegalStateException("Has variable size")

    override fun hasVariableSize() = true

    override fun isNumeric() = true
}

@Serializable
object LowValType : Type() {
    override val size: Int
        get() = throw IllegalStateException("Has variable size")

    override fun hasVariableSize() = true

    override fun isNumeric() = true
}

@Serializable
object StartValType : Type() {
    override val size: Int
        get() = throw IllegalStateException("Has variable size")

    override fun hasVariableSize() = true

    override fun isNumeric() = false
}

@Serializable
object EndValType : Type() {
    override val size: Int
        get() = throw IllegalStateException("Has variable size")

    override fun hasVariableSize() = true

    override fun isNumeric() = false
}

@Serializable
object TimeStampType : Type() {
    override val size: Int
        get() = 26
}

/**
 * @param format between MDY, DMY, YMD, JUL, ISO, USA, EUR, and JIS.
 *  See https://www.ibm.com/docs/en/i/7.5?topic=formats-date-data-type.
 */
@Serializable
data class DateType(
    val format: DateFormat,
) : Type() {
    override val size: Int
        get() =
            when (format) {
                DateFormat.ISO -> 10
                DateFormat.JUL -> 6
            }
}

/**
 * A CharacterType is basically very similar to an array of characters
 * and very similar to a string.
 */
@Serializable
data class CharacterType(
    val nChars: Int,
) : Type() {
    override val size: Int
        get() = nChars
}

infix fun Int.pow(exponent: Int): Long {
    require(exponent >= 0)
    return if (exponent == 0) {
        1
    } else {
        this * this.pow(exponent - 1)
    }
}

infix fun Long.log(base: Int): Double = (Math.log(this.toDouble()) / Math.log(base.toDouble()))

@Serializable
data class NumberType(
    val entireDigits: Int,
    val decimalDigits: Int,
    val rpgType: String? = "",
) : Type() {
    constructor(entireDigits: Int, decimalDigits: Int, rpgType: RpgType) : this(entireDigits, decimalDigits, rpgType.rpgType)

    init {
        if (rpgType == RpgType.INTEGER.rpgType || rpgType == RpgType.UNSIGNED.rpgType) {
            require(entireDigits <= MAX_INTEGER_DIGITS) {
                "Integer or Unsigned integer can have only length up to 20. Value specified: $this"
            }
            require(decimalDigits == INTEGER_DECIMAL_DIGITS)
        }
    }

    companion object {
        const val MAX_INTEGER_DIGITS = 20
        const val INTEGER_DECIMAL_DIGITS = 0
    }

    override val size: Int
        get() {
            return when (rpgType) {
                RpgType.PACKED.rpgType -> ceil((numberOfDigits + 1).toDouble() / 2.toFloat()).toInt()
                RpgType.INTEGER.rpgType, RpgType.UNSIGNED.rpgType -> {
                    when (entireDigits) {
                        in 1..3 -> 1
                        in 4..5 -> 2
                        in 6..10 -> 4
                        in 11..20 -> 8
                        else -> throw IllegalStateException("Only predefined length allowed for integer, signed or unsigned")
                    }
                }
                RpgType.BINARY.rpgType -> {
                    when (numberOfDigits) {
                        in 1..4 -> 2
                        in 5..9 -> 4
                        else -> throw IllegalStateException("Only predefined length allowed binary ")
                    }
                }
                else -> numberOfDigits
            }
        }

    val integer: Boolean
        get() = decimalDigits == INTEGER_DECIMAL_DIGITS
    val decimal: Boolean
        get() = !integer
    val numberOfDigits: Int
        get() = entireDigits + decimalDigits

    override fun canBeAssigned(type: Type): Boolean {
        if (type is NumberType) {
            return type.entireDigits <= this.entireDigits && type.decimalDigits <= this.decimalDigits
        } else {
            return false
        }
    }

    override fun isNumeric() = true
}

@Serializable
object PointerType : Type() {
    override val size: Int get() = 8

    override fun canBeAssigned(type: Type): Boolean =
        when (type) {
            is PointerType, is NumberType -> true
            else -> false
        }

    override fun isNumeric() = true
}

@Serializable
data class ArrayType(
    val element: Type,
    val nElements: Int,
    val compileTimeRecordsPerLine: Int? = null,
) : Type() {
    var ascend: Boolean? = null

    override val size: Int
        get() = element.size * nElements

    override fun numberOfElements(): Int = nElements

    override fun elementSize(): Int = element.size

    override fun asArray(): ArrayType = this

    fun compileTimeArray(): Boolean = compileTimeRecordsPerLine != null
}

/**
 * Type of a variable defined LIKE one of this type: LIKE takes the type of an element, never the dimension of the array.
 */
internal fun Type.withoutDimension(): Type = if (this is ArrayType) this.element else this

@Serializable
data class FieldType(
    val name: String,
    val type: Type,
)

/** The longest varying length character value of RPG. */
private const val MAX_VARYING_LENGTH = 16_773_104

fun Expression.type(): Type {
    return when (this) {
        is DataRefExpr -> {
            this.variable.referred!!.type
        }
        is StringLiteral -> {
            StringType(this.value.length, true) // TODO verify if varying has to be true or false here
        }
        is IntLiteral -> {
            NumberType(BigDecimal.valueOf(this.value).precision(), decimalDigits = 0)
        }
        is RealLiteral -> {
            NumberType(this.precision - this.value.scale(), this.value.scale())
        }
        is ArrayAccessExpr -> {
            val type = this.array.type().asArray()
            return type.element
        }
        is IndicatorExpr -> {
            return BooleanType
        }
        is GlobalIndicatorExpr -> {
            return ArrayType(BooleanType, 99)
        }
        is HiValExpr -> {
            return HiValType
        }
        is LowValExpr -> {
            return LowValType
        }
        is SubstExpr -> {
            return this.string.type()
        }
        // the result can be longer than the source: %REPLACE cuts its result to this size (jariko issue 1091)
        is ScanReplaceExpr -> {
            return StringType(MAX_VARYING_LENGTH, true)
        }
        // an unsigned number of 20 digits, as %EDITC and %LEN show it (verified on IBM i, jariko issue 1092)
        is CheckrExpr -> {
            return NumberType(20, decimalDigits = 0)
        }
        is UpperExpr -> {
            return this.value.type()
        }
        is LowerExpr -> {
            return this.value.type()
        }
        is SubarrExpr -> {
            return this.array.type()
        }
        is QualifiedAccessExpr -> {
            return this.field.referred!!.type
        }
        is OnRefExpr, is OffRefExpr -> return BooleanType
        is FigurativeConstantRef -> {
            FigurativeType
        }
        is PlusExpr -> {
            val leftType = this.left.type()
            val rightType = this.right.type()
            return when {
                leftType is NumberType && rightType is NumberType -> {
                    NumberType(max(leftType.entireDigits, rightType.entireDigits), max(leftType.decimalDigits, rightType.decimalDigits))
                }
                leftType is ArrayType && rightType is ArrayType -> {
                    leftType
                }
                // element by element (jariko issue 928)
                leftType is ArrayType -> leftType
                rightType is ArrayType -> rightType
                else -> TODO("We do not know the type of a sum of types $leftType and $rightType")
            }
        }
        is MinusExpr -> {
            val leftType = this.left.type()
            val rightType = this.right.type()
            if (leftType is NumberType && rightType is NumberType) {
                return NumberType(max(leftType.entireDigits, rightType.entireDigits), max(leftType.decimalDigits, rightType.decimalDigits))
            } else if (leftType is ArrayType || rightType is ArrayType) {
                // element by element (jariko issue 928)
                return leftType as? ArrayType ?: rightType
            } else {
                TODO("We do not know the type of a subtraction of types $leftType and $rightType")
            }
        }
        // insert is for LenExpr and FunctionCall
        is LenExpr -> {
            val size =
                when (this.value) {
                    // If len argument is a dataref, we have to evaluate it
                    // But is absolutely not clear why if the argument is a string of 1-9 chars the len expression type is 1
                    // while if is a string of 10-99 chars the len expression type is 2
                    // This way the tests don't fail but to me is not clear why
                    is DataRefExpr -> (this.value as DataRefExpr).size().toString().length
                    // else we need to find the dataref inside the expression
                    else -> {
                        var dataRefInsideExpr: DataRefExpr? = null
                        this.value.specificProcess(klass = DataRefExpr::class.java) {
                            dataRefInsideExpr = it
                        }
                        dataRefInsideExpr?.size()?.toString()?.length
                            ?: this.value.error(message = "I don't know how to calculate the length of this expression")
                    }
                }
            return NumberType(size, decimalDigits = 0)
        }
        is FunctionCall -> {
            if (this.parent is EvalStmt) {
                (this.parent as EvalStmt).target.type()
            } else {
                todo("Unable to establish FunctionCall '${this.function.name}' return type of which '${this.parent}'.")
            }
        }
        // in all cases the type is computed by analyzing the variables inside the expression
        else -> {
            // an arithmetic expression with an array operand is an array, element by element (jariko issue 928)
            arrayOperandType()?.let { return it }
            (this as? DecHalfAdjustExpr)?.resultType()?.let { return it }
            var size = 0L
            this.specificProcess(klass = DataRefExpr::class.java) {
                size += it.size().toString().length
            }
            if (size == 0L) error("Unable to establish type of expression '$this'.")
            return NumberType(size.toInt(), decimalDigits = 0)
        }
    }
}

/**
 * The type of a numeric expression as %EDITC and %EDITW edit it: the precision IBM i gives its result
 * (verified on IBM i, jariko issue 930). Product: digits and decimals of the operands added; sum and difference:
 * one integer digit more than the larger operand and its decimals; negation and %ABS: those of the operand;
 * a literal has at least one integer digit (0.5 is 1,1). An expression of literals only (product, negation, %ABS)
 * is computed at compile time: its integer digits are those of its value.
 * Other expressions (division included) keep [type].
 */
fun Expression.editedType(value: Value): Type {
    val type = numericPrecision() ?: return type()
    val literalsOnly = (this is MultExpr || this is NegationExpr || this is AbsExpr) && !hasDataRefs()
    if (!literalsOnly) return type
    val number =
        when (value) {
            is DecimalValue -> value.value
            is IntValue -> BigDecimal.valueOf(value.value)
            else -> return type
        }
    val integerDigits = max(1, number.abs().setScale(0, RoundingMode.DOWN).precision())
    return NumberType(integerDigits, type.decimalDigits)
}

private fun Expression.hasDataRefs(): Boolean {
    var found = false
    specificProcess(klass = DataRefExpr::class.java) { found = true }
    return found
}

/**
 * The precision IBM i gives a numeric expression (verified on IBM i, jariko issues 930 and 926), null when
 * it is not known here. See [editedType] for the rules.
 */
internal fun Expression.numericPrecision(): NumberType? =
    when (this) {
        is IntLiteral -> NumberType(max(1, BigDecimal.valueOf(value).abs().precision()), 0)
        is RealLiteral -> NumberType(max(1, precision - value.scale()), value.scale())
        is MultExpr -> {
            val l = left.numericPrecision()
            val r = right.numericPrecision()
            if (l == null || r == null) null else NumberType(l.entireDigits + r.entireDigits, l.decimalDigits + r.decimalDigits)
        }
        is PlusExpr -> sumPrecision(left, right)
        is MinusExpr -> sumPrecision(left, right)
        is NegationExpr -> value1.numericPrecision()
        is AbsExpr -> value.numericPrecision()
        is DataRefExpr -> (variable.referred?.type as? NumberType)
        is ArrayAccessExpr -> (array.type() as? ArrayType)?.element as? NumberType
        else -> null
    }

/**
 * %DECH gives a number with the digits and decimals asked for, which are literals or named constants (verified on
 * IBM i, jariko issue 1093).
 */
internal fun DecHalfAdjustExpr.resultType(): NumberType? {
    val digits = intDigits.constantValue() ?: return null
    val decimals = decDigits.constantValue() ?: return null
    return NumberType(digits - decimals, decimals)
}

private fun Expression.constantValue(): Int? {
    val literal = if (this is DataRefExpr) (variable.referred as? DataDefinition)?.initializationValue else this
    return (literal as? IntLiteral)?.value?.toInt()
}

private fun Expression.arrayOperandType(): ArrayType? =
    when (this) {
        is DataRefExpr -> variable.referred?.type as? ArrayType
        is MultExpr -> left.arrayOperandType() ?: right.arrayOperandType()
        is DivExpr -> left.arrayOperandType() ?: right.arrayOperandType()
        is PlusExpr -> left.arrayOperandType() ?: right.arrayOperandType()
        is MinusExpr -> left.arrayOperandType() ?: right.arrayOperandType()
        else -> null
    }

private fun sumPrecision(
    left: Expression,
    right: Expression,
): NumberType? {
    val l = left.numericPrecision() ?: return null
    val r = right.numericPrecision() ?: return null
    return NumberType(max(l.entireDigits, r.entireDigits) + 1, max(l.decimalDigits, r.decimalDigits))
}

fun baseType(type: Type): Type = if (type is ArrayType) type.element else type

/**
 * Integer (I) and unsigned (U) fields hold only their real byte range (3 digits = 1 byte ... 20 digits = 8 bytes),
 * verified on IBM i: a value beyond it raises status 00103. Other numeric types are limited by their digits only.
 */
fun NumberType.holdsIntegerPartOf(value: BigDecimal): Boolean {
    val kind = rpgType
    if (kind != RpgType.INTEGER.rpgType && kind != RpgType.UNSIGNED.rpgType) return true
    val bits = size * 8
    val magnitudeBits = value.toBigInteger().bitLength()
    return if (kind == RpgType.INTEGER.rpgType) magnitudeBits < bits else value.signum() >= 0 && magnitudeBits <= bits
}
