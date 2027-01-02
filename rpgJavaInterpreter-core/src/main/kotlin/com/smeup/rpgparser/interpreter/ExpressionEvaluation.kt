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
import com.smeup.rpgparser.logging.LogChannel
import com.smeup.rpgparser.logging.ProgramUsageType
import com.smeup.rpgparser.parsing.ast.*
import com.smeup.rpgparser.parsing.parsetreetoast.LogicalCondition
import com.smeup.rpgparser.utils.*
import com.strumenta.kolasu.model.Position
import com.strumenta.kolasu.model.specificProcess
import java.math.BigDecimal
import java.math.MathContext
import java.math.RoundingMode
import java.time.LocalDate
import java.time.ZoneId
import java.time.format.DateTimeFormatter
import java.time.temporal.ChronoUnit
import kotlin.math.*
import kotlin.time.Duration.Companion.nanoseconds

class ExpressionEvaluation(
    val systemInterface: SystemInterface,
    val localizationContext: LocalizationContext,
    val interpreterStatus: InterpreterStatus,
) : Evaluator {
    private fun evalAsBoolean(expression: Expression): Boolean = expression.evalWith(this).asBoolean().value

    private fun evalAsString(expression: Expression): String = expression.evalWith(this).asString().value

    private fun evalAsInt(expression: Expression): Int =
        expression
            .evalWith(this)
            .asInt()
            .value
            .toInt()

    private fun evalAsLong(expression: Expression): Long = expression.evalWith(this).asInt().value

    private fun evalAsDecimal(expression: Expression): BigDecimal = expression.evalWith(this).asDecimal().value

    private inline fun proxyLogging(
        expression: Expression,
        action: () -> Value,
    ): Value {
        if (!MainExecutionContext.isLoggingEnabled) return action()

        val start = System.nanoTime()
        val value = action()
        val elapsed = (System.nanoTime() - start).nanoseconds

        MainExecutionContext.log(
            LazyLogEntry.producePerformanceAndUpdateAnalytics(
                { LogSourceData.fromNode(expression) },
                ProgramUsageType.Expression,
                expression.loggableEntityName,
                elapsed,
            ),
        )

        return value
    }

    override fun eval(expression: StringLiteral): Value = proxyLogging(expression) { StringValue(expression.value) }

    override fun eval(expression: IntLiteral) = proxyLogging(expression) { IntValue(expression.value) }

    override fun eval(expression: RealLiteral) = proxyLogging(expression) { DecimalValue(expression.value) }

    override fun eval(expression: UDateRefExpr) =
        proxyLogging(expression) {
            val formatter = DateTimeFormatter.ofPattern("ddMMyy")
            val date = LocalDate.now().format(formatter)
            StringValue(date)
        }

    override fun eval(expression: UYearRefExpr) =
        proxyLogging(expression) {
            val formatter = DateTimeFormatter.ofPattern("yy")
            val year = LocalDate.now().format(formatter)
            StringValue(year)
        }

    override fun eval(expression: UMonthRefExpr) =
        proxyLogging(expression) {
            val formatter = DateTimeFormatter.ofPattern("MM")
            val month = LocalDate.now().format(formatter)
            StringValue(month)
        }

    override fun eval(expression: UDayRefExpr) =
        proxyLogging(expression) {
            val formatter = DateTimeFormatter.ofPattern("dd")
            val day = LocalDate.now().format(formatter)
            StringValue(day)
        }

    override fun eval(expression: NumberOfElementsExpr): Value =
        proxyLogging(expression) {
            return@proxyLogging when (expression.value.type()) {
                is ArrayType ->
                    expression.value
                        .type()
                        .numberOfElements()
                        .asValue()
                is OccurableDataStructureType -> (expression.value.evalWith(this) as OccurableDataStructValue).occurs.asValue()
                else -> throw IllegalStateException("Cannot ask number of elements of ${expression.value}")
            }
        }

    override fun eval(expression: DataRefExpr) =
        proxyLogging(expression) {
            interpreterStatus.getVar(
                expression.variable.referred
                    ?: throw IllegalStateException("Unsolved reference ${expression.variable.name} at ${expression.position}"),
            )
        }

    override fun eval(expression: EqualityExpr): Value =
        proxyLogging(expression) {
            compareOperands(expression.left, expression.right) { left, right -> areEquals(left, right).asValue() }
        }

    override fun eval(expression: DifferentThanExpr): Value =
        proxyLogging(expression) {
            compareOperands(expression.left, expression.right) { left, right -> (!areEquals(left, right)).asValue() }
        }

    override fun eval(expression: GreaterThanExpr): Value =
        proxyLogging(expression) {
            compareOrder(
                expression.left,
                expression.right,
            ) { left, right -> isGreaterThan(left, right, localizationContext.charset).asValue() }
        }

    override fun eval(expression: GreaterEqualThanExpr): Value =
        proxyLogging(expression) {
            compareOrder(expression.left, expression.right) { left, right ->
                (
                    isGreaterThan(left, right, localizationContext.charset) ||
                        areEquals(left, right)
                ).asValue()
            }
        }

    override fun eval(expression: LessEqualThanExpr): Value =
        proxyLogging(expression) {
            compareOrder(
                expression.left,
                expression.right,
            ) { left, right -> (isEqualOrSmaller(left, right, localizationContext.charset)).asValue() }
        }

    override fun eval(expression: LessThanExpr): Value =
        proxyLogging(expression) {
            compareOrder(
                expression.left,
                expression.right,
            ) { left, right -> isSmallerThan(left, right, localizationContext.charset).asValue() }
        }

    /** As [compareOperands], for the operators which need the order of the two values. */
    private inline fun <T> compareOrder(
        leftExpression: Expression,
        rightExpression: Expression,
        comparison: (Value, Value) -> T,
    ): T =
        compareOperands(leftExpression, rightExpression) { left, right ->
            checkOrderable(leftExpression, left)
            checkOrderable(rightExpression, right)
            comparison(left, right)
        }

    private inline fun <T> compareOperands(
        leftExpression: Expression,
        rightExpression: Expression,
        comparison: (Value, Value) -> T,
    ): T {
        val left = leftExpression.evalWith(this)
        val right = rightExpression.evalWith(this)
        return comparison(
            left.asOperandOf(leftExpression, right).asLimitOf(right, rightExpression),
            right.asOperandOf(rightExpression, left).asLimitOf(left, leftExpression),
        )
    }

    override fun eval(expression: BlanksRefExpr) = proxyLogging(expression) { BlanksValue } as BlanksValue

    override fun eval(expression: DecNumericExpr): Value =
        proxyLogging(expression) {
            decimalValueOf(expression, expression.value, expression.intDigits, expression.decDigits, RoundingMode.DOWN)
        }

    override fun eval(expression: DecHalfAdjustExpr): Value =
        proxyLogging(expression) {
            decimalValueOf(expression, expression.value, expression.intDigits, expression.decDigits, RoundingMode.HALF_UP)
        }

    /** %DEC of a number or of a string, and %DECH, which rounds instead of truncating (jariko issues 963 and 1093). */
    private fun decimalValueOf(
        expression: DecExpr,
        argument: Expression,
        intDigits: Expression,
        decimals: Expression,
        rounding: RoundingMode,
    ): Value {
        val digits =
            intDigits
                .evalWith(this)
                .asInt()
                .value
        val decDigits =
            decimals
                .evalWith(this)
                .asInt()
                .value
        val value = argument.evalWith(this)
        val valueAsString = value.asString().value
        // the rules of a string are not those of the string of a number
        val valueAsBigDecimal =
            (if (value is NumberValue) valueAsString.asBigDecimal() else valueAsString.parseRpgNumber())
                ?: throw ProgramStatusCode.INVALID_CHARACTERS.toThrowable(
                    additionalInformation = "value: $valueAsString",
                    position = expression.position,
                )

        // The result has the digits and decimals asked for (verified on IBM i, jariko issue 963): the extra
        // decimals are truncated, the missing ones are zeros, and an integer part that does not fit in
        // digits - decimals positions is status 00103.
        val truncated = valueAsBigDecimal.setScale(decDigits.toInt(), rounding)
        val integerDigits = truncated.precision() - truncated.scale()
        if (integerDigits > digits - decDigits) {
            throw ProgramStatusCode.INTERMEDIATE_RESULT_TOO_SMALL.toThrowable(
                additionalInformation = "${expression.loggableEntityName}($valueAsString:$digits:$decDigits)",
                position = expression.position,
            )
        }
        // without decimals a whole number, unless it has more digits than a Long holds
        return if (decDigits == 0L && integerDigits <= MAX_LONG_DIGITS) {
            IntValue(truncated.toLong())
        } else {
            DecimalValue(truncated)
        }
    }

    override fun eval(expression: DecTimeExpr): Value =
        proxyLogging(expression) {
            val value = expression.timestamp.evalWith(this)
            val format = expression.format

            return@proxyLogging when (value) {
                is TimeStampValue -> {
                    if (format != null) error("%DEC(time:format) is allowed only when time is DateValue")
                    value.toDecimal()
                }
                is DateValue -> {
                    value.toDecimalIn(format)
                }
                else -> error("%DEC(time{:format}) is allowed only when time is TimeStampValue or DateValue")
            }
        }

    override fun eval(expression: PlusExpr): Value =
        proxyLogging(expression) {
            plusValues(expression.left.evalWith(this), expression.right.evalWith(this), expression.position)
        }

    override fun eval(expression: MinusExpr): Value =
        proxyLogging(expression) {
            minusValues(expression.left.evalWith(this), expression.right.evalWith(this), expression.position)
        }

    override fun eval(expression: MultExpr): Value =
        proxyLogging(expression) {
            multValues(expression.left.evalWith(this), expression.right.evalWith(this), expression.position)
        }

    override fun eval(expression: CharExpr): Value =
        proxyLogging(expression) {
            val value = expression.value.evalWith(this)
            if (expression.value !is DivExpr) {
                return@proxyLogging StringValue(value.stringRepresentation(expression.format))
            }
            StringValue(charOfDivision(value, expression.format))
        }

    override fun eval(expression: LookupExpr): Value =
        proxyLogging(expression) {
            lookupIndex(
                array = expression.array.evalWith(this) as ArrayValue,
                arrayType = expression.array.type() as ArrayType,
                searchedValue = expression.searchedValued.evalWith(this),
                searchedExpression = expression.searchedValued,
                start = expression.start?.evalWith(this)?.asInt(),
                length = expression.length?.evalWith(this)?.asInt(),
                operator = ComparisonOperator.EQ,
                charset = localizationContext.charset,
            )
        }

    override fun eval(expression: LookupGtExpr): Value =
        proxyLogging(expression) {
            lookupIndex(
                array = expression.array.evalWith(this) as ArrayValue,
                arrayType = expression.array.type() as ArrayType,
                searchedValue = expression.searchedValue.evalWith(this),
                searchedExpression = expression.searchedValue,
                start = expression.start?.evalWith(this)?.asInt(),
                length = expression.length?.evalWith(this)?.asInt(),
                operator = ComparisonOperator.GT,
                charset = localizationContext.charset,
            )
        }

    override fun eval(expression: LookupGeExpr): Value =
        proxyLogging(expression) {
            lookupIndex(
                array = expression.array.evalWith(this) as ArrayValue,
                arrayType = expression.array.type() as ArrayType,
                searchedValue = expression.searchedValue.evalWith(this),
                searchedExpression = expression.searchedValue,
                start = expression.start?.evalWith(this)?.asInt(),
                length = expression.length?.evalWith(this)?.asInt(),
                operator = ComparisonOperator.GE,
                charset = localizationContext.charset,
            )
        }

    override fun eval(expression: LookupLtExpr): Value =
        proxyLogging(expression) {
            lookupIndex(
                array = expression.array.evalWith(this) as ArrayValue,
                arrayType = expression.array.type() as ArrayType,
                searchedValue = expression.searchedValue.evalWith(this),
                searchedExpression = expression.searchedValue,
                start = expression.start?.evalWith(this)?.asInt(),
                length = expression.length?.evalWith(this)?.asInt(),
                operator = ComparisonOperator.LT,
                charset = localizationContext.charset,
            )
        }

    override fun eval(expression: LookupLeExpr): Value =
        proxyLogging(expression) {
            lookupIndex(
                array = expression.array.evalWith(this) as ArrayValue,
                arrayType = expression.array.type() as ArrayType,
                searchedValue = expression.searchedValue.evalWith(this),
                searchedExpression = expression.searchedValue,
                start = expression.start?.evalWith(this)?.asInt(),
                length = expression.length?.evalWith(this)?.asInt(),
                operator = ComparisonOperator.LE,
                charset = localizationContext.charset,
            )
        }

    override fun eval(expression: ArrayAccessExpr): Value =
        proxyLogging(expression) {
            val arrayValueRaw = expression.array.evalWith(this)
            val arrayValue =
                arrayValueRaw as? ArrayValue
                    ?: throw IllegalStateException(
                        "Array access to something that does not look like an array: ${expression.render()} (${expression.position})",
                    )
            val indexValue = expression.index.evalWith(this)
            arrayValue.getElement(indexValue.asInt().value.toInt())
        }

    override fun eval(expression: HiValExpr) = proxyLogging(expression) { HiValValue } as HiValValue

    override fun eval(expression: LowValExpr) = proxyLogging(expression) { LowValValue } as LowValValue

    override fun eval(expression: StartValExpr) = proxyLogging(expression) { StartValValue } as StartValValue

    override fun eval(expression: EndValExpr) = proxyLogging(expression) { EndValValue } as EndValValue

    override fun eval(expression: ZeroExpr) = proxyLogging(expression) { ZeroValue } as ZeroValue

    override fun eval(expression: AllExpr) =
        proxyLogging(expression) {
            AllValue(eval(expression.charsToRepeat).asString().value)
        } as AllValue

    override fun eval(expression: TranslateExpr): Value =
        proxyLogging(expression) {
            val originalChars =
                expression.from
                    .evalWith(this)
                    .asString()
                    .value
            val newChars =
                expression.to
                    .evalWith(this)
                    .asString()
                    .value
            val start =
                expression.startPos
                    .evalWith(this)
                    .asInt()
                    .value
                    .toInt()
            val s =
                expression.string
                    .evalWith(this)
                    .asString()
                    .value
            val pair = s.divideAtIndex(start - 1)
            var right = pair.second
            val substitutionMap = mutableMapOf<Char, Char>()
            originalChars.forEachIndexed { i, c ->
                if (newChars.length > i) {
                    substitutionMap[c] = newChars[i]
                }
            }
            substitutionMap.forEach {
                right = right.replace(it.key, it.value)
            }
            StringValue(pair.first + right)
        }

    override fun eval(expression: LogicalAndExpr): Value =
        proxyLogging(expression) {
            val left = evalAsBoolean(expression.left)
            return@proxyLogging if (left) {
                expression.right.evalWith(this)
            } else {
                BooleanValue.FALSE
            }
        }

    override fun eval(expression: LogicalOrExpr): Value =
        proxyLogging(expression) {
            val left = evalAsBoolean(expression.left)
            return@proxyLogging if (left) {
                BooleanValue.TRUE
            } else {
                expression.right.evalWith(this)
            }
        }

    override fun eval(expression: LogicalCondition): Value =
        proxyLogging(expression) {
            if (expression.ands.any { !evalAsBoolean(it) } && !expression.ors.any { evalAsBoolean(it) }) {
                return@proxyLogging BooleanValue.FALSE
            }

            if (evalAsBoolean(expression.expression)) {
                return@proxyLogging BooleanValue.TRUE
            }

            BooleanValue(expression.ors.any { evalAsBoolean(it) })
        }

    override fun eval(expression: OnRefExpr) = proxyLogging(expression) { BooleanValue.TRUE } as BooleanValue

    override fun eval(expression: NotExpr) =
        proxyLogging(expression) {
            BooleanValue(!evalAsBoolean(expression.base))
        } as BooleanValue

    override fun eval(expression: ScanExpr): Value =
        proxyLogging(expression) {
            var startIndex = 0
            if (expression.start != null) {
                startIndex =
                    expression.start
                        .evalWith(this)
                        .asInt()
                        .value
                        .toInt()
                if (startIndex > 0) {
                    startIndex -= 1
                }
            }
            val value =
                expression.value
                    .evalWith(this)
                    .asString()
                    .value
            if (value.isEmpty()) {
                throw ProgramStatusCode.VALUE_OUT_OF_RANGE.toThrowable("%SCAN of an empty search string")
            }
            // if length is specified, I need to scan from start index to startIndex + length
            val source =
                expression.length?.evalWith(this)?.asInt()?.value?.toInt()?.let { length ->
                    expression.source
                        .evalWith(this)
                        .asString()
                        .value
                        .substring(0, startIndex + length)
                } ?: expression.source
                    .evalWith(this)
                    .asString()
                    .value
            val result = source.indexOf(value, startIndex)
            IntValue(if (result == -1) 0 else result.toLong() + 1)
        }

    override fun eval(expression: CheckExpr): Value =
        proxyLogging(expression) {
            var startPos = 0
            if (expression.start != null) {
                startPos =
                    expression.start
                        .evalWith(this)
                        .asInt()
                        .value
                        .toInt()
                if (startPos > 0) {
                    startPos -= 1
                }
            }
            val comparator =
                expression.value
                    .evalWith(this)
                    .asString()
                    .value
            val base =
                expression.source
                    .evalWith(this)
                    .asString()
                    .value
                    .toCharArray()

            var result = 0
            for (i in startPos until base.size) {
                val currChar = base[i]
                if (!comparator.contains(currChar)) {
                    result = i + 1
                    break
                }
            }

            IntValue(result.toLong())
        }

    // the last position, from start back, whose character is not in the comparator (verified on IBM i, jariko issue 1092)
    override fun eval(expression: CheckrExpr): Value =
        proxyLogging(expression) {
            val comparator = evalAsString(expression.value)
            val base = evalAsString(expression.source)
            // without a start an empty base gives 0, a start given has to be inside the base
            val start = expression.start?.let { evalAsLong(it) }
            if (start != null && start !in 1L..base.length) {
                throw ProgramStatusCode.VALUE_OUT_OF_RANGE.toThrowable("Start $start of ${base.length} characters")
            }
            var index = (start?.toInt() ?: base.length) - 1
            while (index >= 0 && base[index] in comparator) {
                index--
            }
            IntValue((index + 1).toLong())
        }

    override fun eval(expression: SubstExpr): Value =
        proxyLogging(expression) {
            val length =
                expression.length
                    ?.evalWith(this)
                    ?.asInt()
                    ?.value
                    ?.toInt()
            val start =
                expression.start
                    .evalWith(this)
                    .asInt()
                    .value
                    .toInt() - 1
            val originalString =
                expression.string
                    .evalWith(this)
                    .asString()
                    .value
            return@proxyLogging StringValue(substringOf(expression.string, originalString, start, length))
        }

    override fun eval(expression: SubarrExpr): Value =
        proxyLogging(expression) {
            val start =
                expression.start
                    .evalWith(this)
                    .asInt()
                    .value
                    .toInt() - 1
            val numberOfElement: Int? =
                if (expression.numberOfElements !=
                    null
                ) {
                    expression.numberOfElements
                        .evalWith(this)
                        .asInt()
                        .value
                        .toInt()
                } else {
                    null
                }
            val originalArray: ArrayValue = expression.array.evalWith(this).asArray()
            val to: Int =
                if (numberOfElement == null) {
                    originalArray.arrayLength()
                } else {
                    (start) + numberOfElement
                }
            originalArray.take(start, to)
        }

    override fun eval(expression: LenExpr): Value =
        proxyLogging(expression) {
            // The digits of a numeric field are in its definition: IBM i does not read it, so a blank one is no error
            expression.value.digitsWithoutReading()?.let { return@proxyLogging it.asValue() }
            return@proxyLogging when (val value = expression.value.evalWith(this)) {
                is StringValue -> {
                    when (expression.value) {
                        is DataRefExpr -> {
                            when (val type = expression.value.type()) {
                                is StringType -> {
                                    value.length(type.varying).asValue()
                                }
                                else -> {
                                    value.value.length.asValue()
                                }
                            }
                        }
                        is ArrayAccessExpr -> {
                            value.value.length.asValue()
                            // value.elementSize().asValue()
                        }
                        else -> {
                            return value.length().asValue()
                        }
                    }
                }
                // an indicator is one character (verified on IBM i, jariko issue 1111)
                is BooleanValue -> {
                    1.asValue()
                }
                is DataStructValue -> {
                    value.value.length.asValue()
                }
                is UnlimitedStringValue -> {
                    value.value.length.asValue()
                }
                is ArrayValue -> {
                    // Incorrect data structure size calculation #28
                    when (expression.value) {
                        is DataRefExpr -> value.totalSize().asValue()
                        is ArrayAccessExpr -> value.elementSize().asValue()
                        else -> {
                            TODO("Invalid LEN parameter $value")
                        }
                    }
                }
                is IntValue -> {
                    // see https://www.ibm.com/docs/en/i/7.5?topic=length-len-used-its-value
                    // the digits of the result: an array element is the digits of the element (verified on IBM i)
                    expression.value.numericLenOrNull()?.let { return@proxyLogging it.asValue() }
                    var totalSize = 0L
                    // the len is the sum of variable size
                    expression.specificProcess(DataRefExpr::class.java) {
                        totalSize +=
                            it.variable.referred!!
                                .type
                                .lenOfNumeric()
                                .toLong()
                    }
                    if (totalSize == 0L) {
                        TODO("Invalid LEN parameter $value")
                    } else {
                        totalSize.asValue()
                    }
                }
                is DecimalValue -> {
                    // see https://www.ibm.com/docs/en/i/7.5?topic=length-len-used-its-value
                    expression.value.numericLenOrNull()?.let { return@proxyLogging it.asValue() }
                    var totalSize = 0L
                    // the len is the sum of variable size
                    expression.specificProcess(DataRefExpr::class.java) {
                        totalSize +=
                            it.variable.referred!!
                                .type
                                .lenOfNumeric()
                                .toLong()
                    }
                    if (totalSize == 0L) {
                        TODO("Invalid LEN parameter $value")
                    } else {
                        totalSize.asValue()
                    }
                }
                else -> {
                    TODO("Invalid LEN parameter $value")
                }
            }
        }

    override fun eval(expression: OffRefExpr) = proxyLogging(expression) { BooleanValue.FALSE } as BooleanValue

    override fun eval(expression: IsoFormatExpr) = proxyLogging(expression) { IsoValue } as IsoValue

    override fun eval(expression: JulFormatExpr) = proxyLogging(expression) { JulValue } as JulValue

    override fun eval(expression: NegationExpr): DecimalValue =
        proxyLogging(expression) {
            val value =
                expression.value1
                    .evalWith(this)
                    .asDecimal()
                    .value
            DecimalValue(-value)
        } as DecimalValue

    override fun eval(expression: IndicatorExpr): BooleanValue =
        proxyLogging(expression) {
            // if index is passed through expression, it means that it is a dynamic indicator
            val runtimeIndex =
                expression.indexExpression
                    ?.evalWith(this)
                    ?.asInt()
                    ?.value
                    ?.toInt() ?: expression.index
            interpreterStatus.indicator(runtimeIndex)
        } as BooleanValue

    override fun eval(expression: FunctionCall): Value =
        proxyLogging(expression) {
            val functionToCall = expression.function.name
            val callback = MainExecutionContext.getConfiguration().jarikoCallback
            val trace = JarikoTrace(JarikoTraceKind.FunctionCall, functionToCall)
            callback.traceBlock(trace) {
                val source: LogSourceProvider = {
                    LogSourceData.fromNode(expression)
                }
                val entry = LogEntry(source, LogChannel.RESOLUTION.getPropertyName())
                val logRenderer = LazyLogEntry(entry) { sep -> "FUNCTION$sep$functionToCall" }
                MainExecutionContext.log(logRenderer)
                val function =
                    systemInterface.findFunction(interpreterStatus.symbolTable, functionToCall)
                        ?: throw RuntimeException("Function $functionToCall cannot be found (${expression.position.line()})")
                val functionWrapper = FunctionWrapper(function = function, functionName = functionToCall, functionNode = expression)
                val paramsValues =
                    expression.args.map {
                        when {
                            it is DataRefExpr ->
                                FunctionValue(
                                    variableName = it.variable.name,
                                    value = it.evalWith(this),
                                    definition = it.variable.referred?.neededToGiveBack(),
                                )
                            it is QualifiedAccessExpr && it.container is DataRefExpr ->
                                FunctionValue(
                                    variableName = it.field.name,
                                    value = it.evalWith(this),
                                    definition = it.field.referred,
                                    dataStructure = (it.container as DataRefExpr).variable.referred,
                                )
                            else -> FunctionValue(value = it.evalWith(this))
                        }
                    }
                functionWrapper.execute(systemInterface, paramsValues, interpreterStatus)
            }
        }

    override fun eval(expression: TimeStampExpr): Value =
        proxyLogging(expression) {
            if (expression.value == null) {
                return@proxyLogging TimeStampValue.now()
            } else {
                val evaluated = expression.value.evalWith(this)
                if (evaluated is StringValue) {
                    return@proxyLogging TimeStampValue.of(evaluated.value)
                }
                TODO("TimeStamp parsing: " + evaluated)
            }
        }

    override fun eval(expression: EditcExpr): Value =
        proxyLogging(expression) {
            val n = expression.value.evalWith(this)
            editByCode(n, expression.value, editCodeOf(expression, expression.format))
        }

    override fun eval(expression: EditcFillExpr): Value =
        proxyLogging(expression) {
            val n = expression.value.evalWith(this)
            val code = editCodeOf(expression, expression.format)
            val edited = editByCode(n, expression.value, code).value
            StringValue(
                if (expression.asteriskFill) {
                    edited.withAsteriskFill(code)
                } else {
                    edited.withCurrencySymbol(code, expression.currencySymbol)
                },
            )
        }

    private fun editCodeOf(
        expression: Expression,
        format: Expression,
    ): String {
        val code = format.evalWith(this)
        if (code !is StringValue) {
            throw UnsupportedOperationException("Required string value, but got $code at ${expression.position}")
        }
        return code.value
    }

    private fun editByCode(
        n: Value,
        argument: Expression,
        code: String,
    ): StringValue = n.asDecimal().formatAs(code, argument.editedType(n), localizationContext.decedit)

    override fun eval(expression: DiffExpr): Value =
        proxyLogging(expression) {
            val v1 = expression.value1.evalWith(this)
            val v2 = expression.value2.evalWith(this)
            durationBetween(v1, v2, expression.durationCode)
        }

    override fun eval(expression: DivExpr): Value =
        proxyLogging(expression) {
            val left = expression.left.evalWith(this)
            val right = expression.right.evalWith(this)
            if (left is ArrayValue || right is ArrayValue) {
                elementByElement(left, right) { l, r -> divideValues(expression, l, r) }
            } else {
                divideValues(expression, left, right)
            }
        }

    override fun eval(expression: ExpExpr): Value =
        proxyLogging(expression) {
            val v1 = expression.left.evalWith(this)
            val v2 = expression.right.evalWith(this)
            DecimalValue(
                BigDecimal(
                    v1
                        .asInt()
                        .value
                        .toDouble()
                        .pow(v2.asInt().value.toDouble()),
                ),
            )
        }

    override fun eval(expression: TrimrExpr): Value =
        proxyLogging(expression) {
            val chars = charactersToTrim(expression.charactersToTrim)
            StringValue(evalAsString(expression.value).trimEnd { it in chars })
        }

    override fun eval(expression: TrimlExpr): Value =
        proxyLogging(expression) {
            val chars = charactersToTrim(expression.charactersToTrim)
            StringValue(evalAsString(expression.value).trimStart { it in chars })
        }

    override fun eval(expression: UpperExpr): Value =
        proxyLogging(expression) {
            convertCase(expression.value, expression.start, expression.length, Char::uppercaseChar)
        }

    override fun eval(expression: LowerExpr): Value =
        proxyLogging(expression) {
            convertCase(expression.value, expression.start, expression.length, Char::lowercaseChar)
        }

    /**
     * %UPPER and %LOWER convert the characters from [start], for [length], and return the whole string. A Latin-1 letter
     * whose other case is not one keeps its case, as y with diaeresis does (verified on IBM i, jariko issue 1090).
     */
    private fun convertCase(
        value: Expression,
        start: Expression?,
        length: Expression?,
        convert: (Char) -> Char,
    ): Value {
        val characters = evalAsString(value).toCharArray()
        for (index in stringRange(characters.size, start, length)) {
            val character = characters[index]
            val converted = convert(character)
            if (character > '\u00ff' || converted <= '\u00ff') {
                characters[index] = converted
            }
        }
        return StringValue(String(characters))
    }

    /**
     * The characters of a string of [size] that %UPPER, %LOWER and %SCANRPL work on. A start outside the string, or a
     * length that goes past its end, is status 100; an empty string accepts start 1 (verified on IBM i, jariko issues
     * 1090 and 1091).
     */
    private fun stringRange(
        size: Int,
        start: Expression?,
        length: Expression?,
    ): IntRange {
        // checked as long values: as int ones, values over the range would wrap to legal ones
        val from = start?.let { evalAsLong(it) } ?: 1L
        val available = size - from + 1
        val count = length?.let { evalAsLong(it) } ?: available
        if (from !in 1..maxOf(1, size) || count !in 0..available) {
            throw ProgramStatusCode.VALUE_OUT_OF_RANGE.toThrowable("Start $from and length $count of $size characters")
        }
        return (from - 1).toInt() until (from - 1 + count).toInt()
    }

    // matches lie entirely within start and length, do not overlap and the replacement is not scanned again
    override fun eval(expression: ScanReplaceExpr): Value =
        proxyLogging(expression) {
            val search = evalAsString(expression.search)
            val replacement = evalAsString(expression.replacement)
            val source = evalAsString(expression.source)
            val range = stringRange(source.length, expression.start, expression.length)
            if (search.isEmpty()) {
                throw ProgramStatusCode.VALUE_OUT_OF_RANGE.toThrowable("%SCANRPL of an empty search string")
            }
            var found = source.indexOf(search, range.first)
            if (found < 0 || found + search.length - 1 > range.last) {
                return@proxyLogging StringValue(source)
            }
            val result = StringBuilder(source.length)
            var copied = 0
            while (found >= 0 && found + search.length - 1 <= range.last) {
                result.append(source, copied, found).append(replacement)
                copied = found + search.length
                found = source.indexOf(search, copied)
            }
            StringValue(result.append(source, copied, source.length).toString())
        }

    override fun eval(expression: TrimExpr) =
        proxyLogging(expression) {
            val chars = charactersToTrim(expression.charactersToTrim)
            StringValue(evalAsString(expression.value).trim { it in chars })
        } as StringValue

    /** The set of characters %TRIM, %TRIML and %TRIMR remove: only the blank when none are given, not every whitespace. */
    private fun charactersToTrim(expression: Expression?): String = if (expression == null) " " else evalAsString(expression)

    override fun eval(expression: FoundExpr): Value =
        proxyLogging(expression) {
            if (expression.name == null) {
                return@proxyLogging BooleanValue(interpreterStatus.lastFound.get())
            }
            // the outcome of the last CHAIN, SETLL or SETGT on that file, the file being named by its name or its format
            return@proxyLogging BooleanValue(interpreterStatus.dbFileMap[expression.name!!]?.found ?: false)
        }

    override fun eval(expression: EofExpr): Value =
        proxyLogging(expression) {
            if (expression.name == null) {
                return@proxyLogging BooleanValue(interpreterStatus.lastDBFile.get()?.eof() ?: false)
            }
            return@proxyLogging BooleanValue(interpreterStatus.dbFileMap[expression.name!!]?.eof() ?: false)
        }

    override fun eval(expression: EqualExpr): Value =
        proxyLogging(expression) {
            if (expression.name == null) {
                return@proxyLogging BooleanValue(interpreterStatus.lastDBFile.get()?.equal() ?: false)
            }
            TODO("Line ${expression.position?.line()} - %EQUAL expression with file names is not implemented yet")
        }

    override fun eval(expression: AbsExpr): Value =
        proxyLogging(expression) {
            val value = evalAsDecimal(expression.value)
            val result = value.abs()
            // a quotient such as 100 / 0.5 is 2E+2, with a negative scale that a numeric value cannot have
            DecimalValue(if (result.scale() < 0) result.setScale(0) else result)
        }

    override fun eval(expression: EditwExpr): Value =
        proxyLogging(expression) {
            val n = expression.value.evalWith(this)
            val format = evalAsString(expression.format)
            n.asDecimal().formatAsWord(format, expression.value.editedType(n))
        }

    override fun eval(expression: IntExpr): Value =
        proxyLogging(expression) {
            return@proxyLogging when (val value = expression.value.evalWith(this)) {
                is StringValue ->
                    IntValue(intOfString(value.value, expression.position))

                is IntValue -> value

                is DecimalValue ->
                    IntValue(integerOfDecimal(value.value, RoundingMode.DOWN, expression.position))

                is UnlimitedStringValue ->
                    IntValue(intOfString(value.value, expression.position))

                else -> throw UnsupportedOperationException("I do not know how to handle $value with %INT")
            }
        }

    override fun eval(expression: InthExpr): Value =
        proxyLogging(expression) {
            when (val value = expression.value.evalWith(this)) {
                is StringValue ->
                    IntValue(inthOfString(value.value, expression.position))

                is IntValue -> value

                is DecimalValue ->
                    IntValue(integerOfDecimal(value.value, RoundingMode.HALF_UP, expression.position))

                is UnlimitedStringValue ->
                    IntValue(inthOfString(value.value, expression.position))

                else -> throw UnsupportedOperationException("I do not know how to handle $value with %INTH")
            }
        }

    /** A zero divisor in %DIV or %REM is status 00102 (verified on IBM i, jariko issue 1004). */
    private fun checkNotZero(
        divisor: Long,
        function: String,
        dividend: Long,
        expression: Expression,
    ) {
        if (divisor == 0L) {
            throw ProgramStatusCode.DIVIDE_BY_ZERO.toThrowable(
                additionalInformation = "$function($dividend : $divisor)",
                position = expression.position,
            )
        }
    }

    override fun eval(expression: RemExpr): Value =
        proxyLogging(expression) {
            val n = evalAsLong(expression.dividend)
            val m = evalAsLong(expression.divisor)
            checkNotZero(m, "%REM", n, expression)
            IntValue(n % m)
        }

    override fun eval(expression: DivFunctionExpr): Value =
        proxyLogging(expression) {
            // Integer quotient, truncated toward zero (as the RPG %DIV does)
            val n = evalAsLong(expression.dividend)
            val m = evalAsLong(expression.divisor)
            checkNotZero(m, "%DIV", n, expression)
            IntValue(n / m)
        }

    override fun eval(expression: ErrorExpr): Value =
        proxyLogging(expression) {
            BooleanValue(interpreterStatus.lastError.get())
        }

    override fun eval(expression: QualifiedAccessExpr): Value =
        proxyLogging(expression) {
            val dataStringValue =
                when (val value = expression.container.evalWith(this)) {
                    is DataStructValue -> {
                        value
                    }

                    is OccurableDataStructValue -> {
                        value.value()
                    }
                    else -> {
                        throw ClassCastException(value::class.java.name)
                    }
                }
            return@proxyLogging dataStringValue[
                expression.field.referred
                    ?: throw IllegalStateException("Referenced to field not resolved: ${expression.field.name}"),
            ]
        }

    override fun eval(expression: ReplaceExpr): Value =
        proxyLogging(expression) {
            val replacement = evalAsString(expression.replacement)
            val sourceString = evalAsString(expression.source)
            val start = expression.start?.let { evalAsInt(it) }
            val length = if (start == null) null else expression.length?.let { evalAsInt(it) }
            val type = expression.source.type()
            StringValue(replaceString(replacement, sourceString, start, length, type.elementSize()), type.hasVariableSize())
        }

    override fun eval(expression: SqrtExpr): Value =
        proxyLogging(expression) {
            val value = evalAsDecimal(expression.value)
            val sqrt = sqrt(value.toDouble())
            if (sqrt.isNaN()) {
                throw ProgramStatusCode.NEGATIVE_SQUARE_ROOT.toThrowable(
                    additionalInformation = "value: $value",
                    position = expression.position,
                )
            }
            BigDecimal.valueOf(sqrt).asValue()
        }

    override fun eval(expression: AssignmentExpr) =
        throw RuntimeException("AssignmentExpr should be handled by the interpreter: $expression")

    override fun eval(expression: GlobalIndicatorExpr): Value =
        proxyLogging(expression) {
            val value = StringBuilder()
            for (i in IndicatorType.Predefined.range) {
                value.append(
                    if (interpreterStatus.indicators[i] == null) {
                        "0"
                    } else if (interpreterStatus.indicators[i]!!.value) {
                        "1"
                    } else {
                        "0"
                    },
                )
            }
            StringValue(value.toString())
        }

    override fun eval(expression: ParmsExpr): Value =
        proxyLogging(expression) {
            interpreterStatus.callerParams.asValue()
        }

    override fun eval(expression: OpenExpr): Value =
        proxyLogging(expression) {
            val name = expression.name
            require(name != null) {
                "Line ${expression.position?.line()} - %OPEN require a table name"
            }
            val enrichedDBFile =
                interpreterStatus.dbFileMap.get(name)
                    ?: throw RuntimeException("Table $name cannot be found (${expression.position.line()})")
            BooleanValue(enrichedDBFile.open)
        }

    override fun eval(expression: SizeExpr): Value =
        proxyLogging(expression) {
            return@proxyLogging when (expression.value) {
                is DataRefExpr ->
                    (expression.value as DataRefExpr)
                        .variable.referred
                        ?.type
                        ?.size
                        ?.let { IntValue(it.toLong()) }
                        ?: throw UnsupportedOperationException("${(expression.value as DataRefExpr).variable.name} not referred with %SIZE")
                // Could be:
                //  - literal
                //  - array{:*ALL}
                //  - table{:*ALL}
                //  - multiple-occurrence data structure{:*ALL}
                else -> throw UnsupportedOperationException(
                    "I do not know how to handle ${expression.value} with %SIZE. Is '${expression.value.javaClass.simpleName}' class.",
                )
            }
        }

    override fun eval(expression: NullValExpr): Value = proxyLogging(expression) { NullValue }

    override fun eval(expression: XFootExpr): Value =
        proxyLogging(expression) {
            val arrayRef = expression.value as? DataRefExpr ?: error("%XFOOT is only allowed for array expression")
            val array = eval(arrayRef) as? ArrayValue ?: error("%XFOOT is only allowed for ArrayValue")
            xfoot(array)
        }

    override fun eval(expression: ReallocExpr): Value =
        proxyLogging(expression) {
            MainExecutionContext.getConfiguration().jarikoCallback.onMockExpression(expression)
            val pointer = expression.value as? DataRefExpr ?: error("%REALLOC is only allowed for pointers")
            val references = interpreterStatus.getReferences(pointer)
            require(references.all { it.key.type is ArrayType }) {
                "%REALLOC is only supported for pointers referencing arrays"
            }
            expression.defaultValue
        }

    override fun eval(expression: MockExpression): Value {
        MainExecutionContext.getConfiguration().jarikoCallback.onMockExpression(expression)
        return expression.defaultValue
    }
}

/** The sum of two values, as PlusExpr evaluates it (the native runtime calls it too). */
internal fun plusValues(
    left: Value,
    right: Value,
    position: Position?,
): Value =
    when {
        // a varying string keeps its trailing blanks: its current length includes them (verified on IBM i, jariko issue 896)
        left is StringValue && right is AbstractStringValue -> {
            val s = left.value + right.getWrappedString()
            StringValue(s)
        }
        left is AbstractStringValue && right is AbstractStringValue -> {
            UnlimitedStringValue(left.getWrappedString() + right.getWrappedString())
        }
        left is IntValue && right is IntValue -> {
            (left + right)
        }
        left is NumberValue && right is NumberValue -> {
            DecimalValue(left.bigDecimal.plus(right.bigDecimal))
        }
        // element by element: only the elements both arrays have, so the others of the target stay as they are
        left is ArrayValue && right is ArrayValue -> elementByElement(left, right) { l, r -> plusValues(l, r, position) }
        // an array with a number or a string
        left is ArrayValue &&
            (right is NumberValue || right is AbstractStringValue) ||
            right is ArrayValue &&
            (left is NumberValue || left is AbstractStringValue) ->
            elementByElement(left, right) { l, r -> plusValues(l, r, position) }
        left is StringValue && right is DataStructValue -> {
            val s = left.value + right.value
            StringValue(s)
        }
        left is StringValue && right is BooleanValue -> {
            val s = left.value + right.asString().value
            s.asValue()
        }
        else -> {
            throw UnsupportedOperationException("I do not know how to sum $left and $right at $position")
        }
    }

/** The difference of two values, as MinusExpr evaluates it (the native runtime calls it too). */
internal fun minusValues(
    left: Value,
    right: Value,
    position: Position?,
): Value =
    when {
        left is IntValue && right is IntValue -> (left - right)
        left is NumberValue && right is NumberValue -> DecimalValue(left.bigDecimal.minus(right.bigDecimal))
        left is ArrayValue || right is ArrayValue -> elementByElement(left, right) { l, r -> minusValues(l, r, position) }
        else -> throw UnsupportedOperationException("I do not know how to subtract $right from $left at $position")
    }

/** The product of two values, as MultExpr evaluates it (the native runtime calls it too). */
internal fun multValues(
    left: Value,
    right: Value,
    position: Position?,
): Value =
    when {
        left is IntValue && right is IntValue -> (left * right)
        left is NumberValue && right is NumberValue -> {
            DecimalValue(left.bigDecimal.multiply(right.bigDecimal))
        }
        left is ArrayValue || right is ArrayValue -> elementByElement(left, right) { l, r -> multValues(l, r, position) }
        else -> throw UnsupportedOperationException("I do not know how to multiply $left and $right at $position")
    }

/**
 * An arithmetic operation with an array operand is applied element by element, up to the smaller number of elements;
 * a scalar operand is used with every element (verified on IBM i, jariko issue 928).
 */
internal fun elementByElement(
    left: Value,
    right: Value,
    operation: (Value, Value) -> Value,
): ArrayValue {
    val leftArray = left as? ArrayValue
    val rightArray = right as? ArrayValue
    val size = minOf(leftArray?.arrayLength() ?: Int.MAX_VALUE, rightArray?.arrayLength() ?: Int.MAX_VALUE)
    val elements = (1..size).map { i -> operation(leftArray?.getElement(i) ?: left, rightArray?.getElement(i) ?: right) }
    return ConcreteArrayValue(elements.toMutableList(), (leftArray ?: rightArray)!!.elementType)
}

/** The sum of two arrays as the native runtime evaluates it: PlusExpr uses [elementByElement] instead. */
internal fun sumArrays(
    left: ArrayValue,
    right: ArrayValue,
    position: Position?,
): ArrayValue {
    val listValue =
        when {
            left.elementType is StringType && right.elementType is StringType ->
                left.elements().mapIndexed { i: Int, v: Value ->
                    if (right.elements().size > i) {
                        val rightElement = right.getElement(i + 1)

                        val valueToAdd: String =
                            if (v.asString().varying) {
                                (v.asString().value + rightElement.asString().value)
                            } else {
                                (
                                    v.asString().value + " ".repeat(left.elementType.elementSize() - v.asString().value.length) +
                                        rightElement.asString().value
                                )
                            }
                        StringValue(valueToAdd, left.elementType.hasVariableSize())
                    } else {
                        v
                    }
                }
            left.elementType is NumberType && right.elementType is NumberType ->
                left.elements().mapIndexed { i: Int, v: Value ->
                    if (right.elements().size > i) {
                        val rightElement = right.getElement(i + 1)
                        when {
                            v is IntValue && rightElement is IntValue -> {
                                (v + rightElement)
                            }

                            v is NumberValue && rightElement is NumberValue -> {
                                DecimalValue(v.bigDecimal.plus(rightElement.bigDecimal))
                            }

                            else -> throw UnsupportedOperationException(
                                "Unable to sum ${left.elementType} and ${right.elementType} as Array elements at $position",
                            )
                        }
                    } else {
                        v
                    }
                }
            else -> throw UnsupportedOperationException(
                "Unable to sum ${left.elementType} and ${right.elementType} as Array elements at $position",
            )
        } as MutableList<Value>
    return ConcreteArrayValue(listValue, left.elementType)
}

private fun lookupLinearSearch(
    values: List<Value>,
    target: Value,
): Int {
    for ((index, value) in values.withIndex()) {
        if (areEquals(value, target)) {
            return index
        }
    }

    return -1
}

private inline fun lookupBinarySearchWithComparator(
    values: List<Value>,
    predicate: (Value) -> Boolean,
    isAscending: Boolean,
    searchingForLower: Boolean,
): Int {
    var (left, right) = Pair(0, values.lastIndex)
    var bestCandidateIndex = -1

    while (left <= right) {
        val mid = left + (right - left) / 2
        val currentValue = values[mid]
        val matchesCondition = predicate(currentValue)
        if (matchesCondition) bestCandidateIndex = mid

        /*
         * Detect if sorting order follows search direction in order to decide which endpoint to move
         * - if it follows direction: move left on match and move right else-wise
         * - if it does not follow direction: move right on match and move left else-wise
         */
        val shouldSearchRight = if (isAscending == searchingForLower) matchesCondition else !matchesCondition
        if (shouldSearchRight) left = mid + 1 else right = mid - 1
    }

    return bestCandidateIndex
}

/**
 * An element of a sorted array against the searched value. As in any comparison the shorter string is padded with blanks
 * (verified on IBM i, jariko issue 1103): a data structure is its characters, and a figurative constant has the length of
 * the element. Strings are ordered by the charset SORTA sorts with, not by the one of the job.
 */
private fun compareElement(
    element: Value,
    target: Value,
    charset: java.nio.charset.Charset,
): Int =
    when {
        element !is StringValue -> element.compareTo(target)
        target is StringValue -> stringComparison(element, target, DEFAULT_CHARSET)
        target is DataStructValue -> stringComparison(element, target.asString(), DEFAULT_CHARSET)
        target is OccurableDataStructValue -> stringComparison(element, target.value().asString(), DEFAULT_CHARSET)
        target.isFigurativeConstant() -> compare(element, target, charset)
        else -> element.compareTo(target)
    }

private fun lookupBinarySearch(
    values: List<Value>,
    target: Value,
    operator: ComparisonOperator,
    isAscending: Boolean,
    charset: java.nio.charset.Charset,
): Int {
    fun nearest(
        searchingForLower: Boolean,
        predicate: (Int) -> Boolean,
    ) = lookupBinarySearchWithComparator(values, { predicate(compareElement(it, target, charset)) }, isAscending, searchingForLower)

    // the first element, in the order of the array, that is not before the target, if equal to it: the first of several
    // equal elements, on ASCEND and DESCEND arrays (verified on IBM i, jariko issue 894)
    fun firstEqual(): Int {
        val candidate = if (isAscending) nearest(false) { it >= 0 } else nearest(true) { it <= 0 }
        return if (candidate != -1 && areEquals(values[candidate], target)) candidate else -1
    }

    // %LOOKUPLE and GE give the first equal element as %LOOKUP does, and without one the result of LT and GT
    // (verified on IBM i, jariko issue 1021)
    return when (operator) {
        ComparisonOperator.LE -> firstEqual().takeIf { it != -1 } ?: nearest(true) { it < 0 }
        ComparisonOperator.LT -> nearest(true) { it < 0 }
        ComparisonOperator.GE -> firstEqual().takeIf { it != -1 } ?: nearest(false) { it > 0 }
        ComparisonOperator.GT -> nearest(false) { it > 0 }
        ComparisonOperator.EQ -> firstEqual()
        else -> -1
    }
}

/**
 * The index (from 1, 0 when none) %LOOKUP and %LOOKUPxx give: a binary search in an array declared with ASCEND or
 * DESCEND, a linear one otherwise. Also called by the native runtime.
 */
internal fun lookupIndex(
    array: ArrayValue,
    arrayType: ArrayType,
    searchedValue: Value,
    searchedExpression: Expression,
    start: IntValue?,
    length: IntValue?,
    operator: ComparisonOperator,
    charset: java.nio.charset.Charset,
): IntValue {
    val arrayLength = arrayType.numberOfElements()
    val isSequenced = arrayType.ascend != null

    when (operator) {
        ComparisonOperator.GE, ComparisonOperator.GT, ComparisonOperator.LE, ComparisonOperator.LT -> {
            if (!isSequenced) {
                throw UnsupportedOperationException("Array must be defined with ASCEND or DESCEND keyword")
            }
        }
        else -> {}
    }

    val computedLength = length?.value?.toInt() ?: arrayLength
    val lowerBound: Int = start?.value?.let { it - 1 }?.toInt() ?: 0
    val upperBound = min(lowerBound + computedLength, arrayLength)
    val searchRange = array.elements().slice(lowerBound until upperBound)

    // *ON and *OFF are searched in a character array as *ALL'1' and *ALL'0'
    val target = searchedValue.asOperandOf(searchedExpression) { array.getElement(1) }
    // %LOOKUP gives a figurative constant the declared length of the elements of a varying array, not their current
    // length as the LOOKUP opcode does (verified on IBM i, jariko issue 1001)
    val elementType = arrayType.element
    val candidates =
        if (elementType is StringType && elementType.varying && target.isFigurativeConstant()) {
            searchRange.map { StringValue(it.asString().value.padEnd(elementType.length)) }
        } else {
            searchRange
        }

    val index =
        if (isSequenced) {
            // against numbers a figurative constant is a number of the element: *HIVAL, *ALL'9'
            val sought = if (elementType is NumberType && target.isFigurativeConstant()) coerce(target, elementType) else target
            lookupBinarySearch(candidates, sought, operator, arrayType.ascend!!, charset)
        } else {
            lookupLinearSearch(candidates, target)
        }

    val offsetIndex = if (index == -1) 0 else index + lowerBound + 1
    return offsetIndex.asValue()
}

/** %INT of a string: the decimals are dropped. */
internal fun intOfString(
    s: String,
    position: Position?,
): Long = integerOfString(s, RoundingMode.DOWN, position)

/** %INTH of a string: the decimals are rounded half up (away from zero). */
internal fun inthOfString(
    s: String,
    position: Position?,
): Long = integerOfString(s, RoundingMode.HALF_UP, position)

/** A string that is not a number raises status 00105, a number that no integer holds status 00103, as on IBM i. */
private fun integerOfString(
    s: String,
    rounding: RoundingMode,
    position: Position?,
): Long = integerOfDecimal(numberOfString(s, position), rounding, position)

/** [number] as the integer of %INT and %INTH: status 00103 when no 20I 0 field holds it (verified on IBM i, jariko issue 1105). */
private fun integerOfDecimal(
    number: BigDecimal,
    rounding: RoundingMode,
    position: Position?,
): Long {
    val integer = number.setScale(0, rounding)
    // up to MAX_LONG_DIGITS digits it fits: the comparisons are only for the longer numbers
    if (integer.precision() > MAX_LONG_DIGITS && (integer < MIN_LONG || integer > MAX_LONG)) {
        throw ProgramStatusCode.INTERMEDIATE_RESULT_TOO_SMALL.toThrowable(additionalInformation = "value: $number", position = position)
    }
    return integer.toLong()
}

/** The digits that any number held by a Long can have. */
private const val MAX_LONG_DIGITS = 18

private val MIN_LONG = BigDecimal.valueOf(Long.MIN_VALUE)
private val MAX_LONG = BigDecimal.valueOf(Long.MAX_VALUE)

private fun numberOfString(
    s: String,
    position: Position?,
): BigDecimal =
    s.parseRpgNumber()
        ?: throw ProgramStatusCode.INVALID_CHARACTERS.toThrowable(additionalInformation = "value: $s", position = position)

/**
 * The duration between [v1] and [v2] (v1 - v2) in the unit of [code], as %DIFF and SUBDUR give it: an IntValue of
 * whole units, counted on the instants for times and on the dates for months and years.
 */
fun durationBetween(
    v1: Value,
    v2: Value,
    code: DurationCode,
): Value =
    when (code) {
        is DurationInMSecs ->
            IntValue(
                ChronoUnit.MICROS.between(
                    v2
                        .asTimeStampForDuration()
                        .value
                        .atZone(ZoneId.systemDefault())
                        .toInstant(),
                    v1
                        .asTimeStampForDuration()
                        .value
                        .atZone(ZoneId.systemDefault())
                        .toInstant(),
                ),
            )
        is DurationInDays ->
            IntValue(
                ChronoUnit.DAYS.between(
                    v2
                        .asTimeStampForDuration()
                        .value
                        .atZone(ZoneId.systemDefault())
                        .toInstant(),
                    v1
                        .asTimeStampForDuration()
                        .value
                        .atZone(ZoneId.systemDefault())
                        .toInstant(),
                ),
            )
        is DurationInSecs ->
            IntValue(
                ChronoUnit.SECONDS.between(
                    v2
                        .asTimeStampForDuration()
                        .value
                        .atZone(ZoneId.systemDefault())
                        .toInstant(),
                    v1
                        .asTimeStampForDuration()
                        .value
                        .atZone(ZoneId.systemDefault())
                        .toInstant(),
                ),
            )
        is DurationInMinutes ->
            IntValue(
                ChronoUnit.MINUTES.between(
                    v2
                        .asTimeStampForDuration()
                        .value
                        .atZone(ZoneId.systemDefault())
                        .toInstant(),
                    v1
                        .asTimeStampForDuration()
                        .value
                        .atZone(ZoneId.systemDefault())
                        .toInstant(),
                ),
            )
        is DurationInHours ->
            IntValue(
                ChronoUnit.HOURS.between(
                    v2
                        .asTimeStampForDuration()
                        .value
                        .atZone(ZoneId.systemDefault())
                        .toInstant(),
                    v1
                        .asTimeStampForDuration()
                        .value
                        .atZone(ZoneId.systemDefault())
                        .toInstant(),
                ),
            )
        is DurationInMonths ->
            IntValue(
                ChronoUnit.MONTHS.between(
                    v2.asTimeStampForDuration().localDate,
                    v1.asTimeStampForDuration().localDate,
                ),
            )
        is DurationInYears ->
            IntValue(
                ChronoUnit.YEARS.between(
                    v2.asTimeStampForDuration().localDate,
                    v1.asTimeStampForDuration().localDate,
                ),
            )
    }

/**
 * The string %REPLACE gives: [replacement] in place of the beginning of [source] (no [start]), or from [start] (1 for
 * the first character) over as many characters as it has, or over [length] of them; cut to [maxLength]. It fails
 * where substring and replaceRange fail.
 */
fun replaceString(
    replacement: String,
    source: String,
    start: Int?,
    length: Int?,
    maxLength: Int,
): String {
    val replacementLength = replacement.length
    val result: String =
        if (start == null) {
            // case of %REPLACE(stringToReplaceWith:stringSource)
            // replace text at beginning of variable
            source.replaceRange(0, minOf(replacementLength, source.length), replacement)
        } else {
            val first = start - 1
            if (length == null) {
                // case of %REPLACE(stringToReplaceWith:stringSource:startIndex)
                // replace text at specified position
                val truncatedSource = source.substring(0, first)
                if (truncatedSource.length + replacement.length < source.length) {
                    (truncatedSource + replacement + source.substring(truncatedSource.length + replacementLength))
                } else {
                    truncatedSource + replacement
                }
            } else {
                // case of %REPLACE(stringToReplaceWith:stringSource:startIndex:nrOfCharsToReplace)
                // replace to insert or delete text
                source.replaceRange(first, (first + length), replacement)
            }
        }
    // truncated if length is greater than type.elementSize
    return if (result.length > maxLength) result.substring(0, maxLength) else result
}

/**
 * %LEN of a numeric expression: the digits of its result when its precision is known and it refers to variables
 * (an expression of literals only is computed at compile time on IBM i: not verified for %LEN, previous path).
 */
internal fun Expression.numericLenOrNull(): Int? {
    // the type of %CHECKR is fixed, whatever its arguments are
    if (this is CheckrExpr) return (type() as NumberType).numberOfDigits
    // the digits asked for, also when the arguments are literals
    (this as? DecHalfAdjustExpr)?.resultType()?.let { return it.numberOfDigits }
    var hasDataRefs = false
    specificProcess(DataRefExpr::class.java) { hasDataRefs = true }
    if (!hasDataRefs) return null
    return numericPrecision()?.numberOfDigits
}

/** The digits of a numeric variable or of an element of a numeric array, null for any other expression. */
private fun Expression.digitsWithoutReading(): Int? {
    val declared =
        when (this) {
            is DataRefExpr -> variable.referred?.type
            is ArrayAccessExpr -> ((array as? DataRefExpr)?.variable?.referred?.type as? ArrayType)?.element
            else -> null
        }
    return (declared as? NumberType)?.numberOfDigits
}

/**
 * %LEN of a numeric expression is its number of digits, whatever the internal format
 * (packed, zoned, binary, integer), not the size in bytes.
 */
private fun Type.lenOfNumeric(): Int = if (this is NumberType) numberOfDigits else size

/**
 * %DIFF and SUBDUR accept dates, timestamps and a date with a timestamp: a date is taken as its start of the day.
 */
private fun Value.asTimeStampForDuration(): TimeStampValue =
    if (this is DateValue) {
        TimeStampValue(
            java.time.Instant
                .ofEpochMilli(value)
                .atZone(ZoneId.systemDefault())
                .toLocalDate()
                .atStartOfDay(),
        )
    } else {
        asTimeStamp()
    }

/**
 * %DEC(date : format): the digits of the date in the format given, or in its own format without one.
 * The import of DateFormat is avoided on purpose: the ktlint baseline of this file is keyed by line number.
 */
internal fun DateValue.toDecimalIn(format: Expression?): DecimalValue =
    when (format) {
        null -> toDecimal()
        is IsoFormatExpr -> toDecimal(com.smeup.rpgparser.parsing.parsetreetoast.DateFormat.ISO)
        is JulFormatExpr -> toDecimal(com.smeup.rpgparser.parsing.parsetreetoast.DateFormat.JUL)
        else -> TODO("%DEC(date:format) with the format ${format.render()} is not implemented yet")
    }

/**
 * The division [expression] of [v1] by [v2], as the old runtime computes it (the native runtime calls it too): to the
 * decimals of the target when the division is the whole expression of an EVAL, else with MathContext.DECIMAL128.
 */
internal fun divideValues(
    expression: DivExpr,
    v1: Value,
    v2: Value,
): Value {
    require(v1 is NumberValue && v2 is NumberValue)

    if (v2.bigDecimal.isZero()) {
        throw ProgramStatusCode.DIVIDE_BY_ZERO.toThrowable(
            additionalInformation = "v1: $v1, v2: $v2",
            position = expression.position,
        )
    }

    // Detects what kind of eval must be evaluated: a division that is the whole value assigned with = is computed
    // to the decimals of the target; with +=, -=, *= it is computed as in any other expression, the result being cut
    // only once assigned (verified on IBM i, jariko issue 946)
    val res =
        if ((expression.parent as? EvalStmt)?.let {
                it.expression === expression && it.operator == AssignmentOperator.NORMAL_ASSIGNMENT
            } ==
            true
        ) {
            val parent = (expression.parent as EvalStmt)
            // the target of an array expression is an array: its elements give the decimal positions
            val decimalDigits = (parent.target.type().let { (it as? ArrayType)?.element ?: it } as NumberType).decimalDigits
            when {
                // EVAL(H)
                parent.flags.halfAdjust -> {
                    // Divide at full operand precision and round half up once, at the result scale
                    v1.bigDecimal.divide(v2.bigDecimal, decimalDigits, RoundingMode.HALF_UP)
                }
                // Eval(M)
                parent.flags.maximumNumberOfDigitsRule -> {
                    TODO("EVAL(M) not supported yet")
                }
                // Eval(R)
                parent.flags.resultDecimalPositionRule -> {
                    TODO("EVAL(R) not supported yet")
                }
                else -> {
                    // In rpgle when I move 7.500 / 8.1 = 0,9259259259259259 in a variable with precision 4 and scale 3
                    // it become 0,925 and then, I have to scale and truncate down
                    v1.bigDecimal.divide(v2.bigDecimal, decimalDigits, RoundingMode.DOWN)
                }
            }
        } else {
            v1.bigDecimal.divide(v2.bigDecimal, MathContext.DECIMAL128)
        }
    // TODO rounding and scale???
    return DecimalValue(res)
}

/**
 * %CHAR of a division whose value is [value], as the old runtime writes it (the native runtime calls it too): always
 * with 10 decimal digits, filled with 0 if necessary.
 */
internal fun charOfDivision(
    value: Value,
    format: String?,
): String {
    val representation = value.stringRepresentation(format)
    val numDecimals = value.asDecimal().value.scale()
    return when {
        numDecimals == 0 -> "$representation.0000000000"
        numDecimals < 10 -> representation + "0".repeat(10 - numDecimals)
        else -> representation.trim()
    }
}
