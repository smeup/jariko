package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.parsing.parsetreetoast.RpgType
import org.junit.Test
import java.math.BigDecimal
import kotlin.test.assertEquals

class ZonedDecimalFromDbCoercionTest {
    @Test
    fun zonedFieldWithDecimalsReadFromDbAsPlainDecimalString() {
        val type = NumberType(entireDigits = 12, decimalDigits = 9, rpgType = RpgType.ZONED.rpgType)
        assertEquals(DecimalValue(BigDecimal("1028731.329200000")), coerce(StringValue("1028731.329200000"), type))
    }

    @Test
    fun zonedFieldWithDecimalsStillDecodesZonedEncoding() {
        val type = NumberType(entireDigits = 7, decimalDigits = 3, rpgType = RpgType.ZONED.rpgType)
        assertEquals(DecimalValue(BigDecimal("1234.567")), coerce(StringValue("1234567"), type))
    }
}
