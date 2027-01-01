package com.smeup.rpgparser.parsing.parsetreetoast

import com.smeup.rpgparser.RpgParser
import com.smeup.rpgparser.RpgParser.SetActGrpContext
import com.smeup.rpgparser.RpgParser.SetDeceditContext
import com.smeup.rpgparser.parsing.ast.*
import com.strumenta.kolasu.mapping.toPosition
import com.strumenta.kolasu.model.specificProcess

fun RpgParser.Hspec_fixedContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): List<Directive> {
    val content = this.hspec_content()
    val deceditDirectives = content.filterIsInstance<SetDeceditContext>().map { it.hs_decedit_set().toAst(conf) }
    val actgrpDirectives = content.filterIsInstance<SetActGrpContext>().map { it.hs_actgrp().toAst(conf) }
    return deceditDirectives + actgrpDirectives
}

/** The symbol of the CURSYM keyword of the H specifications, null when there is none. */
fun List<RpgParser.Hspec_fixedContext>.currencySymbol(): String? =
    firstNotNullOfOrNull { hspec ->
        hspec
            .hspec_content()
            .filterIsInstance<RpgParser.HspecExpressionContext>()
            .map { it.hs_expression() }
            .firstOrNull { it.ID().text.equals("CURSYM", ignoreCase = true) }
            ?.hs_parm_expr(0)
            ?.hs_string()
            ?.content
            ?.joinToString(separator = "") { it.text }
    }

/** *CURSYM of %EDITC is the symbol set in the H specifications or in ctl-opt (jariko issue 1112). */
internal fun CompilationUnit.applyCurrencySymbol(
    hspecs: List<RpgParser.Hspec_fixedContext>,
    ctlOpts: List<RpgParser.Ctl_optContext>,
) {
    val symbol = hspecs.currencySymbol() ?: ctlOpts.ctlOptCurrencySymbol() ?: return
    // the subprocedures are not children of the compilation unit
    (listOf(this) + procedures.orEmpty()).forEach { unit ->
        unit.specificProcess(EditcFillExpr::class.java) {
            if (it.jobCurrency) it.currencySymbol = symbol
        }
    }
}

// in ctl-opt the keyword and its parenthesized argument are two nodes
private val CTL_OPT_ARGUMENT = Regex("\\('(.+)'\\)")

private fun List<RpgParser.Ctl_optContext>.ctlOptCurrencySymbol(): String? =
    asSequence()
        .flatMap { it.children.zipWithNext() }
        .firstOrNull { (keyword, _) -> keyword.text.equals("CURSYM", ignoreCase = true) }
        ?.let { (_, argument) -> CTL_OPT_ARGUMENT.matchEntire(argument.text) }
        ?.groupValues
        ?.get(1)

fun RpgParser.Hs_actgrpContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): ActivationGroupDirective {
    require(this.hs_actgrp_parm() != null)

    return ActivationGroupDirective(
        activationGroupType(this.hs_actgrp_parm()),
        this.toPosition(conf.considerPosition),
    )
}

fun activationGroupType(parm: RpgParser.Hs_actgrp_parmContext): ActivationGroupType =
    when {
        parm.HS_NEW() != null ->
            NewActivationGroup

        parm.HS_CALLER() != null ->
            CallerActivationGroup

        else ->
            NamedActivationGroup(
                parm
                    .hs_string()
                    .text
                    .removeSurrounding("'")
                    .uppercase(),
            )
    }

fun RpgParser.Hs_decedit_parmContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): DeceditDirectiveType =
    when {
        this.hs_string() != null -> {
            val content = this.hs_string().content.joinToString(separator = "") { it.text }
            val format = StringLiteral(content, position = this.toPosition(conf.considerPosition))
            FormatDeceditDirective(format)
        }
        this.HS_JOBRUN() != null -> JobRunDeceditDirective
        else -> todo(message = "Invalid param in decedit directive", conf)
    }

fun RpgParser.Hs_decedit_setContext.toAst(conf: ToAstConfiguration = ToAstConfiguration()): Directive {
    val type = this.hs_decedit_parm().toAst(conf)
    return DeceditDirective(type, position = this.toPosition(conf.considerPosition))
}
