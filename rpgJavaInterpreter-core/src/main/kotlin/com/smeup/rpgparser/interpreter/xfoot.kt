package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.parsing.ast.XFootStmt
import java.math.BigDecimal
import java.math.RoundingMode

fun xfoot(array: ArrayValue): DecimalValue {
    val type: NumberType = array.elementType as NumberType
    // Summed as BigDecimal: a Double accumulator turns 11473.3 + -2294.67 into 9178.629999...
    var sum = BigDecimal.ZERO
    for (value in array.elements()) {
        // the elements of an array without decimals hold IntValue, the others DecimalValue
        sum = sum.add(value.asDecimal().value)
    }
    return sum.setScale(type.decimalDigits, RoundingMode.DOWN).asValue()
}

fun xfoot(
    statement: XFootStmt,
    interpreterCore: InterpreterCore,
) {
    // ConcreteArrayValue
    val arrayValue = interpreterCore.eval(statement.left).asArray()
    val result = xfoot(arrayValue)
    interpreterCore.assign(statement.result, result)
    // TODO ???  searchResult.setIndicators(interpreterCore, statement)
}
