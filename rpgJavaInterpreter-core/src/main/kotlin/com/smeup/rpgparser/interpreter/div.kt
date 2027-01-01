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

import com.smeup.rpgparser.parsing.ast.AssignableExpression
import com.smeup.rpgparser.parsing.ast.Expression
import com.strumenta.kolasu.model.Position
import java.math.BigDecimal
import java.math.MathContext
import java.math.RoundingMode

/**
 * Divides the value of the dividend expression by the value of the divisor expression, optionally rounding the result
 * (`isHalfAdjust`), and assigns the quotient to `target`. With `mvrTarget` it then assigns the remainder to it: in this
 * order, so that an error of MVR leaves the quotient assigned.
 *
 * A quotient or a remainder too large for its field loses the high-order digits, as in ADD, see
 * [truncatedToIntegerDigitsOf] (verified on IBM i, jariko issue 1107).
 *
 * @param dividendExpr The expression representing the dividend.
 * @param divisorExpr The expression representing the divisor.
 * @param target The result field of DIV: the quotient is scaled to its type and assigned to it.
 * @param isHalfAdjust A flag indicating whether to use half-up rounding for the result.
 * @param interpreterCore The core of the interpreter used for evaluating expressions and handling assignments.
 * @param position The position in the source code associated with this operation, or null if not applicable.
 * @param mvrTarget The result of the MVR that follows the division; null without one.
 */
fun div(
    dividendExpr: Expression,
    divisorExpr: Expression,
    target: AssignableExpression,
    isHalfAdjust: Boolean,
    interpreterCore: InterpreterCore,
    position: Position? = null,
    mvrTarget: AssignableExpression? = null,
) {
    // TODO When will pass my PR for more robustness replace Value.render with NumericValue.bigDecimal
    val dividend = BigDecimal(interpreterCore.eval(dividendExpr).render())
    val divisor = BigDecimal(interpreterCore.eval(divisorExpr).render())
    // status 00102, as in EVAL, with the result fields unchanged (verified on IBM i, jariko issue 1004)
    if (divisor.signum() == 0) {
        throw ProgramStatusCode.DIVIDE_BY_ZERO.toThrowable(
            additionalInformation = "DIV: ${dividend.toPlainString()} / ${divisor.toPlainString()}",
            position = position,
        )
    }
    val quotient = dividend.divide(divisor, MathContext.DECIMAL128)

    val targetType = target.type()
    require(targetType is NumberType)

    val rounding = if (isHalfAdjust) RoundingMode.HALF_UP else RoundingMode.DOWN
    val result = DecimalValue(quotient.setScale(targetType.decimalDigits, rounding)).truncatedToIntegerDigitsOf(targetType)
    interpreterCore.assign(target, result)

    // calculation of rest
    // NB. rest based on type of quotient, on all its digits: also on the ones the result field has no room for
    if (mvrTarget != null) {
        val restType = mvrTarget.type()
        require(restType is NumberType)
        val truncatedQuotient: BigDecimal = quotient.setScale(targetType.decimalDigits, RoundingMode.DOWN)
        val rest: BigDecimal = dividend.subtract(truncatedQuotient.multiply(divisor))
        interpreterCore.assign(
            mvrTarget,
            DecimalValue(rest.setScale(restType.decimalDigits, RoundingMode.DOWN)).truncatedToIntegerDigitsOf(restType),
        )
    }
}
