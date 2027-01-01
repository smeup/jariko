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

package com.smeup.rpgparser.parsing.parsetreetoast

import com.smeup.rpgparser.RpgParser
import com.smeup.rpgparser.parsing.ast.*
import com.strumenta.kolasu.mapping.toPosition
import java.util.*

internal fun RpgParser.BifContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): Expression {
    val position = toPosition(conf.considerPosition)
    return when {
        this.bif_elem() != null ->
            NumberOfElementsExpr(
                this.bif_elem().expression().toAst(conf),
                position = position,
            )
        this.bif_lookup() != null -> this.bif_lookup().toAst(conf)
        this.bif_lookupge() != null -> this.bif_lookupge().toAst(conf)
        this.bif_lookupgt() != null -> this.bif_lookupgt().toAst(conf)
        this.bif_lookuple() != null -> this.bif_lookuple().toAst(conf)
        this.bif_lookuplt() != null -> this.bif_lookuplt().toAst(conf)
        this.bif_xlate() != null -> this.bif_xlate().toAst(conf)
        this.bif_scan() != null -> this.bif_scan().toAst(conf)
        this.bif_check() != null -> this.bif_check().toAst(conf)
        this.bif_trim() != null -> this.bif_trim().toAst(conf)
        this.bif_trimr() != null -> this.bif_trimr().toAst(conf)
        this.bif_upper() != null -> this.bif_upper().toAst(conf)
        this.bif_lower() != null -> this.bif_lower().toAst(conf)
        this.bif_triml() != null -> this.bif_triml().toAst(conf)
        this.bif_subst() != null -> this.bif_subst().toAst(conf)
        this.bif_scanrpl() != null -> this.bif_scanrpl().toAst(conf)
        this.bif_checkr() != null -> this.bif_checkr().toAst(conf)
        this.bif_subarr() != null -> this.bif_subarr().toAst(conf)
        this.bif_len() != null -> this.bif_len().toAst(conf)
        this.bif_dec() != null -> this.bif_dec().toAst(conf)
        this.bif_dech() != null -> this.bif_dech().toAst(conf)
        this.bif_char() != null -> this.bif_char().toAst(conf)
        this.bif_timestamp() != null -> this.bif_timestamp().toAst(conf)
        this.bif_diff() != null -> this.bif_diff().toAst(conf)
        this.bif_editc() != null -> this.bif_editc().toAstWithThirdParameter(conf)
        this.bif_found() != null -> this.bif_found().toAst(conf)
        this.bif_eof() != null -> this.bif_eof().toAst(conf)
        this.bif_equal() != null -> this.bif_equal().toAst(conf)
        this.bif_abs() != null -> this.bif_abs().toAst(conf)
        this.bif_int() != null -> this.bif_int().toAst(conf)
        this.bif_inth() != null -> this.bif_inth().toAst(conf)
        this.bif_editw() != null -> this.bif_editw().toAst(conf)
        this.bif_rem() != null -> this.bif_rem().toAst(conf)
        this.bif_div() != null -> this.bif_div().toAst(conf)
        this.bif_error() != null -> ErrorExpr(toPosition(conf.considerPosition))
        this.bif_replace() != null -> this.bif_replace().toAst(conf)
        this.bif_sqrt() != null -> this.bif_sqrt().toAst(conf)
        this.bif_parms() != null -> this.bif_parms().toAst(conf)
        this.bif_open() != null -> this.bif_open().toAst(conf)
        this.bif_size() != null -> this.bif_size().toAst(conf)
        this.bif_xfoot() != null -> this.bif_xfoot().toAst(conf)
        this.bif_alloc() != null -> this.bif_alloc().toAst(conf)
        this.bif_realloc() != null -> this.bif_realloc().toAst(conf)
        this.bif_addr() != null -> this.bif_addr().toAst(conf)
        else -> todo(conf = conf)
    }
}

internal fun RpgParser.Bif_remContext.toAst(conf: ToAstConfiguration): Expression =
    RemExpr(
        this.expression(0).toAst(conf),
        this.expression(1).toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_divContext.toAst(conf: ToAstConfiguration): Expression =
    DivFunctionExpr(
        this.numerator.toAst(conf),
        this.denominator.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_replaceContext.toAst(conf: ToAstConfiguration): Expression =
    ReplaceExpr(
        this.expression(0).toAst(conf),
        this.expression(1).toAst(conf),
        this.expression(2)?.toAst(conf),
        this.expression(3)?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_absContext.toAst(conf: ToAstConfiguration): Expression =
    AbsExpr(
        this.expression().toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_foundContext.toAst(conf: ToAstConfiguration): Expression =
    FoundExpr(
        this.filenameident?.text,
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_eofContext.toAst(conf: ToAstConfiguration): Expression =
    EofExpr(
        this.filenameident?.text,
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_equalContext.toAst(conf: ToAstConfiguration): Expression =
    EqualExpr(
        this.filenameident?.text,
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_editcContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): EditcExpr =
    EditcExpr(
        this.expression(0).toAst(conf),
        this.expression(1).toAst(conf),
        toPosition(conf.considerPosition),
    )

/** %EDITC: with a third parameter it is an [EditcFillExpr]. */
internal fun RpgParser.Bif_editcContext.toAstWithThirdParameter(conf: ToAstConfiguration = ToAstConfiguration()): Expression {
    val third = this.bif_editccurrency() ?: return toAst(conf)
    // a hex literal is not decoded, so it is ignored as it always was
    if (third.literal()?.text?.startsWith("X", ignoreCase = true) == true) return toAst(conf)
    val literal = third.literal()?.toAst(conf) as? StringLiteral
    return EditcFillExpr(
        this.expression(0).toAst(conf),
        this.expression(1).toAst(conf),
        asteriskFill = third.SPLAT_ASTFILL() != null,
        jobCurrency = third.SPLAT_CURSYM() != null,
        currencySymbol = literal?.value ?: "$",
        position = toPosition(conf.considerPosition),
    )
}

internal fun RpgParser.Bif_editwContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): EditwExpr =
    EditwExpr(
        this.expression(0).toAst(conf),
        this.expression(1).toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_charContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): CharExpr =
    CharExpr(
        this.expression().toAst(conf),
        this.bif_charformat()?.text?.uppercase(Locale.getDefault()),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_dechContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): DecHalfAdjustExpr =
    DecHalfAdjustExpr(
        this.expression(0).toAst(conf),
        this.expression(1).toAst(conf),
        this.expression(2).toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_decContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): DecExpr {
    val position = toPosition(conf.considerPosition)

    // Target is mandatory
    val target = this.expression(0).toAst(conf)
    return if (this.expression().size < 3) {
        // %DEC(date time or timestamp expression {:format})
        val format = kotlin.runCatching { this.expression(1) }.getOrNull()?.toAst(conf)
        DecTimeExpr(target, format, position)
    } else {
        // %DEC(Numeric expression :digits : dec pos)
        val digits = this.expression(1).toAst(conf)
        val decPos = this.expression(2).toAst(conf)
        DecNumericExpr(target, digits, decPos, position)
    }
}

internal fun RpgParser.Bif_intContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): IntExpr =
    IntExpr(
        this.expression().toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_inthContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): InthExpr =
    InthExpr(
        this.expression().toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_sqrtContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): SqrtExpr =
    SqrtExpr(
        this.expression().toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_lenContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): LenExpr =
    LenExpr(
        this.expression().toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_timestampContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): TimeStampExpr =
    TimeStampExpr(
        this.expression()?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_diffContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): DiffExpr {
    // TODO: handle 4th parameter (= frac)
    return DiffExpr(
        this.expression(0).toAst(conf),
        this.expression(1).toAst(conf),
        this.durationCode().toAst(conf),
        toPosition(conf.considerPosition),
    )
}

internal fun RpgParser.DurationCodeContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): DurationCode =
    when {
        SPLAT_MSECONDS() != null || SPLAT_MS() != null -> DurationInMSecs
        SPLAT_SECONDS() != null || SPLAT_S() != null -> DurationInSecs
        SPLAT_MINUTES() != null || SPLAT_MN() != null -> DurationInMinutes
        SPLAT_HOURS() != null || SPLAT_H() != null -> DurationInHours
        SPLAT_DAYS() != null || SPLAT_D() != null -> DurationInDays
        SPLAT_MONTHS() != null || SPLAT_M() != null -> DurationInMonths
        SPLAT_YEARS() != null || SPLAT_Y() != null -> DurationInYears
        else -> todo(conf = conf)
    }

internal fun RpgParser.Bif_scanrplContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): ScanReplaceExpr =
    ScanReplaceExpr(
        this.scanstring.toAst(conf),
        this.replacement.toAst(conf),
        this.source.toAst(conf),
        // "start" is also the first token of the context: the argument is reached by its position
        this.expression(3)?.toAst(conf),
        this.length?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_substContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): SubstExpr =
    SubstExpr(
        this.string.toAst(conf),
        this.start.toAst(conf),
        this.length?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_subarrContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): SubarrExpr =
    SubarrExpr(
        array = this.array.toAst(conf),
        start = this.start.toAst(conf),
        numberOfElements = this.numberelements?.toAst(conf),
        position = toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_trimContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): TrimExpr =
    TrimExpr(
        this.string.toAst(conf),
        this.trimcharacters?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_trimrContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): TrimrExpr =
    TrimrExpr(
        this.string.toAst(conf),
        this.trimcharacters?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_upperContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): UpperExpr =
    UpperExpr(
        this.string.toAst(conf),
        this.start?.let { this.expression(1).toAst(conf) },
        this.length?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_lowerContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): LowerExpr =
    LowerExpr(
        this.string.toAst(conf),
        this.start?.let { this.expression(1).toAst(conf) },
        this.length?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_trimlContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): TrimlExpr =
    TrimlExpr(
        this.string.toAst(conf),
        this.trimcharacters?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_scanContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): ScanExpr =
    ScanExpr(
        value = this.searcharg.toAst(conf),
        source = this.source.toAst(conf),
        start = this.start?.toAst(conf),
        length = this.length?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_checkContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): CheckExpr =
    CheckExpr(
        value = this.comparator.toAst(conf),
        source = this.base.toAst(conf),
        start = this.start?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_checkrContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): CheckrExpr =
    CheckrExpr(
        this.comparator.toAst(conf),
        this.base.toAst(conf),
        // "start" is also the first token of the context: the argument is reached by its position
        this.expression(2)?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_xlateContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): TranslateExpr =
    TranslateExpr(
        this.from.toAst(conf),
        this.to.toAst(conf),
        this.string.toAst(conf),
        this.startpos?.toAst(conf) ?: IntLiteral(1),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_lookupContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): LookupExpr =
    LookupExpr(
        this.bif_lookupargs().arg.toAst(conf),
        this.bif_lookupargs().array.toAst(conf),
        this.bif_lookupargs().startindex?.toAst(conf),
        this.bif_lookupargs().numberelements?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_lookupgeContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): LookupGeExpr =
    LookupGeExpr(
        this.bif_lookupargs().arg.toAst(conf),
        this.bif_lookupargs().array.toAst(conf),
        this.bif_lookupargs().startindex?.toAst(conf),
        this.bif_lookupargs().numberelements?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_lookupgtContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): LookupGtExpr =
    LookupGtExpr(
        this.bif_lookupargs().arg.toAst(conf),
        this.bif_lookupargs().array.toAst(conf),
        this.bif_lookupargs().startindex?.toAst(conf),
        this.bif_lookupargs().numberelements?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_lookupleContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): LookupLeExpr =
    LookupLeExpr(
        this.bif_lookupargs().arg.toAst(conf),
        this.bif_lookupargs().array.toAst(conf),
        this.bif_lookupargs().startindex?.toAst(conf),
        this.bif_lookupargs().numberelements?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_lookupltContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): LookupLtExpr =
    LookupLtExpr(
        this.bif_lookupargs().arg.toAst(conf),
        this.bif_lookupargs().array.toAst(conf),
        this.bif_lookupargs().startindex?.toAst(conf),
        this.bif_lookupargs().numberelements?.toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_parmsContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): ParmsExpr =
    ParmsExpr(
        this.text,
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_openContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): OpenExpr =
    OpenExpr(
        this.identifier().text,
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_sizeContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): SizeExpr =
    SizeExpr(
        this.expression().toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_xfootContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()) =
    XFootExpr(
        this.expression().toAst(conf),
        toPosition(conf.considerPosition),
    )

internal fun RpgParser.Bif_addrContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): AddrExpr =
    AddrExpr(toPosition(conf.considerPosition))

internal fun RpgParser.Bif_allocContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): AllocExpr =
    AllocExpr(toPosition(conf.considerPosition))

internal fun RpgParser.Bif_reallocContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): ReallocExpr =
    ReallocExpr(
        this.identifier().toAst(conf),
        toPosition(conf.considerPosition),
    )
