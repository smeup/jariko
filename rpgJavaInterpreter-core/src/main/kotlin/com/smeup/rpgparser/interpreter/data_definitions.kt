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
import com.smeup.rpgparser.parsing.ast.Expression
import com.smeup.rpgparser.parsing.ast.MuteAnnotation
import com.smeup.rpgparser.parsing.ast.MuteAnnotationResolved
import com.smeup.rpgparser.parsing.facade.MutesMap
import com.smeup.rpgparser.parsing.parsetreetoast.RpgType
import com.smeup.rpgparser.parsing.parsetreetoast.require
import com.smeup.rpgparser.parsing.parsetreetoast.toAst
import com.strumenta.kolasu.model.*
import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable
import kotlinx.serialization.Transient
import java.math.BigDecimal
import java.util.*

@Serializable
abstract class AbstractDataDefinition(
    @Transient override val name: String = "",
    @Transient open val type: Type = StringType(1, false),
    @Transient override val position: Position? = null,
    var muteAnnotations: MutableList<MuteAnnotation> = mutableListOf(),
    // annotated with "@Transient" because in some circumstances the compiled version behaviour
    // is wrong (fails Symbol Table value lookup by key)
    // it is not clear the reason, to reproduce follow these steps:
    // - remove @Transient
    // - recompile ./gradlew compileAllMutes
    // - launch unit test testMUTE16_01
    @Transient open val key: Int = MainExecutionContext.newId(),
    /**
     * true means this is a constant, default false
     * */
    @Transient open val const: Boolean = false,
    @Transient open val static: Boolean = false,
    @Transient open var basedOn: Expression? = null,
    /**
     * This scope. Default: got by current parsing entity
     * */
    val scope: Scope =
        run {
            val parsingProgramStack = MainExecutionContext.getParsingProgramStack()
            val parsingProgram =
                if (!parsingProgramStack.isEmpty()) {
                    parsingProgramStack.peek()
                } else {
                    null
                }
            val parsingFunction =
                parsingProgram?.let {
                    if (!it.parsingFunctionNameStack.isEmpty()) {
                        it.parsingFunctionNameStack.peek()
                    } else {
                        null
                    }
                }
            if (parsingFunction != null) {
                if (static) Scope.static(parsingFunction) else Scope.Local
            } else {
                Scope.Program
            }
        },
) : Node(position),
    Named {
    // Name used as key of the symbol tables: computed once instead of at every assignment
    @Transient
    private var upperCaseNameCache: String? = null

    internal val upperCaseName: String
        get() = upperCaseNameCache ?: name.uppercase().also { upperCaseNameCache = it }

    fun numberOfElements() = type.numberOfElements()

    open fun elementSize() = type.elementSize()

    fun accept(
        mutes: MutesMap,
        start: Int,
        end: Int,
    ): MutableList<MuteAnnotationResolved> {
        // List of mutes successfully attached to the  definition
        val mutesAttached = mutableListOf<MuteAnnotationResolved>()
        // Extracts the annotation declared before the statement
        // Note the second expression evaluate an annotation in the
        // very last line
        val muteToProcess =
            mutes.filterKeys {
                // TODO CodeReview: we could perhaps refactor this as
                // fun MutesMap.relevantForPosition(position: Position, end: Int) = this.filterKeys {
                //    it < position.start.line || position.start.line == (end - 1)
                // }
                // however the code is not super clear to me: why is not using >= end - 1?
                // why is using end but not start?
                it < this.position!!.start.line || this.position!!.start.line == (end - 1)
            }

        muteToProcess.forEach { (line, mute) ->
            this.muteAnnotations.add(
                mute.toAst(
                    // TODO CodeReview: we could add unit tests to verify we set the correct position for mutes
                    position = pos(line, this.position!!.start.column, line, this.position!!.end.column),
                ),
            )
            mutesAttached.add(MuteAnnotationResolved(line, this.position!!.start.line))
        }

        return mutesAttached
    }

    open fun isArray(): Boolean = type is ArrayType

    fun canBeAssigned(value: Value): Boolean = type.canBeAssigned(value)
}

enum class ParamOption(
    val keyword: String,
) {
    NoPass("*NOPASS"),
    ;

    companion object {
        fun getByKeyword(keyword: String): ParamOption =
            entries.first {
                it.keyword == keyword
            }
    }
}

/**
 * PREFIX node
 * */
@Serializable
data class Prefix(
    internal val prefix: String,
    private val numCharsReplaced: Int?,
) {
    /**
     * Apply replacement rules and returns value converted
     * @param value Value to convert
     * */
    fun applyReplacementRules(value: String): String =
        when (numCharsReplaced) {
            null -> "$prefix$value"
            else -> "$prefix${value.substring(numCharsReplaced)}"
        }
}

enum class FileType(
    val keyword: String?,
) {
    DB(null),
    VIDEO("C"),
    PRINTER(null),
    ;

    companion object {
        // see https://www.ibm.com/docs/sl/i/7.3?topic=statement-position-17-file-type
        fun getByKeyword(keyword: String): FileType =
            entries.firstOrNull {
                it.keyword == keyword
            } ?: DB
    }
}

@Serializable
data class FileDefinition(
    override val name: String,
    override val position: Position?,
    val prefix: Prefix?,
    val justExtName: Boolean,
    val fileType: FileType,
) : Node(position),
    Named {
    companion object {
        operator fun invoke(
            name: String,
            position: Position? = null,
            prefix: Prefix? = null,
            justExtName: Boolean = false,
            fileType: FileType = FileType.DB,
        ): FileDefinition = FileDefinition(name.uppercase(), position, prefix, justExtName, fileType)
    }

    var internalFormatName: String? = null
        set(value) {
            field = value?.uppercase(Locale.getDefault())
        }

    /** Name of the DS declared via this F-spec's `INFDS(dsName)` keyword, or null when not
     *  declared. Resolved to an actual [DataDefinition] once, at [DBFileMap.add] time - see
     *  [EnrichedDBFile.infdsDataDefinition]. */
    var infdsName: String? = null
        set(value) {
            field = value?.uppercase(Locale.getDefault())
        }

    private var fieldNameToDataDefinitionName = mutableMapOf<String, String>()
    private var dataDefinitionNameToFieldName = mutableMapOf<String, String>()

    fun createDbFieldDataDefinitionRelation(
        dbFieldName: String,
        dataDefinitionName: String,
    ) {
        fieldNameToDataDefinitionName[dbFieldName] = dataDefinitionName
        dataDefinitionNameToFieldName[dataDefinitionName] = dbFieldName
    }

    fun getDataDefinitionName(dbFieldName: String) = fieldNameToDataDefinitionName[dbFieldName]

    fun getDbFieldName(dataDefinitionName: String) = dataDefinitionNameToFieldName[dataDefinitionName]

    /** The names of the record fields: those of the data definitions and those in the database (with a prefix, they differ). */
    fun dataDefinitionNames(): Set<String> = fieldNameToDataDefinitionName.keys + fieldNameToDataDefinitionName.values
}

@Serializable
data class DataDefinition(
    override val name: String,
    @SerialName(value = "dataDefType") override var type: Type,
    /***
     * The fields associated with the data definition.
     * This property is used to define the fields of the data structure.
     * After initialization if you want to change the fields, use the newFields property.
     * @see newFields
     */
    var fields: List<FieldDefinition> = emptyList(),
    val initializationValue: Expression? = null,
    val inz: Boolean = false,
    override val position: Position? = null,
    override var const: Boolean = false,
    var paramPassedBy: ParamPassedBy = ParamPassedBy.Reference,
    var paramOptions: List<ParamOption> = mutableListOf(),
    @Transient var defaultValue: Value? = null,
    override var basedOn: Expression? = null,
    override val static: Boolean = false,
    val fromFile: Boolean = false,
    /** True for `LIKEDS(...) INZ`: subfields start from the default of their type, not from the INZ values of the model */
    val ignoreFieldValues: Boolean = false,
) : AbstractDataDefinition(
        name = name,
        type = type,
        position = position,
        basedOn = basedOn,
        const = const,
        static = static,
    ) {
    override fun isArray() = type is ArrayType

    fun isCompileTimeArray() = type is ArrayType && (type as ArrayType).compileTimeArray()

    init {
        this.require(name.trim().isNotEmpty(), { "name cannot be empty" })
    }

    // If you want to change visibility of this property, decorate as @Derived

    /**
     * A list of fields associated with the data definition.
     * When this property is updated, it also updates the `fields` property
     * and rebuilds the `fieldsByName` map to ensure consistency.
     */
    @Transient
    internal var newFields: List<FieldDefinition> = fields
        set(value) {
            fields = value
            fieldsByName = fields.associateBy { it.name.uppercase() }
        }

    @Transient
    internal var fieldsByName: Map<String, FieldDefinition> = fields.associateBy { it.name.uppercase() }

    @Deprecated("The start offset should be calculated before defining the FieldDefinition")
    fun startOffset(fieldDefinition: FieldDefinition): Int {
        var start = 0
        for (f in fields) {
            if (f == fieldDefinition) {
                require(start >= 0)
                return start
            }
            start += f.elementSize()
        }
        throw IllegalArgumentException("Unknown field $fieldDefinition")
    }

    @Deprecated("The end offset should be calculated before defining the FieldDefinition")
    fun endOffset(fieldDefinition: FieldDefinition): Int = (startOffset(fieldDefinition) + fieldDefinition.elementSize())

    fun getFieldByName(fieldName: String): FieldDefinition =
        this.fields.find {
            it.name == fieldName
        } ?: throw java.lang.IllegalArgumentException("Field not found $fieldName")

    // I had to reimplement this method because of this error:
    //    java.lang.StackOverflowError
    //       at com.smeup.rpgparser.interpreter.DataStructureType.hashCode(typesystem.kt)
    //       at com.smeup.rpgparser.interpreter.DataDefinition.hashCode(data_definitions.kt)
    //       at com.smeup.rpgparser.interpreter.FieldDefinition.hashCode(data_definitions.kt)
    //       on parseMUTE12_01_runtime, parseMUTE12_02_runtime, parseSTRUCT_05 and parseSTRUCT_07 arose
    // when enabled the standard symbol table
    // TODO("Require investigation")
    override fun hashCode() = name.hashCode()

    override fun equals(other: Any?) = other?.let { this.name == (other as AbstractDataDefinition).name } ?: false
}

/** Bytes of the length that a varying field keeps before its data inside a data structure (as on IBM i). */
internal const val VARYING_LENGTH_BYTES = 2
private const val BLANK_HEADER = 0x2020

/** True if a varying field of this type keeps its length in the two bytes before its data inside a data structure. */
internal fun StringType.hasLengthPrefix() = varying && length <= 0xFFFF

/**
 * The content of a varying field as the data structure stores it: the length of the value in two bytes (big endian),
 * followed by the value. Without the length an empty value could not be told from one blank, nor a value of blanks
 * from a shorter one (verified on IBM i, jariko issue 971). The rest of the field is left to the caller.
 */
internal fun StringType.toLengthPrefixed(value: String): StringValue {
    val data = if (value.length > length) value.substring(0, length) else value
    val n = data.length
    val sb = StringBuilder(VARYING_LENGTH_BYTES + n)
    sb.append((n shr 8).toChar()).append((n and 0xFF).toChar()).append(data)
    return StringValue(sb.toString())
}

/**
 * The length that [toLengthPrefixed] stored in [header], the two bytes before the data. -1 when they are not a length
 * this field can have: a data structure that was never given a value for this field (it holds blanks, or bytes that
 * come from the outside), for which the caller keeps its former reading.
 */
internal fun StringType.storedLength(header: String): Int {
    val high = header[0].code
    val low = header[1].code
    if (high > 0xFF || low > 0xFF) return -1
    val n = (high shl 8) or low
    // two blanks are a data structure never given a value, not the length 8224
    return if (n <= length && n != BLANK_HEADER) n else -1
}

fun Type.toDataStructureValue(value: Value): StringValue {
    when (this) {
        // case numeric
        is NumberType -> {
            if (this.rpgType == RpgType.ZONED.rpgType) {
                val s = encodeToZoned(value.asDecimal().value, this.numberOfDigits, this.decimalDigits)
                val fitted = s.padStart(this.numberOfDigits, '0')
                return StringValue(fitted)
            }
            // Packed
            if (this.rpgType == RpgType.PACKED.rpgType || this.rpgType == "") {
                // Transform the numeric to an encoded string
                val encoded = encodeToPacked(value.asDecimal().value, this.numberOfDigits, this.decimalDigits)
                // adjust the size to fit the target field
                val fitted = encoded.padEnd(this.size)
                return StringValue(fitted)
            }
            if (this.rpgType == RpgType.INTEGER.rpgType) {
                // Transform the integer to an encoded string
                val encoded = encodeInteger(value.asDecimal().value, this.size)
                val fitted = encoded.padEnd(this.size)
                return StringValue(fitted)
            }
            if (this.rpgType == RpgType.UNSIGNED.rpgType) {
                // Transform the unsigned to an encoded string
                val encoded = encodeUnsigned(value.asDecimal().value, this.size)
                val fitted = encoded.padEnd(this.size)
                return StringValue(fitted)
            }
            // To date only 2 and 4 bytes are supported
            if (this.rpgType == RpgType.BINARY.rpgType) {
                // Transform the numeric to an encoded string
                val len =
                    when (this.numberOfDigits) {
                        in 1..4 -> 2
                        in 5..9 -> 4
                        else -> 8
                    }
                // the binary holds the value without the decimal point
                val encoded = encodeBinary(value.asDecimal().value.movePointRight(this.decimalDigits), len)
                // adjust the size to fit the target field
                val fitted = encoded.padEnd(this.size)
                return StringValue(fitted)
            }
            TODO("Not implemented $this")
        }
        is StringType -> {
            if (this.hasLengthPrefix()) return this.toLengthPrefixed(value.asString().value)
            return StringValue(value.asString().value)
        }
        is UnlimitedStringType -> {
            return StringValue(value.asString().value)
        }
        is ArrayType -> {
            val sb = StringBuilder()
            when (value) {
                is ArrayValue ->
                    value.elements().forEach {
                        val stored = this.element.toDataStructureValue(it).value
                        // a varying element is shorter than its slot: the next one starts after the whole slot
                        val varyingElement = this.element is StringType && this.element.hasLengthPrefix()
                        sb.append(if (varyingElement) stored.padEnd(this.element.size) else stored)
                    }
                is IntValue -> sb.append(this.element.toDataStructureValue(value).value)
            }

            return StringValue(sb.toString())
        }
        is CharacterType -> {
            val sb = StringBuilder()
            (value as StringValue).value.forEach {
                sb.append(it)
            }
            return StringValue(sb.toString())
        }
        is BooleanType -> {
            if ((value as BooleanValue).value) {
                return StringValue("1")
            }
            return StringValue("0")
        }
        is DataStructureType -> {
            return when (value) {
                is DataStructValue -> value.asString()
                else -> TODO("Not implemented")
            }
        }
        is RecordFormatType -> return StringValue.blank(this.size)
        else -> TODO("Conversion to data struct value not implemented for $this")
    }
}

@Serializable
data class FieldDefinition(
    override val name: String,
    @SerialName("fieldDefType") override val type: Type,
    val explicitStartOffset: Int? = null,
    val explicitEndOffset: Int? = null,
    val calculatedStartOffset: Int? = null,
    val calculatedEndOffset: Int? = null,
    // In case of using LIKEDS we reuse a FieldDefinition, but specifying a different
    // container. We basically duplicate it
    @property:Link
    @Transient var overriddenContainer: DataDefinition? = null,
    val initializationValue: Expression? = null,
    val descend: Boolean = false,
    override val position: Position? = null,
    // true when the FieldDefinition contains a DIM keyword on its line
    val declaredArrayInLineOnThisField: Int? = null,
    override val const: Boolean = false,
    // I moved here for more readability when we need to evaluate the state of FieldDefinition
    internal var overlayTarget: String? = null,
) : AbstractDataDefinition(name = name, type = type, position = position, const = const) {
    // INZ without a value: zoned and packed arrays have no initializationValue for it.
    // Not in the constructor, which is part of the client API
    internal var inzWithoutValue: Boolean = false

    init {
        require((explicitStartOffset != null) != (calculatedStartOffset != null)) {
            "Field $name should have either an explicit start offset ($explicitStartOffset) or a calculated one ($calculatedStartOffset)"
        }
        require((explicitEndOffset != null) != (calculatedEndOffset != null)) {
            "Field $name should have either an explicit end offset ($explicitEndOffset) or a calculated one ($calculatedEndOffset)"
        }
    }

    // true when the FieldDefinition contains a DIM keyword on its line
    // or when the field is overlaying on an a field which has the DIM keyword
    val declaredArrayInLine: Int?
        get() = declaredArrayInLineOnThisField ?: (overlayingOn as? FieldDefinition)?.declaredArrayInLine

    val size: Int = type.size

    @property:Link
    @Transient var overlayingOn: AbstractDataDefinition? = null

    // when they are arrays, how many bytes should we skip into the DS to find the next element?
    // normally it would be the same size as an element of the DS, however if they are declared
    // as on overlay of a field with a DIM keyword, then we should use the size of an element
    // of such field
    val stepSize: Int
        get() {
            return if (declaredArrayInLineOnThisField != null) {
                elementSize()
            } else {
                (overlayingOn as? FieldDefinition)?.stepSize ?: elementSize()
            }
        }

    override fun elementSize(): Int =
        when {
            container.type is ArrayType -> {
                super.elementSize()
            }
            this.declaredArrayInLine != null -> {
                super.elementSize()
            }
            else -> {
                size
            }
        }

    fun isCompileTimeArray() = type is ArrayType && type.compileTimeArray()

    /**
     * True if this field overlays [other], directly or through other overlaying fields
     */
    fun isOverlayingOn(other: FieldDefinition): Boolean =
        generateSequence(overlayingOn as? FieldDefinition) { it.overlayingOn as? FieldDefinition }.any { it.name == other.name }

    fun toDataStructureValue(value: Value) = type.toDataStructureValue(value)

    /**
     * The fields used through LIKEDS cannot be used unqualified
     */
    fun canBeUsedUnqualified() = this.overriddenContainer == null

    @Derived
    val container
        get() =
            overriddenContainer
                ?: this.parent as? DataDefinition
                ?: throw IllegalStateException(
                    "Parent of field ${this.name} was expected to be a DataDefinition, instead it is ${this.parent} (${this.parent?.javaClass})",
                )

    /**
     * The start offset is zero based, while in RPG code you could find explicit one-based offsets.
     *
     * For example:
     * 0002.00 DCURTIMSTP        DS
     * 0003.00 DCURTIMDATE               1      8S 0
     *
     * In this case CURTIMDATE will have startOffset 0.
     */
    val startOffset: Int
        get() {
            if (explicitStartOffset != null) {
                return explicitStartOffset
            }
            if (calculatedStartOffset != null) {
                return calculatedStartOffset
            }
            return container.startOffset(this)
        }

    /**
     * The end offset is non-inclusive if considered zero based, or inclusive if considered one based.
     *
     * For example:
     * 0002.00 DCURTIMSTP        DS
     * 0003.00 DCURTIMDATE               1      8S 0
     *
     * In this case CURTIMDATE will have endOffset 8.
     *
     * In the case of an array endOffset indicates the end of the first element.
     */
    val endOffset: Int
        get() {
            if (explicitEndOffset != null) {
                return explicitEndOffset
            }
            if (calculatedEndOffset != null) {
                return calculatedEndOffset
            }
            return container.endOffset(this)
        }

    val offsets: Pair<Int, Int>
        get() = Pair(startOffset, endOffset)
}

// Positions 64 through 68 specify the length of the result field. This entry is optional, but can be used to define a
// numeric or character field not defined elsewhere in the program. These definitions of the field entries are allowed
// if the result field contains a field name. Other data types must be defined on the definition specification or on the
// calculation specification using the *LIKE DEFINE operation.

@Serializable
class InStatementDataDefinition(
    override val name: String,
    @SerialName(value = "inStatDataDefType") override val type: Type,
    override val position: Position? = null,
    val initializationValue: Expression? = null,
    override val const: Boolean = false,
) : AbstractDataDefinition(name = name, type = type, position = position, const = const) {
    override fun toString(): String = "InStatementDataDefinition name=$name, type=$type, position=$position"

    // TODO("Require investigation")
    override fun hashCode() = name.hashCode()

    override fun equals(other: Any?) = other?.let { this.name == (other as AbstractDataDefinition).name } ?: false
}

/**
 * Encoding/Decoding a binary value for a data structure
 */

fun encodeBinary(
    inValue: BigDecimal,
    size: Int,
): String {
    val buffer = ByteArray(size)
    val lsb = inValue.toInt()

    if (size == 1) {
        buffer[0] = (lsb and 0x0000FFFF).toByte()

        return buffer[0].toInt().toChar().toString()
    }

    if (size == 2) {
        buffer[0] = ((lsb shr 8) and 0x000000FF).toByte()
        buffer[1] = (lsb and 0x000000FF).toByte()

        return buffer[1].toInt().toChar().toString() + buffer[0].toInt().toChar().toString()
    }
    if (size == 4) {
        buffer[0] = ((lsb shr 24) and 0x0000FFFF).toByte()
        buffer[1] = ((lsb shr 16) and 0x0000FFFF).toByte()
        buffer[2] = ((lsb shr 8) and 0x0000FFFF).toByte()
        buffer[3] = (lsb and 0x0000FFFF).toByte()

        return buffer[3].toInt().toChar().toString() + buffer[2].toInt().toChar().toString() +
            buffer[1]
                .toInt()
                .toChar()
                .toString() + buffer[0].toInt().toChar().toString()
    }
    if (size == 8) {
        val llsb = inValue.toLong()
        buffer[0] = ((llsb shr 56) and 0x0000FFFF).toByte()
        buffer[1] = ((llsb shr 48) and 0x0000FFFF).toByte()
        buffer[2] = ((llsb shr 40) and 0x0000FFFF).toByte()
        buffer[3] = ((llsb shr 32) and 0x0000FFFF).toByte()
        buffer[4] = ((llsb shr 24) and 0x0000FFFF).toByte()
        buffer[5] = ((llsb shr 16) and 0x0000FFFF).toByte()
        buffer[6] = ((llsb shr 8) and 0x0000FFFF).toByte()
        buffer[7] = (llsb and 0x0000FFFF).toByte()

        return buffer[7].toInt().toChar().toString() + buffer[6].toInt().toChar().toString() +
            buffer[5]
                .toInt()
                .toChar()
                .toString() + buffer[4].toInt().toChar().toString() +
            buffer[3].toInt().toChar().toString() + buffer[2].toInt().toChar().toString() + buffer[1].toInt().toChar().toString() +
            buffer[0]
                .toInt()
                .toChar()
                .toString()
    }
    TODO("encode binary for $size not implemented")
}

fun encodeInteger(
    inValue: BigDecimal,
    size: Int,
): String = encodeBinary(inValue, size)

fun encodeUnsigned(
    inValue: BigDecimal,
    size: Int,
): String = encodeBinary(inValue, size)

fun decodeBinary(
    value: String,
    size: Int,
): BigDecimal {
    if (size == 1) {
        var number: Long = 0x0000000
        if (value[0].code and 0x0010 != 0) {
            number = 0x00000000
        }
        number += (value[0].code and 0x00FF)
        return BigDecimal(number.toInt().toString())
    }

    if (size == 2) {
        var number: Long = 0x0000000
        if (value[1].code and 0x8000 != 0) {
            number = 0xFFFF0000
        }
        number += (value[0].code and 0x00FF) + ((value[1].code and 0x00FF) shl 8)
        return BigDecimal(number.toInt().toString())
    }

    if (size == 4) {
        val number =
            (value[0].code.toLong() and 0x00FF) +
                ((value[1].code.toLong() and 0x00FF) shl 8) +
                ((value[2].code.toLong() and 0x00FF) shl 16) +
                ((value[3].code.toLong() and 0x00FF) shl 24)

        return BigDecimal(number.toInt().toString())
    }
    if (size == 8) {
        val number =
            (value[0].code.toLong() and 0x00FF) +
                ((value[1].code.toLong() and 0x00FF) shl 8) +
                ((value[2].code.toLong() and 0x00FF) shl 16) +
                ((value[3].code.toLong() and 0x00FF) shl 24) +
                ((value[4].code.toLong() and 0x00FF) shl 32) +
                ((value[5].code.toLong() and 0x00FF) shl 40) +
                ((value[6].code.toLong() and 0x00FF) shl 48) +
                ((value[7].code.toLong() and 0x00FF) shl 56)

        return BigDecimal(number.toInt().toString())
    }
    TODO("decode binary for $size not implemented")
}

fun decodeInteger(
    value: String,
    size: Int,
): BigDecimal {
    if (size == 1) {
        var number = 0x0000000
        number += (value[0].code.toByte())
        return BigDecimal(number.toString())
    }

    if (size == 2) {
        var number: Long = 0x0000000
        if (value[1].code and 0x8000 != 0) {
            number = 0xFFFF0000
        }
        number += (value[0].code and 0x00FF) + ((value[1].code and 0x00FF) shl 8)
        return BigDecimal(number.toInt().toString())
    }
    if (size == 4) {
        val number =
            (value[0].code.toLong() and 0x00FF) +
                ((value[1].code.toLong() and 0x00FF) shl 8) +
                ((value[2].code.toLong() and 0x00FF) shl 16) +
                ((value[3].code.toLong() and 0x00FF) shl 24)

        return BigDecimal(number.toInt().toString())
    }
    if (size == 8) {
        val number =
            (value[0].code.toLong() and 0x00FF) +
                ((value[1].code.toLong() and 0x00FF) shl 8) +
                ((value[2].code.toLong() and 0x00FF) shl 16) +
                ((value[3].code.toLong() and 0x00FF) shl 24) +
                ((value[4].code.toLong() and 0x00FF) shl 32) +
                ((value[5].code.toLong() and 0x00FF) shl 40) +
                ((value[6].code.toLong() and 0x00FF) shl 48) +
                ((value[7].code.toLong() and 0x00FF) shl 56)

        return BigDecimal(number.toString())
    }
    TODO("decode binary for $size not implemented")
}

fun decodeUnsigned(
    value: String,
    size: Int,
): BigDecimal {
    if (size == 1) {
        var number: Long = 0x0000000
        if (value[0].code and 0x0010 != 0) {
            number = 0x00000000
        }
        number += (value[0].code and 0x00FF)
        return BigDecimal(number.toInt().toString())
    }

    if (size == 2) {
        var number: Long = 0x0000000
        if (value[1].code and 0x1000 != 0) {
            number = 0xFFFF0000
        }
        number += (value[0].code and 0x00FF) + ((value[1].code and 0x00FF) shl 8)
        // make sure you count onlu 16 bits
        number = number and 0x0000FFFF
        return BigDecimal(number.toString())
    }
    if (size == 4) {
        val number =
            (value[0].code.toLong() and 0x00FF) +
                ((value[1].code.toLong() and 0x00FF) shl 8) +
                ((value[2].code.toLong() and 0x00FF) shl 16) +
                ((value[3].code.toLong() and 0x00FF) shl 24)

        return BigDecimal(number.toString())
    }
    if (size == 8) {
        val number =
            (value[0].code.toLong() and 0x00FF) +
                ((value[1].code.toLong() and 0x00FF) shl 8) +
                ((value[2].code.toLong() and 0x00FF) shl 16) +
                ((value[3].code.toLong() and 0x00FF) shl 24) +
                ((value[4].code.toLong() and 0x00FF) shl 32) +
                ((value[5].code.toLong() and 0x00FF) shl 40) +
                ((value[6].code.toLong() and 0x00FF) shl 48) +
                ((value[7].code.toLong() and 0x00FF) shl 56)

        return BigDecimal(java.lang.Long.toUnsignedString(number))
    }
    TODO("decode binary for $size not implemented")
}

/**
 * The last character of a negative zoned number that ends with [digit]: x'D0' to x'D9' on IBM i (verified there, jariko
 * issue 1115), that is `}` for 0 and `J` to `R` for 1 to 9 in Cp037, the code page of jariko.
 */
internal fun negativeZonedDigit(digit: Char): Char = if (digit == '0') '}' else digit + ('J' - '1')

/** What [signedZonedDigit] gives for a character that is not a digit with a sign. */
internal const val NOT_A_SIGNED_DIGIT = Int.MIN_VALUE

/**
 * The digit of [c], the last character of a zoned number, when it holds a sign: the digit for a positive one (`{` and
 * `A` to `I`, x'C0' to x'C9'), its `inv()` for a negative one (see [negativeZonedDigit]), so that 0 keeps its sign.
 * [NOT_A_SIGNED_DIGIT] for any other character, a plain digit included.
 */
internal fun signedZonedDigit(c: Char): Int =
    when (c) {
        '}' -> 0.inv()
        in 'J'..'R' -> (c - 'J' + 1).inv()
        '{' -> 0
        in 'A'..'I' -> c - 'A' + 1
        else -> NOT_A_SIGNED_DIGIT
    }

/**
 * Encode a zoned value for a data structure
 */
fun encodeToZoned(
    inValue: BigDecimal,
    digits: Int,
    scale: Int,
): String {
    // get just the digits from BigDecimal, "normalize" away sign, decimal place etc.
    val inChars = absoluteDigits(inValue, scale)
    // one buffer, already left padded with '0' to the number of digits (a longer value is not truncated)
    val out = CharArray(maxOf(inChars.length, digits)) { '0' }
    inChars.toCharArray(out, out.size - inChars.length)
    // the sign of a negative value is in the last digit
    if (inValue.signum() < 0) {
        out[out.size - 1] = negativeZonedDigit(out[out.size - 1])
    }
    return String(out)
}

private val POWERS_OF_TEN =
    LongArray(19).also { p ->
        p[0] = 1
        for (i in 1 until p.size) p[i] = p[i - 1] * 10
    }

/**
 * The digits of `inValue.abs().movePointRight(scale).toBigInteger()`, the value without sign and decimal point,
 * truncated. Computed on longs when the value fits in one, because the BigInteger form is slow.
 */
private fun absoluteDigits(
    inValue: BigDecimal,
    scale: Int,
): String {
    if (inValue.precision() <= 18) {
        val unscaled = inValue.unscaledValue().toLong()
        val shift = scale - inValue.scale()
        val digits: Long? =
            when {
                shift == 0 -> unscaled
                shift in 1..18 -> {
                    val max = Long.MAX_VALUE / POWERS_OF_TEN[shift]
                    if (unscaled in -max..max) unscaled * POWERS_OF_TEN[shift] else null
                }
                shift in -18..-1 -> unscaled / POWERS_OF_TEN[-shift]
                shift < -18 -> 0L
                else -> null
            }
        if (digits != null) return (if (digits < 0) -digits else digits).toString()
    }
    return inValue
        .abs()
        .movePointRight(scale)
        .toBigInteger()
        .toString()
}

/** Every byte of a zoned number has a digit, and the zone of the last one is a sign, A to F. */
internal fun isZonedData(value: String): Boolean {
    if (value.isEmpty()) return false
    // the usual value, only digits, needs no look at the bytes: this runs at every read of a subfield
    var i = 0
    while (i < value.length && value[i] in '0'..'9') i++
    if (i == value.length) return true
    while (i < value.length) {
        if (value[i].ebcdicByte() and 0x0F > 9) return false
        i++
    }
    return value.last().ebcdicByte() >= 0xA0
}

/**
 * As jariko keeps it, a character for each byte: digits in all the half bytes but the last, which is a sign, A to F.
 * With an even number of digits the first half byte is not used, and IBM i does not look at it.
 */
internal fun isPackedData(
    value: String,
    digits: Int,
): Boolean {
    for (i in value.indices) {
        val code = value[i].code
        val unused = i == 0 && digits % 2 == 0
        if (code > 0xFF || (!unused && code shr 4 > 9)) return false
        val low = code and 0x0F
        if (if (i == value.lastIndex) low < 0xA else low > 9) return false
    }
    return value.isNotEmpty()
}

fun decodeFromZoned(
    value: String,
    digits: Int,
    scale: Int,
): BigDecimal {
    val builder = StringBuilder()

    value.forEachIndexed { i, it ->
        when {
            it.isDigit() -> builder.append(it)
            else -> {
                val signed = if (i == value.length - 1) signedZonedDigit(it) else NOT_A_SIGNED_DIGIT
                if (it.code == 0) {
                    builder.append('0')
                } else if (signed >= 0) {
                    builder.append('0' + signed)
                } else if (signed != NOT_A_SIGNED_DIGIT) {
                    builder.insert(0, '-')
                    builder.append('0' + signed.inv())
                } else if ((i < value.length - 1 && it != '-') || it.ebcdicByte() >= 0xA0) {
                    // Before the last byte only the digit counts. The last one may have any sign zone, A to F: D is
                    // negative, as B in a packed field, and the others are positive (verified on IBM i). A '-' is left out: a
                    // negative number kept as text must not be read as positive
                    val byte = it.ebcdicByte()
                    if (i == value.length - 1 && (byte shr 4 == 0x0B || byte shr 4 == 0x0D)) builder.insert(0, '-')
                    builder.append('0' + (byte and 0x0F))
                } else {
                    builder.insert(0, '-')
                    builder.append((it.code - 0x0049 + 0x0030).toChar())
                }
            }
        }
    }
    if (scale != 0) {
        // a value with fewer digits than decimals, as one with leading blanks
        val sign = if (builder.startsWith("-")) 1 else 0
        while (builder.length - sign < scale) builder.insert(sign, '0')
        builder.insert(builder.length - scale, ".")
    }

    return BigDecimal(builder.toString())
}

/**
 * Encoding/Decoding a numeric value for a data structure
 */
fun encodeToPacked(
    inValue: BigDecimal,
    digits: Int,
    scale: Int,
): String {
    // get just the digits from BigDecimal, "normalize" away sign, decimal place etc.
    // A packed field holds its digits right-aligned, with zero nibbles on the left: the value is encoded on all the
    // digits of the field (plus one when their number is even, so that digits and sign nibble fill whole bytes).
    // The encoded value has then always the size of the field and needs no padding, which could be mistaken
    // for part of the value.
    val inChars = absoluteDigits(inValue, scale).padStart(if (digits % 2 == 0) digits + 1 else digits, '0').toCharArray()
    val buffer = IntArray(inChars.size / 2 + 1)

    // read the sign
    val sign = inValue.signum()

    var offset = 0
    var inPosition = 0
    var firstNibble: Int
    var secondNibble: Int

    // place all the digits except last one
    while (inPosition < inChars.size - 1) {
        firstNibble = ((inChars[inPosition++].code) and 0x000F) shl 4
        secondNibble = (inChars[inPosition++].code) and 0x000F
        buffer[offset++] = (firstNibble + secondNibble)
    }

    // place last digit and sign nibble
    firstNibble =
        if (inPosition == inChars.size) {
            0x00F0
        } else {
            (inChars[inChars.size - 1].code) and 0x000F shl 4
        }
    if (sign != -1) {
        buffer[offset] = (firstNibble + 0x000F)
    } else {
        buffer[offset] = (firstNibble + 0x000D)
    }

    return String(CharArray(buffer.size) { buffer[it].toChar() })
}

fun decodeFromPacked(
    value: String,
    digits: Int,
    scale: Int,
): BigDecimal {
    val buffer = IntArray(value.length)
    for (i in value.indices) {
        buffer[i] = value[i].code
    }

    val sign = StringBuilder()
    val number = StringBuilder()
    var nibble = (buffer[buffer.size - 1] and 0x0F)
    if (nibble == 0x0B || nibble == 0x0D) {
        sign.append("-")
    }

    var offset = 0
    while (offset < (buffer.size - 1)) {
        nibble = (buffer[offset] and 0xFF).ushr(4)
        number.append((nibble or 0x30).toChar())
        nibble = buffer[offset] and 0x0F or 0x30
        number.append((nibble or 0x30).toChar())

        offset++
    }

    // read last digit
    nibble = (buffer[offset] and 0xFF).ushr(4)
    if (nibble <= 9) {
        number.append((nibble or 0x30).toChar())
    }
    // If extracted number is less than the scale it means the value has to be prepended with 0 to match the scale
    // E.g. we extracted 10000 with a scale 6 -> encoded value was 0.010000
    if (scale > number.length) {
        val delta = scale - number.length
        number.insert(0, "0".repeat(delta))
    }

    // Position decimal mark depending on the scale if needed
    if (scale > 0 && number.toString() != "0") {
        number.insert(number.length - scale, ".")
    }

    number.insert(0, sign)
    return number.toString().toBigDecimal()
}

enum class Visibility {
    Program,
    Static,
    Local,
}

@Serializable
class Scope {
    val visibility: Visibility
    val reference: String?

    private constructor(visibility: Visibility, reference: String? = null) {
        this.visibility = visibility
        this.reference = reference
    }

    companion object {
        /**
         * Create a new program scope
         * */
        val Program = Scope(visibility = Visibility.Program)

        /**
         * Create a new local scope
         * */
        val Local = Scope(visibility = Visibility.Local)

        /**
         * Create a new static scope
         * @param procedureName The procedure name
         */
        fun static(procedureName: String) = Scope(visibility = Visibility.Static, reference = procedureName)
    }
}
