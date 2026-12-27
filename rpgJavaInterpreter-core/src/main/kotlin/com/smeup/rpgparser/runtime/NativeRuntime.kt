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

package com.smeup.rpgparser.runtime

import com.smeup.dbnative.file.Record
import com.smeup.rpgparser.execution.JarikoCallback
import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.execution.defaultCreateDataStructValueBuilder
import com.smeup.rpgparser.interpreter.AbstractDataDefinition
import com.smeup.rpgparser.interpreter.AbstractDataStructureType
import com.smeup.rpgparser.interpreter.AllValue
import com.smeup.rpgparser.interpreter.ArrayType
import com.smeup.rpgparser.interpreter.ArrayValue
import com.smeup.rpgparser.interpreter.BlanksValue
import com.smeup.rpgparser.interpreter.BooleanType
import com.smeup.rpgparser.interpreter.BooleanValue
import com.smeup.rpgparser.interpreter.CallerData
import com.smeup.rpgparser.interpreter.CharacterType
import com.smeup.rpgparser.interpreter.ConcreteArrayValue
import com.smeup.rpgparser.interpreter.ControlFlowException
import com.smeup.rpgparser.interpreter.DataDefinition
import com.smeup.rpgparser.interpreter.DataStructValue
import com.smeup.rpgparser.interpreter.DataStructValueBuilder
import com.smeup.rpgparser.interpreter.DataStructureType
import com.smeup.rpgparser.interpreter.DateType
import com.smeup.rpgparser.interpreter.DateValue
import com.smeup.rpgparser.interpreter.DecEdit
import com.smeup.rpgparser.interpreter.DecimalValue
import com.smeup.rpgparser.interpreter.EnrichedDBFile
import com.smeup.rpgparser.interpreter.FieldDefinition
import com.smeup.rpgparser.interpreter.FileFields
import com.smeup.rpgparser.interpreter.FileMetadata
import com.smeup.rpgparser.interpreter.FileType
import com.smeup.rpgparser.interpreter.FunctionValue
import com.smeup.rpgparser.interpreter.FunctionWrapper
import com.smeup.rpgparser.interpreter.GotoException
import com.smeup.rpgparser.interpreter.GotoTopLevelException
import com.smeup.rpgparser.interpreter.HiValValue
import com.smeup.rpgparser.interpreter.ISymbolTable
import com.smeup.rpgparser.interpreter.InStatementDataDefinition
import com.smeup.rpgparser.interpreter.IndexedStringBuilder
import com.smeup.rpgparser.interpreter.IndicatorMap
import com.smeup.rpgparser.interpreter.IntValue
import com.smeup.rpgparser.interpreter.InternalInterpreter
import com.smeup.rpgparser.interpreter.InterpreterConfiguration
import com.smeup.rpgparser.interpreter.InterpreterCore
import com.smeup.rpgparser.interpreter.InterpreterProgramStatusErrorException
import com.smeup.rpgparser.interpreter.IterException
import com.smeup.rpgparser.interpreter.JarikoTrace
import com.smeup.rpgparser.interpreter.JarikoTraceKind
import com.smeup.rpgparser.interpreter.KListType
import com.smeup.rpgparser.interpreter.LeaveException
import com.smeup.rpgparser.interpreter.LeaveSrException
import com.smeup.rpgparser.interpreter.LowValValue
import com.smeup.rpgparser.interpreter.NullValue
import com.smeup.rpgparser.interpreter.NumberType
import com.smeup.rpgparser.interpreter.NumberValue
import com.smeup.rpgparser.interpreter.OccurableDataStructValue
import com.smeup.rpgparser.interpreter.OccurableDataStructureType
import com.smeup.rpgparser.interpreter.ParamOption
import com.smeup.rpgparser.interpreter.ParamPassedBy
import com.smeup.rpgparser.interpreter.ProjectedArrayValue
import com.smeup.rpgparser.interpreter.RecordFormatType
import com.smeup.rpgparser.interpreter.ReturnException
import com.smeup.rpgparser.interpreter.RpgFunction
import com.smeup.rpgparser.interpreter.StringBuilderWrapper
import com.smeup.rpgparser.interpreter.StringType
import com.smeup.rpgparser.interpreter.StringValue
import com.smeup.rpgparser.interpreter.SymbolTable
import com.smeup.rpgparser.interpreter.SymbolTableCaller
import com.smeup.rpgparser.interpreter.TimeStampType
import com.smeup.rpgparser.interpreter.TimeStampValue
import com.smeup.rpgparser.interpreter.UnlimitedStringType
import com.smeup.rpgparser.interpreter.Value
import com.smeup.rpgparser.interpreter.Visibility
import com.smeup.rpgparser.interpreter.WriteLog
import com.smeup.rpgparser.interpreter.ZeroValue
import com.smeup.rpgparser.interpreter.areEquals
import com.smeup.rpgparser.interpreter.asValue
import com.smeup.rpgparser.interpreter.blank
import com.smeup.rpgparser.interpreter.charOfDivision
import com.smeup.rpgparser.interpreter.cleanNumericString
import com.smeup.rpgparser.interpreter.clearFields
import com.smeup.rpgparser.interpreter.compare
import com.smeup.rpgparser.interpreter.compareChars
import com.smeup.rpgparser.interpreter.compareCharsPadded
import com.smeup.rpgparser.interpreter.containsOnlyArrays
import com.smeup.rpgparser.interpreter.copyRecordFieldsIntoDataDefinitions
import com.smeup.rpgparser.interpreter.createArrayValue
import com.smeup.rpgparser.interpreter.createBlankFor
import com.smeup.rpgparser.interpreter.createKList
import com.smeup.rpgparser.interpreter.dateCharsToMove
import com.smeup.rpgparser.interpreter.dateMovedInto
import com.smeup.rpgparser.interpreter.divideValues
import com.smeup.rpgparser.interpreter.durationBetween
import com.smeup.rpgparser.interpreter.editedType
import com.smeup.rpgparser.interpreter.elementByElement
import com.smeup.rpgparser.interpreter.fillCurrentLength
import com.smeup.rpgparser.interpreter.forType
import com.smeup.rpgparser.interpreter.formatAs
import com.smeup.rpgparser.interpreter.formatAsWord
import com.smeup.rpgparser.interpreter.giveBackToField
import com.smeup.rpgparser.interpreter.holdsIntegerPartOf
import com.smeup.rpgparser.interpreter.initialFieldValue
import com.smeup.rpgparser.interpreter.intOfString
import com.smeup.rpgparser.interpreter.inthOfString
import com.smeup.rpgparser.interpreter.kListSearchValues
import com.smeup.rpgparser.interpreter.keepBytesAfterParameter
import com.smeup.rpgparser.interpreter.legacyZAddValue
import com.smeup.rpgparser.interpreter.line
import com.smeup.rpgparser.interpreter.lookupIndex
import com.smeup.rpgparser.interpreter.minusValues
import com.smeup.rpgparser.interpreter.moveString
import com.smeup.rpgparser.interpreter.movea
import com.smeup.rpgparser.interpreter.multValues
import com.smeup.rpgparser.interpreter.neededToGiveBack
import com.smeup.rpgparser.interpreter.notAssignable
import com.smeup.rpgparser.interpreter.numericLenOrNull
import com.smeup.rpgparser.interpreter.numericPrecision
import com.smeup.rpgparser.interpreter.plusValues
import com.smeup.rpgparser.interpreter.prepareStaticData
import com.smeup.rpgparser.interpreter.procedureInterpreter
import com.smeup.rpgparser.interpreter.replaceString
import com.smeup.rpgparser.interpreter.searchValuesOf
import com.smeup.rpgparser.interpreter.sortA
import com.smeup.rpgparser.interpreter.stringRepresentation
import com.smeup.rpgparser.interpreter.sumArrays
import com.smeup.rpgparser.interpreter.timeStampWithDateOf
import com.smeup.rpgparser.interpreter.toDataStructureValue
import com.smeup.rpgparser.interpreter.toDecimalIn
import com.smeup.rpgparser.interpreter.totalFields
import com.smeup.rpgparser.interpreter.traceBlock
import com.smeup.rpgparser.interpreter.truncatedToIntegerDigitsOf
import com.smeup.rpgparser.interpreter.type
import com.smeup.rpgparser.interpreter.valueToString
import com.smeup.rpgparser.interpreter.verify
import com.smeup.rpgparser.interpreter.xfoot
import com.smeup.rpgparser.logging.AnalyticsLoggingContext
import com.smeup.rpgparser.logging.SubroutineUsage
import com.smeup.rpgparser.parsing.ast.AbsExpr
import com.smeup.rpgparser.parsing.ast.AbstractReadEqualStmt
import com.smeup.rpgparser.parsing.ast.AbstractReadStmt
import com.smeup.rpgparser.parsing.ast.AbstractSetStmt
import com.smeup.rpgparser.parsing.ast.AbstractStoreStmt
import com.smeup.rpgparser.parsing.ast.AddStmt
import com.smeup.rpgparser.parsing.ast.AllExpr
import com.smeup.rpgparser.parsing.ast.ArrayAccessExpr
import com.smeup.rpgparser.parsing.ast.AssignableExpression
import com.smeup.rpgparser.parsing.ast.AssignmentExpr
import com.smeup.rpgparser.parsing.ast.AssignmentOperator
import com.smeup.rpgparser.parsing.ast.BitOffStmt
import com.smeup.rpgparser.parsing.ast.BitOnStmt
import com.smeup.rpgparser.parsing.ast.BlanksRefExpr
import com.smeup.rpgparser.parsing.ast.CabStmt
import com.smeup.rpgparser.parsing.ast.CallPStmt
import com.smeup.rpgparser.parsing.ast.CallStmt
import com.smeup.rpgparser.parsing.ast.CaseStmt
import com.smeup.rpgparser.parsing.ast.CatStmt
import com.smeup.rpgparser.parsing.ast.CharExpr
import com.smeup.rpgparser.parsing.ast.CheckExpr
import com.smeup.rpgparser.parsing.ast.CheckStmt
import com.smeup.rpgparser.parsing.ast.CheckrStmt
import com.smeup.rpgparser.parsing.ast.ClearStmt
import com.smeup.rpgparser.parsing.ast.CloseStmt
import com.smeup.rpgparser.parsing.ast.CompStmt
import com.smeup.rpgparser.parsing.ast.CompilationUnit
import com.smeup.rpgparser.parsing.ast.DOUxxStmt
import com.smeup.rpgparser.parsing.ast.DOWxxStmt
import com.smeup.rpgparser.parsing.ast.DataRefExpr
import com.smeup.rpgparser.parsing.ast.DeallocStmt
import com.smeup.rpgparser.parsing.ast.DecNumericExpr
import com.smeup.rpgparser.parsing.ast.DecTimeExpr
import com.smeup.rpgparser.parsing.ast.DefineDataAreaStmt
import com.smeup.rpgparser.parsing.ast.DefineStmt
import com.smeup.rpgparser.parsing.ast.DiffExpr
import com.smeup.rpgparser.parsing.ast.DifferentThanExpr
import com.smeup.rpgparser.parsing.ast.DisplayStmt
import com.smeup.rpgparser.parsing.ast.DivExpr
import com.smeup.rpgparser.parsing.ast.DivFunctionExpr
import com.smeup.rpgparser.parsing.ast.DivStmt
import com.smeup.rpgparser.parsing.ast.DoStmt
import com.smeup.rpgparser.parsing.ast.DouStmt
import com.smeup.rpgparser.parsing.ast.DowStmt
import com.smeup.rpgparser.parsing.ast.DurationCode
import com.smeup.rpgparser.parsing.ast.EditcExpr
import com.smeup.rpgparser.parsing.ast.EditwExpr
import com.smeup.rpgparser.parsing.ast.EofExpr
import com.smeup.rpgparser.parsing.ast.EqualExpr
import com.smeup.rpgparser.parsing.ast.EqualityExpr
import com.smeup.rpgparser.parsing.ast.ErrorExpr
import com.smeup.rpgparser.parsing.ast.EvalRStmt
import com.smeup.rpgparser.parsing.ast.EvalStmt
import com.smeup.rpgparser.parsing.ast.ExecuteSubroutine
import com.smeup.rpgparser.parsing.ast.ExfmtStmt
import com.smeup.rpgparser.parsing.ast.ExpExpr
import com.smeup.rpgparser.parsing.ast.Expression
import com.smeup.rpgparser.parsing.ast.FeodStmt
import com.smeup.rpgparser.parsing.ast.FigurativeConstantRef
import com.smeup.rpgparser.parsing.ast.ForStmt
import com.smeup.rpgparser.parsing.ast.FoundExpr
import com.smeup.rpgparser.parsing.ast.FunctionCall
import com.smeup.rpgparser.parsing.ast.GlobalIndicatorExpr
import com.smeup.rpgparser.parsing.ast.GotoStmt
import com.smeup.rpgparser.parsing.ast.GreaterEqualThanExpr
import com.smeup.rpgparser.parsing.ast.GreaterThanExpr
import com.smeup.rpgparser.parsing.ast.HiValExpr
import com.smeup.rpgparser.parsing.ast.IfStmt
import com.smeup.rpgparser.parsing.ast.InStmt
import com.smeup.rpgparser.parsing.ast.IndicatorExpr
import com.smeup.rpgparser.parsing.ast.IndicatorKey
import com.smeup.rpgparser.parsing.ast.IndicatorType
import com.smeup.rpgparser.parsing.ast.IntExpr
import com.smeup.rpgparser.parsing.ast.IntLiteral
import com.smeup.rpgparser.parsing.ast.InthExpr
import com.smeup.rpgparser.parsing.ast.IsoFormatExpr
import com.smeup.rpgparser.parsing.ast.IterStmt
import com.smeup.rpgparser.parsing.ast.JulFormatExpr
import com.smeup.rpgparser.parsing.ast.KListStmt
import com.smeup.rpgparser.parsing.ast.LeaveSrStmt
import com.smeup.rpgparser.parsing.ast.LeaveStmt
import com.smeup.rpgparser.parsing.ast.LenExpr
import com.smeup.rpgparser.parsing.ast.LessEqualThanExpr
import com.smeup.rpgparser.parsing.ast.LessThanExpr
import com.smeup.rpgparser.parsing.ast.LogicalAndExpr
import com.smeup.rpgparser.parsing.ast.LogicalOrExpr
import com.smeup.rpgparser.parsing.ast.LookupExpr
import com.smeup.rpgparser.parsing.ast.LookupGeExpr
import com.smeup.rpgparser.parsing.ast.LookupGtExpr
import com.smeup.rpgparser.parsing.ast.LookupLeExpr
import com.smeup.rpgparser.parsing.ast.LookupLtExpr
import com.smeup.rpgparser.parsing.ast.LookupStmt
import com.smeup.rpgparser.parsing.ast.LowValExpr
import com.smeup.rpgparser.parsing.ast.MainBody
import com.smeup.rpgparser.parsing.ast.MinusExpr
import com.smeup.rpgparser.parsing.ast.MockStatement
import com.smeup.rpgparser.parsing.ast.MonitorStmt
import com.smeup.rpgparser.parsing.ast.MoveAStmt
import com.smeup.rpgparser.parsing.ast.MoveLStmt
import com.smeup.rpgparser.parsing.ast.MoveStmt
import com.smeup.rpgparser.parsing.ast.MultExpr
import com.smeup.rpgparser.parsing.ast.MultStmt
import com.smeup.rpgparser.parsing.ast.MvrStmt
import com.smeup.rpgparser.parsing.ast.NegationExpr
import com.smeup.rpgparser.parsing.ast.NotExpr
import com.smeup.rpgparser.parsing.ast.NumberOfElementsExpr
import com.smeup.rpgparser.parsing.ast.OccurStmt
import com.smeup.rpgparser.parsing.ast.OffRefExpr
import com.smeup.rpgparser.parsing.ast.OnRefExpr
import com.smeup.rpgparser.parsing.ast.OpenExpr
import com.smeup.rpgparser.parsing.ast.OpenStmt
import com.smeup.rpgparser.parsing.ast.OutStmt
import com.smeup.rpgparser.parsing.ast.ParmsExpr
import com.smeup.rpgparser.parsing.ast.PlistParam
import com.smeup.rpgparser.parsing.ast.PlistStmt
import com.smeup.rpgparser.parsing.ast.PlusExpr
import com.smeup.rpgparser.parsing.ast.QualifiedAccessExpr
import com.smeup.rpgparser.parsing.ast.ReadcStmt
import com.smeup.rpgparser.parsing.ast.RealLiteral
import com.smeup.rpgparser.parsing.ast.RemExpr
import com.smeup.rpgparser.parsing.ast.ReplaceExpr
import com.smeup.rpgparser.parsing.ast.ResetStmt
import com.smeup.rpgparser.parsing.ast.ReturnStmt
import com.smeup.rpgparser.parsing.ast.ScanExpr
import com.smeup.rpgparser.parsing.ast.ScanStmt
import com.smeup.rpgparser.parsing.ast.SelectStmt
import com.smeup.rpgparser.parsing.ast.SetStmt
import com.smeup.rpgparser.parsing.ast.SizeExpr
import com.smeup.rpgparser.parsing.ast.SortAStmt
import com.smeup.rpgparser.parsing.ast.SqrtExpr
import com.smeup.rpgparser.parsing.ast.Statement
import com.smeup.rpgparser.parsing.ast.StringLiteral
import com.smeup.rpgparser.parsing.ast.SubDurStmt
import com.smeup.rpgparser.parsing.ast.SubStmt
import com.smeup.rpgparser.parsing.ast.SubarrExpr
import com.smeup.rpgparser.parsing.ast.SubstExpr
import com.smeup.rpgparser.parsing.ast.SubstStmt
import com.smeup.rpgparser.parsing.ast.TagStmt
import com.smeup.rpgparser.parsing.ast.TestnStmt
import com.smeup.rpgparser.parsing.ast.TimeStampExpr
import com.smeup.rpgparser.parsing.ast.TimeStmt
import com.smeup.rpgparser.parsing.ast.TranslateExpr
import com.smeup.rpgparser.parsing.ast.TrimExpr
import com.smeup.rpgparser.parsing.ast.TrimlExpr
import com.smeup.rpgparser.parsing.ast.TrimrExpr
import com.smeup.rpgparser.parsing.ast.UDateRefExpr
import com.smeup.rpgparser.parsing.ast.UDayRefExpr
import com.smeup.rpgparser.parsing.ast.UMonthRefExpr
import com.smeup.rpgparser.parsing.ast.UYearRefExpr
import com.smeup.rpgparser.parsing.ast.UnlockStmt
import com.smeup.rpgparser.parsing.ast.UnwrappedStatementData
import com.smeup.rpgparser.parsing.ast.WithRightIndicators
import com.smeup.rpgparser.parsing.ast.XFootExpr
import com.smeup.rpgparser.parsing.ast.XFootStmt
import com.smeup.rpgparser.parsing.ast.XlateStmt
import com.smeup.rpgparser.parsing.ast.ZAddStmt
import com.smeup.rpgparser.parsing.ast.ZSubStmt
import com.smeup.rpgparser.parsing.ast.ZeroExpr
import com.smeup.rpgparser.parsing.ast.explode
import com.smeup.rpgparser.parsing.ast.pos
import com.smeup.rpgparser.parsing.ast.timeValue
import com.smeup.rpgparser.parsing.ast.toIndicatorKey
import com.smeup.rpgparser.parsing.ast.unwrap
import com.smeup.rpgparser.parsing.parsetreetoast.DateFormat
import com.smeup.rpgparser.parsing.parsetreetoast.LogicalCondition
import com.smeup.rpgparser.parsing.parsetreetoast.RpgType
import com.smeup.rpgparser.parsing.parsetreetoast.isDecimal
import com.smeup.rpgparser.parsing.parsetreetoast.isInt
import com.smeup.rpgparser.parsing.parsetreetoast.toDecimal
import com.smeup.rpgparser.utils.ComparisonOperator
import com.smeup.rpgparser.utils.asBigDecimal
import com.smeup.rpgparser.utils.asLong
import com.smeup.rpgparser.utils.getContainingCompilationUnit
import com.smeup.rpgparser.utils.repeatWithMaxSize
import com.smeup.rpgparser.utils.resizeTo
import com.strumenta.kolasu.model.Node
import com.strumenta.kolasu.model.Position
import com.strumenta.kolasu.model.ReferenceByName
import com.strumenta.kolasu.model.ancestor
import com.strumenta.kolasu.model.collectByType
import java.math.BigDecimal
import java.math.BigInteger
import java.math.MathContext
import java.math.RoundingMode
import java.util.Collections
import java.util.IdentityHashMap
import java.util.Stack
import java.util.concurrent.atomic.AtomicLong
import kotlin.math.abs
import kotlin.math.pow
import kotlin.math.roundToLong
import kotlin.math.sqrt
import com.smeup.rpgparser.parsing.parsetreetoast.error as nodeError

/*
 * A runtime that keeps variables as native JVM values instead of RPG-shaped Value objects, enabled by
 * NativeRuntimeFlag. docs/native_runtime.md explains its strategy: architecture, fallback, fidelity rules and
 * verification.
 *
 * Numbers live in a long array, scaled by their decimal digits (BigDecimal beyond a long), strings in char arrays,
 * indicator variables as 1 or 0; procedures of the program run in the frame of their caller.
 * Every statement the native runtime does not support runs on the existing interpreter: the native values are written
 * back to the symbol table before it and read again after it. The symbol table stays the source of truth at the boundaries, so callbacks,
 * parameters and memory slices see the same values as before.
 *
 * Fidelity rules, from the existing interpreter:
 * - integer arithmetic beyond a long gives a DecimalValue (IntValue.plus, minus and times), whose target decides
 *   whether it holds it;
 * - an assignment does not cut a value to the digits of its target (coerce gives an integer back as it is): one with
 *   more digits, or beyond the byte range of an integer (I) or unsigned (U) field, raises status 00103 in
 *   InternalInterpreter.set, an error the native assignments raise the same way (refuseDigits, refuseBig);
 * - an integer variable holds an IntValue or a DecimalValue depending on what was assigned to it: the kind is
 *   tracked and written back the same way; a decimal variable always holds a DecimalValue with the scale of its type,
 *   because the interpreter coerces every value it stores (DecimalValue equality depends on the scale);
 * - decimal arithmetic is exact (BigDecimal): when a long overflows, the expression is evaluated again on BigDecimal,
 *   the reference path, which fails only where the old runtime fails.
 */

/** Signals a statement gives back to its enclosing statements. */
private const val NORMAL = 0
private const val LEAVE = 1
private const val ITER = 2

/** RETURN in a native procedure: the procedure ends, its value is in its return slot. */
private const val RETURN = 3

/**
 * The statement ended with variables of the program without a value (see [Frame.handedOver]): the old runtime runs what
 * comes next in the block, and so in every statement around it.
 */
private const val HANDED_OVER = 4

/** As [HANDED_OVER], but the statement was ended by a LEAVE or by an ITER: only a loop goes on. */
private const val HANDED_OVER_LEAVE = 5
private const val HANDED_OVER_ITER = 6

/** A data structure as [Frame.structureOf] last read it: the [version] of the table holding it then, the [value]. */
internal class StructureEntry {
    var version = -1L
    var value: Value? = null
}

/** The statements each block of a program was compiled from, by the identity of the block. */
internal typealias BlockSources = IdentityHashMap<Array<NativeStmt>, List<Statement>>

/** The native values of a program activation while its main body runs, with the interpreter running it. */
internal class Frame(
    size: Int,
    val interpreter: InternalInterpreter,
    val sync: Sync,
    bufferCount: Int = 0,
    hasBigSlots: Boolean = false,
    procedureCount: Int = 0,
    hasStructureSlots: Boolean = false,
    tracked: Boolean = false,
) {
    val longs = LongArray(size)

    /**
     * True once a CALL has left variables of the program without a value: the program was called again while it runs
     * (it calls itself, directly or not), and the inner run, which shares the symbol table, cleared it as it ended with
     * LR. For the old runtime a variable then has a value only once it is assigned again, and only reading one without
     * it fails. The frame cannot hold that, so from there on the old runtime runs the program, on the symbol table, where
     * every value of the frame was written before the CALL: see [execBlock], [Jumps.runFrom] and [goOnWithLoop].
     */
    val handedOver get() = blocks != null

    /** Once the program is [handedOver], the statements each of its blocks was compiled from; null before. */
    var blocks: BlockSources? = null

    /** [stmts] run by the old runtime, once the program is [handedOver]: the signal for the statements around them. */
    fun runOnOld(stmts: List<Statement>): Int = signalOfOld { interpreter.execute(stmts) }

    /** The signal for what [run] does on the old runtime, once the program is [handedOver]. */
    inline fun signalOfOld(run: () -> Unit): Int =
        try {
            run()
            HANDED_OVER
        } catch (e: LeaveException) {
            HANDED_OVER_LEAVE
        } catch (e: IterException) {
            HANDED_OVER_ITER
        }

    /** The signal of a statement that ends normally. */
    fun ended(): Int = if (handedOver) HANDED_OVER else NORMAL

    /**
     * The stores into the symbol table of the program since the frame last read it all (see Sync.loadChanged); null
     * when the frame reads everything again after each call or statement left to the old runtime (see Sync.watch).
     */
    var writes: WriteLog? = null

    /**
     * For each string variable, the StringValue the symbol table held when the frame last read or wrote it, and the
     * text and varying flag that value had then: a value changed in place (a parameter a called program changes, a
     * value shared with another variable) gets another text, which the frame sees without a lookup. Null for a
     * variable whose value is not known that way, which is always read again. Allocated only for a tracked frame.
     */
    val tableStrings: Array<StringValue?> = if (tracked) arrayOfNulls(size) else NO_STRINGS
    val tableTexts: Array<String?> = if (tracked) arrayOfNulls(size) else NO_TEXTS
    val tableVarying = BooleanArray(if (tracked) size else 0)

    /**
     * The value each data structure slot holds (null for the other slots): the DataStructValue of a data structure
     * local to a native procedure, set at every call (see NativeProcedure.initialize). Allocated only for the programs
     * that have such slots.
     */
    val structures: Array<Value?> = if (hasStructureSlots) arrayOfNulls(size) else NO_STRUCTURES

    /** The data structures read from a symbol table by [structureOf], each with the version of its table then. */
    private val structureEntries = IdentityHashMap<AbstractDataDefinition, StructureEntry>()

    /**
     * The value the symbol table of the interpreter holds for data structure [ds], as `getGlobalSymbolTable()[ds]`
     * gives it, without its lookup by the DataDefinition (a data class: its hashCode and equals go through all its
     * properties) while the table holding it has not changed since the last read: anything that gives the structure
     * a new value (CLEAR, MOVE, EVAL DS = ..., EVAL DS1 = DS2, natively or not, a new call of a procedure, RESET)
     * stores it in the table, which bumps [SymbolTable.version]. The current occurrence of a structure with OCCURS
     * is chosen inside the value kept, which is the same object after OCCUR.
     */
    fun structureOf(ds: AbstractDataDefinition): Value {
        val table =
            when (ds.scope.visibility) {
                Visibility.Program -> programTable
                Visibility.Local -> localTable
                else -> null
            } ?: return interpreter.getGlobalSymbolTable()[ds]
        var entry = structureEntries[ds]
        if (entry == null) {
            entry = StructureEntry()
            structureEntries[ds] = entry
        } else if (entry.version == table.version) {
            return entry.value!!
        }
        val value = interpreter.getGlobalSymbolTable()[ds]
        entry.version = table.version
        entry.value = value
        return value
    }

    /**
     * The tables [structureOf] reads: the interpreter's own (its local data) and the program's (the root of its
     * parents), as SymbolTable.get chooses them by the visibility of the data. Both are fixed while the frame lives:
     * the interpreter keeps its table, and a procedure's table gets its parent when its interpreter is created.
     */
    private val localTable = interpreter.getGlobalSymbolTable() as? SymbolTable
    private val programTable = interpreter.getGlobalSymbolTable().programSymbolTable as? SymbolTable

    /** How many calls of each native procedure are running: a call of a running one saves its locals first. */
    val depths = IntArray(procedureCount)

    private var subroutines: Stack<ReferenceByName<com.smeup.rpgparser.parsing.ast.Subroutine>>? = null
    private var analyticsRead = false
    private var analyticsContext: AnalyticsLoggingContext? = null

    /**
     * The stack of the subroutines running, MainExecutionContext.getSubroutineStack(), read once: the execution context
     * of the thread stays the same while the program runs.
     */
    val subroutineStack: Stack<ReferenceByName<com.smeup.rpgparser.parsing.ast.Subroutine>>
        get() = subroutines ?: MainExecutionContext.getSubroutineStack().also { subroutines = it }

    /** MainExecutionContext.getAnalyticsLoggingContext(), read once as [subroutineStack]. */
    val analytics: AnalyticsLoggingContext?
        get() {
            if (!analyticsRead) {
                analyticsContext = MainExecutionContext.getAnalyticsLoggingContext()
                analyticsRead = true
            }
            return analyticsContext
        }

    /**
     * For each native procedure, the interpreter its CALL statements reach its data through (see ProcedureCaller), made
     * at the first one.
     */
    val procedureInterpreters = arrayOfNulls<InternalInterpreter>(procedureCount)

    /** Whether the STATIC data of each native procedure has been prepared and read (see NativeProcedure.prepareStatics). */
    val staticsReady = BooleanArray(procedureCount)

    /** The program the errors of the statements name: the procedure running natively, if any (see CallStep). */
    var programName: String? = null

    /** The error the old runtime gives for [t] in [stmt]. */
    fun statementError(
        stmt: Statement,
        t: Throwable,
    ): Throwable {
        val name = programName
        return if (name == null) interpreter.statementError(stmt, t) else interpreter.statementError(stmt, t, name)
    }

    /**
     * The value of a variable of more than 18 digits when it does not fit its long (null while it fits): see
     * [BigVarExpr]. Allocated only for the programs that have such variables.
     */
    val bigs: Array<BigDecimal?> = if (hasBigSlots) arrayOfNulls(size) else NO_BIGS

    /** True when the variable holds what the old runtime keeps as a DecimalValue. */
    val decimal = BooleanArray(size)

    /** True when the native value has not been written to the symbol table yet. */
    val dirty = BooleanArray(size)

    /**
     * The characters of the string variables (null for numeric ones): a fixed-length one padded to its length, a
     * varying one in its first [lens] characters.
     */
    val chars = arrayOfNulls<CharArray>(size)

    /** The current length of each varying string variable. */
    val lens = IntArray(size)

    /**
     * For a fixed-length string variable, where its blank tail starts: its characters from there on are all blanks.
     * Assigning a short value to a long field then fills only what was not blank, and %TRIMR starts from there.
     */
    val blankFrom = IntArray(size)

    /** The varying flag of the value each string variable holds, which concatenation reads (see StrConcat). */
    val varyingValue = BooleanArray(size)

    /** Work buffers of the string expressions, one each: a frame per activation keeps them apart. */
    private val buffers = arrayOfNulls<CharArray>(bufferCount)

    /** Buffer [index] with at least [size] characters, keeping its first [keep] characters when it has to grow. */
    fun buffer(
        index: Int,
        size: Int,
        keep: Int,
    ): CharArray {
        val current = buffers[index]
        if (current != null && current.size >= size) return current
        val grown = CharArray(maxOf(size, (current?.size ?: 0) * 2))
        if (current != null && keep > 0) System.arraycopy(current, 0, grown, 0, keep)
        buffers[index] = grown
        return grown
    }

    // The value of the last string expression evaluated: characters [viewFrom, viewTo) of viewArray, blanks from
    // viewTrail on, varying when viewVarying. Expressions publish their value here instead of allocating it.
    var viewArray: CharArray = EMPTY_CHARS
    var viewFrom = 0
    var viewTo = 0
    var viewTrail = 0
    var viewVarying = false

    fun view(
        array: CharArray,
        from: Int,
        to: Int,
        trail: Int,
        varying: Boolean,
    ) {
        viewArray = array
        viewFrom = from
        viewTo = to
        viewTrail = trail
        viewVarying = varying
    }

    private var scratch = CharArray(0)

    /** A work buffer of at least [size] characters, for a string built from values that it may overwrite. */
    fun scratch(size: Int): CharArray {
        if (scratch.size < size) scratch = CharArray(size)
        return scratch
    }
}

private val EMPTY_CHARS = CharArray(0)

private val NO_BIGS = arrayOfNulls<BigDecimal>(0)

private val NO_STRUCTURES = arrayOfNulls<Value>(0)

private val NO_STRINGS = arrayOfNulls<StringValue>(0)

private val NO_TEXTS = arrayOfNulls<String>(0)

/** The most digits whose scaled value always fits a long; a variable with more digits is a big one. */
private const val LONG_DIGITS = 18

/** A numeric expression evaluated on native values: a long scaled by [scale] decimal digits. */
internal abstract class LongExpr(
    val scale: Int,
) {
    /** The value times 10^[scale]; ArithmeticException when a long overflows. */
    abstract fun eval(f: Frame): Long

    /** Whether the old runtime would give a DecimalValue for this expression. */
    abstract fun isDecimal(f: Frame): Boolean

    /** The value the old runtime computes, failing only where it fails: the path taken when a long overflows. */
    abstract fun big(f: Frame): BigDecimal

    /** The value scaled by [target] decimal digits, truncated toward zero as assignments do. */
    fun valueAt(
        f: Frame,
        target: Int,
    ): Long =
        try {
            rescale(eval(f), scale, target)
        } catch (e: ArithmeticException) {
            big(f).setScale(target, RoundingMode.DOWN).unscaledValue().longValueExact()
        }
}

/** [v] scaled by [from] decimal digits, scaled by [to] instead: truncated toward zero when [to] is smaller. */
private fun rescale(
    v: Long,
    from: Int,
    to: Int,
): Long =
    when {
        to == from -> v
        to > from -> Math.multiplyExact(v, TEN_POWERS[to - from])
        else -> v / TEN_POWERS[from - to]
    }

internal abstract class BoolExpr {
    abstract fun eval(f: Frame): Boolean
}

internal abstract class NativeStmt {
    abstract fun exec(f: Frame): Int
}

/** Compiled native form of a program, or null when the program cannot run natively. */
internal class NativeProgram(
    private val slots: Array<AbstractDataDefinition>,
    private val slotScales: IntArray,
    private val main: Array<NativeStmt>,
    private val bufferCount: Int,
    /** False for the slots that exist only in the frame: the locals of native procedures and the call results. */
    private val synced: BooleanArray,
    private val procedureCount: Int,
    /** Where a GOTO resumes in the main body; null when the program has no GOTO, TAG or CABxx. */
    private val jumps: Jumps?,
) {
    /** The variables of more than 18 digits, whose value may not fit a long. */
    private val bigSlots = BooleanArray(slots.size) { isBig(slots[it]) }
    private val hasBigSlots = bigSlots.any { it }
    private val hasStructureSlots = slotScales.any { it == STRUCTURE_SCALE }

    /**
     * The main body, resumed at its TAG after every GOTO, as InternalInterpreter.execute(MainBody) does. A TAG it does
     * not have is left to the old runtime, which reports it, with the values written back.
     */
    private fun runWithJumps(
        f: Frame,
        jumps: Jumps,
    ) {
        var index = -1
        while (true) {
            try {
                if (index < 0) execBlock(main, f) else jumps.runFrom(index, f)
                return
            } catch (e: ControlFlowException) {
                val tag = tagOf(e) ?: throw e
                index = jumps.indexOf(tag)
                if (index < 0) throw e
            }
        }
    }

    /** A LEAVE or an ITER of a subroutine called out of a loop: the exception of the old runtime. */
    private fun leaveMain(signal: Int) {
        when (signal) {
            LEAVE, HANDED_OVER_LEAVE -> throw LeaveException()
            ITER, HANDED_OVER_ITER -> throw IterException()
        }
    }

    /**
     * Runs the program; false, before running anything, when a variable it holds has no value (a parameter not
     * passed): the old runtime reports the error where the program reads it.
     */
    fun run(interpreter: InternalInterpreter): Boolean {
        val sync = Sync(interpreter, slots, slotScales, bigSlots, synced)
        val frame = Frame(slots.size, interpreter, sync, bufferCount, hasBigSlots, procedureCount, hasStructureSlots, trackable)
        if (!sync.loadFirst(frame)) return false
        val watched = if (trackable) sync.watch(frame) else null
        try {
            if (jumps == null) {
                val signal = execBlock(main, frame)
                if (signal != NORMAL) leaveMain(signal)
            } else {
                runWithJumps(frame, jumps)
            }
        } finally {
            sync.flush(frame)
            if (watched != null && watched.writes === frame.writes) watched.writes = null
        }
        return true
    }

    /**
     * Whether the frame can know what changed in the symbol table during a call (see Sync.loadChanged): every variable
     * it synchronizes is a variable of the program (stored in its symbol table, not a STATIC of a procedure nor a local
     * of a procedure the old runtime runs) held as a number, an indicator or a string; the data structures and
     * arrays it holds as values may change in their storage, which the table does not see.
     */
    private val trackable =
        slots.indices.any { synced[it] } &&
            slots.indices.all {
                !synced[it] ||
                    (slots[it].scope.visibility == Visibility.Program && !slots[it].static && slotScales[it] != STRUCTURE_SCALE)
            }
}

/** Copies values between the symbol table and the native frame. */
internal class Sync(
    private val interpreter: InternalInterpreter,
    private val slots: Array<AbstractDataDefinition>,
    /** The decimal digits of each variable: the scale of its long. */
    private val slotScales: IntArray,
    /** The variables of more than 18 digits (see [Frame.bigs]). */
    private val bigSlots: BooleanArray,
    /** The slots that have a variable in the symbol table (see [NativeProgram.synced]). */
    private val synced: BooleanArray,
) {
    /**
     * [load] at the start of the program; false, and the frame is not to be used, when a variable has no value in the
     * symbol table (see InterpreterStatus.getVar).
     */
    fun loadFirst(f: Frame): Boolean {
        val symbolTable = interpreter.getGlobalSymbolTable()
        for (i in slots.indices) {
            if (!synced[i]) continue
            val data = slots[i]
            if (data.static && data !in symbolTable.getStaticSymbolTable(data.scope.reference!!)) continue
            val value = symbolTable[data]
            if (value is NullValue) return false
            loadValue(f, i, value)
            if (slotScales[i] == STRING_SCALE) recordString(f, i, value)
        }
        return true
    }

    fun load(f: Frame) {
        val symbolTable = interpreter.getGlobalSymbolTable()
        for (i in slots.indices) if (synced[i]) loadSlot(f, symbolTable, i)
        // Everything is read: what was stored before is known
        f.writes?.reset()
    }

    /** The slot of each variable synchronized, by its data (equal by name, as the symbol table finds it). */
    private val syncedSlots: HashMap<AbstractDataDefinition, Int> by lazy(LazyThreadSafetyMode.NONE) {
        val map = HashMap<AbstractDataDefinition, Int>()
        for (i in slots.indices) if (synced[i]) map[slots[i]] = i
        map
    }

    /** The string variables synchronized. */
    private val stringSlots: IntArray by lazy(LazyThreadSafetyMode.NONE) {
        slots.indices.filter { synced[it] && slotScales[it] == STRING_SCALE }.toIntArray()
    }

    /**
     * Starts recording what is stored in the symbol table of the program for [f] (see [loadChanged]); the table, or
     * null when the frame cannot know it: the table is not a SymbolTable, or another frame records it already (a
     * program that runs again inside itself on the same table), whose records then count the stores of this frame.
     */
    fun watch(f: Frame): SymbolTable? {
        val table = interpreter.getGlobalSymbolTable().programSymbolTable as? SymbolTable ?: return null
        if (table.writes != null) return null
        val log = WriteLog()
        f.writes = log
        table.writes = log
        return table
    }

    /**
     * As [load], after everything was written to the symbol table ([flush]) and a statement or a call ran on the old
     * runtime: reads again only what may have changed, the variables stored in the table since the frame last read it
     * all and the strings whose value was changed in place (see [Frame.tableStrings]). Everything when the frame does
     * not record the stores, or when they were too many to record.
     */
    fun loadChanged(f: Frame) {
        val log = f.writes
        if (log == null || log.lost) {
            load(f)
            return
        }
        val symbolTable = interpreter.getGlobalSymbolTable()
        if (log.size > 0) {
            val syncedSlots = syncedSlots
            for (k in 0 until log.size) {
                val slot = syncedSlots[log[k]] ?: continue
                loadSlot(f, symbolTable, slot)
            }
        }
        val strings = f.tableStrings
        val texts = f.tableTexts
        val varying = f.tableVarying
        for (i in stringSlots) {
            val value = strings[i]
            if (value == null || value.value !== texts[i] || value.varying != varying[i]) loadSlot(f, symbolTable, i)
        }
        log.reset()
    }

    /**
     * [loadChanged] ([load] when not [onlyChanged]) after a statement or a call of the main program that can run any
     * program: false, and the program is handed over to the old runtime (see [Frame.handedOver]), when a variable no
     * longer has a value in the symbol table.
     */
    fun loadOrHandOver(
        f: Frame,
        onlyChanged: Boolean,
        blocks: BlockSources,
    ): Boolean {
        try {
            if (onlyChanged) loadChanged(f) else load(f)
            return true
        } catch (e: IllegalArgumentException) {
            // What SymbolTable gives for a variable without a value; a table cleared is always read whole
            f.blocks = blocks
            return false
        }
    }

    /** Notes that the symbol table holds [value] for string slot [i] (see [Frame.tableStrings]). */
    private fun recordString(
        f: Frame,
        i: Int,
        value: Value,
    ) {
        val strings = f.tableStrings
        if (strings.isEmpty()) return
        if (value is StringValue) {
            strings[i] = value
            f.tableTexts[i] = value.value
            f.tableVarying[i] = value.varying
        } else {
            strings[i] = null
        }
    }

    /** The string the symbol table holds for slot [i], once the frame's is written there; null for a slot of the frame only. */
    fun heldValue(
        f: Frame,
        i: Int,
    ): StringValue? {
        if (!synced[i]) return null
        val symbolTable = interpreter.getGlobalSymbolTable()
        flushSlot(f, symbolTable, i)
        return symbolTable[slots[i]] as? StringValue
    }

    fun flush(f: Frame) {
        val symbolTable = interpreter.getGlobalSymbolTable()
        for (i in slots.indices) if (synced[i]) flushSlot(f, symbolTable, i)
    }

    /** Reads again only [only]; the slots must have been flushed first. */
    fun load(
        f: Frame,
        only: IntArray,
    ) {
        if (only.isEmpty()) return
        val symbolTable = interpreter.getGlobalSymbolTable()
        for (i in only) loadSlot(f, symbolTable, i)
    }

    fun flush(
        f: Frame,
        only: IntArray,
    ) {
        if (only.isEmpty()) return
        val symbolTable = interpreter.getGlobalSymbolTable()
        for (i in only) flushSlot(f, symbolTable, i)
    }

    private fun loadSlot(
        f: Frame,
        symbolTable: ISymbolTable,
        i: Int,
    ) {
        val data = slots[i]
        // STATIC data is stored at the first call of its procedure: until then its slot is not read
        if (data.static && data !in symbolTable.getStaticSymbolTable(data.scope.reference!!)) return
        val value = symbolTable[data]
        loadValue(f, i, value)
        if (slotScales[i] == STRING_SCALE) recordString(f, i, value)
    }

    /** The decimals of slot [i]; -1 for a string. */
    fun scaleOf(i: Int) = slotScales[i]

    /** Puts [value] in slot [i], as the variable of the slot would hold it. */
    fun loadValue(
        f: Frame,
        i: Int,
        value: Value,
    ) {
        val scale = slotScales[i]
        if (scale == BOOLEAN_SCALE) {
            f.longs[i] = if ((value as? BooleanValue ?: value.asBoolean()).value) 1 else 0
            f.dirty[i] = false
            return
        }
        if (scale == STRUCTURE_SCALE) {
            f.structures[i] = value
            f.dirty[i] = false
            return
        }
        if (scale < 0) {
            loadString(f, i, value)
            // Not known to be the value of the symbol table: see recordString
            if (f.tableStrings.isNotEmpty()) f.tableStrings[i] = null
            return
        }
        if (bigSlots[i]) {
            loadBig(f, i, value, scale)
            return
        }
        when (value) {
            is IntValue -> {
                f.longs[i] = rescale(value.value, 0, scale)
                f.decimal[i] = false
            }
            is DecimalValue -> {
                // Truncated toward zero as the interpreter coerces it, should it have more decimals than its type
                f.longs[i] =
                    value.value
                        .setScale(scale, RoundingMode.DOWN)
                        .unscaledValue()
                        .longValueExact()
                f.decimal[i] = true
            }
            else -> {
                f.longs[i] = rescale(value.asInt().value, 0, scale)
                f.decimal[i] = false
            }
        }
        f.dirty[i] = false
    }

    /** A variable of more than 18 digits: in its long when the value fits, in [Frame.bigs] otherwise. */
    private fun loadBig(
        f: Frame,
        i: Int,
        value: Value,
        scale: Int,
    ) {
        val decimal = value is DecimalValue
        val number =
            when (value) {
                is IntValue -> BigDecimal.valueOf(value.value)
                is DecimalValue -> value.value
                else -> BigDecimal.valueOf(value.asInt().value)
            }.setScale(scale, RoundingMode.DOWN)
        val unscaled = number.unscaledValue()
        if (unscaled.bitLength() < 64) {
            f.longs[i] = unscaled.toLong()
            f.bigs[i] = null
        } else {
            f.bigs[i] = number
        }
        f.decimal[i] = decimal
        f.dirty[i] = false
    }

    /** A string: a fixed-length one padded with blanks or truncated to its length, a varying one up to its length. */
    private fun loadString(
        f: Frame,
        i: Int,
        value: Value,
    ) {
        val type = slots[i].type as StringType
        val length = type.length
        val target = f.chars[i] ?: CharArray(length).also { f.chars[i] = it }
        val stringValue = value as? StringValue
        val text = stringValue?.value ?: value.asString().value
        val n = minOf(length, text.length)
        text.toCharArray(target, 0, 0, n)
        if (type.varying) {
            f.lens[i] = n
            f.blankFrom[i] = n
        } else {
            if (n < length) target.fill(' ', n, length)
            // The stored value is padded: its own trailing blanks are part of the blank tail
            var blanks = n
            while (blanks > 0 && target[blanks - 1] == ' ') blanks--
            f.blankFrom[i] = blanks
        }
        f.varyingValue[i] = stringValue?.varying ?: false
        f.dirty[i] = false
    }

    private fun flushSlot(
        f: Frame,
        symbolTable: ISymbolTable,
        i: Int,
    ) {
        if (f.dirty[i]) {
            val value = valueOf(f, i)
            val writes = f.writes
            if (writes == null) {
                symbolTable[slots[i]] = value
            } else {
                // What the frame holds: not to be read again
                writes.muted = true
                try {
                    symbolTable[slots[i]] = value
                } finally {
                    writes.muted = false
                }
                // The table keeps the instance stored (Value.forType gives a StringValue back as it is)
                if (slotScales[i] == STRING_SCALE) recordString(f, i, value)
            }
            f.dirty[i] = false
        }
    }

    /** The value of slot [i] as the symbol table would hold it (see [flushSlot]). */
    fun valueOf(
        f: Frame,
        i: Int,
    ): Value =
        if (slotScales[i] == BOOLEAN_SCALE) {
            if (f.longs[i] != 0L) BooleanValue.TRUE else BooleanValue.FALSE
        } else if (slotScales[i] == STRUCTURE_SCALE) {
            f.structures[i]!!
        } else if (slotScales[i] < 0) {
            // What the old runtime stores after an assignment: coerced to the type, varying or not
            if ((slots[i].type as StringType).varying) {
                StringValue(String(f.chars[i]!!, 0, f.lens[i]), true)
            } else {
                StringValue(String(f.chars[i]!!), false)
            }
        } else if (bigSlots[i] && f.bigs[i] != null) {
            // Only a decimal value is kept there (see BigAssign)
            DecimalValue(f.bigs[i]!!)
        } else if (f.decimal[i]) {
            DecimalValue(BigDecimal.valueOf(f.longs[i], slotScales[i]))
        } else {
            IntValue(rescale(f.longs[i], slotScales[i], 0))
        }
}

private fun execBlock(
    stmts: Array<NativeStmt>,
    f: Frame,
): Int {
    // A thread interrupt stops the program, as in the old runtime: checked once per block, so once per loop pass,
    // rather than before every statement
    if (Thread.currentThread().isInterrupted) throw InterruptedException()
    for (s in stmts) {
        val signal = s.exec(f)
        if (signal != NORMAL) return if (signal == HANDED_OVER) goOnWithBlock(stmts, s, f) else signal
    }
    return NORMAL
}

/** What follows [last] in the block [stmts], on the old runtime, once the program is handed over (see [Frame.handedOver]). */
private fun goOnWithBlock(
    stmts: Array<NativeStmt>,
    last: NativeStmt,
    f: Frame,
): Int {
    var next = 0
    for (s in stmts) {
        next += if (s is CopyRun) s.size else 1
        if (s === last) break
    }
    val source = f.blocks!![stmts]!!
    return f.runOnOld(source.subList(next, source.size))
}

/** The condition of a DOWxx or DOUxx, as their execute tests it. */
private fun holds(
    interpreter: InternalInterpreter,
    operator: ComparisonOperator,
    factor1: Expression,
    factor2: Expression,
) = operator.verify(factor1, factor2, interpreter, interpreter.getLocalizationContext().charset).isVerified

/** The block [stmts] from its start, on the runtime the program is on (see [Frame.handedOver]). */
private fun startBlock(
    stmts: Array<NativeStmt>,
    f: Frame,
): Int = if (f.handedOver && stmts.isNotEmpty()) f.runOnOld(f.blocks!![stmts]!!) else execBlock(stmts, f)

/**
 * What the loop [stmt] does after a pass that ended with [signal], once the program is handed over to the old runtime
 * (see [Frame.handedOver]): the rest of the loop as its execute runs it. [state] is what the old runtime keeps of the
 * loop out of the symbol table: the counter of a DO without an index, the step of a FOR.
 */
private fun goOnWithLoop(
    stmt: Statement,
    f: Frame,
    signal: Int,
    state: Long = 0,
): Int {
    if (signal == HANDED_OVER_LEAVE) return HANDED_OVER
    val interpreter = f.interpreter

    // Whether to go on: an ITER only ends the pass
    fun pass(body: List<Statement>) = f.runOnOld(body) != HANDED_OVER_LEAVE

    when (stmt) {
        is DoStmt -> {
            val end = interpreter.optimizedIntExpression(stmt.endLimit)
            val index = stmt.index
            if (index == null) {
                var counter = state + 1
                while (counter <= end() && pass(stmt.body)) counter++
            } else {
                do {
                    interpreter.assign(index, PlusExpr(index, IntLiteral(1), stmt.position))
                } while (interpreter.eval(index).asInt().value <= end() && pass(stmt.body))
            }
        }
        is ForStmt -> {
            val index = stmt.iterDataDefinition()
            do {
                interpreter.increment(index, state)
            } while (interpreter.enterCondition(interpreter[index], interpreter.eval(stmt.endValue), stmt.downward) && pass(stmt.body))
        }
        is DowStmt -> while (interpreter.eval(stmt.endExpression).asBoolean().value && pass(stmt.body)) Unit
        is DouStmt -> while (!interpreter.eval(stmt.endExpression).asBoolean().value && pass(stmt.body)) Unit
        is DOWxxStmt -> while (holds(interpreter, stmt.comparisonOperator, stmt.factor1, stmt.factor2) && pass(stmt.body)) Unit
        is DOUxxStmt -> while (holds(interpreter, stmt.comparisonOperator, stmt.factor1, stmt.factor2) && pass(stmt.body)) Unit
        else -> stmt.nodeError("Not a loop")
    }
    return HANDED_OVER
}

/**
 * The statements of [cu] and of its subroutines, nested ones included. Walked from the statements rather than from
 * [cu]: walking a whole compilation unit reads the derived properties of its data definitions, and those of the fields
 * fail in a program deserialized from its compiled form, whose fields do not get their data structure back as parent.
 */
private fun statementsOf(cu: CompilationUnit): List<Statement> =
    (cu.main.stmts + cu.subroutines.flatMap { it.stmts }).explode(preserveCompositeStatement = true)

/**
 * The type of [expr], null when it cannot be known. Some failures of Expression.type() are also reported to the error
 * callback and kept among the errors of the program (Node.todo, Node.error), so that the program fails although the
 * failure was caught: an expression whose type would fail that way is not asked (see [typeFailsLoudly]).
 */
private fun typeOrNull(expr: Expression): com.smeup.rpgparser.interpreter.Type? {
    if (typeFailsLoudly(expr)) return null
    return runCatching { expr.type() }.getOrNull()
}

/**
 * Whether Expression.type() of [expr] reaches a failure it reports: the type of a procedure call out of an EVAL, which
 * is not known before the call, or %LEN or another expression type() has no case for without variables. It follows the branches of type() that
 * ask the type of an operand; the others compute it from the variables in the expression, and stop there.
 */
private fun typeFailsLoudly(expr: Expression): Boolean =
    when (expr) {
        is FunctionCall -> expr.parent !is EvalStmt
        is ArrayAccessExpr -> typeFailsLoudly(expr.array)
        is SubstExpr -> typeFailsLoudly(expr.string)
        is SubarrExpr -> typeFailsLoudly(expr.array)
        is PlusExpr -> typeFailsLoudly(expr.left) || typeFailsLoudly(expr.right)
        is MinusExpr -> typeFailsLoudly(expr.left) || typeFailsLoudly(expr.right)
        is LenExpr -> expr.value !is DataRefExpr && expr.value.collectByType(DataRefExpr::class.java).isEmpty()
        is DataRefExpr, is StringLiteral, is IntLiteral, is RealLiteral, is IndicatorExpr, is GlobalIndicatorExpr,
        is HiValExpr, is LowValExpr, is QualifiedAccessExpr, is OnRefExpr, is OffRefExpr, is FigurativeConstantRef,
        -> false
        // The others (a product of a call and a literal, for example): type() counts the variables in them and
        // reports an error when there is none
        else -> expr.collectByType(DataRefExpr::class.java).isEmpty()
    }

/** Compiles programs to their native form. */
internal object NativeCompiler {
    /** The native form of [cu], compiled once and kept on it; null when [cu] cannot run natively. */
    fun programFor(
        cu: CompilationUnit,
        interpreter: InternalInterpreter,
    ): NativeProgram? {
        // Z-ADD compiles differently with ZAddLegacyFlag, which a run can change: the cache keeps the setting it used
        val zaddLegacy = interpreter.getSystemInterface().getFeaturesFactory().isZAddLegacyEnabled()
        val cached = cu.nativeProgram as? CompiledProgram
        if (cached != null && cached.zaddLegacy == zaddLegacy) return cached.program
        // A variable that a delegated statement in a loop or subroutine names costs a synchronization at every run of
        // that statement: it stays on the old runtime. Only the statements that cannot run natively whatever their
        // variables exclude them: the statements delegated because of an excluded variable synchronize the others they
        // name, rather than excluding them in turn (which can leave nothing native).
        // `%LEN(X) = n` changes the type of X while the program runs: X stays on the old runtime
        val resized = resizedStrings(cu)
        val groups = storageGroups(cu)
        // The data each procedure reaches, found once for all the passes (see Compilation.reachedData)
        val reached = HashMap<String, Reached>()
        var compilation = Compilation(interpreter, resized, resized, zaddLegacy, groups, reached)
        compilation.compileProgram(cu)
        val excluded = resized + compilation.namedByDelegated()
        if (excluded.size > resized.size) {
            compilation = Compilation(interpreter, excluded, resized, zaddLegacy, groups, reached)
            compilation.compileProgram(cu)
            // A long string still named by a delegated statement in a loop would be copied out and back at every run
            // of that statement, which costs more than leaving its native statements to the old runtime
            val costly = compilation.namedByDelegated().filter { isCostlyToSync(it) }
            if (costly.isNotEmpty()) {
                compilation = Compilation(interpreter, excluded + costly, resized, zaddLegacy, groups, reached)
                compilation.compileProgram(cu)
            }
        }
        val compiled = compilation.program
        cu.nativeProgram = CompiledProgram(zaddLegacy, compiled)
        NativeRuntime.compiled?.invoke(cu, if (compiled == null) null else compilation.delegatedStatements())
        return compiled
    }

    /** The variables that some `EVAL %LEN(X) = n` of [cu] or of its procedures (not children of [cu]) resizes. */
    private fun resizedStrings(cu: CompilationUnit): Set<AbstractDataDefinition> =
        (listOf(cu) + cu.procedures.orEmpty())
            .flatMap { statementsOf(it) }
            .filterIsInstance<EvalStmt>()
            .mapNotNullTo(HashSet()) { ((it.target as? LenExpr)?.value as? DataRefExpr)?.variable?.referred }

    /**
     * The data structures of the program that may share their storage with another one, each mapped to one data
     * structure of the program that stands for all the structures it may share storage with (see
     * Compilation.storageOf): the old runtime passes a structure to a parameter as the value it holds. Found over the
     * whole program, its procedures included ([cu] may be one of them), whatever the statement runs: a structure given
     * to a parameter that is a structure is in the group of the parameter. All those that PARM lines name, of a CALL, a
     * PLIST or the *ENTRY PLIST, are in one group: a structure is passed, and given back, as the value itself, so a
     * caller may pass the same one twice, factor 2 of a PARM and its result hold the same value (issue #1049), as factor 1
     * and the result of an *ENTRY one do, and a program called may give the same value back for two of them, also one it got at
     * an earlier call (NATIVE483, NATIVE484). Factor 1 of a CALL gets a copy (SymbolTableCaller.moveToFactor1).
     * `EVAL DS1 = DS2` and `EVAL DS = P()` of a procedure returning a structure give the target a new copy
     * (InternalInterpreter.copyDataStructure, issue #978): they share nothing.
     */
    private fun storageGroups(cu: CompilationUnit): Map<AbstractDataDefinition, AbstractDataDefinition> {
        val program = cu.getContainingCompilationUnit() ?: cu
        val units = listOf(program) + program.procedures.orEmpty()
        val parent = HashMap<AbstractDataDefinition, AbstractDataDefinition>()

        fun find(data: AbstractDataDefinition): AbstractDataDefinition {
            var root = data
            while (true) root = parent[root]?.takeIf { it != root } ?: break
            return root
        }

        fun union(
            a: AbstractDataDefinition,
            b: AbstractDataDefinition,
        ) {
            parent.putIfAbsent(a, a)
            parent.putIfAbsent(b, b)
            val ra = find(a)
            val rb = find(b)
            if (ra != rb) parent[ra] = rb
        }

        // A procedure is resolved when the old runtime first calls it: until then a name means one of its own data,
        // or else data of the program. Its declared data only: allDataDefinitions, read before the resolution, would
        // keep the data its statements declare out of it
        val ofProgram = program.dataDefinitions.associateBy { it.name.uppercase() }
        // By identity: a compilation unit is a data class, whose hash code walks its whole tree
        val own = java.util.IdentityHashMap<CompilationUnit, Map<String, AbstractDataDefinition>>()
        for (unit in units.drop(1)) {
            own[unit] = (unit.dataDefinitions + unit.proceduresParamsDataDefinitions.orEmpty()).associateBy { it.name.uppercase() }
        }

        fun structure(
            variable: ReferenceByName<AbstractDataDefinition>?,
            unit: CompilationUnit,
        ): AbstractDataDefinition? {
            val name = variable?.name?.uppercase() ?: return null
            val data = variable.referred ?: own[unit]?.get(name) ?: ofProgram[name]
            return (data as? DataDefinition)?.takeIf { isStructure(it) }
        }

        val passed = LinkedHashSet<AbstractDataDefinition>()
        for (unit in units) {
            for (stmt in statementsOf(unit)) {
                for (param in (stmt as? CallStmt)?.params ?: (stmt as? PlistStmt)?.params ?: continue) {
                    val received = param.factor1.takeIf { stmt is PlistStmt && stmt.isEntry }
                    structure(param.result, unit)?.let { passed += it }
                    for (moved in listOf(param.factor2, received)) structure((moved as? DataRefExpr)?.variable, unit)?.let { passed += it }
                }
            }
        }
        for (data in passed.drop(1)) union(passed.first(), data)

        val procedures = units.drop(1).associateBy { it.procedureName?.uppercase() }
        // Only a parameter that is a data structure joins a group: without one, the calls need not be looked for (a walk
        // of every expression of the program)
        val structureParameters =
            units.drop(1).any { unit -> unit.proceduresParamsDataDefinitions.orEmpty().any { it.type is DataStructureType } }
        for (unit in if (structureParameters) units else emptyList()) {
            for (stmt in statementsOf(unit)) {
                for (call in stmt.collectByType(FunctionCall::class.java)) {
                    val parameters = procedures[call.function.name.uppercase()]?.proceduresParamsDataDefinitions ?: continue
                    for (k in call.args.indices) {
                        val parameter = parameters.getOrNull(k)?.takeIf { it.type is DataStructureType } ?: continue
                        structure((call.args[k] as? DataRefExpr)?.variable, unit)?.let { union(it, parameter) }
                    }
                }
            }
        }
        if (parent.isEmpty()) return emptyMap()
        // Each group stands as one of its structures of the program: the checks see only the data of the program. A
        // structure local to a procedure in the group of one of the program stands as it too: it may hold its storage
        val structures = program.dataDefinitions.filter { isStructure(it) && it in parent }
        val standing = HashMap<AbstractDataDefinition, AbstractDataDefinition>()
        for (data in structures) standing.putIfAbsent(find(data), data)
        val groups = HashMap<AbstractDataDefinition, AbstractDataDefinition>()
        for (data in parent.keys) standing[find(data)]?.let { groups[data] = it }
        return groups
    }

    /** Whether [data] is a data structure, with occurrences or not: a value that assignments can share. */
    private fun isStructure(data: DataDefinition) = data.type is DataStructureType || data.type is OccurableDataStructureType

    /** What a compilation unit keeps: the native program, null when it cannot run natively. */
    private class CompiledProgram(
        val zaddLegacy: Boolean,
        val program: NativeProgram?,
    )
}

private class Compilation(
    private val interpreter: InternalInterpreter,
    private val excluded: Set<AbstractDataDefinition>,
    /** The strings `%LEN(X) = n` resizes, among [excluded]: the only data of [excluded] a local can be (see [isExcluded]). */
    private val resized: Set<AbstractDataDefinition>,
    /** Z-ADD truncates to the target digits (ZAddLegacyFlag): it stays on the old runtime. */
    private val zaddLegacy: Boolean,
    /** The data structures that may share their storage, each with the one that stands for its group (see [storageOf]). */
    private val storageGroups: Map<AbstractDataDefinition, AbstractDataDefinition>,
    /**
     * The data each procedure called reaches (see [reachedData]), by the name of the call, [NOT_REACHABLE] for none
     * known: the same for every call of that name, and for every pass of a compile of the program.
     */
    private val reached: MutableMap<String, Reached> = HashMap(),
) {
    var program: NativeProgram? = null
        private set

    private val slots = SlotMap()

    // Compiled once, also when called from several places or from itself
    private val subroutines = LinkedHashMap<com.smeup.rpgparser.parsing.ast.Subroutine, SubroutineBody>()
    private val delegated = mutableListOf<Delegation>()

    /** Delegated statements that can run many times: in a loop or a subroutine. */
    private val repeatedDelegated = mutableListOf<Delegation>()

    /** How many loop or subroutine bodies the statement being compiled is in. */
    private var repeatDepth = 0

    /**
     * The statements compiled, in order, with their native form: a GOTO resumes at any of them (see [jumpsOf]).
     * Truncated by [undo] with the slots they may use.
     */
    private val compiledStmts = ArrayList<Statement>()
    private val compiledNatives = ArrayList<NativeStmt>()

    /** Loops compiled natively: without any, nothing runs often enough to repay the synchronizations. */
    private var nativeLoops = 0

    /** The work buffers the string expressions use, one each (see [Frame.buffer]). */
    private var bufferCount = 0

    /** Whether the expression being compiled may read big variables: its statement handles values beyond a long. */
    private var allowBig = false

    /**
     * Whether the string expression being compiled may read unlimited strings of the program (see [unlimitedStr]): the
     * value of an EVAL into a string, only in concatenations and %TRIM (see [withUnlimitedReads]).
     */
    private var unlimitedReads = false

    /** The numbers the old runtime holds read so far by [compileWithOldNumbers]: a change tells one was read. */
    private var oldNumbersRead = 0

    /** The native procedure being compiled, null for the program. */
    private var scope: ProcedureScope? = null

    /** The data that lives only in the frame: locals of native procedures, arguments and results of calls. */
    private val frameOnly: MutableSet<AbstractDataDefinition> = java.util.Collections.newSetFromMap(java.util.IdentityHashMap())

    /** The procedures compiled for native calls, by compilation unit; null for one that cannot run natively. */
    private val procedures = LinkedHashMap<CompilationUnit, NativeProcedure?>()

    /** The slot holding the result of each call of the statement being compiled (see [compileCalls]). */
    private val callResults = java.util.IdentityHashMap<FunctionCall, Int>()

    /**
     * The slot of [data], added when it has none yet; null when it cannot have one. A variable of the program, or a
     * local of the procedure being compiled: a local has a slot of its own, apart from the data of the same name of the
     * program or of other procedures (see [SlotMap]).
     */
    private fun slotFor(data: AbstractDataDefinition): Int? {
        val scope = scope
        val local = scope?.canonical(data)
        if (local != null) {
            // A STATIC one keeps its storage in the static symbol table of the procedure: synchronized as a variable
            // of the program, never saved nor set again by a call
            if (local.static) scope.statics += local else frameOnly += local
            return slots.put(local, local = true)
        }
        if (data !in interpreter.getGlobalSymbolTable()) return null
        return slots.put(data, local = false)
    }

    /** A slot that exists only in the frame, of [type]: an argument or the result of a call. */
    private fun frameSlot(
        name: String,
        type: com.smeup.rpgparser.interpreter.Type,
    ): Int {
        val data = DataDefinition(name = name, type = type)
        frameOnly += data
        scope?.temps?.add(data)
        return slots.put(data, local = false)
    }

    private inline fun <T> withBig(compile: () -> T): T {
        val previous = allowBig
        allowBig = true
        try {
            return compile()
        } finally {
            allowBig = previous
        }
    }

    private fun isBigSlot(slot: Int) = isBig(slots.keys[slot])

    /**
     * An assignment: a plain copy when the value is a variable with the decimals of the target and no more digits.
     * [checked] false for a slot of the frame only, whose value the statement checks itself.
     */
    private fun assign(
        slot: Int,
        value: LongExpr,
        targetScale: Int,
        checked: Boolean = true,
    ): NativeStmt {
        val data = slots.keys[slot]
        val limit = if (checked) digitLimit(data) else Long.MAX_VALUE
        val low = if (checked) lowLimit(data) else Long.MIN_VALUE
        val source = (value as? VarExpr)?.let { slots.keys[it.slot] }
        return if (value is VarExpr && value.scale == targetScale && digitLimit(source!!) <= limit && lowLimit(source) >= low) {
            CopyVar(slot, value.slot, targetScale > 0)
        } else {
            Assign(slot, value, targetScale, data, limit, low)
        }
    }

    private inline fun <T> repeated(compile: () -> T): T {
        repeatDepth++
        try {
            return compile()
        } finally {
            repeatDepth--
        }
    }

    /** The statements handed whole to the old runtime, for tests (see NativeRuntime.compiled). */
    fun delegatedStatements(): List<Statement> = delegated.mapNotNull { (it as? DelegatedStmt)?.stmt }

    /** The native variables that delegated statements name. */
    fun namedByDelegated(): Set<AbstractDataDefinition> =
        repeatedDelegated.flatMapTo(HashSet()) { d ->
            d.named
                ?.filter {
                    it in slots && it !in frameOnly
                }.orEmpty()
        }

    fun compileProgram(cu: CompilationUnit) {
        if (cu.procedureName != null) {
            rootProcedure = cu.procedureName
            rootLocals = (cu.allDataDefinitions + cu.proceduresParamsDataDefinitions.orEmpty()).mapTo(HashSet()) { it.name.uppercase() }
        }
        program = compile(cu)
    }

    /**
     * The names of the data of the procedure compiled as a program, when the old runtime runs one (a procedure that
     * does not run natively, compiled alone by its FunctionInterpreter): empty for a program.
     */
    private var rootLocals: Set<String> = emptySet()

    /**
     * The name of the procedure compiled as a program (see [rootLocals]), null for a program. A recursive call of it
     * stays on the old runtime: the native procedure would hold the very data of the procedure compiled as a program,
     * which the old runtime keeps in the symbol table of that call (NATIVE415 RF gave 1 for 120).
     */
    private var rootProcedure: String? = null

    /**
     * Whether [procedure], compiled inside the procedure compiled as a program (see [rootLocals]), names data of the
     * program that has the name of a local of that procedure. Data is found by name there (its symbol table and the
     * slots): the native procedure would read and write that local, where the old runtime reaches the data of the
     * program.
     */
    private fun namesRootLocal(procedure: CompilationUnit): Boolean {
        if (rootLocals.isEmpty()) return false
        val own =
            (procedure.allDataDefinitions + procedure.proceduresParamsDataDefinitions.orEmpty()).mapTo(HashSet()) {
                it.name.uppercase()
            }
        return statementsOf(procedure).any { stmt ->
            stmt.collectByType(DataRefExpr::class.java).any { ref ->
                val name =
                    ref.variable.referred
                        ?.name
                        ?.uppercase() ?: ref.variable.name.uppercase()
                name !in own && name in rootLocals
            }
        }
    }

    private fun compile(cu: CompilationUnit): NativeProgram? {
        val main = compileBlock(cu.main.stmts)
        // GOTO, TAG and CABxx jump across statements, as in the old runtime: the main body and each subroutine resume
        // at the TAG in their statements flattened (see Jumps)
        val jumps = if (statementsOf(cu).any { it is GotoStmt || it is TagStmt || it is CabStmt }) jumpsOf(cu) else null
        // Nothing runs natively: the old runtime does it all, without the cost of the synchronizations. A procedure the
        // old runtime runs may hold nothing and still loop natively over data of the program (NATIVE417 PW). A program
        // with a statement on a file run natively runs natively all the same: with no slot there is nothing to
        // synchronize, and its file statements no longer need the old runtime (NATIVE466)
        if (slots.isEmpty() && (cu.procedureName == null || nativeLoops == 0) && !(cu.procedureName == null && runsFiles())) {
            return null
        }
        // A procedure without a native loop runs each statement once per call: the frame and the synchronizations of
        // every call cost more than the native statements save
        if (cu.procedureName != null && nativeLoops == 0) return null
        val data = slots.keys.toTypedArray()
        val synced = BooleanArray(data.size) { data[it] !in frameOnly }
        for (d in delegated) d.resolve(slots, synced)
        val compiled = procedures.values.filterNotNull()
        compiled.forEachIndexed { index, procedure -> procedure.resolve(index, slots, synced) }
        return NativeProgram(data, IntArray(data.size) { scaleOf(data[it]) }, main, bufferCount, synced, compiled.size, jumps)
    }

    /**
     * The jump tables of the main body of [cu] and of its subroutines, as the old runtime unwraps them. A statement
     * that has no native form yet (one in a statement left to the old runtime) is compiled on its own here, since a
     * GOTO can resume at it.
     */
    private fun jumpsOf(cu: CompilationUnit): Jumps {
        val main = jumpsOf(cu.main.stmts, null)
        // Its own subroutines only: those of a procedure compiled with it jump in the procedure. Compiling a statement
        // can compile a subroutine more: until every one has its table
        val own = java.util.Collections.newSetFromMap(java.util.IdentityHashMap<com.smeup.rpgparser.parsing.ast.Subroutine, Boolean>())
        own.addAll(cu.subroutines)
        while (true) {
            val (subroutine, body) = subroutines.entries.firstOrNull { it.key in own && it.value.jumps == null }?.toPair() ?: break
            body.main = main
            body.tag = subroutine.tag
            body.jumps = repeated { jumpsOf(subroutine.stmts, main) }
        }
        return main
    }

    private fun jumpsOf(
        stmts: List<Statement>,
        main: Jumps?,
    ): Jumps {
        val unwrapped = stmts.unwrap()
        val compiled = java.util.IdentityHashMap<Statement, NativeStmt>()
        for (i in compiledStmts.indices) compiled[compiledStmts[i]] = compiledNatives[i]
        val natives = Array(unwrapped.size) { compiled[unwrapped[it].statement] ?: compileStmt(unwrapped[it].statement) }
        val tags = HashMap<String, Int>()
        unwrapped.forEachIndexed { index, data ->
            val stmt = data.statement
            if (stmt is TagStmt) tags.putIfAbsent(stmt.tag.lowercase(), index)
        }
        return Jumps(natives, IntArray(unwrapped.size) { unwrapped[it].nextOperationOffset }, tags, main == null, unwrapped)
    }

    private fun compileBlock(stmts: List<Statement>): Array<NativeStmt> =
        fused(stmts.map { compileStmt(it) }).also { if (it.isNotEmpty()) blocks[it] = stmts }

    /**
     * What the old runtime runs when a statement hands the program over to it (see [Frame.handedOver]): the statements
     * that can do it keep it.
     */
    private val blocks = BlockSources()

    /**
     * [natives] with each run of two or more consecutive [CopyVar] made one [CopyRun], which copies them in their
     * order without a call each. A copy never fails nor jumps, so the run behaves as its statements one by one; the
     * jump tables of GOTO keep the statements one by one (see [jumpsOf]).
     */
    private fun fused(natives: List<NativeStmt>): Array<NativeStmt> {
        var i = 0
        val out = ArrayList<NativeStmt>(natives.size)
        while (i < natives.size) {
            var end = i
            while (end < natives.size && natives[end] is CopyVar) end++
            if (end - i >= 2) {
                @Suppress("UNCHECKED_CAST")
                out += CopyRun(natives.subList(i, end) as List<CopyVar>)
                i = end
            } else {
                out += natives[i]
                i++
            }
        }
        return out.toTypedArray()
    }

    private fun compileStmt(stmt: Statement): NativeStmt =
        compileStmtOnce(stmt).also {
            compiledStmts += stmt
            compiledNatives += it
        }

    private fun compileStmtOnce(stmt: Statement): NativeStmt {
        val native = if (canRunNatively(stmt)) compileNativeOrUndo(stmt) else null
        // A native procedure has no symbol table for the old runtime to run its statements on
        if (scope != null && (native == null || (native is ReportsOwnErrors && native.canFallBack()))) throw NotNative
        // Statements with a fallback to the old runtime report their own errors: the fallback must not be reported twice
        return native
            ?.let { if (it is ReportsOwnErrors || it is CopyVar) it else Wrapped(stmt, it) }
            ?.let { if (stmt.indicatorCondition != null) Conditioned(stmt, it) else it }
            ?: delegation(stmt)
                .also {
                    delegated += it
                    if (repeatDepth > 0) repeatedDelegated += it
                }.let {
                    // Not handed to the old runtime when its indicators do not let it run: there it would only log the
                    // line, and run its MUTE annotations, which keep it there
                    if (stmt.indicatorCondition != null && stmt.muteAnnotations.isEmpty()) Conditioned(stmt, it) else it
                }
    }

    /** [stmt] left to the old runtime, synchronizing the data it can reach (see [namedData]). */
    private fun delegation(stmt: Statement): DelegatedStmt {
        val calls = HashMap<String, CompilationUnit>()
        val named = namedData(stmt, calls)
        return DelegatedStmt(stmt, named, blocks, if (named == null) NO_CALLS else calls.map { CallGuard(it.key, it.value) }.toTypedArray())
    }

    /**
     * The data [stmt] can read or write, when it reaches data only by naming it (null when it may reach any data:
     * calls, subroutines, files, SQL and any statement not in [TRANSPARENT]). A procedure of the program reaches the
     * data of the caller only by naming it too: a call adds the data its procedure names (see [procedureData]), and
     * [calls] gets the procedure found for each name, which the statement checks at every run.
     */
    private fun namedData(
        stmt: Statement,
        calls: MutableMap<String, CompilationUnit>,
    ): Set<AbstractDataDefinition>? {
        val named = HashSet<AbstractDataDefinition>()
        for (node in stmt.collectByType(Node::class.java)) {
            when (node) {
                is FunctionCall -> named += procedureData(node.function.name, calls) ?: return null
                is Statement -> if (!isTransparent(node)) named += fileData(node) ?: return null
                is DataRefExpr -> named += node.variable.referred ?: return null
            }
        }
        return named
    }

    /**
     * The data a statement on a database file reaches besides the data it names: the fields of the record it reads
     * or writes, the fields of its KLIST and its INFDS. Null for any other statement, and when that data is not
     * known (a file whose fields were not related to its data, a KLIST not found).
     */
    private fun fileData(stmt: Statement): Set<AbstractDataDefinition>? =
        when (stmt) {
            is OpenStmt, is CloseStmt, is UnlockStmt, is FeodStmt -> emptySet()
            is AbstractReadEqualStmt -> recordData(stmt, stmt.name)?.let { record -> kListData(stmt, stmt.searchArg)?.let { record + it } }
            is AbstractReadStmt -> recordData(stmt, stmt.name)
            is AbstractStoreStmt -> recordData(stmt, stmt.name)
            is AbstractSetStmt -> kListData(stmt, stmt.searchArg)
            else -> null
        }

    /**
     * The fields of the record of the file or format [name], and its INFDS. A name matching no file of the program
     * (the native format name of a RENAME'd file) means the fields of all its database files.
     */
    private fun recordData(
        stmt: Statement,
        name: String,
        infds: Boolean = true,
    ): Set<AbstractDataDefinition>? {
        val data = HashSet<AbstractDataDefinition>()
        for (file in filesNamed(stmt, name) ?: return null) {
            val names = file.dataDefinitionNames()
            if (names.isEmpty()) return null
            // WRITE and UPDATE look the fields up by their name in the database
            for (field in names) interpreter.dataDefinitionByName(field)?.let { data += it }
            if (infds) file.infdsName?.let { infdsName -> interpreter.dataDefinitionByName(infdsName)?.let { data += it } }
        }
        return data
    }

    /** The INFDS of the files [recordData] counts for [name]. */
    private fun infdsData(
        stmt: Statement,
        name: String,
    ): Set<AbstractDataDefinition> =
        filesNamed(stmt, name)
            .orEmpty()
            .mapNotNull { file -> file.infdsName?.let { interpreter.dataDefinitionByName(it) } }
            .toSet()

    /** The database files of the file or format [name]: all of them when it matches none (see [recordData]). */
    private fun filesNamed(
        stmt: Statement,
        name: String,
    ): List<com.smeup.rpgparser.interpreter.FileDefinition>? {
        val files = stmt.getContainingCompilationUnit()?.fileDefinitions?.filter { it.fileType == FileType.DB } ?: return null
        val matching = files.filter { it.name.equals(name, ignoreCase = true) || it.internalFormatName.equals(name, ignoreCase = true) }
        return matching.ifEmpty { files }
    }

    /** The KLIST statements of each compilation unit, for [kListData]. */
    private val kLists = java.util.IdentityHashMap<CompilationUnit, List<KListStmt>>()

    /** The fields of the KLIST [searchArg] names (they are read by name), empty when it names no KLIST. */
    private fun kListData(
        stmt: Statement,
        searchArg: Expression?,
    ): Set<AbstractDataDefinition>? {
        if (searchArg == null || searchArg.type() !is KListType) return emptySet()
        val name = searchArg.render()
        // The old runtime keeps the KLISTs by name for the program and its procedures (the last one run wins): those
        // of the whole program
        val unit = stmt.getContainingCompilationUnit() ?: return null
        val cu = unit.getContainingCompilationUnit() ?: unit
        val fields =
            kLists
                .getOrPut(cu) {
                    val all = Collections.newSetFromMap(IdentityHashMap<KListStmt, Boolean>())
                    for (unit in listOf(cu) + cu.procedures.orEmpty()) all += unit.collectByType(KListStmt::class.java)
                    all.toList()
                }.filter { it.name.equals(name, ignoreCase = true) }
        if (fields.isEmpty()) return null
        val data = HashSet<AbstractDataDefinition>()
        for (field in fields.flatMap { it.fields }) data += interpreter.dataDefinitionByName(field) ?: return null
        return data
    }

    private fun isTransparent(stmt: Statement) = stmt::class in TRANSPARENT && (stmt !is ClearStmt || clearsOnlyItself(stmt))

    /**
     * [procedureData] of a call of [name] alone (with no procedure being analysed), found once for each name: every call
     * of a program reaches the same data, and finding it walks the whole procedure and those it calls.
     */
    private fun reachedData(name: String): Reached? {
        val known = reached[name]
        if (known != null) return known.takeIf { it !== NOT_REACHABLE }
        val calls = ProgramCalls()
        val data = procedureData(name, HashMap(), calls)?.let { Reached(it, calls.found) }
        reached[name] = data ?: NOT_REACHABLE
        return data
    }

    /**
     * The data the RPG procedure called [name], and the procedures it calls, name; null when it is not an RPG
     * procedure or when one of its statements may reach data it does not name. The procedure is found as the call
     * finds it, and added to [calls] (a procedure already there is being analysed: its data is collected once).
     *
     * A program that a CALL of the procedure calls can reach any data of this one through the program stack: null, or,
     * when [programCalls] is given, the data named all the same, with the CALL noted there.
     */
    private fun procedureData(
        name: String,
        calls: MutableMap<String, CompilationUnit>,
        programCalls: ProgramCalls? = null,
    ): Set<AbstractDataDefinition>? {
        val function =
            try {
                interpreter.getSystemInterface().findFunction(interpreter.getGlobalSymbolTable(), name)
            } catch (e: Exception) {
                null
            } as? RpgFunction ?: return null
        val procedure = function.compilationUnit
        if (calls.put(name, procedure) != null) return emptySet()
        // Its locals, which a name of the procedure means before any data of the program, live only during its call;
        // its STATIC data lasts from call to call
        val locals =
            (procedure.allDataDefinitions + procedure.proceduresParamsDataDefinitions.orEmpty())
                .filter {
                    !it.static
                }.mapTo(HashSet()) { it.name }
        val upperLocals = locals.mapTo(HashSet()) { it.uppercase() }
        val named = HashSet<AbstractDataDefinition>()
        for (node in statementsOf(procedure).flatMap { it.collectByType(Node::class.java) }) {
            when (node) {
                is FunctionCall -> named += procedureData(node.function.name, calls, programCalls) ?: return null
                is CallStmt -> (programCalls ?: return null).found = true
                // It only declares the PARM lines a CALL names
                is PlistStmt -> Unit
                // Its statements are analysed here too
                is MonitorStmt -> if (programCalls == null) return null
                // RETURN ends the procedure, EXSR runs one of its subroutines, analysed here too
                // RESET names its data by name: one of its locals, or else a variable of the program (see programResetData)
                is ResetStmt -> if (node.name.uppercase() !in upperLocals) named += programResetData(procedure, node.name) ?: return null
                // IN and OUT name their variable by name too: one of the program, when no procedure declares that name
                is InStmt -> named += programDataByName(procedure, node.dataReference) ?: return null
                is OutStmt -> named += programDataByName(procedure, node.dataReference) ?: return null
                // OCCUR names its data structure by name too: another occurrence current changes what its fields read
                is OccurStmt -> named += programDataByName(procedure, node.dataStructure) ?: return null
                // CALLP is the evaluation of its call, whose data is found as for a call in an EVAL (not with an error
                // indicator, which it sets)
                is Statement ->
                    if (!isTransparent(node) &&
                        node !is ReturnStmt &&
                        node !is ExecuteSubroutine &&
                        // KLIST only names its fields: the statements that use it reach them (see kListData)
                        node !is KListStmt &&
                        (node !is CallPStmt || node.errorIndicator != null)
                    ) {
                        // A statement on a database file reaches the data of the program it names by name (see
                        // compileFileStmt), and the status of the files and the indicators, which a statement does not
                        // read before a call natively (see cannotFail)
                        named += procedureFileData(node) ?: return null
                    }
                is DataRefExpr -> {
                    val data = node.variable.referred ?: return null
                    if (data.name !in locals) named += data
                }
            }
        }
        return named
    }

    /**
     * The data of the program a file statement of a procedure reaches (see [fileData]), when the native runtime can run
     * it there (see [compileFileStmt]); null otherwise.
     */
    private fun procedureFileData(stmt: Statement): Set<AbstractDataDefinition>? {
        if (stmt !is AbstractReadEqualStmt &&
            stmt !is AbstractReadStmt &&
            stmt !is AbstractSetStmt &&
            stmt !is AbstractStoreStmt &&
            stmt !is OpenStmt &&
            stmt !is CloseStmt
        ) {
            return null
        }
        if (stmt.collectByType(FunctionCall::class.java).isNotEmpty()) return null
        val data = fileData(stmt) ?: return null
        return data.takeIf { reachesOnlyProgramData(stmt, it) }
    }

    /**
     * The variable of the program that a statement of [procedure] names by [name] (IN, OUT, OCCUR); null when a
     * procedure of the program declares that name (the old runtime may find it in a caller).
     */
    private fun programDataByName(
        procedure: CompilationUnit,
        name: String,
    ): AbstractDataDefinition? {
        val program = procedure.getContainingCompilationUnit() ?: return null
        if (program.procedures.orEmpty().any { declaresName(it, name) }) return null
        return interpreter.getGlobalSymbolTable().dataDefinitionByName(name)
    }

    /**
     * [compile] for a statement whose [expressions] may call procedures: each call runs as a native procedure before
     * the statement, in the order of the old runtime (arguments first, from left to right), and the statement reads
     * its result. The statement reads its other data after the calls instead of before: allowed only when the
     * procedures do not name that data, or when the old runtime reads it at the same point (see [readInOldOrder]). [target], written after the calls in both runtimes, is not checked: an
     * element `op=` reads is read before the calls (see [ReadsBeforeCalls]). A call under AND or OR, which may not
     * run in the old runtime, or one after something that may fail (see [failsBeforeCalls]), leaves the statement to
     * the old runtime.
     */
    private fun compileCalls(
        expressions: List<Expression>,
        target: Expression?,
        compile: () -> NativeStmt?,
    ): NativeStmt? {
        val steps = callSteps(expressions, target) ?: return null
        if (steps.isEmpty()) return compile()
        val native = compile() ?: return null
        // A fallback would run the calls again
        if (native is ReportsOwnErrors && native.canFallBack()) return null
        if (target != null && target.collectByType(FunctionCall::class.java).isNotEmpty()) return null
        return WithCalls(steps, native, native as? ReadsBeforeCalls)
    }

    /**
     * A condition whose calls run every time it is evaluated, just before it (see [callSteps]): the condition of a DOW,
     * a DOU, a WHEN, an IF or an ELSEIF, which the old runtime evaluates once per test, or not at all.
     */
    private fun compileCondition(
        expr: Expression,
        loop: Boolean = false,
    ): BoolExpr? {
        val steps = callSteps(listOf(expr)) ?: return oldCondition(expr, loop)
        val condition = compileBool(expr) ?: return if (steps.isEmpty()) oldCondition(expr, loop) else null
        return if (steps.isEmpty()) condition else BoolWithCalls(steps, condition)
    }

    /**
     * A condition the native runtime does not compute, of the main program and without calls: the old runtime
     * evaluates it (see [OldCondition]), so that the statement and its blocks still run natively. Its variables count
     * as named by a delegated statement, repeated when [loop] (the condition of a DOW or a DOU) or in a loop.
     */
    private fun oldCondition(
        expr: Expression,
        loop: Boolean,
    ): BoolExpr? {
        if (scope != null || expr.collectByType(FunctionCall::class.java).isNotEmpty()) return null
        val named = HashSet<AbstractDataDefinition>()
        for (ref in expr.collectByType(DataRefExpr::class.java)) named += ref.variable.referred ?: return null
        return OldCondition(expr, named).also {
            delegated += it
            if (loop || repeatDepth > 0) repeatedDelegated += it
        }
    }

    /** An integer whose calls run every time it is evaluated, as [compileCondition]: a value of a FOR. */
    private fun compileIntWithCalls(expr: Expression): LongExpr? {
        val steps = callSteps(listOf(expr)) ?: return null
        val value = compileInt(expr) ?: return null
        return if (steps.isEmpty()) value else IntWithCalls(steps, value)
    }

    /**
     * The calls in [expressions], compiled to run before them as [compileCalls] describes; empty when there are none,
     * null when they cannot run natively or when their order would be seen: also when something of [expressions]
     * but [readFirst] may fail in the old runtime before one of the calls (see [failsBeforeCalls]).
     */
    private fun callSteps(
        expressions: List<Expression>,
        readFirst: Expression? = null,
        callP: Boolean = false,
    ): Array<CallStep>? {
        val calls = expressions.flatMap { callsIn(it) ?: return null }
        if (calls.isEmpty()) return NO_CALL_STEPS
        // In the order the old runtime makes them: a call ends after its arguments, and before the calls on its right
        if (calls.any { it.position == null }) return null
        val ordered = calls.sortedWith(compareBy({ it.position!!.end.line }, { it.position!!.end.column }))
        if (failsBeforeCalls(expressions.filter { it !== readFirst }, ordered)) return null
        // The locals of the procedures are their own (a call of a running procedure saves them): only the data of the
        // program can be seen
        val globals = interpreter.getGlobalSymbolTable()
        // The data of the program each call reaches (a fresh map for each: procedureData gives nothing for a procedure
        // already in the map), by storage: the fields of a data structure share it (they may overlap)
        val reached = ordered.map { reachedData(it.function.name) ?: return null }
        val namedBy =
            ordered.mapIndexed { k, call ->
                val data = reached[k].data.mapTo(HashSet()) { storageOf(it) }
                for (ds in passedByReference(call)) data += storageOf(ds)
                // In a procedure, its own arrays passed too (see localArrayOf)
                data.filterTo(HashSet()) { seenByCalls(it, globals) }
            }
        // A call that ends up calling a program reaches any data of this one, not the locals of a procedure (unless they
        // may hold the storage of a data structure of the program)
        val programData =
            if (reached.none { it.callsPrograms }) {
                emptySet()
            } else {
                expressions
                    .flatMap { it.collectByType(DataRefExpr::class.java) }
                    .mapNotNull { it.variable.referred }
                    .filter { mayShareStorage(it) || scope?.canonical(it) == null }
                    .mapTo(HashSet()) { storageOf(it) }
            }
        val reachedBy = namedBy.mapIndexed { k, data -> if (reached[k].callsPrograms) data + programData else data }
        // The variables each call gives a value back to, which it does not reach otherwise: of the program, and in a
        // procedure its own locals and parameters too
        val givenBy =
            ordered.map { call ->
                givenBackTo(call).mapTo(HashSet()) { storageOf(it) }.filterTo(HashSet()) { seenByCalls(it, globals) }
            }
        val named = namedBy.flatMapTo(HashSet()) { it }
        val given = givenBy.flatMapTo(HashSet()) { it }
        if (named.isEmpty() && given.isEmpty() && programData.isEmpty()) {
            return ordered.map { compileCall(it, callP = callP && it === ordered.last()) ?: return null }.toTypedArray()
        }
        // An array passed to an array parameter is read by the call itself, when it runs (see CallStep.arrayCopies)
        val passedArrays = Collections.newSetFromMap(IdentityHashMap<Expression, Boolean>())
        for (call in ordered) passedArrays += arraysPassed(call)
        // A local of the procedure being compiled is its own: the procedures it calls cannot reach it, unless it is a
        // data structure that may hold the storage of one of the program (see storageOf), or a call gets it by reference
        // (an array, or a variable it gives a value back to). By the instance the procedure declares: data definitions
        // equal by name, and a variable of the program a call reaches may have the name of a local
        val passedLocals = Collections.newSetFromMap(IdentityHashMap<AbstractDataDefinition, Boolean>())
        if (scope != null) {
            for (call in ordered) {
                for (data in givenBackTo(call) + passedByReference(call)) scope?.canonical(data)?.let { passedLocals += it }
            }
        }
        val read =
            expressions.flatMap { it.collectByType(DataRefExpr::class.java) }.filter { ref ->
                val data = ref.variable.referred
                ref !in passedArrays &&
                    (
                        data == null ||
                            mayShareStorage(data) ||
                            scope?.canonical(data).let { local -> local == null || local in passedLocals }
                    )
            }
        if (read.any { ref ->
                val storage = ref.variable.referred?.let { storageOf(it) }
                (storage in named || storage in given || storage in programData) &&
                    !readInOldOrder(ref, ordered, reachedBy, givenBy, storage in named)
            }
        ) {
            return null
        }
        return ordered.map { compileCall(it, callP = callP && it === ordered.last()) ?: return null }.toTypedArray()
    }

    /**
     * The data whose storage [data] is: the data structure of a field (its fields overlay each other and the data
     * structure itself: a call writing one may change another), [data] itself otherwise; for a data structure that may
     * share its storage with others (a structure passed to a parameter), the one that stands for all of them (see
     * NativeCompiler.storageGroups): a call writing one of them may change the others.
     */
    private fun storageOf(data: AbstractDataDefinition): AbstractDataDefinition {
        val storage = ownStorageOf(data)
        if (storageGroups.isEmpty()) return storage
        return storageGroups[storage] ?: storage
    }

    private fun ownStorageOf(data: AbstractDataDefinition): AbstractDataDefinition =
        (data as? FieldDefinition)?.let { it.overriddenContainer ?: it.parent as? DataDefinition } ?: data

    /** Whether [data] is, or is a field of, a data structure that may share its storage with others (see [storageOf]). */
    private fun mayShareStorage(data: AbstractDataDefinition) = storageGroups.isNotEmpty() && storageGroups.containsKey(ownStorageOf(data))

    /**
     * Whether the native runtime reads [ref], data that a call of the statement reaches, at the same point of the calls
     * [ordered] as the old runtime: no call that reaches it ([reachedBy], by call) runs between the two reads.
     *
     * The old runtime reads [ref] where it is, from left to right: after the calls that end before it, before the
     * others. The native runtime reads it after all the calls when it is outside of any call (`Y = P(X) + X`: X is read
     * after P in both runtimes, and sees what P wrote), and with the arguments of the innermost call whose arguments
     * hold it otherwise, just before that call, after all the calls that end before it (`P(X)`: X is read just before
     * P in both runtimes). Only the calls that end after [ref] and, when it is in the arguments of a call, before that
     * call ends, run before the native read and after the old one (`Y = X + P(X)`, `Q(X + P(1))`): when one of them
     * reaches the data, the statement stays on the old runtime.
     *
     * The target that `X op= v` reads first comes before the calls: `X += P(1)` stays on the old runtime when P reaches
     * X. A variable a call gives a value back to ([givenBy], by call: `Y = P(X) + X` sees it, `Y = X + P(X)` does not)
     * counts as data that call reaches. When a procedure reaches the data itself ([reached]), only for a number or an
     * indicator: the old runtime passes a variable to a call as the value it holds, the same instance, so a string
     * (mutable) that the procedure changes in place could change the parameter too, which the native runtime copies;
     * numbers and indicators are never changed in place, and a field of a data structure is read into a new value (see
     * [readsField]). A string only given back gets a new value, its instance is
     * not changed.
     */
    private fun readInOldOrder(
        ref: DataRefExpr,
        ordered: List<FunctionCall>,
        reachedBy: List<Set<AbstractDataDefinition>>,
        givenBy: List<Set<AbstractDataDefinition>>,
        reached: Boolean,
    ): Boolean {
        val data = ref.variable.referred ?: return false
        // A whole data structure too: the old runtime reads it into a copy (a string, a parameter), never shared
        if (reached &&
            data.type !is NumberType &&
            data.type !is BooleanType &&
            data.type !is DataStructureType &&
            !readsField(ref)
        ) {
            return false
        }
        val end = ref.position?.end ?: return false
        val storage = storageOf(data)
        // The innermost call whose arguments hold ref: the calls are ordered, inner calls end first
        val until =
            ordered
                .firstOrNull { call ->
                    call.args.any { arg -> arg.collectByType(DataRefExpr::class.java).any { it === ref } }
                }?.position
                ?.end
        return ordered.indices.none { k ->
            val c = ordered[k].position!!.end
            c > end && (until == null || c < until) && (storage in reachedBy[k] || storage in givenBy[k])
        }
    }

    /**
     * Whether [ref] reads a field of a data structure, by its name or as the structure of `DS.FIELD`: the old runtime
     * makes a new value of its bytes at every read (DataStructValue.get), so nothing changes in place the value read.
     * An array field is a view of the structure, whose elements are read so, and a call gets a copy of it. Not an
     * unlimited string, which the structure holds as a value.
     */
    private fun readsField(ref: DataRefExpr): Boolean {
        val qualified = ref.parent as? QualifiedAccessExpr
        val field =
            (
                if (qualified != null &&
                    qualified.container === ref
                ) {
                    qualified.field.referred
                } else {
                    ref.variable.referred
                }
            ) as? FieldDefinition
        return field != null && field.type !is UnlimitedStringType
    }

    /**
     * Whether something of [expressions] that may fail (see [cannotFail]: a division by a variable, an element at a
     * variable index, most built-in functions...) comes, in the old runtime, before one of
     * the [calls] (in their order, see [callSteps]) that the native runtime makes before it. The old runtime evaluates
     * from left to right, an operation when its operands are done: it may fail before that call, which the native
     * runtime would make first. What is in the arguments of a call is computed natively with them, just before it:
     * only a call inside the same arguments, on its right, comes between.
     */
    private fun failsBeforeCalls(
        expressions: List<Expression>,
        calls: List<FunctionCall>,
    ): Boolean {
        // The innermost call whose arguments hold each expression (the calls are ordered: inner calls end first)
        val enclosing = IdentityHashMap<Expression, FunctionCall>()
        for (call in calls) {
            for (arg in call.args) for (e in arg.collectByType(Expression::class.java)) enclosing.putIfAbsent(e, call)
        }
        for (expression in expressions) {
            for (e in expression.collectByType(Expression::class.java)) {
                if (cannotFail(e)) continue
                val end = e.position?.end ?: return true
                val until = enclosing[e]?.position?.end
                if (calls.any {
                        val c = it.position!!.end
                        c > end && (until == null || c < until)
                    }
                ) {
                    return true
                }
            }
        }
        return false
    }

    /** Whether the old runtime cannot fail on [e] itself, once its operands are done (see [failsBeforeCalls]). */
    private fun cannotFail(e: Expression): Boolean =
        when (e) {
            is DataRefExpr, is IntLiteral, is RealLiteral, is StringLiteral, is BlanksRefExpr, is ZeroExpr, is ParmsExpr -> true
            is PlusExpr, is MinusExpr, is MultExpr, is NegationExpr, is FunctionCall -> true
            is CharExpr -> e.format == null
            is TrimExpr -> e.charactersToTrim == null
            is TrimlExpr -> e.charactersToTrim == null
            is TrimrExpr -> e.charactersToTrim == null
            // A division by a constant other than zero
            is DivExpr -> e.right.let { (it is IntLiteral && it.value != 0L) || (it is RealLiteral && it.value.signum() != 0) }
            is ArrayAccessExpr -> constantInRange(e)
            else -> false
        }

    /** Whether [e] is an element of an array at a constant index within the array, which cannot fail. */
    private fun constantInRange(e: ArrayAccessExpr): Boolean {
        val index = (e.index as? IntLiteral)?.value ?: return false
        val type = (e.array as? DataRefExpr)?.variable?.referred?.type as? ArrayType ?: return false
        return index >= 1 && index <= type.nElements
    }

    /** The calls in [expr], with the ones in its arguments; null when one is under AND or OR. */
    private fun callsIn(expr: Expression): List<FunctionCall>? {
        val calls = expr.collectByType(FunctionCall::class.java)
        if (calls.isEmpty()) return calls
        val logical = expr.collectByType(LogicalAndExpr::class.java) + expr.collectByType(LogicalOrExpr::class.java)
        if (logical.any { it.collectByType(FunctionCall::class.java).isNotEmpty() }) return null
        return calls
    }

    /** A call of a native procedure: its arguments assigned to slots of the types of its parameters. */
    private fun compileCall(
        call: FunctionCall,
        callPCopyOut: IntArray = NO_COPY_OUT,
        callP: Boolean = false,
    ): CallStep? {
        val procedure = procedureFor(call.function.name) ?: return null
        if (!procedure.accepts(call.args.size)) return null
        // In an expression, a procedure without a value stays on the old runtime: only CALLP runs it (see
        // compileCallP). The parameters passed by reference give their values back as by CALLP (see copyOutOf), right
        // after the call, before the rest of the expression, as FunctionWrapper does; the data structures of the
        // program passed to fixed-length strings get theirs back as new storage (see structuresGivenBack)
        // [callP]: the call of a CALLP inside a procedure, made as a call in an expression (see compileCallP), whose
        // value, if any, is not used
        val inExpression = callPCopyOut === NO_COPY_OUT
        if (inExpression && procedure.void && !callP) return null
        var copyOut = callPCopyOut
        val structuresOut =
            if (inExpression && procedure.byReference) {
                copyOut = copyOutOf(call, procedure, inExpression = true) ?: return null
                if (copyOut.all { it < 0 }) copyOut = NO_COPY_OUT
                structuresGivenBack(call, procedure)
            } else {
                null
            }
        // A call of a procedure being compiled, before any of its RETURN statements: the kind of its value is unknown
        if (!callP &&
            !procedure.void &&
            procedure.returnScale < 0 &&
            !procedure.returnsString &&
            !procedure.returnsBoolean &&
            procedure.returnsHeld == null
        ) {
            return null
        }
        // The fields of data structures passed by reference get their values back into the structures
        val fields =
            Array(call.args.size) { k ->
                if (procedure.parameters[k].paramPassedBy == ParamPassedBy.Reference) passedFieldOf(call.args[k]) else null
            }.takeIf { all -> all.any { it != null } }
        // Whole structures get theirs back before the fields (see CallStep.run), the old runtime in the order of the
        // parameters
        if (fields != null && structuresOut != null) return null
        val arguments =
            call.args.mapIndexed { index, arg ->
                val parameter = procedure.parameters[index]
                // One passed by reference as DS.FIELD that cannot get its value back natively (see passedFieldOf)
                if (parameter.paramPassedBy == ParamPassedBy.Reference &&
                    arg is QualifiedAccessExpr &&
                    arg.container is DataRefExpr &&
                    fields?.get(index) == null
                ) {
                    return null
                }
                // An array of the main program passed to an array parameter, by CALLP or in an expression: read by the
                // call itself (see CallStep.arrayCopies), which gives it back right after the call, before the rest of
                // the expression, as FunctionWrapper does (the expression reading it is left to the old runtime, see
                // passedByReference and readInOldOrder)
                if (parameter.type is ArrayType) {
                    if (fields?.get(index) == null && callerArrayOf(arg) == null && localArrayOf(arg) == null) return null
                    return@mapIndexed Nop to -1
                }
                if (parameter.type is BooleanType) {
                    // An indicator, as coerce gives it: a condition, or a string literal ('1' is *ON, any other *OFF)
                    val value =
                        compileBool(arg)
                            ?: (arg as? StringLiteral)?.let { BooleanConst(it.value.trim() == "1") }
                            ?: return null
                    val slot = frameSlot("*ARG${slots.size}", BooleanType)
                    return@mapIndexed BooleanAssign(slot, value) to slot
                }
                if (parameter.type is StringType) {
                    // The value of the argument as it is: the call coerces it to the parameter (see CallStep); a whole
                    // data structure as its characters, to a fixed-length parameter (coerce gives a copy of them)
                    val value =
                        compileStr(arg)
                            ?: structureStr(arg, parameter.type)?.takeIf { !(parameter.type as StringType).varying }
                            ?: return null
                    if (value.mayFallback) return null
                    val slot = frameSlot("*ARG${slots.size}", RAW_STRING)
                    return@mapIndexed StrStore(value, slot) to slot
                }
                val slot = frameSlot("*ARG${slots.size}", parameter.type)
                val value = withBig { compileLong(arg) } ?: return null
                if (isBigSlot(slot)) return null
                assign(slot, value, slotScale(slot), checked = false) to slot
            }
        val result =
            when {
                procedure.void || callP -> -1
                procedure.returnsString -> frameSlot("*RESULT${slots.size}", RAW_STRING)
                procedure.returnsBoolean -> frameSlot("*RESULT${slots.size}", BooleanType)
                procedure.returnsHeld != null -> frameSlot("*RESULT${slots.size}", procedure.returnsHeld!!)
                else -> frameSlot("*RESULT${slots.size}", NumberType(RESULT_DIGITS - procedure.returnScale, procedure.returnScale))
            }
        if (result >= 0) callResults[call] = result
        val reached = reachedData(call.function.name)
        return CallStep(
            procedure,
            call,
            arguments.map { it.first }.toTypedArray(),
            arguments.map { it.second }.toIntArray(),
            result,
            reached?.data.orEmpty(),
            copyOut,
            caller = scope?.procedure,
            Array(call.args.size) { k ->
                if (fields?.get(k) != null) {
                    null
                } else if (procedure.parameters[k].type is ArrayType) {
                    callerArrayOf(call.args[k])
                } else {
                    oldArgumentData(call.args[k])
                }
            },
            structuresOut,
            Array(call.args.size) { k -> if (procedure.parameters[k].type is ArrayType) localArrayOf(call.args[k]) else null }
                .takeIf { arrays -> arrays.any { it != null } },
            callsPrograms = reached?.callsPrograms ?: true,
            fields = fields,
            locals = localArguments(call, procedure, fields),
        )
    }

    /**
     * For each argument [call] passes to [procedure] by reference, the local or parameter of the procedure being
     * compiled it names, or whose field it is ([fields]): null for the others, and when there is none. STATIC data is in
     * the symbol table of the old runtime.
     */
    private fun localArguments(
        call: FunctionCall,
        procedure: NativeProcedure,
        fields: Array<PassedField?>?,
    ): Array<LocalArgument?>? {
        val scope = scope ?: return null
        return Array(call.args.size) { k ->
            if (procedure.parameters[k].paramPassedBy != ParamPassedBy.Reference) return@Array null
            val named = fields?.get(k)?.ds ?: (call.args[k] as? DataRefExpr)?.variable?.referred ?: return@Array null
            val local = scope.canonical(named)?.takeIf { !it.static && slots.hasLocal(it) } ?: return@Array null
            LocalArgument(local, slots[local]!!)
        }.takeIf { all -> all.any { it != null } }
    }

    /**
     * The array of the procedure being compiled [arg] names, passed to an array parameter: one of its array parameters
     * or an array it declares (see [arrayParameterOf]), held in a slot of the frame; null for any other argument.
     */
    private fun localArrayOf(arg: Expression): OldArray? {
        if (oldArrayOf(arg) != null) return null
        return arrayParameterOf(arg)
    }

    /**
     * The array of the program [arg] names, passed to an array parameter: an array of the program or an array field of
     * a data structure without occurrences (see [oldArrayOf]; in a procedure one it does not hide), which the old
     * runtime passes as the value its symbol table holds; null for any other argument.
     */
    private fun callerArrayOf(arg: Expression): AbstractDataDefinition? {
        if (arg !is DataRefExpr) return null
        return oldArrayOf(arg)
    }

    /**
     * For a call in an expression of the main program of [procedure], which has parameters passed by reference: the
     * data structure of the program each one gets back (null for the others), when every such parameter is a
     * fixed-length string and its argument a whole data structure of the program (see [structureOf]); null for any
     * other call, left to the old runtime. As FunctionWrapper does, the structure gets the value of the parameter at the
     * end of the call, always (a string never equals the structure passed), as new storage (see CallStep).
     *
     * A parameter gives nothing back when its argument is not a variable (FunctionWrapper gives values back only to
     * a DataRefExpr: a literal, an expression, *INxx), nor when it is an indicator that the procedure only reads (see
     * [parametersOnlyRead]): it keeps the value passed, which coerce does not change, and FunctionWrapper gives back
     * only a value that differs. The array is null when no parameter gives anything back.
     */
    private fun structuresGivenBack(
        call: FunctionCall,
        procedure: NativeProcedure,
    ): Array<DataDefinition?>? {
        // A structure of the program, from the main program or from a procedure (which does not hide it)
        val out =
            Array(procedure.parameters.size) { k ->
                val parameter = procedure.parameters[k]
                if (parameter.paramPassedBy != ParamPassedBy.Reference) return@Array null
                structureGivenBack(call.args.getOrNull(k) ?: return@Array null, parameter)
            }
        return out.takeIf { it.any { ds -> ds != null } }
    }

    /**
     * For each parameter of [procedure] that [call] makes, the slot of the variable of the main program its value goes
     * back to at the end of the call, -1 for none; null when the call cannot run natively. As FunctionWrapper does, a
     * parameter passed by reference gives its value back only to an argument that is a variable (a DataRefExpr: not a
     * literal, an expression, *INxx), after a call that did not fail, and only when the value differs from the one
     * passed (see CallStep.copyOut): to an indicator variable, a string variable (fixed-length or varying: the value
     * coerced to it) or a numeric variable of the type of the parameter, for which the coercion changes nothing.
     * Nothing goes back from an indicator the procedure only reads (see [parametersOnlyRead]): it keeps the value
     * passed, which coerce does not change. An array gives its value back by the call itself (see
     * CallStep.giveArraysBack), and so do a field of a data structure (see [passedFieldOf]) and, [inExpression], a
     * data structure passed to a fixed-length string (see [structuresGivenBack]).
     */
    private fun copyOutOf(
        call: FunctionCall,
        procedure: NativeProcedure,
        inExpression: Boolean,
    ): IntArray? {
        val parameters = procedure.parameters
        return IntArray(parameters.size) { k ->
            val parameter = parameters[k]
            // A *NOPASS parameter left out gives nothing back
            val arg = call.args.getOrNull(k)
            if (parameter.paramPassedBy != ParamPassedBy.Reference || arg !is DataRefExpr) return@IntArray -1
            if (parameter.type is ArrayType) return@IntArray -1
            // A field gets its value back in its data structure (see CallStep.giveFieldsBack)
            if (arg.variable.referred is FieldDefinition) {
                if (passedFieldOf(arg) == null) return null
                return@IntArray -1
            }
            if (inExpression && structureGivenBack(arg, parameter) != null) return@IntArray -1
            if (parameter.type is BooleanType && parametersOnlyRead(procedure.function.compilationUnit, listOf(parameter))) {
                return@IntArray -1
            }
            // In a procedure, to one of its locals, STATIC ones too, or parameters (not a CONST one, which the old runtime
            // would assign anyway) or to a variable of the program, as the old symbol table of the procedure finds it by name (see
            // CallStep.copyOut: after the call has put back the locals of a running call of the same procedure)
            if (arg.variable.referred?.const == true) return null
            when (val type = parameter.type) {
                // An indicator variable, as a number (coerce changes no BooleanValue)
                is BooleanType -> booleanSlotOf(arg) ?: return null
                // A string variable: the value coerced to it (see CallStep.giveStringBack)
                is StringType -> anyStringSlotOf(arg) ?: return null
                is NumberType -> {
                    // A variable that got *ZEROS holds the zero of its type, in both runtimes (issue #884, fixed in the
                    // old runtime: coerce gives DecimalValue zero), so it is given back as any other
                    if (call.ancestor(CompilationUnit::class.java) == null) return null
                    val target = slotOf(arg) ?: return null
                    val argType = arg.variable.referred!!.type as NumberType
                    if (isBigSlot(target) || argType.numberOfDigits != type.numberOfDigits || argType.decimalDigits != type.decimalDigits) {
                        return null
                    }
                    target
                }
                else -> return null
            }
        }
    }

    /** The data structure of the program [arg] is, given back by [parameter], a fixed-length string (see [structuresGivenBack]). */
    private fun structureGivenBack(
        arg: Expression,
        parameter: DataDefinition,
    ): DataDefinition? {
        val type = parameter.type as? StringType ?: return null
        if (type.varying) return null
        return structureOf(arg)
    }

    /**
     * The data structures and the arrays of the program [call] passes by reference (see [structuresGivenBack] and
     * [callerArrayOf]), which it may write when it ends: data the call reaches (see [callSteps]).
     */
    private fun passedByReference(call: FunctionCall): List<AbstractDataDefinition> {
        val function =
            try {
                interpreter.getSystemInterface().findFunction(interpreter.getGlobalSymbolTable(), call.function.name)
            } catch (e: Exception) {
                null
            } as? RpgFunction ?: return emptyList()
        val parameters = function.compilationUnit.proceduresParamsDataDefinitions.orEmpty()
        return call.args.indices.mapNotNull { k ->
            if (parameters.getOrNull(k)?.paramPassedBy != ParamPassedBy.Reference) return@mapNotNull null
            // An array too: the call gives the array back at its end (see CallStep.giveArraysBack)
            (call.args[k] as? DataRefExpr)?.variable?.referred?.takeIf {
                (it is DataDefinition && it.type is DataStructureType) || it.type is ArrayType
            }
        }
    }

    /** The arguments of [call] that are arrays passed to its array parameters (see [isArrayParameter]). */
    private fun arraysPassed(call: FunctionCall): List<Expression> {
        val function =
            try {
                interpreter.getSystemInterface().findFunction(interpreter.getGlobalSymbolTable(), call.function.name)
            } catch (e: Exception) {
                null
            } as? RpgFunction ?: return emptyList()
        val parameters = function.compilationUnit.proceduresParamsDataDefinitions.orEmpty()
        return call.args.indices.mapNotNull { k ->
            val arg = call.args[k] as? DataRefExpr ?: return@mapNotNull null
            arg.takeIf { parameters.getOrNull(k)?.let { isArrayParameter(it) } == true && arg.variable.referred?.type is ArrayType }
        }
    }

    /**
     * The variables [call] passes to parameters passed by reference, which may get a value back at the end of the
     * call (see [copyOutOf]), and the data structures of the fields it passes so: not the whole data structures and
     * arrays, which [passedByReference] gives.
     */
    private fun givenBackTo(call: FunctionCall): List<AbstractDataDefinition> {
        val function =
            try {
                interpreter.getSystemInterface().findFunction(interpreter.getGlobalSymbolTable(), call.function.name)
            } catch (e: Exception) {
                null
            } as? RpgFunction ?: return emptyList()
        val parameters = function.compilationUnit.proceduresParamsDataDefinitions.orEmpty()
        return call.args.indices.mapNotNull { k ->
            if (parameters.getOrNull(k)?.paramPassedBy != ParamPassedBy.Reference) return@mapNotNull null
            // A field gives its value back into its structure (see passedFieldOf)
            passedFieldOf(call.args[k])?.let { return@mapNotNull it.ds }
            (call.args[k] as? DataRefExpr)?.variable?.referred?.takeIf {
                !(it is DataDefinition && it.type is DataStructureType) && it.type !is ArrayType
            }
        }
    }

    /**
     * The field of a data structure [arg] names, by its name or as `DS.FIELD`, which gets its value back when it is
     * passed by reference (FunctionWrapper, issue #957): of any type but an unlimited string, an array field as a whole
     * too, of a structure of the program that the procedure being compiled does not hide (of its current occurrence) or
     * of one local to it (see [localStructureOf]); null for any other argument.
     */
    private fun passedFieldOf(arg: Expression): PassedField? {
        if (arg is QualifiedAccessExpr) {
            val (ds, field) = qualifiedOf(arg, local = true) ?: qualifiedArrayOf(arg) ?: return null
            return PassedField(ds, field, structureSlot(ds), unqualified = false)
        }
        val named = (arg as? DataRefExpr)?.variable?.referred as? FieldDefinition ?: return null
        if (named.type is UnlimitedStringType) return null
        val container = named.container
        if (isProgramField(named)) {
            if ((container.type !is DataStructureType && container.type !is OccurableDataStructureType) || container.isArray()) return null
            return PassedField(container, named, -1, unqualified = true)
        }
        val ds = localStructureOf(container) ?: return null
        return PassedField(ds, ds.fields.firstOrNull { it.name == named.name } ?: return null, structureSlot(ds), unqualified = true)
    }

    /**
     * The variable of the main program [arg] names, which the old runtime passes from its symbol table when it makes
     * the call (see CallStep.runOnOldRuntime): null for any other argument.
     */
    private fun oldArgumentData(arg: Expression): AbstractDataDefinition? {
        if (scope != null || arg !is DataRefExpr) return null
        val data = arg.variable.referred ?: return null
        if (data is FieldDefinition) return null
        return data.takeIf { it in interpreter.getGlobalSymbolTable() && it !in frameOnly }
    }

    /**
     * CALLP of an RPG procedure, in the main program and without an error indicator. As the old runtime makes it
     * (FunctionWrapper), a parameter passed by reference gives its value back after the call to the variable passed,
     * when the value changed (see [copyOutOf]). The procedure may reach a number or an indicator passed: both runtimes
     * read the arguments before the call, and a parameter passed by reference gives its value back only when it
     * changed, over what the procedure wrote to the variable, as the old runtime does. So may it a field of a data
     * structure (see [readsField]). Not a string the procedure reaches (the old runtime passes the instance the
     * variable holds, which the procedure could change in place).
     */
    private fun compileCallP(stmt: CallPStmt): NativeStmt? {
        if (stmt.errorIndicator != null) return null
        val call = stmt.functionCall
        // Inside a procedure, as a call in an expression: the old CALLP is the evaluation of its call (the calls in its
        // arguments first, see callSteps), which gives the parameters passed by reference back to the locals, the
        // parameters or the variables of the program the procedure finds by name (see copyOutOf)
        if (scope != null) {
            val steps = callSteps(listOf(call), callP = true) ?: return null
            return if (steps.size == 1) CallPNative(steps[0]) else CallsNative(steps)
        }
        if (call.args.any { it.collectByType(FunctionCall::class.java).isNotEmpty() }) return null
        val globals = interpreter.getGlobalSymbolTable()
        val reached = reachedData(call.function.name) ?: return null
        val named = reached.data.mapTo(HashSet()) { storageOf(it) }.filterTo(HashSet()) { seenByCalls(it, globals) }
        val procedure = procedureFor(call.function.name) ?: return null
        if (!procedure.accepts(call.args.size)) return null
        if (named.isNotEmpty()) {
            for (arg in call.args) {
                for (ref in arg.collectByType(DataRefExpr::class.java)) {
                    val data = ref.variable.referred ?: return null
                    if (storageOf(data) !in named) continue
                    // An indicator, as a number, is never changed in place; a field is read into a new value
                    if (data.type !is NumberType && data.type !is BooleanType && !readsField(ref)) return null
                }
            }
        }
        val copyOut = copyOutOf(call, procedure, inExpression = false) ?: return null
        val step = compileCall(call, copyOut) ?: return null
        return CallPNative(step)
    }

    /**
     * The procedure [name] finds, compiled to run natively in the frame of the program; null when it cannot. Its
     * statements must all run natively, without fallback: there is no symbol table to hand them to.
     */
    private fun procedureFor(name: String): NativeProcedure? {
        val function =
            try {
                interpreter.getSystemInterface().findFunction(interpreter.getGlobalSymbolTable(), name)
            } catch (e: Exception) {
                null
            }
        // A subclass may run the procedure differently
        if (function == null || function.javaClass != RpgFunction::class.java) return null
        val cu = (function as RpgFunction).compilationUnit
        if (procedures.containsKey(cu)) return procedures[cu]
        val parameters = cu.proceduresParamsDataDefinitions.orEmpty()
        val returns = statementsOf(cu).filterIsInstance<ReturnStmt>()
        val supported =
            cu.procedureName != null &&
                parameters.all {
                    // CONST as VALUE: the old runtime passes both the same way (a copy coerced to the parameter, never
                    // given back), and refuses an assignment to a CONST one (see constParametersOnlyRead)
                    (it.paramPassedBy != ParamPassedBy.Reference && (it.type is NumberType || it.type is StringType)) ||
                        (it.paramPassedBy == ParamPassedBy.Reference && it.type is NumberType) ||
                        // a copy of the array passed, given back at the end of the call (see CallStep.giveArraysBack)
                        isArrayParameter(it) ||
                        // an indicator: the argument coerced to it, given back by reference as a number is (see
                        // copyOutOf), and nothing given back to an argument that is not a variable
                        (it.paramPassedBy != ParamPassedBy.Const && it.type is BooleanType) ||
                        // a string: the argument coerced to it, given back to a string variable (see copyOutOf) or
                        // to a data structure of the program passed to a fixed-length one (see structuresGivenBack)
                        (it.paramPassedBy == ParamPassedBy.Reference && it.type is StringType)
                } &&
                cu.allDataDefinitions.filter { it.static }.all {
                    it is DataDefinition &&
                        it.type.let { t -> t is NumberType || t is StringType || t is BooleanType }
                } &&
                // A value given by a RETURN that ends it, or no value at all (a procedure without a value, whose RETURN
                // statements only end it)
                (returns.all { it.expression == null } || (endsWithReturn(cu) && returns.all { it.expression != null })) &&
                !namesRootLocal(cu) &&
                !cu.procedureName.equals(rootProcedure, ignoreCase = true) &&
                constParametersOnlyRead(cu, parameters)
        if (!supported) {
            procedures[cu] = null
            return null
        }
        val procedure = NativeProcedure(name, function, parameters, void = returns.all { it.expression == null })
        // A *NOPASS parameter a call leaves out has its blank value, as initialize gives it (blankValue); not an array
        procedure.blankParameters =
            Array(parameters.size) { k ->
                val parameter = parameters[k]
                if (ParamOption.NoPass in parameter.paramOptions && parameter.type !is ArrayType) {
                    com.smeup.rpgparser.interpreter
                        .coerce(parameter.type.blank(), parameter.type)
                } else {
                    null
                }
            }
        // Registered before its statements are compiled: a recursive call finds it
        procedures[cu] = procedure
        val procedureCount = procedures.size
        val slotCount = slots.size
        val delegatedCount = delegated.size
        val repeatedCount = repeatedDelegated.size
        val subroutineCount = subroutines.size
        val loopCount = nativeLoops
        val compiledCount = compiledStmts.size
        val outer = scope
        val outerBig = allowBig
        val outerRepeat = repeatDepth
        val outerResults = HashMap(callResults)
        val procedureScope = ProcedureScope(procedure, (cu.allDataDefinitions + parameters).toHashSet())
        scope = procedureScope
        allowBig = false
        repeatDepth = 0
        try {
            // %PARMS: the number of arguments of the running call, which the call sets (see CallStep.run)
            if (statementsOf(cu).any { stmt -> stmt.collectByType(ParmsExpr::class.java).isNotEmpty() }) {
                procedure.parmsSlot = frameSlot("*PARMS${slots.size}", NumberType(10, 0))
            }
            // %ERROR: what the last operation with (E) of the running call left (see errorOfProcedure)
            if (statementsOf(cu).any { stmt -> stmt.collectByType(ErrorExpr::class.java).isNotEmpty() }) {
                procedure.errorSlot = frameSlot("*ERROR${slots.size}", BooleanType)
            }
            presetRecursiveReturnScale(cu, procedure)
            procedure.body = compileBlock(cu.main.stmts)
            // GOTO, TAG and CABxx: as in the main body of a program (see Jumps)
            if (statementsOf(cu).any { it is GotoStmt || it is TagStmt || it is CabStmt }) procedure.jumps = jumpsOf(cu)
            if (!procedure.void &&
                procedure.returnScale < 0 &&
                !procedure.returnsString &&
                !procedure.returnsBoolean &&
                procedure.returnsHeld == null
            ) {
                throw NotNative
            }
            procedure.parameterSlots =
                IntArray(parameters.size) { index -> slots[procedureScope.canonical(parameters[index]) ?: parameters[index]] ?: -1 }
            // Only the locals it gave a slot: a local it never names must not take the slot of the program's data
            // of its name, which a call would set to the initial value of the local
            val locals = procedureScope.locals.filter { slots.hasLocal(it) && !it.static }
            procedure.localData = locals + procedureScope.temps
            procedure.initialValues = locals.filter { it !in parameters }.map { it to initialValue(it) }
            procedure.staticData = procedureScope.statics.toList()
            // FunctionInterpreter gives every STATIC data its initial value, used or not
            procedure.staticInitialValues = cu.allDataDefinitions.filter { it.static }.associateWith { initialValue(it) }
            procedure.complete = true
        } catch (e: NotNative) {
            undo(slotCount, delegatedCount, repeatedCount, subroutineCount, procedureCount, compiledCount)
            nativeLoops = loopCount
            procedures[cu] = null
            return null
        } finally {
            scope = outer
            allowBig = outerBig
            repeatDepth = outerRepeat
            callResults.clear()
            callResults.putAll(outerResults)
        }
        return procedure
    }

    /**
     * Whether the statements of [cu] only read its CONST [parameters], in the expressions [readExpressions] lists:
     * natively a CONST parameter is held as a VALUE one (see [isConstParameter]), which nothing must assign, as the old
     * runtime refuses it (InternalInterpreter.assign); a procedure naming one anywhere else stays on the old runtime.
     */
    private fun constParametersOnlyRead(
        cu: CompilationUnit,
        parameters: List<DataDefinition>,
    ): Boolean = parametersOnlyRead(cu, parameters.filter { it.paramPassedBy == ParamPassedBy.Const }, inCalls = true)

    /**
     * Whether the statements of [cu] only read [parameters], in the expressions [readExpressions] lists; in the
     * arguments of a call only when [inCalls] (a call may give a value back to a parameter passed by reference), or
     * when the call is of [cu] itself and passes the parameter to itself (a recursive call, which only reads it too).
     */
    private fun parametersOnlyRead(
        cu: CompilationUnit,
        parameters: List<DataDefinition>,
        inCalls: Boolean = false,
    ): Boolean {
        if (parameters.isEmpty()) return true
        val names = parameters.toHashSet()
        val statements = statementsOf(cu)
        // The result of a PARM, which a CALL writes, is not an expression
        val written = statements.flatMap { parmsOf(it) }.mapNotNull { it.result.referred }
        if (written.any { it in names }) return false
        val read = Collections.newSetFromMap(IdentityHashMap<DataRefExpr, Boolean>())
        for (stmt in statements) for (e in readExpressions(stmt)) read += e.collectByType(DataRefExpr::class.java)
        if (!inCalls) {
            val own = cu.proceduresParamsDataDefinitions.orEmpty()
            for (stmt in statements) {
                for (call in stmt.collectByType(FunctionCall::class.java)) {
                    val itself = call.function.name.equals(cu.procedureName, ignoreCase = true)
                    call.args.forEachIndexed { k, arg ->
                        val passedToItself = itself && arg is DataRefExpr && own.getOrNull(k)?.let { arg.variable.referred == it } == true
                        if (!passedToItself) read -= arg.collectByType(DataRefExpr::class.java).toSet()
                    }
                }
            }
        }
        // Names: a reference of the procedure to a name of one of its parameters is that parameter
        return statements.all { stmt ->
            stmt.collectByType(DataRefExpr::class.java).all { ref -> ref.variable.referred !in names || ref in read }
        }
    }

    /** The expressions [stmt] only reads (see [constParametersOnlyRead]), not those of the statements it holds. */
    private fun readExpressions(stmt: Statement): List<Expression> =
        when (stmt) {
            is EvalStmt -> listOf(stmt.expression)
            is ReturnStmt -> listOfNotNull(stmt.expression)
            is IfStmt -> listOf(stmt.condition) + stmt.elseIfClauses.map { it.condition }
            is SelectStmt -> stmt.cases.map { it.condition }
            is DowStmt -> listOf(stmt.endExpression)
            is DouStmt -> listOf(stmt.endExpression)
            is DoStmt -> listOf(stmt.startLimit, stmt.endLimit)
            is CompStmt -> listOf(stmt.left, stmt.right)
            is ZAddStmt -> listOf(stmt.expression)
            is AddStmt -> listOfNotNull(stmt.left, stmt.right)
            is SubStmt -> listOfNotNull(stmt.left, stmt.right)
            is MoveStmt -> listOf(stmt.expression)
            is MoveLStmt -> listOf(stmt.value)
            // CAT reads its factors and the number of blanks (the target only when there is no factor 1, which it writes)
            is CatStmt -> listOfNotNull(stmt.left, stmt.right, stmt.blanksInBetween)
            // Factor 2 of a PARM is moved to its result (see SymbolTableCaller.moveFactor2)
            is CallStmt -> listOf(stmt.expression) + movedBy(stmt.params)
            is PlistStmt -> movedBy(stmt.params)
            else -> emptyList()
        }

    private fun movedBy(params: List<PlistParam>): List<Expression> =
        params.flatMap { listOfNotNull(it.factor2, it.initializationValue, it.dataDefinition?.initializationValue) }

    /** The PARM lines of [stmt], a CALL (its own or those of the PLIST it names) or a PLIST. */
    private fun parmsOf(stmt: Statement): List<PlistParam> =
        when (stmt) {
            is CallStmt -> stmt.programCall.declaredParams.orEmpty()
            is PlistStmt -> stmt.params
            else -> emptyList()
        }

    /**
     * Whether [data] is a CONST parameter of the procedure being compiled, which it only reads (see
     * [constParametersOnlyRead]): it has a slot as a VALUE one. Found by name too: a program compiled to its serialized
     * AST may declare it with another instance among its data (see [arrayParameterOf]).
     */
    private fun isConstParameter(data: AbstractDataDefinition): Boolean {
        val local = scope?.canonical(data) as? DataDefinition ?: return false
        return local.paramPassedBy == ParamPassedBy.Const && scope!!.procedure.parameters.any { it === local || it.name == local.name }
    }

    /**
     * Whether [parameter] is an array of numbers or strings passed by reference, without options: the old runtime
     * gives the procedure a copy of the array passed, coerced to the parameter (FunctionWrapper, initialize), and gives
     * it back to the variable passed at the end of the call when it differs from the array passed (see CallStep).
     */
    private fun isArrayParameter(parameter: DataDefinition): Boolean {
        val type = parameter.type as? ArrayType ?: return false
        return parameter.paramPassedBy == ParamPassedBy.Reference &&
            parameter.paramOptions.isEmpty() &&
            (type.element is NumberType || type.element is StringType)
    }

    /**
     * The array parameter (see [isArrayParameter]) or the local array (see [isLocalArray]) of the procedure being
     * compiled that [expr] names, held in a slot of the frame (Frame.structures): the copy the call gives a parameter,
     * a new array for a local at every call; null for any other expression.
     */
    private fun arrayParameterOf(expr: Expression): OldArray? {
        val scope = scope ?: return null
        val data = (expr as? DataRefExpr)?.variable?.referred ?: return null
        val local = scope.canonical(data) as? DataDefinition ?: return null
        // A parameter by name too: a program compiled to its serialized AST may have another instance of it (the
        // locals exclude the parameters by name, see procedureFor)
        val parameter = scope.procedure.parameters.any { it === local || it.name == local.name }
        if (!(if (parameter) isArrayParameter(local) else isLocalArray(local)) || isExcluded(local)) return null
        return OldArray(local, null, slotFor(local) ?: return null)
    }

    /**
     * Whether [local], data a procedure declares that is not one of its parameters, is an array of numbers or strings
     * without compile-time data or STATIC, and without INZ or with the INZ of a literal: FunctionInterpreter gives it at
     * every call a new array, the literal (or the blank value of its type) coerced to it, every element getting the
     * value (see NativeProcedure.initialize), which the procedure changes in place. Not a varying array with INZ: the
     * old runtime coerces the literal to elements that are not varying, which its assignment may refuse.
     */
    private fun isLocalArray(local: DataDefinition): Boolean {
        val type = local.type as? ArrayType ?: return false
        val initialization = local.initializationValue
        val element = type.element
        return (element is NumberType || element is StringType) &&
            !local.static &&
            (
                initialization == null ||
                    (
                        (initialization is IntLiteral || initialization is RealLiteral || initialization is StringLiteral) &&
                            (element as? StringType)?.varying != true
                    )
            ) &&
            !local.isCompileTimeArray() &&
            local.fields.isEmpty()
    }

    /**
     * Whether the main body of [cu] always ends with a RETURN with a value: the old runtime gives the call no value
     * (VoidValue) when the procedure ends without one, which the native runtime does not give. Its last statement is a
     * RETURN that no indicator conditions, or an IF with an ELSE or a SELECT with an OTHER whose blocks all end so; a
     * RETURN in the middle (in a loop, a block, a subroutine) ends the procedure on both runtimes. With GOTO, TAG or
     * CABxx, which may jump over the last statement of a block, only a RETURN as the last statement of the body.
     */
    private fun endsWithReturn(cu: CompilationUnit): Boolean {
        val jumps = statementsOf(cu).any { it is GotoStmt || it is TagStmt || it is CabStmt }
        return alwaysReturns(cu.main.stmts, blocks = !jumps)
    }

    /** Whether [stmts] always end with a RETURN with a value (see [endsWithReturn]); in IF and SELECT when [blocks]. */
    private fun alwaysReturns(
        stmts: List<Statement>,
        blocks: Boolean,
    ): Boolean {
        val last = stmts.lastOrNull() ?: return false
        if (last.indicatorCondition != null) return false
        return when {
            last is ReturnStmt -> last.expression != null
            !blocks -> false
            last is IfStmt ->
                last.elseClause != null &&
                    alwaysReturns(last.thenBody, blocks) &&
                    last.elseIfClauses.all { alwaysReturns(it.body, blocks) } &&
                    alwaysReturns(last.elseClause.body, blocks)
            last is SelectStmt ->
                last.other != null &&
                    last.cases.all { alwaysReturns(it.body, blocks) } &&
                    alwaysReturns(last.other!!.body, blocks)
            else -> false
        }
    }

    /**
     * The value [data], a local of a procedure, has at every call: its INZ, or the blank value of its type. For an
     * array, the value not yet coerced to it: a call coerces it to the array, which gives a new array (see
     * NativeProcedure.initialize).
     */
    private fun initialValue(data: AbstractDataDefinition): Value {
        if (data.type is DataStructureType) return structureInitialValue(data as? DataDefinition ?: throw NotNative)
        val initialization = (data as? DataDefinition)?.initializationValue
        val value =
            when (initialization) {
                null -> data.type.blank()
                is IntLiteral, is RealLiteral, is StringLiteral, is OnRefExpr, is OffRefExpr -> interpreter.eval(initialization)
                // INZ(*ZEROS) of a scalar: coerced below to the zero of its type, as initialize does (issue #884)
                is ZeroExpr -> if (data.type is ArrayType) throw NotNative else ZeroValue
                // Any other INZ is evaluated at every call by the old runtime
                else -> throw NotNative
            }
        if (data.type is ArrayType) return value
        return com.smeup.rpgparser.interpreter
            .coerce(value, data.type)
    }

    /**
     * The value a data structure local to a procedure, [ds], has at every call, as the old runtime initializes it
     * (InternalInterpreter.initialize): blanks with the zeros of its numeric fields when it is INZ or the field has an
     * INZ (createBlankFor), then the INZ of each field (initialFieldValue: coerced to it, a varying array gets the
     * value in each element), none for a `LIKEDS(...) INZ` structure (ignoreFieldValues: the defaults of the types).
     * An INZ of the structure itself, or of a field that is not a literal, is evaluated at every call by the old
     * runtime: the procedure does not run natively.
     */
    private fun structureInitialValue(ds: DataDefinition): Value {
        if (ds.initializationValue != null) throw NotNative
        val value = createBlankFor(ds) as DataStructValue
        if (ds.ignoreFieldValues) return value
        for (field in ds.fields) {
            val initialization = field.initializationValue ?: continue
            when (initialization) {
                is IntLiteral, is RealLiteral, is StringLiteral ->
                    value.set(field, initialFieldValue(interpreter.eval(initialization), field.type))
                else -> throw NotNative
            }
        }
        return value
    }

    /**
     * %INT of a string (fixed-length, not varying: the old runtime reads its whole value) or of a number; of an
     * expression the native runtime does not compute (a division) on the old values (see [compileOldValue], [IntOfOld]).
     */
    private fun compileIntOf(expr: IntExpr): LongExpr? {
        val type = typeOrNull(expr.value)
        if (type is StringType) {
            if (type.varying) return null
            return compileStr(expr.value)?.let { IntOfString(it, expr.position) }
        }
        if (type is UnlimitedStringType) return unlimitedOperand(expr.value)?.let { IntOfString(it, expr.position) }
        if (type !is NumberType) return null
        withBig { compileLong(expr.value) }?.let { return IntOfNumber(it) }
        if (expr.value is DataRefExpr) return null
        return compileOldValue(expr.value)?.let { IntOfOld(it) }
    }

    /**
     * %INTH of a string or of a decimal variable, rounded as the old runtime rounds it: through a double
     * (roundToLong). The old runtime holds an integer variable as an IntValue, which its %INTH refuses: that stays
     * there, with its error.
     */
    private fun compileInthOf(expr: InthExpr): LongExpr? {
        val operand = expr.value
        val type = typeOrNull(operand)
        if (type is StringType) return compileStr(operand)?.takeIf { !it.mayFallback }?.let { InthOfString(it, expr.position) }
        if (operand !is DataRefExpr) return compileOldValue(operand)?.let { InthOfOld(it) }
        if (type !is NumberType || type.decimalDigits == 0) return null
        return withBig { compileLong(operand) }?.let { InthOfNumber(it) }
    }

    /**
     * The digits and decimals of %DEC(value:digits:decimals), when both are literals a long can hold the result of.
     */
    private fun decDigitsOf(expr: DecNumericExpr): Pair<Int, Int>? {
        val digits = (expr.intDigits as? IntLiteral)?.value ?: return null
        val decimals = (expr.decDigits as? IntLiteral)?.value ?: return null
        if (digits < 1 || decimals < 0 || decimals > LONG_DIGITS || digits > Int.MAX_VALUE) return null
        return digits.toInt() to decimals.toInt()
    }

    /**
     * %DEC of a string, fixed or varying: the old runtime reads the string as a BigDecimal, then gives it the digits
     * and decimals asked for (see [DecOfStringTo], issue #963).
     */
    private fun compileDecOfString(expr: DecNumericExpr): LongExpr? {
        val (digits, decimals) = decDigitsOf(expr) ?: return null
        val value =
            when (typeOrNull(expr.value)) {
                is StringType -> compileStr(expr.value)
                is UnlimitedStringType -> unlimitedOperand(expr.value)
                else -> null
            } ?: return null
        return DecOfStringTo(value, digits, decimals, expr.position)
    }

    /**
     * %DEC of %TIMESTAMP or of a date, time or timestamp variable of the main program, with no format, *ISO or *JUL (see
     * [DecOfTime]); another format is left to the old runtime, which refuses it.
     */
    private fun compileDecOfTime(expr: DecTimeExpr): LongExpr? {
        val format = expr.format
        if (format != null && format !is IsoFormatExpr && format !is JulFormatExpr) return null
        return dateLikeValue(expr.timestamp)?.let { DecOfTime(it, format) }
    }

    /**
     * %DEC of a number: the old runtime reads its plain string, then gives it the digits and decimals asked for (see
     * [DecOfNumberTo], issue #963). The value is computed with the scale the old runtime gives it (see
     * [compileOldScaled]), which its error shows.
     */
    private fun compileDecOfNumber(expr: DecNumericExpr): LongExpr? {
        val (digits, decimals) = decDigitsOf(expr) ?: return null
        if (typeOrNull(expr.value) !is NumberType) return null
        val value = withBig { compileOldScaled(expr.value) } ?: return null
        return DecOfNumberTo(value, digits, decimals, expr.position)
    }

    /**
     * `**` of integers that fit a long, negated ones too (`-N ** 2` is `(-N) ** 2`): the old runtime raises them as
     * doubles (see [Power]).
     */
    private fun compilePower(expr: ExpExpr): LongExpr? {
        val base = compileLong(expr.left) ?: return null
        val exponent = compileLong(expr.right) ?: return null
        if (base.scale != 0 || exponent.scale != 0) return null
        if (powerDigitsOf(expr.left).let { it == null || it > LONG_DIGITS }) return null
        if (powerDigitsOf(expr.right).let { it == null || it > LONG_DIGITS }) return null
        return Power(base, exponent)
    }

    private fun powerDigitsOf(expr: Expression): Int? = if (expr is NegationExpr) integerDigitsOf(expr.value1) else integerDigitsOf(expr)

    /**
     * RETURN of a native procedure: all of them give numbers with the same decimals, or all of them give strings,
     * which the old runtime returns as they are, without coercing them to the type of the procedure.
     */
    private fun compileReturn(
        scope: ProcedureScope,
        expression: Expression,
    ): NativeStmt? {
        val procedure = scope.procedure
        // An array of the procedure (a parameter or a local): the old RETURN gives the array itself, the value its
        // symbol table holds, not a copy, whatever the type of the procedure
        if (expression is DataRefExpr && expression.variable.referred?.type is ArrayType) {
            val array = arrayParameterOf(expression) ?: return null
            if (!returnsHeld(procedure, array.type)) return null
            return HeldReturn(array.slot, procedure.returnSlot)
        }
        // A data structure of the procedure or of the program: the old RETURN gives it as its symbol table holds it,
        // not a copy (a caller assigning it copies it, issue #978)
        if (expression is DataRefExpr && expression.variable.referred?.type is DataStructureType) {
            val ds = structureOf(expression, local = true) ?: return null
            if (!returnsHeld(procedure, ds.type)) return null
            return StructureReturn(ds, structureSlot(ds), procedure.returnSlot)
        }
        if (procedure.returnsHeld != null) return null
        // An indicator: the old RETURN gives the BooleanValue of the condition as it is, whatever the type of the
        // procedure
        val condition = compileBool(expression)
        if (condition != null) {
            if (procedure.returnsString || procedure.returnScale >= 0) return null
            procedure.returnsBoolean = true
            if (procedure.returnSlot < 0) procedure.returnSlot = frameSlot("*RETURN${slots.size}", BooleanType)
            return BooleanReturn(condition, procedure.returnSlot)
        }
        if (procedure.returnsBoolean) return null
        // Numbers of the program the old runtime holds are read there (see compileReadingOldNumbers, no divisions): the
        // old RETURN gives the value its eval computes as it is, of the decimals of their types
        val value = withBig { compileLong(expression) } ?: compileReadingOldNumbers(expression)
        if (value == null) {
            if (procedure.returnScale >= 0) return null
            val string = compileStr(expression) ?: return null
            if (string.mayFallback) return null
            procedure.returnsString = true
            if (procedure.returnSlot < 0) procedure.returnSlot = frameSlot("*RETURN${slots.size}", RAW_STRING)
            return StrReturn(string, procedure.returnSlot)
        }
        if (procedure.returnsString) return null
        if (procedure.returnScale >= 0 && procedure.returnScale != value.scale) return null
        procedure.returnScale = value.scale
        if (procedure.returnsOldScaled && withBig { compileOldScaled(expression, calls = true) }?.scale != value.scale) {
            procedure.returnsOldScaled = false
        }
        if (procedure.returnSlot < 0) {
            procedure.returnSlot = frameSlot("*RETURN${slots.size}", NumberType(RESULT_DIGITS - value.scale, value.scale))
        }
        return NativeReturn(value, procedure.returnSlot)
    }

    /**
     * RETURN outside a native procedure: in the main program, or in a procedure the old runtime runs (compiled alone,
     * see [rootLocals]), whose FunctionInterpreter takes the value of the ReturnException. As ReturnStmt.execute:
     * onReturnStatement (RT on in a program, nothing in a procedure, jariko issue 1007), then the value, thrown. Without a value, or of a variable, read as the old eval reads it (see [heldValueOf]).
     * Of an expression, the Value the old eval gives, which reaches the caller as it is (FunctionInterpreter does not
     * coerce it): a numeric one computed as the old runtime computes it (IntValue of IntValues, else a DecimalValue
     * with the scale BigDecimal gives, see [compileOldValue]), a string literal as a new StringValue, a condition (see
     * [isCondition]) as a BooleanValue. Not a call, nor another string expression.
     */
    private fun compileOldReturn(expression: Expression?): NativeStmt? {
        if (expression == null) return OldReturn(null)
        heldValueOf(expression)?.let { return OldReturn(it) }
        val value =
            when {
                expression is StringLiteral -> compileStr(expression)?.takeIf { !it.mayFallback }?.let { StrValueExpr(it) }
                // a concatenation (type() has no case for one of strings): plusValues gives a new StringValue, not varying
                // A sum with a call has no type() either: the number of compileOldValue
                expression is PlusExpr && typeOrNull(expression) !is NumberType ->
                    compileStr(expression)?.takeIf { !it.mayFallback }?.let { StrValueExpr(it, varying = false) }
                        ?: withBig { compileOldValue(expression) }?.takeIf { !it.mayFallback }
                isCondition(expression) -> compileBool(expression)?.let { BooleanValueOf(it) }
                typeOrNull(expression) is NumberType -> withBig { compileOldValue(expression) }?.takeIf { !it.mayFallback }
                else -> null
            } ?: return null
        return OldReturn(value)
    }

    /** Whether the old eval of [expression] gives a BooleanValue: *ON, *OFF, a comparison, NOT, AND, OR. */
    private fun isCondition(expression: Expression) =
        expression is OnRefExpr ||
            expression is OffRefExpr ||
            expression is EqualityExpr ||
            expression is DifferentThanExpr ||
            expression is GreaterThanExpr ||
            expression is GreaterEqualThanExpr ||
            expression is LessThanExpr ||
            expression is LessEqualThanExpr ||
            expression is NotExpr ||
            expression is LogicalAndExpr ||
            expression is LogicalOrExpr

    /**
     * A variable (not a field of a data structure) of the symbol table of the interpreter that runs the program, read
     * as the old eval reads it (getVar): the value the symbol table holds, the same instance, once its slot, when the
     * native runtime holds it, is written there (see [FlushedValue]). Null for a local of a native procedure, which has
     * no symbol table.
     */
    private fun heldValueOf(expression: Expression): ValueExpr? {
        if (scope != null) return null
        val data = (expression as? DataRefExpr)?.variable?.referred as? DataDefinition ?: return null
        // STATIC data lives in the static symbol table of its procedure
        if (data.static || (data !in interpreter.getGlobalSymbolTable() && !isProgramDataOfAlone(data))) return null
        val slot = slotIfAny(data)
        if (slot >= 0 && slotScale(slot) == STRUCTURE_SCALE) return null
        return FlushedValue(data, slot)
    }

    /**
     * Whether [data] is a variable of the program read in a procedure the old runtime runs (compiled alone, see
     * [rootProcedure]): its FunctionInterpreter keeps only the data of the procedure in its symbol table, and reads the
     * program's in the table of the program (SymbolTable.get chooses it by the visibility of the data), where the
     * native runtime gives it no slot (see [slotFor]): read there, as the old eval reads it (see [oldValueOf]).
     */
    private fun isProgramDataOfAlone(data: AbstractDataDefinition): Boolean {
        // rootProcedure, not rootLocals: a procedure may declare no data at all (NATIVE16 COUNT, NATIVE417 PW)
        if (rootProcedure == null || data.scope.visibility != Visibility.Program) return false
        val table = interpreter.getGlobalSymbolTable()
        return data !in table && data in table.programSymbolTable
    }

    /**
     * Whether a RETURN of a value of [type] held as it is (an array, a data structure) fits the RETURN statements of
     * [procedure] compiled so far, which then gives such values in its return slot.
     */
    private fun returnsHeld(
        procedure: NativeProcedure,
        type: com.smeup.rpgparser.interpreter.Type,
    ): Boolean {
        if (procedure.returnsString || procedure.returnScale >= 0 || procedure.returnsBoolean) return false
        val held = procedure.returnsHeld
        if (held == null) {
            procedure.returnsHeld = type
            procedure.returnSlot = frameSlot("*RETURN${slots.size}", type)
            return true
        }
        return (held is ArrayType) == (type is ArrayType)
    }

    /** Whether a statement on a file runs natively: [FileStmt], [NativeExfmt], READC, UNLOCK or FEOD. */
    private fun runsFiles(): Boolean {
        if (delegated.any { it is FileStmt || it is NativeExfmt }) return true
        val handed = delegatedStatements()
        return compiledStmts.any { stmt -> isFileMock(stmt) && handed.none { it === stmt } }
    }

    /** READC, UNLOCK and FEOD: mock statements of the files that do nothing (see their execute). */
    private fun isFileMock(stmt: Statement) = stmt is ReadcStmt || stmt is UnlockStmt || stmt is FeodStmt

    /**
     * Statements with mute or profiling annotations, or mock behaviour, stay on the old runtime. Conditioning
     * indicators are checked by [Conditioned], since the indicators always live in the old runtime.
     */
    private fun canRunNatively(stmt: Statement) =
        stmt.muteAnnotations.isEmpty() &&
            stmt.profilingAnnotations.isEmpty() &&
            (stmt !is MockStatement || stmt is BitOnStmt || stmt is BitOffStmt || stmt is DeallocStmt || isFileMock(stmt)) &&
            NativeRuntime.keptOnOldRuntime?.invoke(stmt) != true

    /**
     * The native form of [stmt]; when there is none, it forgets what compiling it registered (variables and the
     * statements in it), so that a statement left to the old runtime adds no native variables or synchronizations.
     */
    private fun compileNativeOrUndo(stmt: Statement): NativeStmt? {
        val slotCount = slots.size
        val delegatedCount = delegated.size
        val repeatedCount = repeatedDelegated.size
        val subroutineCount = subroutines.size
        val procedureCount = procedures.size
        val loopCount = nativeLoops
        val compiledCount = compiledStmts.size
        val native =
            try {
                compileNative(stmt)
            } catch (e: NotNative) {
                // A statement of a procedure being compiled cannot run natively: so neither can the procedure, which
                // undoes what its statements registered (see procedureFor)
                undo(slotCount, delegatedCount, repeatedCount, subroutineCount, procedureCount, compiledCount)
                nativeLoops = loopCount
                throw e
            }
        if (native != null && (stmt is DoStmt || stmt is DowStmt || stmt is DouStmt || stmt is ForStmt)) nativeLoops++
        if (native == null) {
            nativeLoops = loopCount
            undo(slotCount, delegatedCount, repeatedCount, subroutineCount, procedureCount, compiledCount)
        }
        return native
    }

    /** Forgets the slots, statements, subroutines and procedures registered after the counts given. */
    private fun undo(
        slotCount: Int,
        delegatedCount: Int,
        repeatedCount: Int,
        subroutineCount: Int,
        procedureCount: Int,
        compiledCount: Int,
    ) {
        while (compiledStmts.size > compiledCount) {
            compiledStmts.removeAt(compiledStmts.size - 1)
            compiledNatives.removeAt(compiledNatives.size - 1)
        }
        // A subroutine or a procedure compiled here may use the slots removed below: it is compiled again when needed
        if (subroutines.size > subroutineCount) {
            subroutines.keys
                .toList()
                .drop(subroutineCount)
                .forEach { subroutines.remove(it) }
        }
        if (procedures.size > procedureCount) {
            procedures.keys
                .toList()
                .drop(procedureCount)
                .forEach { procedures.remove(it) }
        }
        // Slots are numbered in order: the ones added here are the last ones
        slots.truncate(slotCount)
        while (delegated.size > delegatedCount) delegated.removeAt(delegated.size - 1)
        while (repeatedDelegated.size > repeatedCount) repeatedDelegated.removeAt(repeatedDelegated.size - 1)
    }

    private fun compileNative(stmt: Statement): NativeStmt? =
        when (stmt) {
            // X += v and the others read X before v (InternalInterpreter.assign of X + v): the procedures v calls must
            // not name the data of X
            is EvalStmt ->
                compileCalls(
                    if (stmt.operator == AssignmentOperator.NORMAL_ASSIGNMENT) {
                        listOf(stmt.expression)
                    } else {
                        listOf(stmt.expression, stmt.target)
                    },
                    stmt.target,
                ) { compileEval(stmt) }
            is ReturnStmt -> {
                val scope = scope
                val e = stmt.expression
                if (scope == null) {
                    // Calls in the value run first, as the old eval of the value makes them (see compileCalls)
                    if (e == null) compileOldReturn(null) else compileCalls(listOf(e), null) { compileOldReturn(e) }
                } else if (e == null) {
                    // RETURN without a value ends a procedure without a value, as ReturnException does
                    VoidReturn.takeIf { scope.procedure.void }
                } else {
                    compileCalls(listOf(e), null) { compileReturn(scope, e) }
                }
            }
            is MoveLStmt -> compileMove(stmt, stmt.target, stmt.value, stmt.operationExtender, true, stmt.dataAttributes)
            is MoveStmt -> compileMove(stmt, stmt.target, stmt.expression, stmt.operationExtender, false, stmt.dataAttributes)
            is IfStmt -> compileIf(stmt)
            is SelectStmt -> compileSelect(stmt)
            is DoStmt -> compileDo(stmt)
            is DowStmt ->
                compileCondition(stmt.endExpression, loop = true)?.let { cond ->
                    traced(stmt, Dow(stmt, cond, repeated { compileBlock(stmt.body) }))
                }
            is DouStmt ->
                compileCondition(stmt.endExpression, loop = true)?.let { cond ->
                    traced(stmt, Dou(stmt, cond, repeated { compileBlock(stmt.body) }))
                }
            is LeaveStmt -> Signal(LEAVE)
            is IterStmt -> Signal(ITER)
            is ExecuteSubroutine -> compileExsr(stmt)
            is CallPStmt -> compileCallP(stmt)
            is ForStmt -> compileFor(stmt)
            is AddStmt ->
                compileFixed(stmt, stmt.result, stmt.addend1, stmt.right) { l, r -> WrapAddExpr(l, r!!) }
                    ?: compileWholeArrayAdd(stmt)
            is SubStmt -> compileFixed(stmt, stmt.result, stmt.minuend, stmt.right) { l, r -> WrapSubExpr(l, r!!) }
            is ZSubStmt -> compileFixed(stmt, stmt.target, stmt.expression, null) { v, _ -> WrapNegExpr(v) }
            is ZAddStmt ->
                if (zaddLegacy) {
                    compileLegacyZAdd(stmt)
                } else {
                    compileFigurativeZAdd(stmt)
                        ?: compileWholeArrayZAdd(stmt)
                        ?: compileFixed(stmt, stmt.target, stmt.expression, null) { v, _ -> v }
                }
            is DOWxxStmt -> compileDowxx(stmt)
            is MultStmt -> compileMult(stmt)
            is DivStmt -> compileDiv(stmt)
            is CatStmt -> compileCat(stmt)
            is OccurStmt -> compileOccur(stmt)
            is CompStmt -> compileComp(stmt)
            is LookupStmt -> compileLookup(stmt)
            is ClearStmt -> compileClear(stmt)
            is SetStmt -> compileSet(stmt)
            is DOUxxStmt -> compileDouxx(stmt)
            is CaseStmt -> compileCase(stmt)
            is LeaveSrStmt -> LeaveSr
            is TagStmt -> Nop
            is GotoStmt -> Goto(GotoException(stmt.tag))
            is CabStmt -> compileComparison(stmt.factor1, stmt.factor2)?.let { Cab(stmt, it, stmt.comparison, GotoException(stmt.tag)) }
            is ScanStmt -> compileScanStmt(stmt)
            is CheckStmt -> compileCheck(stmt, stmt.comparatorString, stmt.baseString, stmt.startPosition, stmt.wrongCharPosition, false)
            is CheckrStmt -> compileCheck(stmt, stmt.comparatorString, stmt.baseString, stmt.startPosition, stmt.wrongCharPosition, true)
            is XlateStmt -> compileXlate(stmt)
            is SubstStmt -> compileSubstStmt(stmt)
            // The remainder is assigned by the DIV before it: MVR itself does nothing
            is MvrStmt -> Nop
            is BitOnStmt, is BitOffStmt, is DeallocStmt -> MockCall(stmt as MockStatement)
            // READC, UNLOCK and FEOD do nothing in the old runtime but tell the mock callback
            is ReadcStmt, is UnlockStmt, is FeodStmt -> MockCall(stmt as MockStatement)
            // Declarations: nothing to run, as in the old runtime
            is DefineStmt, is DefineDataAreaStmt -> Nop
            is KListStmt -> KList(stmt.name.uppercase(java.util.Locale.getDefault()), stmt.fields)
            is PlistStmt ->
                if (scope == null) {
                    Plist(stmt.params.map { it.result.name }.toTypedArray())
                } else {
                    // In a procedure, of data that is always there: reading it cannot fail
                    localsOfParms(stmt.params)?.let { Nop }
                }
            is EvalRStmt -> compileEvalR(stmt)
            is TestnStmt -> compileTestn(stmt)
            is SortAStmt -> compileSortA(stmt)
            is MoveAStmt -> compileMoveA(stmt)
            is XFootStmt -> compileXFoot(stmt)
            is ResetStmt -> compileReset(stmt)
            is DisplayStmt -> compileDisplay(stmt)
            is TimeStmt -> compileTime(stmt)
            is MonitorStmt -> compileMonitor(stmt)
            is InStmt -> compileDataArea(stmt.dataReference) { data, slot -> NativeIn(stmt, data, slot) }
            is OutStmt -> compileDataArea(stmt.dataReference) { data, slot -> NativeOut(stmt, slot) }
            is SubDurStmt -> compileSubDur(stmt)
            is AbstractReadEqualStmt, is AbstractReadStmt, is AbstractSetStmt, is AbstractStoreStmt, is OpenStmt, is CloseStmt ->
                compileFileStmt(stmt)
            is ExfmtStmt -> compileExfmt(stmt)
            is CallStmt -> compileProgramCall(stmt)
            else -> null
        }

    /**
     * A CALL of the main program, whatever gives its name and handles its errors (an error indicator, the (E)
     * extender), and whatever its PARM lines are, its own or those of the PLIST it names: see [NativeCall]. The
     * operands of a PARM (factor 1 and 2, a result it defines, an array element, a data structure, a field of one or
     * an array) are read and written by [ProgramCall] in the symbol table, where every variable of the frame is
     * written before it. A PLIST that does not exist is the error of [ProgramCall], once it has found the program.
     *
     * The same in a procedure the old runtime runs (compiled alone, see [rootProcedure]): its interpreter has the
     * symbol table of the procedure. In a native procedure the locals the CALL names are given to an interpreter of the
     * procedure around it (see [ProcedureCaller]), when they are all data such a table can stand for (see
     * [localsOfParms]).
     */
    private fun compileProgramCall(stmt: CallStmt): NativeStmt? {
        val scope = scope ?: return NativeCall(stmt, null, blocks)
        val params = stmt.programCall.declaredParams ?: return null
        val locals = localsOfParms(params) ?: return null
        val inName = localsNamed(stmt.expression) ?: return null
        val procedure = scope.procedure
        val data = (locals + inName).distinctBy { slots[it] }
        return NativeCall(stmt, ProcedureCaller(procedure, data.toTypedArray(), IntArray(data.size) { slots[data[it]]!! }), blocks)
    }

    /**
     * The locals of the procedure being compiled that [params], the PARM lines of a CALL or a PLIST, name, each with a
     * slot; null when the CALL has to run on the old runtime:
     * - a local the frame does not hold (STATIC as a result, with occurrences, a date, an unlimited string...);
     * - a result `DS.F`, a field of a data structure of the program or a variable of the program whose name a procedure
     *   declares: the old runtime looks a result up by its name, in the procedure, then in its caller (issue #1047),
     *   and finds another variable or fails;
     * - a result that is a constant (one that is a CONST parameter: see parametersOnlyRead);
     * - an expression that calls a procedure, or reads %ERROR or %PARMS, which are of the running call.
     */
    private fun localsOfParms(params: List<PlistParam>): List<AbstractDataDefinition>? {
        val scope = scope ?: return null
        val program =
            scope.procedure.function.compilationUnit
                .getContainingCompilationUnit() ?: return null
        val locals = ArrayList<AbstractDataDefinition>()
        for (param in params) {
            val name = param.result.name
            val result = param.result.referred ?: return null
            if ('.' in name) return null
            if (scope.canonical(result) == null) {
                if (result is FieldDefinition || program.procedures.orEmpty().any { declaresName(it, name) }) return null
            } else {
                val local = localOf(result) ?: return null
                if (local.static || local.const) return null
                locals += local
            }
            val expressions = listOfNotNull(param.factor1, param.resultExpression) + movedBy(listOf(param))
            for (e in expressions) locals += localsNamed(e) ?: return null
        }
        return locals
    }

    /** The locals of the procedure being compiled that [expr], an operand of a CALL, names (see [localsOfParms]); null as there. */
    private fun localsNamed(expr: Expression): List<AbstractDataDefinition>? {
        val scope = scope ?: return null
        for (e in expr.collectByType(Expression::class.java)) if (e is FunctionCall || e is ErrorExpr || e is ParmsExpr) return null
        return expr
            .collectByType(DataRefExpr::class.java)
            .mapNotNull { ref ->
                val data = ref.variable.referred ?: return null
                if (scope.canonical(data) == null) null else localOf(data) ?: return null
            }
    }

    /**
     * The local of the procedure being compiled [data] is, or is a field of, with a slot that holds it; null when it has
     * none, or when [data] is of the program, hidden by a local of its name (named by a PLIST of the main program).
     */
    private fun localOf(data: AbstractDataDefinition): AbstractDataDefinition? {
        if (data.scope.visibility == Visibility.Program) return null
        val local = scope?.canonical(if (data is FieldDefinition) data.container else data) ?: return null
        val ref = DataRefExpr(ReferenceByName(local.name, local))
        val held =
            when (local.type) {
                is DataStructureType -> localStructureOf(local as? DataDefinition ?: return null) != null
                is ArrayType -> arrayParameterOf(ref) != null
                else -> slotIfAny(local) >= 0
            }
        return local.takeIf { held }
    }

    /**
     * CHAIN, READ, READE, READP, READPE, SETLL, SETGT, WRITE, UPDATE, DELETE, OPEN and CLOSE of the main program (see
     * [FileStmt]). Null in a procedure the old runtime runs (compiled alone), when the statement has calls, and when
     * the data it reaches is not known (see [fileData]): the old runtime runs it, with all the variables synchronized.
     * In a native procedure, only when all it reaches is data of the program (see [reachesOnlyProgramData]). In the
     * main program its key is built from the native variables and the record it reads goes straight into them, and
     * the fields it stores are read there ([directData]): only the rest of the data it reaches is synchronized, and
     * counts as named by a delegated statement, repeated in a loop or a procedure: there those variables stay on the
     * old runtime (nothing to synchronize at each record or call). In a procedure all its data is synchronized.
     */
    private fun compileFileStmt(stmt: Statement): NativeStmt? {
        if (rootProcedure != null) return null
        if (stmt.collectByType(FunctionCall::class.java).isNotEmpty()) return null
        val named = namedData(stmt, HashMap()) ?: return null
        if (scope != null && !reachesOnlyProgramData(stmt, named)) return null
        val name =
            when (stmt) {
                is AbstractReadEqualStmt -> stmt.name
                is AbstractReadStmt -> stmt.name
                else -> null
            }
        val record = if (name == null) emptySet() else recordData(stmt, name, infds = false) ?: return null
        val infds = if (name == null) emptySet() else infdsData(stmt, name)
        val direct = if (scope != null) emptySet() else directData(stmt) ?: return null
        val searchArg =
            when (stmt) {
                is AbstractReadEqualStmt -> stmt.searchArg
                is AbstractSetStmt -> stmt.searchArg
                else -> null
            }
        val kList = searchArg != null && searchArg.type() is KListType
        val key = (searchArg as? DataRefExpr)?.variable?.referred?.takeIf { !kList && it in direct }
        val native = FileStmt(stmt, named - direct, record - direct, infds, direct, if (kList) searchArg else null, key)
        delegated += native
        if (repeatDepth > 0 || scope != null) repeatedDelegated += native
        val procedure = scope?.procedure
        return if (procedure != null && setsError(stmt)) ErrorOfProcedure(native, procedure) else native
    }

    /** Whether the file statement [stmt] sets %ERROR: the only ones that do are OPEN and CLOSE with the (E) extender. */
    private fun setsError(stmt: Statement) =
        (stmt is OpenStmt && stmt.operationExtender != null) || (stmt is CloseStmt && stmt.operationExtender != null)

    /**
     * Whether the file statement [stmt] of a native procedure reaches only data of the program: the file layer runs it
     * on the interpreter of the program, which shares the files, the KLISTs, the indicators and %FOUND with the
     * procedures (RpgFunction.execute), but finds data by name in the program only, where the old runtime finds it in
     * the procedure first, then in its caller (SymbolTable.dataDefinitionByName). So no procedure of the program may
     * declare data with the name of anything [stmt] reaches ([named]: its key, the fields of its KLIST, wherever the
     * program declares it, and of its record, its INFDS).
     */
    private fun reachesOnlyProgramData(
        stmt: Statement,
        named: Set<AbstractDataDefinition>,
    ): Boolean {
        val unit = stmt.getContainingCompilationUnit() ?: return false
        val program = unit.getContainingCompilationUnit() ?: return false
        val declared =
            procedureDataNames.getOrPut(program) {
                program.procedures
                    .orEmpty()
                    .flatMap { it.allDataDefinitions + it.proceduresParamsDataDefinitions.orEmpty() }
                    .mapTo(HashSet()) { it.name.uppercase() }
            }
        // The name of a KLIST is not data (its fields are found by name, see kListData)
        return named.none { it.type !is KListType && it.name.uppercase() in declared }
    }

    /**
     * The data the file statement [stmt] of the main program reads and writes straight in the native variables (see
     * [FileStmt]): the fields of its KLIST or the variable that is its key, the fields of the record it reads or
     * stores; only the standalone variables that are numbers, strings or indicators (see [movesDirectly]).
     */
    private fun directData(stmt: Statement): Set<AbstractDataDefinition>? {
        val data = HashSet<AbstractDataDefinition>()
        val searchArg =
            when (stmt) {
                is AbstractReadEqualStmt -> stmt.searchArg
                is AbstractSetStmt -> stmt.searchArg
                else -> null
            }
        if (searchArg != null) {
            if (searchArg.type() is KListType) {
                data += kListData(stmt, searchArg) ?: return null
            } else {
                (searchArg as? DataRefExpr)?.variable?.referred?.let { data += it }
            }
        }
        val name =
            when (stmt) {
                is AbstractReadEqualStmt -> stmt.name
                is AbstractReadStmt -> stmt.name
                is AbstractStoreStmt -> stmt.name
                else -> null
            }
        if (name != null) data += recordData(stmt, name, infds = false) ?: return null
        return data.filterTo(HashSet()) { movesDirectly(it) }
    }

    /**
     * Whether a record field or a key field [data] goes straight between the file and its native variable: a
     * standalone variable (not a field of a data structure, whose storage is the structure's), neither STATIC (kept in
     * the static symbol table) nor a constant, of a type the slots hold as values (numbers, strings, indicators).
     */
    private fun movesDirectly(data: AbstractDataDefinition): Boolean = goesStraight(data)

    /**
     * EXFMT of a record of the display files of the main program (see [NativeExfmt]): the old runtime gives the
     * fields of the record (its mutables, of the last display file: each must have the record) to the onExfmt
     * callback with the values of the variables of their names, then assigns each field of the response to the
     * variable of its name. Null in a procedure, without display files (the old runtime fails), and when a field of
     * the record has no variable (the old runtime fails on it). The fields that go straight ([movesDirectly]) do not
     * count as named by a delegated statement: they stay native in loops too.
     */
    private fun compileExfmt(stmt: ExfmtStmt): NativeStmt? {
        if (scope != null || rootProcedure != null) return null
        val unit = stmt.getContainingCompilationUnit() ?: return null
        if (unit.isProcedure) return null
        val displayFiles = unit.displayFiles?.takeIf { it.isNotEmpty() } ?: return null
        val table = interpreter.getGlobalSymbolTable()
        val named = HashSet<AbstractDataDefinition>()
        var record: com.smeup.dspfparser.linesclassifier.DSPFRecord? = null
        for (dspf in displayFiles.values) record = dspf.records.firstOrNull { it.name == stmt.factor2 } ?: return null
        for (field in record!!.mutables) named += table.dataDefinitionByName(field.name) ?: return null
        val direct = named.filterTo(HashSet()) { movesDirectly(it) }
        return NativeExfmt(stmt, named - direct, direct, displayFiles).also {
            delegated += it
            if (repeatDepth > 0) repeatedDelegated += it
        }
    }

    /** The names of the data the procedures of each program declare, for [reachesOnlyProgramData]. */
    private val procedureDataNames = java.util.IdentityHashMap<CompilationUnit, Set<String>>()

    /**
     * MONITOR: its body, and the first ON-ERROR whose codes match the status of an error of the body (see
     * [Monitor]). With profiling annotations in it, the old runtime closes the open spans on an error: it runs there.
     */
    private fun compileMonitor(stmt: MonitorStmt): NativeStmt? {
        if (stmt.collectByType(Statement::class.java).any { it.profilingAnnotations.isNotEmpty() }) return null
        val body = compileBlock(stmt.monitorBody)
        val codes = stmt.onErrorClauses.map { it.codes }.toTypedArray()
        val clauses = stmt.onErrorClauses.map { compileBlock(it.body) }.toTypedArray()
        return traced(stmt, Monitor(body, codes, clauses))
    }

    /**
     * IN or OUT of a data area: [build] gets its variable, as the old runtime finds it by name, and the slot of the
     * variable (-1 when only the old runtime holds it). In a procedure the old runtime looks the name up in the
     * procedure, then in its caller, and so on up to the program, and takes the data areas of the program: native
     * only when no procedure of the program declares data of that name (the variable is then the program's,
     * whatever the caller) and the program is the one running.
     */
    private fun compileDataArea(
        name: String,
        build: (AbstractDataDefinition, Int) -> NativeStmt,
    ): NativeStmt? {
        val scope = scope
        if (scope != null) {
            val program =
                scope.procedure.function.compilationUnit
                    .getContainingCompilationUnit() ?: return null
            if (program.isProcedure || program.dataAreas !== interpreter.getStatus().dataAreas) return null
            if (program.procedures.orEmpty().any { declaresName(it, name) }) return null
        }
        val data = interpreter.getGlobalSymbolTable().dataDefinitionByName(name) ?: return null
        return build(data, if (data is DataDefinition) slotIfAny(data) else -1)
    }

    /**
     * The variable of the program RESET [name] in [procedure] resets, when the procedure declares nothing of that name:
     * the old runtime (dataDefinitionInScope, issue #923) looks the name up in the procedure's data, then among the
     * names of the program's own data (not the fields of its data structures, nor the caller's data). The variable as
     * the symbol table of the program holds it; null when the program has no such variable, or when the table is not
     * the program's (a procedure compiled alone, whose table may hold a local of that name).
     */
    private fun programResetData(
        procedure: CompilationUnit,
        name: String,
    ): DataDefinition? {
        if (declaresName(procedure, name)) return null
        val program = procedure.getContainingCompilationUnit() ?: return null
        if (program.isProcedure) return null
        val data = program.dataDefinitions.firstOrNull { it.name.equals(name, ignoreCase = true) } ?: return null
        return data.takeIf { interpreter.getGlobalSymbolTable().dataDefinitionByName(name) === it }
    }

    /** Whether [procedure] declares data called [name]: data, parameters, fields of its data structures. */
    private fun declaresName(
        procedure: CompilationUnit,
        name: String,
    ): Boolean =
        (procedure.allDataDefinitions + procedure.proceduresParamsDataDefinitions.orEmpty()).any { data ->
            data.name.equals(name, ignoreCase = true) ||
                (data as? DataDefinition)?.fields.orEmpty().any { it.name.equals(name, ignoreCase = true) }
        }

    /**
     * TIME into a variable of the program (see [NativeTime]), in the main program or in a procedure, or into a numeric
     * local of a procedure (see [TimeIntoLocal]): of 6, 12 or 14 digits the time, of any other length the error of
     * timeValue, as in the old runtime; any other local stays with the old runtime.
     */
    private fun compileTime(stmt: TimeStmt): NativeStmt? {
        val ref = stmt.value as? DataRefExpr ?: return null
        val target = ref.variable.referred ?: return null
        if (scope?.canonical(target) != null) {
            val type = target.type as? NumberType ?: return null
            return withBig { slotOf(ref) }?.let { TimeIntoLocal(type, it) }
        }
        // A number the statement defines (`TIME D 6 0`) too: timeValue of its type, as the old runtime assigns it
        val data = programVariable(ref) ?: definedInMain(ref) ?: return null
        return NativeTime(stmt, data, slotIfAny(data))
    }

    /**
     * SUBDUR of two dates or timestamps of the program, or of a literal (`D'1900-01-01'`, a StringLiteral the old
     * runtime reads as a timestamp: asTimeStampForDuration), in the main program or in a procedure, into a numeric
     * variable of the program or one the statement defines (`RES:*D 10 0`, see [NativeSubDur]) or into a numeric local
     * of the procedure (see [SubDurIntoLocal]); the minuend is the target when factor 1 is missing. Dates a procedure
     * declares stay with the old runtime.
     */
    private fun compileSubDur(stmt: SubDurStmt): NativeStmt? {
        val minuend = subDurOperand(stmt.factor1 ?: stmt.target) ?: return null
        val subtrahend = subDurOperand(stmt.factor2) ?: return null
        val ref = stmt.target as? DataRefExpr ?: return null
        val local = ref.variable.referred ?: return null
        if (scope?.canonical(local) != null) {
            if (local.type !is NumberType) return null
            return withBig { slotOf(ref) }?.let { SubDurIntoLocal(stmt, minuend, subtrahend, local, it) }
        }
        val target = programVariable(ref) ?: definedInMain(ref) ?: return null
        if (target.type !is NumberType) return null
        return NativeSubDur(stmt, minuend, subtrahend, target, slotIfAny(target))
    }

    /** An operand of SUBDUR: a date or a timestamp of the program, read as the old runtime reads it, or a literal. */
    private fun subDurOperand(expr: Expression): ValueExpr? =
        if (expr is StringLiteral) {
            // The old eval gives a new StringValue at every run: the same value, read only
            ConstantValue(StringValue(expr.value))
        } else {
            programVariable(expr)?.takeIf { isDateLike(it.type) }?.let { OldValue(it) }
        }

    private fun isDateLike(type: com.smeup.rpgparser.interpreter.Type?) = type is TimeStampType || type is DateType

    /**
     * EVAL of %TIMESTAMP into a timestamp variable of the main program, which the old runtime holds: the value
     * computed as the old runtime computes it (see [compileTimeStamp]), assigned as the old runtime assigns it.
     */
    private fun compileTimeStampEval(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        val expression = stmt.expression as? TimeStampExpr ?: return compileDateLikeCopy(stmt, targetRef)
        val data = globalVariable(targetRef) ?: return null
        val value = compileTimeStamp(expression) ?: return null
        return OldAssign(stmt, data, slotIfAny(data), value)
    }

    /**
     * EVAL of a date or a timestamp of the main program into one (`DJ = D1`, `TS = T0`): the value the old runtime
     * holds, assigned as it assigns it (see [OldAssign]: coerce gives a date the format of its target).
     */
    private fun compileDateLikeCopy(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        val source = stmt.expression as? DataRefExpr ?: return null
        val data = globalVariable(targetRef)?.takeIf { !it.const } ?: return null
        val value = dateLikeValue(source) ?: return null
        return OldAssign(stmt, data, slotIfAny(data), value)
    }

    /** %TIMESTAMP: now, or the timestamp a string gives (TimeStampValue.of), as the old runtime computes it. */
    private fun compileTimeStamp(expr: TimeStampExpr): ValueExpr? {
        val operand = expr.value ?: return TimeStampNow
        if (typeOrNull(operand) !is StringType) return null
        val string = compileStr(operand)?.takeIf { !it.mayFallback } ?: return null
        return TimeStampOf(StrValueExpr(string))
    }

    /**
     * %DIFF of two dates or timestamps, each a variable of the main program (which the old runtime holds), a %TIMESTAMP
     * or a literal (`D'2010-02-01'`, a StringValue as for SUBDUR, see [subDurOperand]): durationBetween of their values,
     * as the old runtime computes it.
     */
    private fun compileDiffOf(expr: DiffExpr): LongExpr? {
        val first = diffOperand(expr.value1) ?: return null
        val second = diffOperand(expr.value2) ?: return null
        return DiffOf(first, second, expr.durationCode)
    }

    private fun diffOperand(expr: Expression): ValueExpr? = if (expr is StringLiteral) subDurOperand(expr) else dateLikeValue(expr)

    private fun dateLikeValue(expr: Expression): ValueExpr? =
        when (expr) {
            is TimeStampExpr -> compileTimeStamp(expr)
            is DataRefExpr -> globalVariable(expr)?.takeIf { isDateLike(it.type) }?.let { OldValue(it) }
            else -> null
        }

    /** DSPLY of strings and numbers computed natively (see [NativeDisplay]). */
    private fun compileDisplay(stmt: DisplayStmt): NativeStmt? {
        val operands = listOfNotNull(stmt.factor1, stmt.response)
        val values = arrayOfNulls<ValueExpr>(operands.size)
        for ((k, operand) in operands.withIndex()) {
            values[k] =
                when (typeOrNull(operand)) {
                    is StringType -> compileStr(operand)?.takeIf { !it.mayFallback }?.let { StrValueExpr(it) }
                    // %SQRT gives a value whose decimals depend on the value, %ABS the scale of the old value of its
                    // operand (see AbsOf), which DSPLY shows
                    is NumberType ->
                        if (operand.collectByType(AbsExpr::class.java).isEmpty() &&
                            operand.collectByType(SqrtExpr::class.java).isEmpty()
                        ) {
                            withBig { compileLong(operand) }?.let { NumberValueExpr(it) }
                        } else {
                            null
                        }
                    // A concatenation whose type() is not known (a %CHAR of a product: FREE_HELLO)
                    null ->
                        (operand as? PlusExpr)
                            ?.let { compileStr(it) }
                            ?.takeIf { !it.mayFallback }
                            ?.let { StrValueExpr(it) }
                    else -> null
                    // An indicator variable, or another variable of the symbol table: the value it holds, as the old
                    // eval reads it
                } ?: oldDisplayValue(operand) ?: heldValueOf(operand) ?: definedValueOf(operand) ?: return null
        }
        @Suppress("UNCHECKED_CAST")
        return NativeDisplay(stmt, values as Array<ValueExpr>)
    }

    /**
     * The value a call of a native procedure gave (see [compileCall], whose steps run before the statement), as the old
     * runtime gives it: the string or the number its RETURN computed, not coerced to the type of the procedure. Null
     * for a number of a scale the old runtime may not give it (see [NativeProcedure.returnsOldScaled]).
     */
    private fun callResultValue(call: FunctionCall): ValueExpr? {
        val slot = callResults[call] ?: return null
        val scale = slotScale(slot)
        // An indicator: read only as a condition (see compileBool); an array only by EVAL (see compileArrayOperand)
        if (scale == BOOLEAN_SCALE || scale == STRUCTURE_SCALE) return null
        if (scale < 0) return StrValueExpr(StrVaryingVar(slot))
        val procedure = procedureFor(call.function.name) ?: return null
        if (!procedure.complete || !procedure.returnsOldScaled) return null
        return NumberValueExpr(BigVarExpr(slot, scale))
    }

    /**
     * An operand of DSPLY the old runtime keeps, read as the value it would display: an indicator, a field of a data
     * structure, or a variable of the program the native runtime does not hold, in the main program or in a procedure
     * that does not hide it (an unlimited string, a data structure, a string a delegated statement names, one a
     * statement of the main program defines...).
     */
    private fun oldDisplayValue(operand: Expression): ValueExpr? {
        if (operand is IndicatorExpr) return compileIndicator(operand)?.let { BooleanValueOf(it) }
        if (operand is QualifiedAccessExpr) return displayedQualifiedValue(operand)
        val ref = operand as? DataRefExpr ?: return null
        fieldOf(ref)?.let { return OldValue(it) }
        // a field of any type (an unlimited string, an array): getVar reads it in its structure as it reads the others
        (ref.variable.referred as? FieldDefinition)?.takeIf { isProgramField(it) }?.let { return OldValue(it) }
        // one a statement of the main program defines too (see definedInMain)
        val data = programVariable(ref) ?: definedInMain(ref) ?: return null
        return if (slotIfAny(data) < 0) OldValue(data) else null
    }

    /**
     * `DS.FIELD` of any field (an unlimited string, an array) shown by DSPLY, read as the old eval reads it: the field
     * of the data structure named, of its current occurrence (see [QualifiedFieldValue]), for a structure of the program
     * or one local to the procedure (see [localStructureOf]).
     */
    private fun displayedQualifiedValue(expr: QualifiedAccessExpr): ValueExpr? {
        val named = (expr.container as? DataRefExpr)?.variable?.referred as? DataDefinition ?: return null
        val ds = programVariable(named) ?: localStructureOf(named) ?: return null
        if ((ds.type !is DataStructureType && ds.type !is OccurableDataStructureType) || ds.isArray()) return null
        val field = expr.field.referred ?: return null
        return QualifiedFieldValue(ds, field, structureSlot(ds))
    }

    /**
     * A variable a statement of the main program defines (`*LIKE DEFINE`, a result field with a length), read as the
     * old eval reads it (see [FlushedValue]): the old runtime keeps it in the symbol table of the program.
     */
    private fun definedValueOf(operand: Expression): ValueExpr? {
        val data = (operand as? DataRefExpr)?.let { definedInMain(it) } ?: return null
        val slot = slotIfAny(data)
        if (slot >= 0 && slotScale(slot) == STRUCTURE_SCALE) return null
        return FlushedValue(data, slot)
    }

    /**
     * A variable of the main program that a statement reads or writes as a value of the old runtime (an array, the
     * result of XFOOT, a RESET): null in a procedure, whose variables are not the global ones, and for a field of a
     * data structure, whose value lives in the structure.
     */
    private fun globalVariable(ref: Expression): DataDefinition? {
        if (scope != null) return null
        val data = (ref as? DataRefExpr)?.variable?.referred as? DataDefinition ?: return null
        return data.takeIf { it in interpreter.getGlobalSymbolTable() }
    }

    /**
     * The slot of [data] when the native runtime holds it, -1 when only the old runtime does: registered here, by the
     * rules of the other statements, so that a slot a later statement would make is already known.
     */
    private fun slotIfAny(data: AbstractDataDefinition): Int {
        val ref = DataRefExpr(ReferenceByName(data.name, data))
        return withBig { slotOf(ref) } ?: booleanSlotOf(ref) ?: anyStringSlotOf(ref) ?: -1
    }

    /**
     * A variable of the program [ref] names, kept by the old runtime in its global symbol table, in the main program
     * or in a procedure that does not declare data of that name (which would hide it): an array a procedure sums or
     * sorts, the result of XFOOT. Not a field of a data structure, whose value lives in the structure.
     */
    private fun programVariable(ref: Expression): DataDefinition? =
        ((ref as? DataRefExpr)?.variable?.referred as? DataDefinition)?.let { programVariable(it) }

    /**
     * The field of a data structure of the program [ref] names, when the procedure being compiled, if any, hides neither
     * the field nor its data structure: the old runtime reads and writes a field of the program in the data structure
     * the symbol table of the program holds (SymbolTable.getLocal and setLocal), from a procedure too.
     */
    private fun programField(ref: DataRefExpr): FieldDefinition? {
        val field = ref.variable.referred as? FieldDefinition ?: return null
        if (scope?.canonical(field) != null) return null
        return field.takeIf { programVariable(it.container) != null }
    }

    /** [data] when it is a variable of the program that the procedure being compiled, if any, does not hide. */
    private fun programVariable(data: DataDefinition): DataDefinition? {
        if (scope?.canonical(data) != null) return null
        return data.takeIf { it in interpreter.getGlobalSymbolTable() }
    }

    /**
     * A variable of the program [ref] names (see [programVariable]), or one read and written in a procedure the old
     * runtime runs (see [isProgramDataOfAlone]): its FunctionInterpreter reads and writes it in the table of the
     * program, as the old eval and assign do it there.
     */
    private fun programOrAloneVariable(ref: DataRefExpr): DataDefinition? =
        programVariable(ref)
            ?: (ref.variable.referred as? DataDefinition)?.takeIf { scope?.canonical(it) == null && isProgramDataOfAlone(it) }

    /**
     * Whether a call can see [data] (its storage, see [storageOf]): data of the program ([globals], or read in a
     * procedure the old runtime runs, see [isProgramDataOfAlone]) or a local of the procedure being compiled.
     */
    private fun seenByCalls(
        data: AbstractDataDefinition,
        globals: ISymbolTable,
    ): Boolean = data in globals || scope?.canonical(data) != null || isProgramDataOfAlone(data)

    /**
     * %XFOOT of a numeric array of the program, in the main program or in a procedure, or, in the main program, of an
     * array field of a data structure (see [oldArrayOf]), as XFOOT (see [XFootOf]).
     */
    private fun compileXFootOf(expr: XFootExpr): LongExpr? {
        val local = arrayParameterOf(expr.value)
        val array = local?.data ?: programVariable(expr.value) ?: (if (scope == null) oldArrayOf(expr.value) else null) ?: return null
        val element = (array.type as? ArrayType)?.element as? NumberType ?: return null
        return XFootOf(array, element.decimalDigits, local?.slot ?: -1)
    }

    /**
     * EVAL into a whole array the old runtime keeps (see [wholeArrayOf]), or into %SUBARR of one, with `=`: the value
     * computed here, assigned as EvalStmt.execute assigns it. A value an element can take, not an array, goes to each
     * element (assignEachElement); an array or a slice of one is assigned whole (see [WholeArrayAssign] and
     * [SubarrAssign]). With `+=` of an array (or %SUBARR): the sum of the target and the value (see [ArraySum]), assigned
     * the same way; `+=`, `-=`, `*=` and `/=` of a number or of an array into a numeric array: see [compileArrayArithmetic].
     */
    private fun compileArrayEval(stmt: EvalStmt): NativeStmt? {
        val plus = stmt.operator == AssignmentOperator.PLUS_ASSIGNMENT
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT && !plus) return compileArrayArithmetic(stmt)
        val target = stmt.target
        val targetType = typeOrNull(target) as? ArrayType ?: return null
        val expressionType = typeOrNull(stmt.expression) ?: return null
        if (plus && expressionType !is ArrayType) return compileArrayArithmetic(stmt)
        // The choice EvalStmt.execute makes, on the types alone
        val eachElement = targetType.element.canBeAssigned(expressionType) && expressionType !is ArrayType
        val operand = compileArrayOperand(stmt.expression) ?: return null
        return when (target) {
            is DataRefExpr, is QualifiedAccessExpr -> {
                // An array of the procedure (a parameter or a local) with `=` of the array a call returned, or `+=` of it:
                // the sum of the array and the value (read after the call, which cannot change it: callSteps keeps the
                // statement on the old runtime when the call gets it by reference), assigned the same way
                if (operand is StructureSlotValue && !eachElement) {
                    arrayParameterOf(target)?.let { local ->
                        return LocalArrayAssign(
                            local,
                            if (plus) ArraySum(StructureSlotValue(local.slot), operand, target.position) else operand,
                        )
                    }
                }
                val array = wholeArrayOf(target) ?: return null
                val value = if (plus) ArraySum(OldArrayValue(array), operand, target.position) else operand
                WholeArrayAssign(array, value, eachElement)
            }
            is SubarrExpr -> {
                val array = wholeArrayOf(target.array) ?: return null
                val start = compileInt(target.start) ?: return null
                val count = target.numberOfElements?.let { compileInt(it) ?: return null }
                val value = if (plus) ArraySum(SubarrOf(array, start, count), operand, target.position) else operand
                SubarrAssign(array, targetType, start, count, value, eachElement)
            }
            else -> null
        }
    }

    /**
     * EVAL `+=` of a number, `-=`, `*=` or `/=` of a number, of an array or of an array expression (see
     * [compileArrayExpression]), into a numeric array the old runtime keeps or
     * %SUBARR of one, as InternalInterpreter.assign makes it: the target read, then the value, combined element by
     * element by the old runtime's own functions (see [ArrayArithmetic]: a number with each element, two arrays up to
     * the smaller one, issue #928), and the array obtained assigned as EvalStmt.execute assigns it (assignEachElement of
     * an array assigns it whole; never rounded by (H)). The number is computed on the old values (see
     * [compileOldValue]), so that a division by zero shows the same values.
     */
    private fun compileArrayArithmetic(stmt: EvalStmt): NativeStmt? {
        val operator = stmt.operator
        if (operator != AssignmentOperator.PLUS_ASSIGNMENT &&
            operator != AssignmentOperator.MINUS_ASSIGNMENT &&
            operator != AssignmentOperator.MULT_ASSIGNMENT &&
            operator != AssignmentOperator.DIVIDE_ASSIGNMENT
        ) {
            return null
        }
        val target = stmt.target
        val targetType = typeOrNull(target) as? ArrayType ?: return null
        if (targetType.element !is NumberType) return null
        val expression = stmt.expression
        val expressionType = typeOrNull(expression) ?: return null
        val operand =
            when {
                // += of an array is ArraySum (see compileArrayEval)
                expressionType is ArrayType || givesArray(expression) ->
                    when {
                        operator == AssignmentOperator.PLUS_ASSIGNMENT && expressionType is ArrayType -> null
                        // an array, %SUBARR of one, or a sum, difference, product or division of them (see compileArrayExpression)
                        expression is DataRefExpr || expression is QualifiedAccessExpr || expression is SubarrExpr ->
                            compileArrayOperand(expression)
                        expression is PlusExpr || expression is MinusExpr || expression is MultExpr || expression is DivExpr ->
                            compileArrayExpression(expression)
                        else -> null
                    }
                expressionType is NumberType -> withBig { compileOldValue(expression) }?.takeIf { !it.mayFallback }
                else -> null
            } ?: return null
        // The division InternalInterpreter.assign builds, out of any EVAL: divideValues computes it with DECIMAL128
        val division = if (operator == AssignmentOperator.DIVIDE_ASSIGNMENT) DivExpr(target, expression, target.position) else null
        return when (target) {
            is DataRefExpr, is QualifiedAccessExpr -> {
                val array = wholeArrayOf(target) ?: return null
                WholeArrayAssign(array, ArrayArithmetic(operator, OldArrayValue(array), operand, target.position, division), false)
            }
            is SubarrExpr -> {
                val array = wholeArrayOf(target.array) ?: return null
                val start = compileInt(target.start) ?: return null
                val count = target.numberOfElements?.let { compileInt(it) ?: return null }
                val value = ArrayArithmetic(operator, SubarrOf(array, start, count), operand, target.position, division)
                SubarrAssign(array, targetType, start, count, value, false)
            }
            else -> null
        }
    }

    /**
     * The value of an EVAL into an array (see [compileArrayEval]): %SUBARR of an array the old runtime keeps, such an
     * array, a figurative constant, or a string or a number computed here, which the old runtime's assignment gives to
     * the elements.
     */
    private fun compileArrayOperand(expr: Expression): ValueExpr? =
        when (expr) {
            is SubarrExpr -> compileSubarr(expr)
            is BlanksRefExpr -> ConstantValue(BlanksValue)
            is ZeroExpr -> ConstantValue(ZeroValue)
            is HiValExpr -> ConstantValue(HiValValue)
            is LowValExpr -> ConstantValue(LowValValue)
            // *ALL'x': AllValue of its characters, as the old eval gives it (coerced to each element, or to the array)
            is AllExpr -> figurativeValueOf(expr)
            is DataRefExpr, is QualifiedAccessExpr ->
                if (typeOrNull(expr) is ArrayType) {
                    wholeArrayOf(expr)?.let { OldArrayValue(it) }
                } else {
                    scalarOperand(expr)
                }
            is PlusExpr, is MinusExpr, is MultExpr, is DivExpr ->
                if (givesArray(expr)) compileArrayExpression(expr) else scalarOperand(expr)
            // A call of a native procedure giving an array: the array its RETURN gave, as it is (see HeldReturn)
            is FunctionCall ->
                callResults[expr]?.let { slot -> if (slots.keys[slot].type is ArrayType) StructureSlotValue(slot) else null }
                    ?: scalarOperand(expr)
            else -> scalarOperand(expr)
        }

    /**
     * A sum, difference, product or division with a numeric array (or an array of strings) among its operands
     * (Expression.type() gives it the type of the array), without procedure calls, as ExpressionEvaluator evaluates it: the left operand, then the
     * right one, combined element by element by the old runtime's own functions (see [ArrayArithmetic], issue #928; a
     * division by divideValues on [expr] itself, which computes it to the decimals of the target when it is the whole
     * value of `=`). Each operand is a numeric array the old runtime keeps, %SUBARR of one, such an expression, or a
     * number computed on the old values (see [compileOldValue]).
     */
    private fun compileArrayExpression(expr: Expression): ValueExpr? {
        if (expr.collectByType(FunctionCall::class.java).isNotEmpty()) return null
        val operator =
            when (expr) {
                is PlusExpr -> AssignmentOperator.PLUS_ASSIGNMENT
                is MinusExpr -> AssignmentOperator.MINUS_ASSIGNMENT
                is MultExpr -> AssignmentOperator.MULT_ASSIGNMENT
                is DivExpr -> AssignmentOperator.DIVIDE_ASSIGNMENT
                else -> return null
            }
        val (left, right) =
            when (expr) {
                is PlusExpr -> expr.left to expr.right
                is MinusExpr -> expr.left to expr.right
                is MultExpr -> expr.left to expr.right
                else -> (expr as DivExpr).left to expr.right
            }
        val l = arrayArithmeticOperand(left) ?: return null
        val r = arrayArithmeticOperand(right) ?: return null
        return ArrayArithmetic(operator, l, r, expr.position, expr as? DivExpr)
    }

    private fun isArithmetic(expr: Expression) = expr is PlusExpr || expr is MinusExpr || expr is MultExpr || expr is DivExpr

    /**
     * Whether the old eval of [expr] gives an array: an array, or an operation on one. Expression.type() does not say it
     * for a product or a division of `DS.FIELD` or %SUBARR (it gives them the type of a number: arrayOperandType looks
     * only for arrays named alone); the old runtime then assigns the array the value is all the same (assignEachElement).
     */
    private fun givesArray(expr: Expression): Boolean =
        when (expr) {
            is DataRefExpr, is QualifiedAccessExpr, is SubarrExpr -> typeOrNull(expr) is ArrayType
            is PlusExpr -> givesArray(expr.left) || givesArray(expr.right)
            is MinusExpr -> givesArray(expr.left) || givesArray(expr.right)
            is MultExpr -> givesArray(expr.left) || givesArray(expr.right)
            is DivExpr -> givesArray(expr.left) || givesArray(expr.right)
            else -> false
        }

    /** An operand of [compileArrayExpression]: a numeric array or expression, an array of strings, or a number. */
    private fun arrayArithmeticOperand(expr: Expression): ValueExpr? {
        // a sum, difference, product or division of arrays, whatever its type() says
        if (isArithmetic(expr) && givesArray(expr)) return compileArrayExpression(expr)
        return when (val type = typeOrNull(expr)) {
            is ArrayType ->
                if (type.element !is NumberType) {
                    // An array of strings the old runtime keeps (`RES = A + B` concatenates element by element): the same
                    // functions on the same values, with their errors for anything but a sum
                    if (type.element is StringType) wholeArrayOf(expr)?.let { OldArrayValue(it) } else null
                } else {
                    when (expr) {
                        is DataRefExpr, is QualifiedAccessExpr -> wholeArrayOf(expr)?.let { OldArrayValue(it) }
                        is SubarrExpr -> compileSubarr(expr)
                        else -> null
                    }
                }
            is NumberType -> withBig { compileOldValue(expr) }?.takeIf { !it.mayFallback }
            else -> null
        }
    }

    /**
     * A string or a number computed here, tried in this order: Expression.type() does not tell them apart (it gives
     * %CHAR(N) the type of a number).
     */
    private fun scalarOperand(expr: Expression): ValueExpr? =
        compileStr(expr)?.takeIf { !it.mayFallback }?.let { StrValueExpr(it) }
            ?: withBig { compileLong(expr) }?.let { NumberValueExpr(it) }

    /** %SUBARR of an array the old runtime keeps, its start and number of elements computed here (see [SubarrOf]). */
    private fun compileSubarr(expr: SubarrExpr): ValueExpr? {
        val array = wholeArrayOf(expr.array) ?: return null
        val start = compileInt(expr.start) ?: return null
        val count = expr.numberOfElements?.let { compileInt(it) ?: return null }
        return SubarrOf(array, start, count)
    }

    /**
     * SORTA of an array of the program (see [NativeSortA]), or of %SUBARR of one or an array field `DS.FIELD` (see
     * [ValueSortA]), in the main program or in a procedure; in the main program also of an array field of a data
     * structure (see [oldArrayOf]), which the old runtime's sortA sorts in the structure (by value for binary elements,
     * issue #988); in a procedure also of an array it declares or of an array parameter (see [arrayParameterOf]),
     * sorted in its slot.
     */
    private fun compileSortA(stmt: SortAStmt): NativeStmt? {
        if (stmt.target is SubarrExpr) {
            val type = typeOrNull(stmt.target) as? ArrayType ?: return null
            return compileSubarr(stmt.target)?.let { ValueSortA(it, type) }
        }
        // `DS.FIELD`: the view of the field in the structure named, which sortA sorts in place
        if (stmt.target is QualifiedAccessExpr) {
            val array = wholeArrayOf(stmt.target) ?: return null
            return ValueSortA(OldArrayValue(array), array.type)
        }
        val local = arrayParameterOf(stmt.target)
        val data = local?.data ?: programVariable(stmt.target) ?: (if (scope == null) oldArrayOf(stmt.target) else null) ?: return null
        val type = data.type as? ArrayType ?: return null
        return NativeSortA(stmt, data, type, local?.slot ?: -1)
    }

    /**
     * MOVEA (see [NativeMoveA]); its operands must not call procedures, which could reach data it does not name. In a
     * procedure, movea runs on the symbol table of the program: only into a whole array, string or data structure of the
     * program, a field of a data structure of the program or an element of an array of the program, from data of the
     * program the procedure does not hide (not indicators; see [programField]), literals and figurative constants.
     */
    private fun compileMoveA(stmt: MoveAStmt): NativeStmt? {
        if (stmt.collectByType(FunctionCall::class.java).isNotEmpty()) return null
        if (scope != null) {
            compileMoveaOwnArray(stmt)?.let { return it }
            if (stmt.target !is DataRefExpr && stmt.target !is ArrayAccessExpr) return null
            if (stmt.expression is IndicatorExpr || stmt.expression is GlobalIndicatorExpr) return null
        }
        val named = HashSet<AbstractDataDefinition>()
        for (ref in stmt.collectByType(DataRefExpr::class.java)) {
            named +=
                if (scope == null) {
                    ref.variable.referred ?: return null
                } else {
                    programVariable(ref) ?: programField(ref) ?: return null
                }
        }
        val target = (stmt.target as? DataRefExpr)?.variable?.referred
        return NativeMoveA(stmt, named, target).also { delegated += it }
    }

    /**
     * The decimals of the values [procedure] returns, set before its body is compiled when it calls itself and all its
     * RETURN statements give a numeric variable (not an array) of the same decimals, so that a call of itself compiled
     * before any of its RETURN statements knows the kind of its value (see compileCall). Each RETURN compiled then
     * checks the scale it gives against it (see compileReturn): a different one leaves the procedure to the old runtime.
     */
    private fun presetRecursiveReturnScale(
        cu: CompilationUnit,
        procedure: NativeProcedure,
    ) {
        if (procedure.void || procedure.returnScale >= 0) return
        val statements = statementsOf(cu)
        val name = cu.procedureName ?: return
        val recursive =
            statements.any { stmt ->
                stmt.collectByType(FunctionCall::class.java).any { it.function.name.equals(name, ignoreCase = true) }
            }
        if (!recursive) return
        var scale = -1
        for (stmt in statements) {
            if (stmt !is ReturnStmt) continue
            val ref = stmt.expression as? DataRefExpr ?: return
            val type = ref.variable.referred?.type as? NumberType ?: return
            if (type.numberOfDigits > LONG_DIGITS || (scale >= 0 && scale != type.decimalDigits)) return
            scale = type.decimalDigits
        }
        if (scale >= 0) procedure.returnScale = scale
    }

    /**
     * MOVEA in a procedure of an array of its own (a local or a parameter, see [arrayParameterOf]) of fixed-length
     * strings into a whole data structure of the program (not one with occurrences): as the old moveaDataStructure
     * moves it (see [NativeMoveA.moveaOwnArray]), the array read from its slot.
     */
    private fun compileMoveaOwnArray(stmt: MoveAStmt): NativeStmt? {
        val ds = programVariable(stmt.target as? DataRefExpr ?: return null) ?: return null
        if (ds.type !is DataStructureType) return null
        val array = arrayParameterOf(stmt.expression as? DataRefExpr ?: return null) ?: return null
        val element = array.type.element as? StringType ?: return null
        if (element.varying) return null
        return NativeMoveA(stmt, setOf(ds), ds, array).also { delegated += it }
    }

    /**
     * XFOOT of a numeric array of the program into a numeric variable of the program (see [NativeXFoot]) or, in a
     * procedure, into a local of it (see [XFootIntoLocal]). In the main program, also of an array field of a data
     * structure (see [oldArrayOf]) and into a numeric field of a data structure or `DS.FIELD` (see [XFootIntoField]).
     */
    private fun compileXFoot(stmt: XFootStmt): NativeStmt? {
        // An array of the procedure (one it declares or an array parameter), which only its slot holds
        val local = arrayParameterOf(stmt.left)
        val arraySlot = local?.slot ?: -1
        val array = local?.data ?: programVariable(stmt.left) ?: (if (scope == null) oldArrayOf(stmt.left) else null) ?: return null
        if ((array.type as? ArrayType)?.element !is NumberType) return null
        if (scope == null) compileXFootIntoField(stmt, array)?.let { return it }
        val ref = stmt.result as? DataRefExpr ?: return null
        val target = ref.variable.referred ?: return null
        val type = target.type as? NumberType ?: return null
        if (scope?.canonical(target) != null) return withBig { slotOf(ref) }?.let { XFootIntoLocal(array, type, it, arraySlot) }
        // A number of the program, or one a statement of the main program defines (the XFOOT itself: `XFOOT NU IND 5 0`)
        val result = programVariable(ref) ?: definedInMain(ref) ?: return null
        return NativeXFoot(stmt, array, result, slotIfAny(result), arraySlot)
    }

    /**
     * XFOOT into a numeric field of a data structure (see [fieldOf]) or a numeric `DS.FIELD` (see [qualifiedNumberOf]):
     * the sum xfoot computes, assigned as InternalInterpreter.assign assigns it (see [XFootIntoField]).
     */
    private fun compileXFootIntoField(
        stmt: XFootStmt,
        array: AbstractDataDefinition,
    ): NativeStmt? =
        when (val result = stmt.result) {
            is DataRefExpr -> fieldOf(result)?.takeIf { it.type is NumberType }?.let { XFootIntoField(array, it, null) }
            is QualifiedAccessExpr -> qualifiedNumberOf(result)?.let { (ds, field) -> XFootIntoField(array, field, ds) }
            else -> null
        }

    /**
     * RESET of a standalone variable of the main program to its initial value, or of a variable defined in a
     * statement to blanks (see [NativeReset]); a field of a data structure, which also resets the fields overlaying
     * it, stays with the old runtime.
     */
    private fun compileReset(stmt: ResetStmt): NativeStmt? {
        scope?.let { return compileLocalReset(stmt, it) }
        val data = interpreter.dataDefinitionByName(stmt.name) ?: return null
        if (data is FieldDefinition) return compileFieldReset(data)
        return programReset(stmt, data)
    }

    /**
     * RESET of a field of a data structure of the main program (an array field too), as the old ResetStmt does it:
     * the field gets its INZ value (initialFieldValue of the value the old eval gives it, coerced to its type) or else
     * the blank value of its type, then each field of its structure overlaying it with an INZ value gets its own, in
     * the order of the structure, all through the old assign. Only INZ values that are literals or figurative
     * constants (see [initialOf]).
     */
    private fun compileFieldReset(field: FieldDefinition): NativeStmt? {
        if (rootProcedure != null || !isProgramField(field)) return null
        val type = field.type
        val first =
            field.initializationValue?.let { inz ->
                val initial = initialOf(inz) ?: return null
                FreshValue { initialFieldValue(initial(), type) }
            } ?: FreshValue { type.blank() }
        val assigns = mutableListOf(field to first)
        for (other in field.container.fields) {
            val inz = other.initializationValue ?: continue
            if (!other.isOverlayingOn(field)) continue
            val initial = initialOf(inz) ?: return null
            val otherType = other.type
            assigns += other to FreshValue { initialFieldValue(initial(), otherType) }
        }
        return FieldsAssign(assigns.map { it.first }.toTypedArray(), assigns.map { it.second }.toTypedArray())
    }

    /** The value the old eval gives a literal or a figurative constant, made anew at each call; null for anything else. */
    private fun initialOf(expr: Expression): (() -> Value)? =
        when (expr) {
            is StringLiteral -> {
                val text = expr.value
                { StringValue(text) }
            }
            is IntLiteral -> IntValue(expr.value).let { v -> { v } }
            is RealLiteral -> DecimalValue(expr.value).let { v -> { v } }
            is HiValExpr -> ({ HiValValue })
            is LowValExpr -> ({ LowValValue })
            is BlanksRefExpr -> ({ BlanksValue })
            is ZeroExpr -> ({ ZeroValue })
            is OnRefExpr -> ({ BooleanValue.TRUE })
            is OffRefExpr -> ({ BooleanValue.FALSE })
            else -> null
        }

    /** RESET of [data], a variable of the program, as the old runtime runs it (see [NativeReset]). */
    private fun programReset(
        stmt: ResetStmt,
        data: AbstractDataDefinition,
    ): NativeStmt? {
        val initial =
            when (data) {
                is DataDefinition -> if (data.defaultValue == null) null else DefaultValue(stmt, data)
                is InStatementDataDefinition -> FreshValue { data.type.blank() }
                else -> null
            }
        if (initial == null || data !in interpreter.getGlobalSymbolTable()) return null
        return NativeReset(data, initial, slotIfAny(data))
    }

    /**
     * RESET in a procedure of one of its locals, not a parameter nor STATIC, which only its slot holds: to the value
     * the old runtime gives it at every call and keeps as its default value (see [initialValue]), or the blank value
     * for a variable defined in a statement (see [LocalReset]). A name the procedure does not declare is a variable of
     * the program (see [programResetData]), reset as in the main program.
     */
    private fun compileLocalReset(
        stmt: ResetStmt,
        scope: ProcedureScope,
    ): NativeStmt? {
        val local =
            scope.locals.firstOrNull { it.name.equals(stmt.name, ignoreCase = true) }
                ?: return programResetData(scope.procedure.function.compilationUnit, stmt.name)
                    ?.let { programVariable(it) }
                    ?.let { programReset(stmt, it) }
        if (local.static || local in scope.procedure.parameters) return null
        if (local is DataDefinition && local.type is DataStructureType) return compileLocalStructureReset(local)
        val initial =
            when (local) {
                is DataDefinition -> initialValue(local)
                is InStatementDataDefinition -> local.type.blank()
                else -> return null
            }
        val slot = slotIfAny(local)
        if (slot < 0) return null
        return LocalReset(initial, slot)
    }

    /**
     * RESET of a data structure local to the procedure (see [localStructureOf]): new storage holding its initial
     * value, the one it gets at every call (see [structureInitialValue]), as the old runtime assigns a copy of its
     * default value (issue #955, see [LocalStructureReset]).
     */
    private fun compileLocalStructureReset(local: DataDefinition): NativeStmt? {
        val ds = localStructureOf(local) ?: return null
        val initial = structureInitialValue(ds) as DataStructValue
        val chars = CharArray(initial.value.length)
        initial.value.getChars(0, chars.size, chars, 0)
        return LocalStructureReset(String(chars), structureSlot(ds))
    }

    /**
     * EVALR of a string into a fixed-length string variable or a string `DS.FIELD` (see [RightAdjusted]); a varying
     * variable stays with the old runtime. Into a varying `DS.FIELD` the value is right-adjusted to the size of its type,
     * its length plus the 2 bytes of the length (StringType.size), then cut to its length by the coerce of the assign,
     * as the old EvalRStmt does it (the last 2 characters of the value are lost).
     */
    private fun compileEvalR(stmt: EvalRStmt): NativeStmt? {
        val target = stmt.target
        val type =
            when (target) {
                is DataRefExpr -> target.variable.referred?.type as? StringType
                is QualifiedAccessExpr -> qualifiedStringOf(target)?.second?.type as? StringType
                else -> null
            } ?: return null
        if ((type.varying && target !is QualifiedAccessExpr) || !isStringTarget(target)) return null
        val value = compileStr(stmt.expression) ?: return null
        if (value.mayFallback) return null
        return stringTarget(stmt, target, RightAdjusted(value, type.size))
    }

    /**
     * Whether [target] is a string variable the native runtime holds, a string field of a data structure or a
     * string `DS.FIELD` (see [qualifiedStringOf]).
     */
    private fun isStringTarget(target: AssignableExpression) =
        when (target) {
            is DataRefExpr -> anyStringSlotOf(target) != null || fieldOf(target)?.let { isCharacters(it.type) } == true
            is QualifiedAccessExpr -> qualifiedStringOf(target) != null
            else -> false
        }

    /**
     * The data structure and the field of a string `DS.FIELD` (see [qualifiedOf]), fixed-length or varying: the value
     * is assigned as the old runtime assigns it (see [StrToQualifiedField]), coerced to the field, which for a varying
     * one keeps the value as it is (cut to its length), and read back through DataStructValue.get.
     */
    private fun qualifiedStringOf(target: QualifiedAccessExpr): Pair<DataDefinition, FieldDefinition>? =
        qualifiedOf(target, local = true)?.takeIf { it.second.type is StringType }

    /**
     * The assignment of [value] to [target] (see [isStringTarget]) a statement that computes a string makes: to the slot of a variable (see [StrAssign]), or as the old runtime assigns it to a field (see
     * [StrToField]) or to `DS.FIELD` (see [StrToQualifiedField]).
     */
    private fun stringTarget(
        stmt: Statement,
        target: AssignableExpression,
        value: StrExpr,
    ): NativeStmt {
        val fallback = DelegatedStmt(stmt, null, blocks)
        if (target is QualifiedAccessExpr) {
            val (ds, field) = qualifiedStringOf(target)!!
            fixedFieldStore(ds, field, value, qualified = true, structureSlot(ds))?.let { return it }
            return StrToQualifiedField(stmt, ds, field, value, fallback, structureSlot(ds))
        }
        val ref = target as DataRefExpr
        val slot = anyStringSlotOf(ref)
        if (slot != null) return StrAssign(stmt, slot, (ref.variable.referred!!.type as StringType).varying, value, fallback)
        fieldOf(ref)
            ?.let { field ->
                (field.parent as? DataDefinition)?.let { fixedFieldStore(it, field, value, qualified = false) }
            }?.let { return it }
        return StrToField(stmt, ref, value, fallback)
    }

    /** TESTN of a string variable (see [Testn]). */
    private fun compileTestn(stmt: TestnStmt): NativeStmt? {
        val ref = stmt.expression as? DataRefExpr ?: return null
        if (ref.variable.referred?.type !is StringType) return null
        val value = compileStr(ref) ?: return null
        return Testn(stmt, value)
    }

    /**
     * XLATE into a string variable or `DS.FIELD` (see [XlateValue]); a start that is not a literal is an integer read as the old
     * runtime reads it (see [TextPosition]), computed after from and to.
     */
    private fun compileXlate(stmt: XlateStmt): NativeStmt? {
        val ref = stmt.target
        if (!isStringTarget(ref)) return null
        val (start, startExpr) = positionOf(stmt.startPosition, 1) ?: return null
        val from = compileStr(stmt.from) ?: return null
        val to = compileStr(stmt.to) ?: return null
        val string = compileStr(stmt.string) ?: return null
        if (from.mayFallback || to.mayFallback || string.mayFallback) return null
        return stringTarget(stmt, ref, XlateValue(from, to, string, start ?: 1, startExpr))
    }

    /** %CHECK, with an integer start or none (see [CheckOf]). */
    private fun compileCheckOf(expr: CheckExpr): LongExpr? {
        val start = expr.start?.let { compileInt(it) ?: return null }
        val set = compileStr(expr.value) ?: return null
        val base = compileStr(expr.source) ?: return null
        // A numeric expression cannot hand its statement to the old runtime
        if (set.mayFallback || base.mayFallback) return null
        return CheckOf(set, base, start)
    }

    /** %REPLACE with integer start and length, or none (see [ReplaceOf]). */
    private fun compileReplace(expr: ReplaceExpr): StrExpr? {
        val type = typeOrNull(expr.source) ?: return null
        val replacement = compileStr(expr.replacement) ?: return null
        val source = compileStr(expr.source) ?: return null
        if (replacement.mayFallback || source.mayFallback) return null

        fun integer(e: Expression?): LongExpr? = e?.let { withBig { compileLong(it) }?.takeIf { v -> v.scale == 0 } }
        val start = expr.start?.let { integer(it) ?: return null }
        val length = if (start == null) null else expr.length?.let { integer(it) ?: return null }
        return ReplaceOf(replacement, source, start, length, type.elementSize(), type.hasVariableSize())
    }

    /**
     * %XLATE: the same translation as XLATE (see [XlateValue]), a fixed-length string; a start that is not a literal
     * is an integer computed after from and to, as the old runtime computes it.
     */
    private fun compileTranslate(expr: TranslateExpr): StrExpr? {
        val literal = literalPosition(expr.startPos)?.takeIf { it >= 1 }
        val startExpr = if (literal == null) compileInt(expr.startPos) ?: return null else null
        val from = compileStr(expr.from) ?: return null
        val to = compileStr(expr.to) ?: return null
        val string = compileStr(expr.string) ?: return null
        if (from.mayFallback || to.mayFallback || string.mayFallback) return null
        return XlateValue(from, to, string, literal ?: 1, startExpr)
    }

    /**
     * SUBST into a string variable or `DS.FIELD` (see [SubstValue]); a start or length that is not a literal as [positionOf]. In a
     * procedure, which has no fallback, a start or length the old runtime rejects raises its error.
     */
    private fun compileSubstStmt(stmt: SubstStmt): NativeStmt? {
        val ref = stmt.target
        if (!isStringTarget(ref)) return null
        val (start, startExpr) = positionOf(stmt.startPosition, 1) ?: return null
        val (length, lengthExpr) = positionOf(stmt.length, 0) ?: return null
        val value = compileStr(stmt.value) ?: return null
        if (value.mayFallback) return null
        val current = if (stmt.operationExtender == null) compileStr(ref) ?: return null else null
        return stringTarget(stmt, ref, SubstValue(value, start ?: 1, startExpr, length, lengthExpr, current, scope != null))
    }

    /** A numeric variable that gets a position found (see [PositionTarget]); null when it is not a native one. */
    private fun positionTargetOf(ref: DataRefExpr): PositionTarget? {
        val data = ref.variable.referred ?: return null
        val type = data.type as? NumberType ?: return null
        val slot = slotOf(ref) ?: return null
        return SlotPositionTarget(slot, data, type.entireDigits)
    }

    /**
     * A start or a length of SCAN, CHECK or CHECKR: the old runtime reads it as the text of its value, parsed as an
     * integer, which is sure only for an integer literal; null otherwise.
     */
    private fun literalPosition(expr: Expression?): Int? = ((expr as? IntLiteral)?.value)?.takeIf { it in 0..Int.MAX_VALUE }?.toInt()

    /**
     * A start ([min] 1) or a length ([min] 0) of SCAN, CHECK, CHECKR, XLATE or SUBST: a literal of at least [min], or
     * else an integer expression read as the old runtime reads it (see [TextPosition]); (null, null) when there is
     * none, null when it is not native.
     */
    private fun positionOf(
        expr: Expression?,
        min: Int,
    ): Pair<Int?, LongExpr?>? {
        if (expr == null) return NO_POSITION
        literalPosition(expr)?.takeIf { it >= min }?.let { return it to null }
        return null to TextPosition(compileInt(expr) ?: return null)
    }

    /**
     * SCAN of a string in a string (see [NativeScan]), with a length and a start as [positionOf], into nothing or a
     * numeric variable: an array of positions stays with the old runtime. In a procedure, which has no fallback, a
     * start the old runtime rejects raises its error, and the length must be a literal.
     */
    private fun compileScanStmt(stmt: ScanStmt): NativeStmt? {
        val (length, lengthExpr) = positionOf(stmt.leftLengthExpression, 0) ?: return null
        val (start, startExpr) = positionOf(stmt.startPosition, 1) ?: return null
        // A whole numeric array of the main program the old runtime keeps: every occurrence, as the old assign takes them
        val array = (stmt.target as? DataRefExpr)?.takeIf { typeOrNull(it) is ArrayType }?.let { scanArrayOf(it) ?: return null }
        val target = if (array != null) null else stmt.target?.let { foundPositionTargetOf(it) ?: return null }
        if (scope != null && lengthExpr != null) return null
        val needle = compileStr(stmt.left) ?: return null
        val source = compileStr(stmt.right) ?: return null
        if (needle.mayFallback || source.mayFallback) return null
        val fallback = if (scope == null) DelegatedStmt(stmt, null, blocks) else null
        return NativeScan(stmt, needle, length, lengthExpr, source, start ?: 1, startExpr, target, fallback, array)
    }

    /**
     * The whole numeric array SCAN puts the positions it finds into: one of the main program the old runtime keeps
     * (see [oldArrayOf]); null otherwise.
     */
    private fun scanArrayOf(ref: DataRefExpr): AbstractDataDefinition? {
        if (scope != null || rootProcedure != null) return null
        val type = ref.variable.referred?.type as? ArrayType ?: return null
        if (type.element !is NumberType) return null
        return oldArrayOf(ref)
    }

    /**
     * Where SCAN, CHECK or CHECKR put the position they find: a numeric variable held in a slot (see
     * [positionTargetOf]), an indicator (see [IndicatorPositionTarget]) or an element of a numeric array the old runtime
     * keeps (see [ElementPositionTarget]); null when it is not a native one.
     */
    private fun foundPositionTargetOf(expr: AssignableExpression): PositionTarget? =
        when (expr) {
            is DataRefExpr -> positionTargetOf(expr)
            is IndicatorExpr -> if (expr.indexExpression == null) IndicatorPositionTarget(expr.index) else null
            is ArrayAccessExpr -> {
                val data = elementArrayOf(expr.array) ?: aloneArrayOf(expr.array)
                val index = compileIndex(expr.index)
                if (data == null || index == null || data.type.element !is NumberType) {
                    null
                } else {
                    ElementPositionTarget(NumberElementAssign(data, data.type, index, ConstantValue(IntValue.ZERO), null))
                }
            }
            else -> null
        }

    /**
     * CHECK ([reverse] false) or CHECKR of a string against a set of characters (see [NativeCheck]), with a start as
     * [positionOf], into nothing or a numeric variable.
     */
    private fun compileCheck(
        stmt: Statement,
        comparator: Expression,
        base: Expression,
        startPosition: Expression?,
        position: AssignableExpression?,
        reverse: Boolean,
    ): NativeStmt? {
        val (start, startExpr) = positionOf(startPosition, 1) ?: return null
        val target = position?.let { foundPositionTargetOf(it) ?: return null }
        val chars = compileStr(comparator) ?: return null
        val value = compileStr(base) ?: return null
        if (chars.mayFallback || value.mayFallback) return null
        // A variable is completed with blanks to its size, which for a varying one counts its two bytes of length
        val padTo = (base as? DataRefExpr)?.size() ?: 0
        // In a procedure, which has no fallback, a start the old runtime rejects raises its error
        val fallback = if (scope == null) DelegatedStmt(stmt, null, blocks) else null
        return NativeCheck(stmt, chars, value, padTo, start ?: 1, startExpr, target, reverse, fallback)
    }

    /** SETON and SETOFF: each indicator set in the map the old runtime keeps; *IN(x) stays with it. */
    private fun compileSet(stmt: SetStmt): NativeStmt? {
        val keys = IntArray(stmt.indicators.size)
        for ((k, indicator) in stmt.indicators.withIndex()) {
            if (indicator !is IndicatorExpr || indicator.indexExpression != null) return null
            keys[k] = indicator.index
        }
        return SetIndicators(keys, if (stmt.valueSet == SetStmt.ValueSet.ON) BooleanValue.TRUE else BooleanValue.FALSE)
    }

    /**
     * DOUxx: the parser keeps the opposite comparison (DOUEQ is NE), and the old runtime runs the body again while it
     * holds: [Dou] runs it until its negation holds. As for DOWxx, numeric or string factors; an ITER ends the pass.
     */
    private fun compileDouxx(stmt: DOUxxStmt): NativeStmt? {
        val until =
            when (stmt.comparisonOperator) {
                ComparisonOperator.EQ -> compareFactors(stmt.factor1, stmt.factor2) { c -> c != 0 }
                ComparisonOperator.NE -> compareFactors(stmt.factor1, stmt.factor2) { c -> c == 0 }
                ComparisonOperator.GT -> compareFactors(stmt.factor1, stmt.factor2) { c -> c <= 0 }
                ComparisonOperator.GE -> compareFactors(stmt.factor1, stmt.factor2) { c -> c < 0 }
                ComparisonOperator.LT -> compareFactors(stmt.factor1, stmt.factor2) { c -> c >= 0 }
                ComparisonOperator.LE -> compareFactors(stmt.factor1, stmt.factor2) { c -> c > 0 }
            } ?: return null
        return traced(stmt, Dou(stmt, until, repeated { compileBlock(stmt.body) }))
    }

    /**
     * CASxx: the subroutine of the first clause whose condition holds, else the one of CASOTH. The old runtime looks
     * the subroutine up by name, ignoring case, and runs its EXSR directly, without the trace the interpreter opens
     * for an EXSR statement; nothing runs when there is no such subroutine.
     */
    private fun compileCase(stmt: CaseStmt): NativeStmt? {
        val cu = stmt.ancestor(CompilationUnit::class.java) ?: return null

        fun exsrOf(name: String): NativeStmt? {
            val subroutine = cu.subroutines.firstOrNull { it.name.equals(name, ignoreCase = true) } ?: return null
            return compileExsr(ExecuteSubroutine(ReferenceByName(name, subroutine), subroutine.position), traced = false)
        }
        val conditions = arrayOfNulls<BoolExpr>(stmt.cases.size)
        val bodies = arrayOfNulls<NativeStmt>(stmt.cases.size)
        for ((k, case) in stmt.cases.withIndex()) {
            conditions[k] = compileCondition(case.condition) ?: return null
            bodies[k] = exsrOf(case.function)
        }
        @Suppress("UNCHECKED_CAST")
        return CaseSubroutines(conditions as Array<BoolExpr>, bodies, stmt.other?.let { exsrOf(it.function) })
    }

    private fun traced(
        stmt: Statement,
        body: NativeStmt,
    ): NativeStmt = Traced(JarikoTrace(JarikoTraceKind.CompositeStatement, stmt.loggableEntityName), body)

    /**
     * EVAL. As in the old runtime: EVAL(H) rounds a decimal result with `=`, `+=`, `-=` and `*=` (see [halfAdjusted]),
     * `X = X + n` and `X += n` (n an integer literal) increment X keeping the scale of its value, the rest is coerced
     * to the target.
     */
    private fun compileEval(stmt: EvalStmt): NativeStmt? {
        // The old runtime reads (M) and (R) only for a division that is the whole expression, without (H), where it does
        // not implement them: anywhere else they change nothing
        if ((stmt.flags.maximumNumberOfDigitsRule || stmt.flags.resultDecimalPositionRule) &&
            !stmt.flags.halfAdjust &&
            stmt.expression is DivExpr
        ) {
            return null
        }
        (stmt.target as? SubstExpr)?.let { return compileSubstEval(stmt, it) }
        // A whole array or %SUBARR of one: its elements, which the old runtime keeps (see compileArrayEval)
        if (stmt.target is SubarrExpr || typeOrNull(stmt.target) is ArrayType) compileArrayEval(stmt)?.let { return it }
        // A figurative constant into an element of an array the old runtime keeps: InternalInterpreter.assign coerces the
        // constant to the element as for MOVE (see compileFigurativeMove), *ZEROS into a varying element too (EVAL has no
        // fillCurrentLength: it gets the whole length of the element)
        val element = stmt.target
        if (element is ArrayAccessExpr && stmt.operator == AssignmentOperator.NORMAL_ASSIGNMENT) {
            figurativeValueOf(stmt.expression)?.let { compileFigurativeMove(stmt, element, false, it)?.let { s -> return s } }
        }
        // *ZEROS, *HIVAL, *LOVAL and *ALL'x' into a number, a numeric field or `DS.FIELD`: InternalInterpreter.assign
        // coerces the constant to the target as for MOVE (see compileFigurativeMove), a number held in a slot gets the
        // value computed once (see figurativeNumber). *BLANKS is assigned as CLEAR assigns it (below)
        val expression = stmt.expression
        if (expression is FigurativeConstantRef &&
            expression !is BlanksRefExpr &&
            stmt.operator == AssignmentOperator.NORMAL_ASSIGNMENT &&
            (stmt.target is DataRefExpr || stmt.target is QualifiedAccessExpr) &&
            typeOrNull(stmt.target) is NumberType
        ) {
            figurativeValueOf(expression)?.let { compileFigurativeMove(stmt, stmt.target, false, it)?.let { s -> return s } }
        }
        // *ZEROS anywhere else (a string, a structure, a local structure's DS.FIELD) stays with the old runtime. Compared
        // or computed with, *ZEROS is the number 0 (see compileLong). Into `DS.FIELD` the old runtime writes it into the
        // data structure, coerced, as any value (see compileQualifiedEval)
        figurativeIntoStructure(stmt)?.let { return it }
        if (stmt.expression is ZeroExpr &&
            (stmt.target !is QualifiedAccessExpr || stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT)
        ) {
            // Into a string variable with `=`: the old runtime coerces ZeroValue to the zeros of the whole length of
            // the string, a varying one included (coerce, no fillCurrentLength as for MOVE), then assigns them
            val ref = stmt.target as? DataRefExpr
            val type = ref?.variable?.referred?.type as? StringType
            if (ref == null || type == null || ref.variable.referred !is DataDefinition) return null
            if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
            return compileStringEval(stmt, ref, StrLiteral(CharArray(type.length) { '0' }))
        }
        // *BLANKS: assigned as CLEAR assigns it, but to an array element by element (see compileBlanking)
        if (stmt.expression is BlanksRefExpr && stmt.operator == AssignmentOperator.NORMAL_ASSIGNMENT) {
            val ref = stmt.target as? DataRefExpr
            if (ref != null && typeOrNull(ref) !is ArrayType) compileBlanking(ref, stmt.position, clear = false)?.let { return it }
        }
        (stmt.target as? ArrayAccessExpr)?.let {
            return compileStringElementEval(stmt, it)
                ?: compileStructureIntoElement(stmt, it)
                ?: compileConstantIntoElement(stmt, it)
                ?: compileNumericElementEval(stmt, it)
                ?: compileDivisionEval(stmt)
        }
        (stmt.target as? IndicatorExpr)?.let { return compileIndicatorEval(stmt, it) }
        (stmt.target as? QualifiedAccessExpr)?.let { return compileQualifiedEval(stmt, it) ?: compileDivisionEval(stmt) }
        (stmt.target as? LenExpr)?.let { return compileResizeEval(stmt, it) }
        val targetRef = stmt.target as? DataRefExpr ?: return null
        occurrenceCopy(stmt, targetRef)?.let { return it }
        if (targetRef.variable.referred?.type is DataStructureType) return compileStructureEval(stmt, targetRef)
        val field = targetRef.variable.referred as? FieldDefinition
        if (field !=
            null
        ) {
            return if (field.type is UnlimitedStringType) {
                compileUnlimitedEval(stmt, targetRef)
            } else if (scope == null && isBooleanField(field)) {
                compileBooleanFieldEval(stmt, field)
            } else if (localFieldOf(targetRef) != null) {
                compileLocalFieldEval(stmt, targetRef)
            } else {
                compileFieldEval(stmt, field) ?: compileDivisionEval(stmt)
            }
        }
        if (targetRef.variable.referred?.type is TimeStampType) return compileTimeStampEval(stmt, targetRef)
        if (targetRef.variable.referred?.type is DateType) return compileDateLikeCopy(stmt, targetRef)
        if (targetRef.variable.referred?.type is StringType) {
            return compileStringEval(stmt, targetRef) ?: compileArrayFieldIntoString(stmt, targetRef)
        }
        if (targetRef.variable.referred?.type is UnlimitedStringType) return compileUnlimitedEval(stmt, targetRef)
        if (targetRef.variable.referred?.type is BooleanType) return compileBooleanEval(stmt, targetRef)
        return withBig { compileNumericEval(stmt, targetRef) } ?: compileDivisionEval(stmt)
    }

    /**
     * EVAL with `=` of a whole data structure of the main program into another, one of them (or both) with occurrences
     * (`PLN = OCS`, `OCS = PLN`): as InternalInterpreter.copyDataStructure copies it (issue #978, see [OccurrenceCopy]).
     * The structures without occurrences are copied by [compileStructureEval].
     */
    private fun occurrenceCopy(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT || scope != null || rootProcedure != null) return null
        val target = programVariable(targetRef) ?: return null
        val source = programVariable(stmt.expression) ?: return null
        val kinds = listOf(target, source)
        if (kinds.any { it.isArray() || it.const || (it.type !is DataStructureType && it.type !is OccurableDataStructureType) }) return null
        if (kinds.none { it.type is OccurableDataStructureType }) return null
        return OccurrenceCopy(target, source)
    }

    /**
     * `EVAL %LEN(X) = n` of a string variable `%LEN(X) = n` resizes (one of [resized], which the old runtime holds): the
     * length computed natively, then the old assign of the LenExpr, which gives the variable its new declared length
     * (resizeStringSize, of the length read as asInt()).
     */
    private fun compileResizeEval(
        stmt: EvalStmt,
        target: LenExpr,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT || stmt.flags.halfAdjust) return null
        val data = (target.value as? DataRefExpr)?.variable?.referred as? DataDefinition ?: return null
        if (data.type !is StringType || data !in resized) return null
        val length = compileLong(stmt.expression) ?: return null
        return TargetAssign(target, NumberValueExpr(length))
    }

    /**
     * EVAL with `=` of *ZEROS, *HIVAL, *LOVAL or *ALL'x' into a whole data structure of the main program (see
     * [structureOf]): the old assign coerces the constant to the structure (coerce keeps *ZEROS as the value of the
     * structure, which a later sum fails on: see [StrConcatStructure]). *BLANKS is assigned as CLEAR assigns it.
     */
    private fun figurativeIntoStructure(stmt: EvalStmt): NativeStmt? {
        if (scope != null || stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT || stmt.expression is BlanksRefExpr) return null
        val target = stmt.target as? DataRefExpr ?: return null
        if (target.variable.referred?.type !is DataStructureType) return null
        val ds = structureOf(target) ?: return null
        val value = figurativeValueOf(stmt.expression) ?: return null
        return OldAssign(stmt, ds, -1, value)
    }

    /**
     * EVAL with `=` of a condition into an indicator field of a data structure of the program (see
     * [booleanFieldValue]), in the main program: the BooleanValue assigned by the old assign, into the storage of the
     * structure.
     */
    private fun compileBooleanFieldEval(
        stmt: EvalStmt,
        field: FieldDefinition,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT || !isProgramField(field)) return null
        return OldAssign(stmt, field, -1, BooleanValueOf(compileBool(stmt.expression) ?: return null))
    }

    /**
     * EVAL with `=` of a whole array field of a data structure of the program into a string variable of the main
     * program: the ArrayValue the old runtime holds, assigned by the old assign (coerce of an array to a string: the
     * characters of its elements as the structure stores them, packed ones included), the slot of the string read
     * again (see [OldAssign]).
     */
    private fun compileArrayFieldIntoString(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        if (scope != null || stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        val field = (stmt.expression as? DataRefExpr)?.variable?.referred as? FieldDefinition ?: return null
        if (field.type !is ArrayType || !isProgramField(field)) return null
        val data = programVariable(targetRef)?.takeIf { !it.const && it.type is StringType } ?: return null
        return OldAssign(stmt, data, anyStringSlotOf(targetRef) ?: -1, OldValue(field))
    }

    /**
     * EVAL of a string expression into an unlimited string variable of the main program, or an unlimited string field
     * of one of its data structures, which the old runtime keeps: the characters computed natively, assigned as the
     * old runtime assigns them (see [StrToField]). The native runtime does not read such variables, whose comparisons
     * follow their own rules in the old runtime.
     */
    private fun compileUnlimitedEval(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT || scope != null) return null
        val data =
            when (val referred = targetRef.variable.referred) {
                is DataDefinition -> referred
                is FieldDefinition -> referred.parent as? DataDefinition ?: return null
                else -> return null
            }
        if (data.const || data !in interpreter.getGlobalSymbolTable()) return null
        // *BLANKS and the other figurative constants, *ON and *OFF: their values assigned as the old runtime assigns them
        unlimitedConstantOf(stmt)?.let { return OldAssign(stmt, targetRef.variable.referred!!, -1, it) }
        val value = withUnlimitedReads(stmt.expression) { compileStr(stmt.expression) } ?: return null
        return StrToField(stmt, targetRef, value, DelegatedStmt(stmt, null, blocks))
    }

    /**
     * [compile] with the unlimited strings of the program read (see [unlimitedStr]) when [expr] reads them only where
     * the old runtime gives their characters as a string gives them: the whole value, the operands of `+` (plusValues:
     * the characters of both, a StringValue or an UnlimitedStringValue of them, which the assignment coerces alike) and
     * of %TRIM, %TRIMR and %TRIML without characters to trim (evalAsString). Not in comparisons and other built-in
     * functions, which follow their own rules for them.
     */
    private inline fun <T> withUnlimitedReads(
        expr: Expression,
        compile: () -> T?,
    ): T? {
        if (scope != null || !unlimitedOnlyInConcatenations(expr)) return compile()
        val previous = unlimitedReads
        unlimitedReads = true
        try {
            return compile()
        } finally {
            unlimitedReads = previous
        }
    }

    /** Whether [expr] reads unlimited strings only as a whole, in `+` and in %TRIM (see [withUnlimitedReads]). */
    private fun unlimitedOnlyInConcatenations(expr: Expression): Boolean =
        when (expr) {
            is PlusExpr -> unlimitedOnlyInConcatenations(expr.left) && unlimitedOnlyInConcatenations(expr.right)
            is TrimExpr -> unlimitedOnlyInConcatenations(expr.value) && (expr.charactersToTrim?.let { !readsUnlimited(it) } ?: true)
            is TrimrExpr -> expr.charactersToTrim == null && unlimitedOnlyInConcatenations(expr.value)
            is TrimlExpr -> expr.charactersToTrim == null && unlimitedOnlyInConcatenations(expr.value)
            is DataRefExpr -> true
            else -> !readsUnlimited(expr)
        }

    /** Whether [expr] names an unlimited string. */
    private fun readsUnlimited(expr: Expression): Boolean =
        (expr is DataRefExpr && expr.variable.referred?.type is UnlimitedStringType) ||
            expr.collectByType(DataRefExpr::class.java).any { it.variable.referred?.type is UnlimitedStringType }

    /** Whether the old eval gives [expr] as an UnlimitedStringValue: an unlimited string, or `+` with one on its left. */
    private fun isUnlimitedValued(expr: Expression): Boolean =
        when (expr) {
            is DataRefExpr -> expr.variable.referred?.type is UnlimitedStringType
            is PlusExpr -> isUnlimitedValued(expr.left)
            else -> false
        }

    /**
     * An unlimited string of the main program, a variable or a field of one of its data structures, read where
     * [withUnlimitedReads] allows it: its characters as the old runtime holds them (see [StrUnlimited]). Not one with
     * a slot (the native runtime does not hold them) nor a constant.
     */
    private fun unlimitedStr(ref: DataRefExpr): StrExpr? = if (unlimitedReads) unlimitedOperand(ref) else null

    /**
     * An unlimited string of the main program as the operand of %INT, %DEC and %LEN, which read its characters as a
     * string reads them (cleanNumericString, asString, the length of its value): see [unlimitedStr].
     */
    private fun unlimitedOperand(expr: Expression): StrExpr? {
        val ref = expr as? DataRefExpr ?: return null
        if (scope != null) return null
        val referred = ref.variable.referred ?: return null
        if (referred.type !is UnlimitedStringType || referred.const) return null
        val data: AbstractDataDefinition =
            (referred as? FieldDefinition)?.takeIf { isProgramField(it) } ?: programVariable(ref) ?: return null
        if (data is DataDefinition && slotIfAny(data) >= 0) return null
        return StrUnlimited(data, bufferCount++)
    }

    /**
     * EVAL with `=` of a decimal literal no long holds (beyond 18 digits) into a number of the main program: the
     * DecimalValue the old eval gives it, rounded with (H) to the decimals of the target as halfAdjusted rounds it,
     * then assigned by the old assign (coerce, with its errors: status 00103 for an integer that does not fit), the
     * slot read again (see [OldAssign]).
     */
    private fun bigLiteralEval(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        if (scope != null || stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        val literal = stmt.expression as? RealLiteral ?: return null
        if (realConstant(literal.value) != null) return null
        val data = programVariable(targetRef)?.takeIf { !it.const } ?: return null
        val type = data.type as? NumberType ?: return null
        val value = if (stmt.flags.halfAdjust) literal.value.setScale(type.decimalDigits, RoundingMode.HALF_UP) else literal.value
        return OldAssign(stmt, data, withBig { slotOf(targetRef) } ?: -1, ConstantValue(DecimalValue(value)))
    }

    /**
     * EVAL of a string expression into a number (`N = %CHAR(X)`, `N = S`): the characters computed natively, then
     * assigned as the old assign assigns a StringValue to a number (coerce: the digits decoded as a zoned or packed
     * value, with its errors), into a numeric local of the procedure being compiled (see [storeInLocal]) or a numeric
     * variable of the program (in a procedure, one it does not hide; in the main program through the old runtime, see
     * [OldAssign]).
     */
    private fun compileStringIntoNumberEval(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        // %CHAR has no type() of its own
        if (stmt.expression !is CharExpr && typeOrNull(stmt.expression) !is StringType) return null
        val str = compileStr(stmt.expression)?.takeIf { !it.mayFallback } ?: return null
        val value = StrValueExpr(str)
        val local = targetRef.variable.referred?.let { scope?.canonical(it) }
        if (local != null) {
            if (local.const || local.type !is NumberType) return null
            return LocalAssign(local, withBig { slotOf(targetRef) } ?: return null, value)
        }
        val data = programVariable(targetRef) ?: return null
        if (data.const || data.type !is NumberType) return null
        val slot = withBig { slotOf(targetRef) } ?: -1
        if (slot >= 0 && scope != null) return ProgramSlotAssign(data, slot, value)
        return OldAssign(stmt, data, slot, value)
    }

    /** EVAL of a numeric variable, big ones included (see [BigAssign]); of a string expression see [compileStringIntoNumberEval]. */
    private fun compileNumericEval(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        compileStringIntoNumberEval(stmt, targetRef)?.let { return it }
        bigLiteralEval(stmt, targetRef)?.let { return it }
        val target = slotOf(targetRef) ?: return compileOldNumericEval(stmt, targetRef)
        val targetScale = slotScale(target)
        val expression = stmt.expression
        val increment =
            when {
                stmt.operator == AssignmentOperator.NORMAL_ASSIGNMENT &&
                    expression is PlusExpr &&
                    expression.left.render() == targetRef.render() &&
                    expression.right is IntLiteral ->
                    (expression.right as IntLiteral).value
                stmt.operator == AssignmentOperator.PLUS_ASSIGNMENT && expression is IntLiteral -> expression.value
                else -> null
            }
        // A big variable incremented goes through BigAssign: the old runtime's increment stores the same value, and one
        // that does not fit (an integer beyond a long) runs there, with its error
        if (increment != null && !isBigSlot(target)) return Increment(target, increment, targetScale, slots.keys[target])
        // A division that is the whole expression of `=`; after `+=`, `-=` and `*=` the old runtime divides it with 34
        // digits (issue #946): see [compileDivisionEval]
        val value =
            if (expression is DivExpr) {
                if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
                val l = compileLong(expression.left) ?: return null
                val r = compileLong(expression.right) ?: return null
                EvalDivExpr(l, r, targetScale, stmt.flags.halfAdjust, expression.position)
            } else {
                compileLong(expression) ?: compileReadingOldNumbers(expression) ?: return null
            }
        val targetExpr = if (isBigSlot(target)) BigVarExpr(target, targetScale) else VarExpr(target, targetScale)
        val result =
            when (stmt.operator) {
                AssignmentOperator.NORMAL_ASSIGNMENT -> value
                AssignmentOperator.PLUS_ASSIGNMENT -> AddExpr(targetExpr, value)
                AssignmentOperator.MINUS_ASSIGNMENT -> SubExpr(targetExpr, value)
                AssignmentOperator.MULT_ASSIGNMENT -> MulExpr.of(targetExpr, value) ?: return null
                // As InternalInterpreter.assign: the power of an ExpExpr(target, value), not rounded by (H)
                AssignmentOperator.EXP_ASSIGNMENT -> compilePower(ExpExpr(targetRef, expression, targetRef.position)) ?: return null
                else -> return null
            }.let { halfAdjusted(stmt, it, targetScale) }
        if (isBigSlot(
                target,
            )
        ) {
            return BigAssign(stmt, target, result, targetScale, DelegatedStmt(stmt, null, blocks), data = slots.keys[target])
        }
        return assign(target, result, targetScale)
    }

    private fun compileIf(stmt: IfStmt): NativeStmt? {
        val conditions = mutableListOf(compileCondition(stmt.condition) ?: return null)
        val bodies = mutableListOf(compileBlock(stmt.thenBody))
        for (clause in stmt.elseIfClauses) {
            conditions += compileCondition(clause.condition) ?: return null
            bodies += compileBlock(clause.body)
        }
        val otherwise = stmt.elseClause?.let { compileBlock(it.body) }
        return traced(stmt, Branches(conditions.toTypedArray(), bodies.toTypedArray(), otherwise))
    }

    private fun compileSelect(stmt: SelectStmt): NativeStmt? {
        val conditions = stmt.cases.map { compileCondition(it.condition) ?: return null }
        val bodies = stmt.cases.map { compileBlock(it.body) }
        val otherwise = stmt.other?.let { compileBlock(it.body) }
        return traced(stmt, Branches(conditions.toTypedArray(), bodies.toTypedArray(), otherwise))
    }

    /**
     * DO: the limits the old runtime reads as eval(limit).asInt() (see [compileIntPart]), but the start of a DO with an
     * index, which the old runtime assigns to the index as it is.
     */
    private fun compileDo(stmt: DoStmt): NativeStmt? {
        // *HIVAL as the limit: the old runtime reads it once as Long.MAX_VALUE (HiValValue.asInt), whatever the type of
        // the index, so the loop ends by LEAVE, GOTO, RETURN or an error (the index too long for its type)
        val end =
            (if (stmt.endLimit is HiValExpr) ConstExpr(Long.MAX_VALUE, 0, decimal = false) else compileIntPart(stmt.endLimit))
                ?: return null
        (stmt.index as? DataRefExpr)?.let { ref -> oldNumberOf(ref)?.let { return compileOldIndexDo(stmt, ref, it, end) } }
        (stmt.index as? DataRefExpr)?.let { ref ->
            slotOf(ref)?.takeIf { slotScale(it) > 0 && !isBigSlot(it) }?.let { return compileDecimalIndexDo(stmt, ref, it, end) }
        }
        val start = (if (stmt.index == null) compileIntPart(stmt.startLimit) else compileInt(stmt.startLimit)) ?: return null
        val body = repeated { compileBlock(stmt.body) }
        if (stmt.index == null) return traced(stmt, DoCount(stmt, start, end, body))
        val index = (stmt.index as? DataRefExpr)?.let { intSlotOf(it) } ?: return null
        return traced(stmt, DoIndex(stmt, index, start, end, body, slots.keys[index]))
    }

    /**
     * DO whose index is a number with decimals the native runtime holds, run as DoStmt.execute runs it: the start
     * assigned to the index as `EVAL index = start` assigns it (assign of the start expression, see
     * [compileNumericEval]), the index read by its integer part (eval(index).asInt(), see [IntPartOf]) before the limit,
     * then the old increment by 1 (assign of index + 1, which InternalInterpreter.assign runs as increment, see
     * [Increment]).
     */
    private fun compileDecimalIndexDo(
        stmt: DoStmt,
        ref: DataRefExpr,
        index: Int,
        end: LongExpr,
    ): NativeStmt? {
        val start = compileNumericEval(EvalStmt(ref, stmt.startLimit, position = stmt.position), ref) ?: return null
        val scale = slotScale(index)
        val body = repeated { compileBlock(stmt.body) }
        val next = Increment(index, 1, scale, slots.keys[index])
        return traced(stmt, DecimalIndexDo(stmt, start, IntPartOf(VarExpr(index, scale)), end, body, next))
    }

    /**
     * DO whose index is a number of the program the old runtime holds (see [oldNumberOf], [programVariable]), run as DoStmt.execute
     * runs it: the start assigned to the index through the old assign (see [OldAssign]), the index read by its integer
     * part (eval(index).asInt(), see [IntPartOf]) before the limit, then the old increment by 1 (assign of index + 1,
     * which InternalInterpreter.assign runs as increment, see [OldIncrement]). The start may read the numbers the old
     * runtime holds (see [compileWithOldNumbers]); not a division, which the old runtime computes outside an EVAL to 34
     * digits.
     */
    private fun compileOldIndexDo(
        stmt: DoStmt,
        ref: DataRefExpr,
        index: LongExpr,
        end: LongExpr,
    ): NativeStmt? {
        val data = programVariable(ref) ?: return null
        if (stmt.startLimit.collectByType(DivExpr::class.java).isNotEmpty() || stmt.startLimit is DivExpr) return null
        val before = oldNumbersRead
        val start = withBig { compileWithOldNumbers(stmt.startLimit) }.also { oldNumbersRead = before } ?: return null
        val body = repeated { compileBlock(stmt.body) }
        return traced(stmt, OldIndexDo(stmt, data, NumberValueExpr(start), IntPartOf(index), end, body))
    }

    /**
     * ADD, SUB, Z-ADD and Z-SUB: the old runtime computes them on longs that wrap on overflow (where EVAL fails), and a
     * result with more integer digits than the target loses the high-order ones (truncatedToIntegerDigitsOf), except
     * in an integer or unsigned target, which refuses it as EVAL does; into a field of a data structure, through its
     * assignment (see [FieldAssign]); into a number of the program the old runtime holds, through its assign too
     * (see [OldAssign]). The operands may read the numbers the old runtime holds (see [compileWithOldNumbers]): the
     * value is only cut by its integer digits and assigned, so the scale of the old values does not show.
     */
    private inline fun compileFixed(
        stmt: Statement,
        target: Expression,
        left: Expression,
        right: Expression?,
        build: (LongExpr, LongExpr?) -> LongExpr,
    ): NativeStmt? {
        // *ZEROS assigned by Z-ADD or Z-SUB: left to the old runtime, as by EVAL (see compileEval)
        if (right == null && left is ZeroExpr) return null
        // A numeric DS.FIELD (see qualifiedOf): as into a field, the value cut to its integer digits, then assigned as
        // the old runtime assigns a qualified field (see QualifiedFieldAssign)
        if (target is QualifiedAccessExpr) {
            val (ds, field) = qualifiedOf(target) ?: return null
            if (field.type !is NumberType) return null
            val l = compileWithOldNumbers(left) ?: return null
            val r = right?.let { compileWithOldNumbers(it) ?: return null }
            return QualifiedFieldAssign(ds, field, TruncatedValueExpr(NumberValueExpr(build(l, r)), field.type))
        }
        // An element of a numeric array the old runtime keeps (see elementArrayOf): the value computed natively, cut to
        // the integer digits of the element, then assigned as the old assign assigns an element (the array, the index,
        // the value coerced, see NumberElementAssign). Not with calls, which could change the array or the index
        if (target is ArrayAccessExpr) {
            if (stmt.collectByType(FunctionCall::class.java).isNotEmpty()) return null
            val data = elementArrayOf(target.array) ?: aloneArrayOf(target.array) ?: return null
            val element = data.type.element as? NumberType ?: return null
            val index = compileIndex(target.index) ?: return null
            // Numbers beyond a long too (`21 6` elements): NumberValueExpr computes them as BigDecimal, as the old add
            val l = withBig { compileWithOldNumbers(left) } ?: return null
            val r = right?.let { withBig { compileWithOldNumbers(it) } ?: return null }
            return NumberElementAssign(data, data.type, index, TruncatedValueExpr(NumberValueExpr(build(l, r)), element), null)
        }
        val targetRef = target as? DataRefExpr ?: return null
        // A numeric field of a data structure: the value computed natively, assigned as the old runtime assigns it
        fieldOf(targetRef)?.let { field ->
            if (field.type !is NumberType) return null
            val l = compileWithOldNumbers(left) ?: return null
            val r = right?.let { compileWithOldNumbers(it) ?: return null }
            return FieldAssign(field, TruncatedValueExpr(NumberValueExpr(build(l, r)), field.type))
        }
        val truncates = (targetRef.variable.referred?.type as? NumberType)?.let { truncatesOverflow(it) } ?: false
        slotOf(targetRef)?.let { slot ->
            val l = compileWithOldNumbers(left)
            val r = right?.let { compileWithOldNumbers(it) }
            if (l != null && (right == null || r != null)) {
                val value = build(l, r)
                val limit = digitLimit(slots.keys[slot])
                return if (truncates &&
                    limit < Long.MAX_VALUE
                ) {
                    FixedAssign(slot, value, slotScale(slot), limit)
                } else {
                    assign(slot, value, slotScale(slot))
                }
            }
        }
        // A big target or operand: the value is assigned as EVAL assigns it (see BigAssign)
        return withBig {
            val slot = slotOf(targetRef) ?: return@withBig null
            val l = compileWithOldNumbers(left) ?: return@withBig null
            val r = right?.let { compileWithOldNumbers(it) ?: return@withBig null }
            val digits = integerDigitsOf(left)?.let { d -> if (right == null) d else integerDigitsOf(right)?.let { maxOf(d, it) + 1 } }
            BigAssign(
                stmt,
                slot,
                build(l, r),
                slotScale(slot),
                DelegatedStmt(stmt, null, blocks),
                digits != null && digits <= LONG_DIGITS,
                slots.keys[slot],
                truncates,
            )
        } ?: run {
            // A number of the program the old runtime holds: as the old execute, add (or sub, or the value, or
            // its negation), truncatedToIntegerDigitsOf the target type, then the old assign
            // a variable a statement of the main program defines too (`Z-ADD 1 Y 5 0`), in its symbol table as the others
            val data = programVariable(targetRef) ?: definedInMain(targetRef)?.takeIf { isOldNumber(it) } ?: return null
            if (data is DataDefinition) withBig { oldNumberOf(targetRef) } ?: return null
            val l = withBig { compileWithOldNumbers(left) } ?: return null
            val r = right?.let { withBig { compileWithOldNumbers(it) } ?: return null }
            OldAssign(stmt, data, -1, TruncatedValueExpr(NumberValueExpr(build(l, r)), data.type))
        }
    }

    /**
     * ADD into a whole numeric array of the main program (see [oldArrayOf]), of another numeric array or of a number,
     * as the old add does it: the values as its eval gives them (the arrays as the symbol table holds them, a number
     * as [compileOldValue] gives it), summed by addValues, the old runtime's own function (a copy of the array of the
     * second addend, its elements up to the shorter array summed, or the number added to each element), then the old
     * assign. truncatedToIntegerDigitsOf leaves an array as it is. A number with an array as the second addend makes
     * the old runtime fail: left there.
     */
    private fun compileWholeArrayAdd(stmt: AddStmt): NativeStmt? {
        if (scope != null || rootProcedure != null) return null
        val target = stmt.result as? DataRefExpr ?: return null
        val type = target.variable.referred?.type as? ArrayType ?: return null
        if (type.element !is NumberType) return null
        val data = oldArrayOf(target) ?: return null
        val one = oldAddendOf(stmt.addend1) ?: return null
        val two = oldAddendOf(stmt.right) ?: return null
        if (typeOrNull(stmt.addend1) !is ArrayType && typeOrNull(stmt.right) is ArrayType) return null
        return WholeArrayAssign(OldArray(data, null), OldAddValue(one, two, type, stmt.position), false)
    }

    /** An addend of [compileWholeArrayAdd] as the old eval gives it: a numeric array the old runtime holds, or a number. */
    private fun oldAddendOf(expr: Expression): ValueExpr? {
        val type = typeOrNull(expr)
        if (type is ArrayType) {
            if (type.element !is NumberType) return null
            return oldArrayOf(expr)?.let { OldValue(it) }
        }
        if (type !is NumberType) return null
        return compileOldValue(expr)
    }

    /** Whether [data] is a number only the old runtime holds (no slot), whose value fits the native forms. */
    private fun isOldNumber(data: AbstractDataDefinition): Boolean {
        val type = data.type as? NumberType ?: return false
        return !data.const && slotIfAny(data) < 0 && type.decimalDigits <= LONG_DIGITS
    }

    /** Whether ADD, SUB, Z-ADD and Z-SUB cut an overflowing result in [type]: all but integer and unsigned fields. */
    private fun truncatesOverflow(type: NumberType) = type.rpgType != RpgType.INTEGER.rpgType && type.rpgType != RpgType.UNSIGNED.rpgType

    /** The most integer digits [expr] can have, when it is a numeric variable or literal; null otherwise. */
    private fun integerDigitsOf(expr: Expression): Int? =
        when (expr) {
            is DataRefExpr -> (expr.variable.referred?.type as? NumberType)?.entireDigits
            is IntLiteral ->
                expr.value
                    .toString()
                    .trimStart('-')
                    .length
            is RealLiteral ->
                expr.value
                    .toBigInteger()
                    .abs()
                    .toString()
                    .length
            else -> null
        }

    /** DOWxx with numeric or string factors, as a DOW of the same comparison (an ITER ends the pass, see [Dow]). */
    private fun compileDowxx(stmt: DOWxxStmt): NativeStmt? {
        val cond =
            when (stmt.comparisonOperator) {
                ComparisonOperator.EQ -> compareFactors(stmt.factor1, stmt.factor2) { c -> c == 0 }
                ComparisonOperator.NE -> compareFactors(stmt.factor1, stmt.factor2) { c -> c != 0 }
                ComparisonOperator.GT -> compareFactors(stmt.factor1, stmt.factor2) { c -> c > 0 }
                ComparisonOperator.GE -> compareFactors(stmt.factor1, stmt.factor2) { c -> c >= 0 }
                ComparisonOperator.LT -> compareFactors(stmt.factor1, stmt.factor2) { c -> c < 0 }
                ComparisonOperator.LE -> compareFactors(stmt.factor1, stmt.factor2) { c -> c <= 0 }
            } ?: return null
        return traced(stmt, Dow(stmt, cond, repeated { compileBlock(stmt.body) }))
    }

    /**
     * MULT: the product, rounded half up with (H) and else truncated to the decimals of the target, loses the digits
     * that do not fit the target; it is always a DecimalValue. The factors may read the numbers the old runtime holds
     * (see [compileWithOldNumbers]): the old mult multiplies their values (read through render), so their scales do
     * not show. Into a field of a data structure, `DS.FIELD` or a number of the program the old runtime holds, the
     * product is assigned as the old runtime assigns it (see [FieldAssign], [QualifiedFieldAssign], [OldAssign]).
     */
    private fun compileMult(stmt: MultStmt): NativeStmt? {
        // A numeric DS.FIELD (see qualifiedOf): the product as into a field, then assigned as the old runtime assigns
        // a qualified field (see QualifiedFieldAssign)
        (stmt.target as? QualifiedAccessExpr)?.let { qualified ->
            val (ds, field) = qualifiedNumberOf(qualified) ?: return null
            val type = field.type as NumberType
            val l = withBig { compileWithOldNumbers(stmt.left) } ?: return null
            val r = withBig { compileWithOldNumbers(stmt.right) } ?: return null
            if (l.scale + r.scale > LONG_DIGITS) return null
            val product = TruncatedMulExpr(l, r, type.entireDigits, type.decimalDigits, stmt.halfAdjust)
            return QualifiedFieldAssign(ds, field, NumberValueExpr(product))
        }
        // An element of a numeric array the old runtime keeps: the product as into a field, then assigned as the old
        // assign assigns an element (see NumberElementAssign)
        (stmt.target as? ArrayAccessExpr)?.let { element ->
            val (data, index) = fixedElementTargetOf(stmt, element) ?: return null
            val type = data.type.element as NumberType
            val l = withBig { compileWithOldNumbers(stmt.left) } ?: return null
            val r = withBig { compileWithOldNumbers(stmt.right) } ?: return null
            if (l.scale + r.scale > LONG_DIGITS) return null
            val product = TruncatedMulExpr(l, r, type.entireDigits, type.decimalDigits, stmt.halfAdjust)
            return NumberElementAssign(data, data.type, index, NumberValueExpr(product), null)
        }
        val target = stmt.target as? DataRefExpr ?: return null
        val type = target.variable.referred?.type as? NumberType ?: return null
        fieldOf(target)?.let { field ->
            val l = withBig { compileWithOldNumbers(stmt.left) } ?: return null
            val r = withBig { compileWithOldNumbers(stmt.right) } ?: return null
            if (l.scale + r.scale > LONG_DIGITS) return null
            return FieldAssign(field, NumberValueExpr(TruncatedMulExpr(l, r, type.entireDigits, type.decimalDigits, stmt.halfAdjust)))
        }
        slotOf(target)?.let { slot ->
            val l = compileWithOldNumbers(stmt.left)
            val r = compileWithOldNumbers(stmt.right)
            if (l != null && r != null && l.scale + r.scale <= LONG_DIGITS) {
                return assign(slot, TruncatedMulExpr(l, r, type.entireDigits, type.decimalDigits, stmt.halfAdjust), type.decimalDigits)
            }
        }
        // A big target or factor: the product beyond a long is computed on BigDecimal (see BigAssign); a decimal
        // target holds it, the digits of an integer one fit a long
        return withBig {
            val slot = slotOf(target) ?: return@withBig null
            val l = compileWithOldNumbers(stmt.left) ?: return@withBig null
            val r = compileWithOldNumbers(stmt.right) ?: return@withBig null
            if (l.scale + r.scale > LONG_DIGITS) return@withBig null
            val product = TruncatedMulExpr(l, r, type.entireDigits, type.decimalDigits, stmt.halfAdjust)
            BigAssign(
                stmt,
                slot,
                product,
                type.decimalDigits,
                DelegatedStmt(stmt, null, blocks),
                type.entireDigits <= LONG_DIGITS,
                slots.keys[slot],
            )
        } ?: run {
            // A number of the program the old runtime holds: the product as the old mult computes it, then the old
            // assign
            val data = programVariable(target) ?: return null
            withBig { oldNumberOf(target) } ?: return null
            val l = withBig { compileWithOldNumbers(stmt.left) } ?: return null
            val r = withBig { compileWithOldNumbers(stmt.right) } ?: return null
            if (l.scale + r.scale > LONG_DIGITS) return null
            OldAssign(stmt, data, -1, NumberValueExpr(TruncatedMulExpr(l, r, type.entireDigits, type.decimalDigits, stmt.halfAdjust)))
        }
    }

    /**
     * The array and the index of an element of a numeric array the old runtime keeps (see [elementArrayOf],
     * [aloneArrayOf]) that MULT or DIV assigns; null when the statement has calls, which could change the array or the
     * index, as in [compileFixed].
     */
    private fun fixedElementTargetOf(
        stmt: Statement,
        target: ArrayAccessExpr,
    ): Pair<OldArray, LongExpr>? {
        if (stmt.collectByType(FunctionCall::class.java).isNotEmpty()) return null
        val data = elementArrayOf(target.array) ?: aloneArrayOf(target.array) ?: return null
        if (data.type.element !is NumberType) return null
        return data to (compileIndex(target.index) ?: return null)
    }

    /**
     * DIV, with the MVR that may follow it: computed as the old runtime computes them, on BigDecimal (see
     * [NativeDiv]), so big variables are included; a result too long for its target goes to the old runtime, which
     * reports the error. The factors may read the numbers the old runtime holds (see [compileWithOldNumbers]): the old
     * div divides their values (read through render). Into a number of the program the old runtime holds or a
     * `DS.FIELD`, without MVR, the quotient is assigned as the old runtime assigns it (see [OldDivValue]); with MVR,
     * see [NativeDiv].
     */
    private fun compileDiv(stmt: DivStmt): NativeStmt? = withBig { compileDivWithBig(stmt) }

    private fun compileDivWithBig(stmt: DivStmt): NativeStmt? {
        val mvr = stmt.mvrStatement
        // A numeric DS.FIELD (see qualifiedOf): assigned as the old runtime assigns a qualified field (see
        // QualifiedFieldAssign, NativeDiv.assignQualified). The target of MVR is always a reference (DS.FIELD included,
        // see fieldOf)
        // An element of a numeric array the old runtime keeps, without MVR: the quotient as the old div computes it,
        // then assigned as the old assign assigns an element (see NumberElementAssign)
        (stmt.target as? ArrayAccessExpr)?.let { element ->
            if (mvr != null) return null
            val (data, index) = fixedElementTargetOf(stmt, element) ?: return null
            val dividend = compileWithOldNumbers(stmt.dividend) ?: return null
            val divisor = compileWithOldNumbers(stmt.divisor) ?: return null
            val value = OldDivValue(dividend, divisor, data.type.element as NumberType, stmt.halfAdjust)
            return NumberElementAssign(data, data.type, index, value, null)
        }
        val qualifiedTarget = (stmt.target as? QualifiedAccessExpr)?.let { qualifiedNumberOf(it) ?: return null }
        val target = if (qualifiedTarget == null) stmt.target as? DataRefExpr ?: return null else null
        val slot = target?.let { slotOf(it) }
        val dividend = compileWithOldNumbers(stmt.dividend) ?: return null
        val divisor = compileWithOldNumbers(stmt.divisor) ?: return null
        if (slot == null && mvr == null) {
            if (qualifiedTarget != null) {
                val (ds, field) = qualifiedTarget
                return QualifiedFieldAssign(ds, field, OldDivValue(dividend, divisor, field.type as NumberType, stmt.halfAdjust))
            }
            if (target == null) return null
            val type = target.variable.referred?.type as? NumberType ?: return null
            // A field of a data structure, without MVR: the quotient as the old div computes it, then the old assign
            fieldOf(target)?.let { return FieldAssign(it, OldDivValue(dividend, divisor, type, stmt.halfAdjust)) }
            // A number of the program the old runtime holds, without MVR: the quotient as the old div computes it,
            // then the old assign (one a statement of the main program defines too)
            val data = programVariable(target) ?: definedInMain(target) ?: return null
            oldNumberOf(target) ?: return null
            return OldAssign(stmt, data, -1, OldDivValue(dividend, divisor, data.type as NumberType, stmt.halfAdjust))
        }
        val oldTarget = if (target != null && slot == null) oldDivDestination(target) ?: return null else null
        val restRef =
            if (mvr == null) {
                null
            } else {
                if (mvr.indicatorCondition != null || mvr.continuedIndicators.isNotEmpty()) return null
                mvr.target as? DataRefExpr ?: return null
            }
        val restSlot = restRef?.let { slotOf(it) }
        val oldRest = if (restRef != null && restSlot == null) oldDivDestination(restRef) ?: return null else null
        val type = (qualifiedTarget?.second ?: target!!.variable.referred!!).type as? NumberType ?: return null
        val restType = restRef?.let { it.variable.referred!!.type as? NumberType ?: return null }
        return NativeDiv(
            stmt,
            dividend,
            divisor,
            slot ?: -1,
            type,
            stmt.halfAdjust,
            restSlot ?: -1,
            restType,
            DelegatedStmt(stmt, null, blocks),
            fits = mvr == null && !stmt.halfAdjust && quotientFits(stmt.dividend, stmt.divisor, type),
            oldTarget = oldTarget,
            oldRest = oldRest,
            // A procedure has no fallback: its slots are checked as the old assign checks them
            strictTarget = if (scope != null && slot != null) target!!.variable.referred else null,
            strictRest = if (scope != null && restSlot != null) restRef?.variable?.referred else null,
            qualifiedTarget = qualifiedTarget,
        )
    }

    /**
     * Where DIV or its MVR assigns a number the native runtime does not hold, as the old runtime assigns it: a numeric
     * field of a data structure (see [fieldOf]) or a number of the program the old runtime holds (see [oldNumberOf]),
     * in the main program or in a procedure that does not hide it, or one a statement of the main program defines.
     */
    private fun oldDivDestination(ref: DataRefExpr): AbstractDataDefinition? {
        if (ref.variable.referred?.type !is NumberType) return null
        fieldOf(ref)?.let { return it }
        val data = programVariable(ref) ?: definedInMain(ref) ?: return null
        oldNumberOf(ref) ?: return null
        return data
    }

    /**
     * Whether the quotient, truncated to the decimals of [type], always fits it: a literal divisor of at least 1 in
     * absolute value never makes it larger than the dividend, whose integer digits fit the target.
     */
    private fun quotientFits(
        dividend: Expression,
        divisor: Expression,
        type: NumberType,
    ): Boolean {
        val d =
            when (divisor) {
                is IntLiteral -> BigDecimal.valueOf(divisor.value)
                is RealLiteral -> divisor.value
                else -> return false
            }
        if (d.abs() < BigDecimal.ONE) return false
        val digits = integerDigitsOf(dividend) ?: return false
        return digits <= type.entireDigits
    }

    /**
     * EVAL(H) with `=`, `+=`, `-=` or `*=`: the old runtime rounds a decimal result half up to the decimals of a
     * numeric target, whatever the expression (InternalInterpreter.assign, issue #934); [value] rounded to [decimals]
     * when it has more. `/=` and `**=` are not rounded.
     */
    private fun halfAdjusted(
        stmt: EvalStmt,
        value: LongExpr,
        decimals: Int,
    ): LongExpr = if (roundsHalfUp(stmt) && value.scale > decimals) HalfAdjustExpr(value, decimals) else value

    /** As the other [halfAdjusted], for a value computed as the old runtime computes it. */
    private fun halfAdjusted(
        stmt: EvalStmt,
        value: ValueExpr,
        decimals: Int,
    ): ValueExpr = if (roundsHalfUp(stmt)) HalfAdjustedValue(value, decimals) else value

    private fun roundsHalfUp(stmt: EvalStmt) =
        stmt.flags.halfAdjust &&
            when (stmt.operator) {
                AssignmentOperator.NORMAL_ASSIGNMENT,
                AssignmentOperator.PLUS_ASSIGNMENT,
                AssignmentOperator.MINUS_ASSIGNMENT,
                AssignmentOperator.MULT_ASSIGNMENT,
                -> true
                else -> false
            }

    /**
     * EVAL into a number with a division the other paths leave to the old runtime: a division inside a larger
     * expression (`F = A + B / C`, which the old runtime divides with MathContext.DECIMAL128), a division after `+=`,
     * `-=`, `*=` (DECIMAL128 too, issue #946), `/=` (in the old runtime the assignment of a new DivExpr(target, value),
     * which has no parent: DECIMAL128 too), and a division whose operands the native runtime does not compute as a
     * long. The value is computed on the old values as the old runtime computes it (see [compileOldValue]): each
     * division by the old runtime's own divideValues on the node itself, which reads its parent as the old runtime does
     * (only a division that is the whole expression of `=` is computed to the decimals of the target, rounded by (H));
     * the result is rounded by (H) as the old assign rounds it (see [halfAdjusted]); `op=` reads the target first, as
     * InternalInterpreter.assign does. It is then assigned as the old runtime assigns it, into a
     * numeric variable of the program (in a procedure, one it does not hide), a numeric field
     * of a data structure, `DS.FIELD`, a numeric element of an array of the old runtime or a numeric local of
     * the procedure being compiled (coerced and checked as the old assign does, see [storeInLocal]). Not with (M) or
     * (R), which the old runtime does not implement for a division. The value may call native procedures, made first
     * (see [compileCalls]) when nothing the old runtime does before the last call may fail (see [failsBeforeCalls]);
     * an element read by `op=`, which the old runtime reads before the value, is read before the calls.
     */
    private fun compileDivisionEval(stmt: EvalStmt): NativeStmt? {
        if (stmt.flags.maximumNumberOfDigitsRule || stmt.flags.resultDecimalPositionRule) return null
        val whole = stmt.expression
        if (stmt.operator != AssignmentOperator.DIVIDE_ASSIGNMENT &&
            whole !is DivExpr &&
            whole.collectByType(DivExpr::class.java).isEmpty()
        ) {
            return null
        }
        // With calls, which the native runtime makes before the statement when nothing may fail before them (see
        // compileCalls)
        val calls = whole.collectByType(FunctionCall::class.java)
        val target = stmt.target
        val position = target.position
        val expression =
            when (stmt.operator) {
                AssignmentOperator.NORMAL_ASSIGNMENT -> whole
                AssignmentOperator.PLUS_ASSIGNMENT -> PlusExpr(target, whole, position)
                AssignmentOperator.MINUS_ASSIGNMENT -> MinusExpr(target, whole, position)
                AssignmentOperator.MULT_ASSIGNMENT -> MultExpr(target, whole, position)
                AssignmentOperator.DIVIDE_ASSIGNMENT -> DivExpr(target, whole, position)
                else -> return null
            }
        val value = { decimals: Int -> withBig { compileOldValue(expression) }?.let { halfAdjusted(stmt, it, decimals) } }
        return when (target) {
            is ArrayAccessExpr -> {
                val data = elementArrayOf(target.array) ?: return null
                val type = data.type
                if (type.element !is NumberType) return null
                val index = compileIndex(target.index) ?: return null
                // `op=` reads the element, index first, before the value and its calls (see compileNumericElementEval)
                val readFirst =
                    if (calls.isNotEmpty() && stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) {
                        ArrayElementExpr(data, index, target)
                    } else {
                        null
                    }
                NumberElementAssign(data, type, index, value((type.element as NumberType).decimalDigits) ?: return null, readFirst)
            }
            is QualifiedAccessExpr -> {
                val (ds, field) = qualifiedOf(target) ?: return null
                val type = field.type as? NumberType ?: return null
                QualifiedFieldAssign(ds, field, value(type.decimalDigits) ?: return null)
            }
            is DataRefExpr -> {
                if (target.variable.referred is FieldDefinition) {
                    val field = fieldOf(target) ?: return null
                    val type = field.type as? NumberType ?: return null
                    return FieldAssign(field, value(type.decimalDigits) ?: return null)
                }
                // A numeric local of the procedure being compiled, which only its slot holds: stored as the old assign
                // stores it (see storeInLocal)
                val local = target.variable.referred?.let { scope?.canonical(it) }
                if (local != null) {
                    val type = local.type as? NumberType ?: return null
                    if (local.const) return null
                    val slot = withBig { slotOf(target) } ?: return null
                    return LocalAssign(local, slot, value(type.decimalDigits) ?: return null)
                }
                val data = programVariable(target) ?: return null
                val type = data.type as? NumberType ?: return null
                if (data.const) return null
                // A variable the native runtime holds: in the main program assigned through the old runtime, its slot
                // read again after the assign; in a procedure stored into its slot as the old assign stores it (see
                // storeInLocal: the old set writes a variable of the program by its scope, not by its name)
                val slot = withBig { slotOf(target) } ?: -1
                if (slot >= 0 && scope != null) return ProgramSlotAssign(data, slot, value(type.decimalDigits) ?: return null)
                OldAssign(stmt, data, slot, value(type.decimalDigits) ?: return null)
            }
            else -> null
        }
    }

    /**
     * %ELEM of a data structure with occurrences of the program: the occurs of the OccurableDataStructValue the old
     * runtime holds, an IntValue (ExpressionEvaluator.eval of NumberOfElementsExpr).
     */
    private fun occurrencesOf(expr: Expression): LongExpr? {
        if (expr !is DataRefExpr) return null
        val data = programVariable(expr)?.takeIf { it.type is OccurableDataStructureType } ?: return null
        return OccurrencesCount(data)
    }

    /**
     * The integer of [expr] as the old runtime evaluates it to an IntValue known when compiling: an integer literal, or
     * %ELEM of an array (ExpressionEvaluator.eval of NumberOfElementsExpr: the elements of its type); null otherwise.
     */
    private fun integerConstantOf(expr: Expression): Long? =
        when (expr) {
            is IntLiteral -> expr.value
            is NumberOfElementsExpr -> (typeOrNull(expr.value) as? ArrayType)?.numberOfElements()?.toLong()
            else -> null
        }

    /**
     * The value of `EVAL F = value` with `=` into a field of type [type] of another kind than the value, as the old
     * runtime evaluates it, for its own assignment to coerce it to the field: an integer (see [integerConstantOf]) into
     * a string field (coerce of an IntValue: the string of its digits, cut or completed with blanks to the field), a
     * string expression into a numeric field (coerce of a StringValue: the characters decoded as the digits of the
     * field, with its errors, see [compileStringIntoNumberEval]). Null for anything else.
     */
    private fun crossTypedValueOf(
        stmt: EvalStmt,
        type: com.smeup.rpgparser.interpreter.Type,
    ): ValueExpr? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        val expression = stmt.expression
        if (isCharacters(type)) return integerConstantOf(expression)?.let { ConstantValue(IntValue(it)) }
        if (type !is NumberType) return null
        // %CHAR has no type() of its own
        if (expression !is CharExpr && typeOrNull(expression) !is StringType) return null
        return compileStr(expression)?.takeIf { !it.mayFallback }?.let { StrValueExpr(it) }
    }

    /**
     * EVAL to a field of a data structure, which stays in the old storage: the value (a number, %EDITC, or for a string
     * field any string expression) is computed natively and assigned as the old runtime assigns it (coerced to the
     * field, then written into the data structure). A division that is the whole expression of `=` is computed to the
     * decimals of the field, rounded by (H), as the old runtime computes it (see [EvalDivExpr]); any other result is
     * rounded by (H) too (see [halfAdjusted]). A division after `+=`, `-=`, `*=` is left to [compileDivisionEval].
     */
    private fun compileFieldEval(
        stmt: EvalStmt,
        field: FieldDefinition,
    ): NativeStmt? {
        if (!isPlainField(field)) return compileAloneFieldEval(stmt, field)
        val type = field.type
        // *ALL'x' into a string field: the old runtime's own assign, which repeats the characters to the field (coerce)
        if (stmt.expression is AllExpr) return allValueOf(stmt)?.takeIf { type is StringType }?.let { FieldAssign(field, it) }
        // *LOVAL and *HIVAL into a string field: the old runtime's own assign too, which coerces LowValValue or HiValValue
        // to the field (x'00' or x'FFFF' in every position of its length)
        if ((stmt.expression is LowValExpr || stmt.expression is HiValExpr) && type is StringType) {
            return figurativeOf(stmt)?.let { FieldAssign(field, it) }
        }
        // F += X and the others are, in the old runtime, the assignment of F + X and the others (an integer literal
        // added goes through its increment, which stores what the assignment stores: the same value, or the same error)
        val expression =
            when (stmt.operator) {
                AssignmentOperator.NORMAL_ASSIGNMENT -> stmt.expression
                AssignmentOperator.PLUS_ASSIGNMENT -> PlusExpr(stmt.target, stmt.expression, stmt.target.position)
                AssignmentOperator.MINUS_ASSIGNMENT -> MinusExpr(stmt.target, stmt.expression, stmt.target.position)
                AssignmentOperator.MULT_ASSIGNMENT -> MultExpr(stmt.target, stmt.expression, stmt.target.position)
                else -> return null
            }
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT && type !is NumberType) return null
        val ds = field.parent as? DataDefinition ?: return null
        crossTypedValueOf(stmt, type)?.let { return FieldAssign(field, it) }
        if (expression !is EditcExpr && type is NumberType) {
            // numbers of the program only the old runtime holds read among the operands of sums, differences, products
            // and negations (see compileReadingOldNumbers), as for an EVAL into a number the native runtime holds
            val whole = stmt.expression
            val number =
                if (whole is DivExpr) {
                    // after `+=`, `-=` and `*=` the old runtime divides with 34 digits: see compileDivisionEval
                    if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
                    val l = withBig { compileLong(whole.left) ?: compileReadingOldNumbers(whole.left) } ?: return null
                    val r = withBig { compileLong(whole.right) ?: compileReadingOldNumbers(whole.right) } ?: return null
                    EvalDivExpr(l, r, type.decimalDigits, stmt.flags.halfAdjust, whole.position)
                } else {
                    val v = withBig { compileLong(expression) ?: compileReadingOldNumbers(expression) } ?: return null
                    halfAdjusted(stmt, v, type.decimalDigits)
                }
            val stored =
                StoredNumber.of(field)?.takeIf { number.scale == type.decimalDigits } ?: return FieldAssign(field, NumberValueExpr(number))
            return StoredFieldAssign(ds, field, stored, type.numberOfDigits, number, qualified = false)
        }
        (expression as? EditcExpr)?.let { withBig { compileEditc(it) } }?.let { value ->
            val generic = FieldAssign(field, value)
            return if (isFixedField(
                    field,
                )
            ) {
                StringFieldAssign(ds, field.startOffset, field.size, value, generic, blanksFor(field))
            } else {
                generic
            }
        }
        if (!isCharacters(type)) return null
        val value = compileStr(expression)?.takeIf { !it.mayFallback } ?: return null
        return fixedFieldStore(ds, field, value, qualified = false) ?: FieldAssign(field, StrValueExpr(value))
    }

    /**
     * EVAL with `=` into a numeric field of a data structure of the program (with occurrences too) in a procedure the
     * old runtime runs (compiled alone, see [isProgramDataOfAlone]): the value computed natively, then assigned through
     * its FunctionInterpreter, as the old EVAL assigns it there (assign of the field: coerced, then set in the structure
     * of the program, in its current occurrence). Not a division, which the old runtime computes to the decimals of the
     * field (see [EvalDivExpr]), nor (H).
     */
    private fun compileAloneFieldEval(
        stmt: EvalStmt,
        field: FieldDefinition,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT || stmt.flags.halfAdjust) return null
        if (field.declaredArrayInLine != null || field.type !is NumberType) return null
        val container = field.parent as? DataDefinition ?: return null
        if (!isProgramDataOfAlone(container) || stmt.expression is DivExpr) return null
        val value = compileLong(stmt.expression) ?: return null
        return FieldAssign(field, NumberValueExpr(value))
    }

    /**
     * Whether [field] is a fixed-length string field (a not varying StringType, or a CharacterType, which the old
     * coerce cuts or completes with blanks the same way) that the old runtime writes over exactly its characters.
     */
    private fun isFixedField(field: FieldDefinition): Boolean {
        val type = field.type
        if (type !is CharacterType && (type !is StringType || type.varying)) return false
        return field.size == type.size && field.declaredArrayInLine == null
    }

    /**
     * The store of [value] into [field] of [ds] written in place (see [FixedFieldStore]), null when [field] is not a
     * fixed-length string field (see [isFixedField]) or [value] may hand the statement to the old runtime.
     */
    private fun fixedFieldStore(
        ds: DataDefinition,
        field: FieldDefinition,
        value: StrExpr,
        qualified: Boolean,
        slot: Int = -1,
        unqualified: Boolean = false,
    ): NativeStmt? {
        if (value.mayFallback || !isFixedField(field)) return null
        return FixedFieldStore(ds, field, value, qualified, slot, blanksFor(field), unqualified)
    }

    /** The blanks of the program's long fixed-length fields (see [blankField]), one string for each length. */
    private val blanksOfLength = HashMap<Int, String>()

    /** The blanks of [field] when it is long (see [LongFieldBlanks]), else null. */
    private fun blanksFor(field: FieldDefinition): LongFieldBlanks? =
        if (field.size <= SHORT_FIELD) null else LongFieldBlanks(blanksOfLength.getOrPut(field.size) { " ".repeat(field.size) })

    /**
     * %EDITC of a number, formatted as the old runtime formats it (formatAs): with the type the old runtime edits the
     * operand with (Expression.editedType, as for %EDITW: see [EditedType]). Every edit code but Y depends only on the
     * value of the number, not on its scale; Y writes its unscaled digits, so it (or a code that is not a literal,
     * which may be Y) stays native only for a variable, an integer literal or a decimal literal (the scale of its text,
     * DecimalValue of the literal's BigDecimal, see [realConstant]), whose scale the native runtime gives as the old one
     * does. A type the old runtime cannot give leaves it to the old runtime, which fails there.
     */
    private fun compileEditc(expression: EditcExpr): ValueExpr? {
        val format = (expression.format as? StringLiteral)?.value
        val operand = expression.value
        // an edit code computed at run time may be Y
        val ownScale = operand is DataRefExpr || operand is IntLiteral || (operand is RealLiteral && operand.value.scale() >= 0)
        if ((format == null || format == "Y") && !ownScale) return null
        val type = editedTypeOf(operand) ?: return null
        // A number of the main program the old runtime holds: read there, as it reads it (see oldNumberOf)
        val number = compileLong(operand) ?: (operand as? DataRefExpr)?.let { oldNumberOf(it) } ?: return null
        if (format != null) return EditcValue(number, format, type)
        return EditcComputedValue(number, compileEditFormat(expression.format) ?: return null, type)
    }

    /**
     * The type %EDITC and %EDITW edit [operand] with in the old runtime (Expression.editedType), null when the old
     * runtime cannot give it: fixed, or, for an expression of literals only, computed from its value.
     */
    private fun editedTypeOf(operand: Expression): EditedType? {
        // editedType asks type() only of an operand it has no precision for (a product of literals has one)
        if (operand.numericPrecision() == null && typeFailsLoudly(operand)) return null
        val type = runCatching { operand.editedType(IntValue.ZERO) }.getOrNull() as? NumberType ?: return null
        val literalsOnly =
            (operand is MultExpr || operand is NegationExpr || operand is AbsExpr) &&
                operand.collectByType(DataRefExpr::class.java).isEmpty()
        return EditedType(type, if (literalsOnly) operand else null)
    }

    /**
     * The edit code of %EDITC or the edit word of %EDITW when it is not a literal: a string expression the native
     * runtime computes (the old runtime fails on a value that is not a string, which stays with it).
     */
    private fun compileEditFormat(format: Expression): ValueExpr? {
        if (typeOrNull(format) !is StringType) return null
        val previous = allowBig
        allowBig = false
        try {
            return compileStr(format)?.takeIf { !it.mayFallback }?.let { StrValueExpr(it) }
        } finally {
            allowBig = previous
        }
    }

    /**
     * %EDITW of a number with an edit word (a literal or a string computed natively, see [compileEditFormat]), formatted as the old runtime formats it (formatAsWord): with the
     * decimals of the type the old runtime edits the operand with (Expression.editedType, see [EditedType]), whatever
     * the scale of its value. A type the old runtime cannot give leaves it to the old runtime, which fails there.
     */
    private fun compileEditw(expression: EditwExpr): ValueExpr? {
        val format = (expression.format as? StringLiteral)?.value
        val operand = expression.value
        val type = editedTypeOf(operand) ?: return null
        val value =
            withBig { compileLong(operand) }?.let { NumberValueExpr(it) }
                ?: (operand as? DataRefExpr)?.let { oldDisplayValue(it) }
                ?: return null
        if (format != null) return EditwValue(value, format, type)
        return EditwComputedValue(value, compileEditFormat(expression.format) ?: return null, type)
    }

    /** The field [ref] names, when it is a plain field (see [isPlainField]), in the main program or in a procedure. */
    private fun fieldOf(ref: DataRefExpr): FieldDefinition? {
        val field = ref.variable.referred as? FieldDefinition ?: return null
        return field.takeIf { isPlainField(it) }
    }

    /**
     * The data structure and the field `DS.FIELD` names, in the main program or in a procedure: a global data structure
     * that is not an array (in a procedure, one it does not hide by data of its own of that name), and a numeric or
     * string field (an `A` field too, see [isCharacters]) that is not an array. The old runtime reads and assigns it
     * through the data structure named (a structure declared LIKEDS has its own storage), of a structure with
     * occurrences in its current occurrence (see [qualifiedContainer]), in the program's symbol table from a procedure
     * too.
     */
    private fun qualifiedOf(
        expr: QualifiedAccessExpr,
        local: Boolean = false,
    ): Pair<DataDefinition, FieldDefinition>? {
        val named = (expr.container as? DataRefExpr)?.variable?.referred as? DataDefinition ?: return null
        val ds = programVariable(named) ?: (if (local) localStructureOf(named) else null) ?: return null
        if ((ds.type !is DataStructureType && ds.type !is OccurableDataStructureType) || ds.isArray()) return null
        val field = expr.field.referred ?: return null
        if (field.declaredArrayInLine != null || field.type is ArrayType) return null
        if (field.type !is NumberType && !isCharacters(field.type)) return null
        return ds to field
    }

    /**
     * A data structure local to the procedure being compiled that [named] names (see [qualifiedOf] and [structureOf]),
     * with a slot of its own that holds its storage (see [Frame.structures]), given new storage at every call (see
     * [structureInitialValue]): one that is not STATIC, an array, a constant, a structure with occurrences, nor one with
     * an unlimited string field, which its storage does not hold. Null for any other data.
     */
    private fun localStructureOf(named: DataDefinition): DataDefinition? {
        val local = scope?.canonical(named) as? DataDefinition ?: return null
        if (local.type !is DataStructureType) return null
        if (local.isArray() || local.const || local.static) return null
        if (local.fields.any { it.type is UnlimitedStringType }) return null
        slotFor(local)
        return local
    }

    /** The slot of [ds] when it is a data structure local to a procedure (see [localStructureOf]), else -1. */
    private fun structureSlot(ds: DataDefinition): Int = if (slots.hasLocal(ds)) slots[ds]!! else -1

    /**
     * The data structure local to the procedure being compiled (see [localStructureOf]) and the field of it that [ref]
     * names without the structure (one that is not QUALIFIED): a numeric or string field that is not an array. The old
     * runtime reads it as a variable of the procedure (SymbolTable.getLocal: the field of the structure, coerced to its
     * type) and assigns it as one (see [setStructureField]).
     */
    private fun localFieldOf(ref: DataRefExpr): Pair<DataDefinition, FieldDefinition>? {
        if (scope == null) return null
        val named = ref.variable.referred as? FieldDefinition ?: return null
        val ds = localStructureOf(named.container) ?: return null
        val field = ds.fields.firstOrNull { it.name == named.name } ?: return null
        if (field.declaredArrayInLine != null || field.type is ArrayType) return null
        if (field.type !is NumberType && field.type !is StringType) return null
        return ds to field
    }

    /** A numeric field of a local structure named without it (see [localFieldOf]), read as the old runtime reads it. */
    private fun compileLocalFieldNumber(ref: DataRefExpr): LongExpr? {
        val (ds, field) = localFieldOf(ref) ?: return null
        val type = field.type as? NumberType ?: return null
        if (type.numberOfDigits > LONG_DIGITS && (!allowBig || type.decimalDigits > LONG_DIGITS)) return null
        val slot = structureSlot(ds)
        val old = QualifiedFieldNumber(ds, field, type.decimalDigits, slot, unqualified = true)
        // a zoned or packed field decoded in place (see StoredFieldNumber)
        val stored = StoredNumber.of(field) ?: return old
        return StoredFieldNumber(ds, stored, type.integer, old, qualified = true, slot = slot)
    }

    /** The data structure and the field of a numeric `DS.FIELD` (see [qualifiedOf]). */
    private fun qualifiedNumberOf(expr: QualifiedAccessExpr): Pair<DataDefinition, FieldDefinition>? =
        qualifiedOf(expr)?.takeIf { it.second.type is NumberType }

    /** A numeric `DS.FIELD`, read as the old runtime reads it (see [QualifiedFieldNumber]). */
    private fun compileQualifiedNumber(expr: QualifiedAccessExpr): LongExpr? {
        val (ds, field) = qualifiedOf(expr, local = true) ?: return null
        val type = field.type as? NumberType ?: return null
        if (type.numberOfDigits > LONG_DIGITS && (!allowBig || type.decimalDigits > LONG_DIGITS)) return null
        val slot = structureSlot(ds)
        val old = QualifiedFieldNumber(ds, field, type.decimalDigits, slot)
        // a zoned or packed field decoded in place (see StoredFieldNumber)
        val stored = StoredNumber.of(field) ?: return old
        return StoredFieldNumber(ds, stored, type.integer, old, qualified = true, slot = slot)
    }

    /**
     * EVAL to `DS.FIELD` (see [qualifiedOf]): the value computed natively, assigned as the old runtime assigns a
     * qualified field (see [QualifiedFieldAssign]); `+=`, `-=` and `*=` are the assignment of the sum and the others,
     * as for a field (see compileFieldEval). A division that is the whole expression of `=` is computed to the decimals
     * of the field, rounded by (H), as the old runtime's divideValues computes it (see [EvalDivExpr]); any other result
     * is rounded by (H) too (see [halfAdjusted]). A division after `+=`, `-=`, `*=` is left to [compileDivisionEval].
     */
    private fun compileQualifiedEval(
        stmt: EvalStmt,
        target: QualifiedAccessExpr,
    ): NativeStmt? {
        compileUnlimitedQualifiedEval(stmt, target)?.let { return it }
        val (ds, field) = qualifiedOf(target, local = true) ?: return null
        return compileStructureFieldEval(stmt, target, ds, field, unqualified = false)
    }

    /**
     * The value of `EVAL U = *BLANKS` (or `*ZEROS`, `*HIVAL`, `*LOVAL`), `*ON` or `*OFF` into an unlimited string, as the
     * old runtime evaluates it (see [figurativeOf]; BooleanValue), for an assignment that coerces it as the old one does.
     */
    private fun unlimitedConstantOf(stmt: EvalStmt): ValueExpr? {
        figurativeOf(stmt)?.let { return it }
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        return when (stmt.expression) {
            is OnRefExpr -> ConstantValue(BooleanValue.TRUE)
            is OffRefExpr -> ConstantValue(BooleanValue.FALSE)
            else -> null
        }
    }

    /**
     * EVAL of a string expression into an unlimited string field `DS.FIELD` of a data structure of the main program
     * (not one with occurrences): the characters computed as into the field named alone (see [compileUnlimitedEval]),
     * then assigned as the old runtime assigns a QualifiedAccessExpr: coerced to the field and set in the structure
     * (see [StrToQualifiedField]).
     */
    private fun compileUnlimitedQualifiedEval(
        stmt: EvalStmt,
        target: QualifiedAccessExpr,
    ): NativeStmt? {
        val field = target.field.referred ?: return null
        if (field.type !is UnlimitedStringType || stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT || scope != null) return null
        val named = (target.container as? DataRefExpr)?.variable?.referred as? DataDefinition ?: return null
        val ds = programVariable(named) ?: return null
        if (ds.type !is DataStructureType || ds.isArray() || ds.const || ds !in interpreter.getGlobalSymbolTable()) return null
        unlimitedConstantOf(stmt)?.let { return QualifiedFieldAssign(ds, field, it) }
        val value = withUnlimitedReads(stmt.expression) { compileStr(stmt.expression) } ?: return null
        return StrToQualifiedField(stmt, ds, field, value, DelegatedStmt(stmt, null, blocks))
    }

    /**
     * EVAL to a field of a data structure local to the procedure named without its structure (see [localFieldOf]): as
     * `DS.FIELD` (see [compileQualifiedEval]), but assigned as the old runtime assigns a variable (see
     * [setStructureField]).
     */
    private fun compileLocalFieldEval(
        stmt: EvalStmt,
        target: DataRefExpr,
    ): NativeStmt? {
        val (ds, field) = localFieldOf(target) ?: return null
        return compileStructureFieldEval(stmt, target, ds, field, unqualified = true)
    }

    /**
     * EVAL to [field] of [ds] named by [target]: `DS.FIELD`, or a field of a local structure named alone
     * ([unqualified], see [setStructureField]).
     */
    private fun compileStructureFieldEval(
        stmt: EvalStmt,
        target: AssignableExpression,
        ds: DataDefinition,
        field: FieldDefinition,
        unqualified: Boolean,
    ): NativeStmt? {
        val slot = structureSlot(ds)
        // *ALL'x' into a string field: coerced by the old runtime's coerce, as its assign does (see compileFieldEval)
        if (stmt.expression is AllExpr) {
            return allValueOf(stmt)?.takeIf { field.type is StringType }?.let { QualifiedFieldAssign(ds, field, it, slot, unqualified) }
        }
        // *BLANKS, *ZEROS, *HIVAL and *LOVAL: the old runtime evaluates them to their figurative values and assigns them
        // as any value (coerced to the field, then written into the data structure, so that it reads back as the field)
        figurativeOf(stmt)?.let { return QualifiedFieldAssign(ds, field, it, slot, unqualified) }
        crossTypedValueOf(stmt, field.type)?.let { return QualifiedFieldAssign(ds, field, it, slot, unqualified) }
        val expression =
            when (stmt.operator) {
                AssignmentOperator.NORMAL_ASSIGNMENT -> stmt.expression
                AssignmentOperator.PLUS_ASSIGNMENT -> PlusExpr(target, stmt.expression, target.position)
                AssignmentOperator.MINUS_ASSIGNMENT -> MinusExpr(target, stmt.expression, target.position)
                AssignmentOperator.MULT_ASSIGNMENT -> MultExpr(target, stmt.expression, target.position)
                else -> return null
            }
        val type = field.type
        if (type is NumberType) {
            val whole = stmt.expression
            val number =
                if (whole is DivExpr) {
                    // after `+=`, `-=` and `*=` the old runtime divides with 34 digits: see compileDivisionEval
                    if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
                    val l = withBig { compileLong(whole.left) } ?: return null
                    val r = withBig { compileLong(whole.right) } ?: return null
                    EvalDivExpr(l, r, type.decimalDigits, stmt.flags.halfAdjust, whole.position)
                } else {
                    withBig { compileLong(expression) }?.let { halfAdjusted(stmt, it, type.decimalDigits) } ?: return null
                }
            // a zoned or packed field gets the digits of a number that fits it written in place (see StoredFieldAssign)
            val stored =
                StoredNumber.of(field)?.takeIf { number.scale == type.decimalDigits }
                    ?: return QualifiedFieldAssign(ds, field, NumberValueExpr(number), slot, unqualified)
            return StoredFieldAssign(
                ds,
                field,
                stored,
                type.numberOfDigits,
                number,
                qualified = true,
                slot = slot,
                unqualified = unqualified,
            )
        }
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        return structureStringStore(ds, field, compileStr(expression) ?: return null, unqualified)
    }

    /**
     * A numeric named constant of the program (a `C` line), in the main program or in a procedure that does not hide
     * it (see [programVariable]): the value the old runtime holds for it in its symbol table, read as it reads it
     * (IntValue or DecimalValue, see [FieldNumber]); null for one with more than 18 decimals.
     */
    private fun programConstantNumber(ref: DataRefExpr): LongExpr? {
        val data = programVariable(ref) ?: return null
        if (!data.const) return null
        val type = data.type as? NumberType ?: return null
        if (type.numberOfDigits > LONG_DIGITS && (!allowBig || type.decimalDigits > LONG_DIGITS)) return null
        return FieldNumber(data, type.decimalDigits)
    }

    /**
     * The literal of a named constant the procedure being compiled declares (a `C` line among its own data), read as
     * the literal itself: FunctionInterpreter gives the constant at every call the value of its literal coerced to its
     * type, which is the type of the literal (Dcl_cContext.toAst: a varying string of its length, a number of its
     * digits), and refuses any assignment to it, so it always holds the value of the literal. A hexadecimal constant
     * (`CONST(X'0D')`) holds the text between its quotes ('0D', LiteralContext.toAst), on both runtimes. Null for any
     * other data, and for a constant whose value is not a string or number literal.
     */
    private fun localConstantOf(ref: DataRefExpr): Expression? {
        val data = ref.variable.referred ?: return null
        if (!data.const || isConstParameter(data)) return null
        val local = scope?.canonical(data) as? DataDefinition ?: return null
        val initialization = local.initializationValue
        return initialization.takeIf { it is StringLiteral || it is IntLiteral || it is RealLiteral }
    }

    /**
     * A numeric field, read from the data structure as the old runtime reads it (see [FieldNumber]); one of more than
     * 18 digits only where [allowBig] is set, as for variables.
     */
    private fun compileFieldNumber(ref: DataRefExpr): LongExpr? {
        val field = fieldOf(ref) ?: return null
        val type = field.type as? NumberType ?: return null
        if (type.numberOfDigits > LONG_DIGITS && (!allowBig || type.decimalDigits > LONG_DIGITS)) return null
        val old = FieldNumber(field, type.decimalDigits)
        // a zoned or packed field decoded in place from the storage of its structure (see StoredFieldNumber)
        val stored = StoredNumber.of(field) ?: return old
        return StoredFieldNumber(field.container, stored, type.integer, old, qualified = false)
    }

    /**
     * Whether [type] holds characters: a string, or the type of a field of a data structure declared with a length and
     * `A` (CharacterType), which the old runtime coerces as a fixed-length string (cut, or completed with blanks), so
     * that it is written as one (see [FixedFieldStore]).
     */
    private fun isCharacters(type: com.smeup.rpgparser.interpreter.Type) = type is StringType || type is CharacterType

    /**
     * A field of a global data structure that is neither an array nor an unlimited string. In a procedure, not a field
     * of a structure it declares (or one hidden by its own data of that name): the old runtime reads and writes a
     * field of the program in the program's symbol table, from the main program as from a procedure.
     */
    private fun isPlainField(field: FieldDefinition): Boolean {
        if (field.declaredArrayInLine != null || field.type is ArrayType || field.type is UnlimitedStringType) return false
        if (field.type !is NumberType && !isCharacters(field.type)) return false
        return isProgramField(field)
    }

    /**
     * Whether [field], of any type, belongs to a data structure of the program's symbol table, which the procedure being
     * compiled, if any, hides neither by the field nor by the structure: the old runtime reads it there (getVar).
     */
    private fun isProgramField(field: FieldDefinition): Boolean {
        val container = field.parent as? DataDefinition ?: return false
        if (scope?.canonical(field) != null || scope?.canonical(container) != null) return false
        return container in interpreter.getGlobalSymbolTable()
    }

    /**
     * OCCUR without a result field: with an occurrence it moves the current occurrence of the data structure, without
     * one it does nothing (OccurStmt.execute only reads the structure). Of a structure of the program, also in a
     * procedure the old runtime runs (see [isProgramDataOfAlone]), and in a native procedure when no procedure of the
     * program declares data of that name (see [programDataByName]). Of a data structure without OCCURS it fails as the
     * old runtime fails (see [OccurNotSupported]).
     */
    private fun compileOccur(stmt: OccurStmt): NativeStmt? {
        if (stmt.result != null || stmt.operationExtender != null) return null
        val procedure = scope?.procedure?.function?.compilationUnit
        if (procedure != null && programDataByName(procedure, stmt.dataStructure) == null) return null
        val data = interpreter.dataDefinitionByName(stmt.dataStructure) as? DataDefinition ?: return null
        if (data !in interpreter.getGlobalSymbolTable() && !isProgramDataOfAlone(data)) return null
        if (data.type is DataStructureType) return OccurNotSupported(stmt)
        if (data.type !is OccurableDataStructureType) return null
        val value = stmt.occurenceValue ?: return Nop
        val occurrence = compileInt(value) ?: return null
        return NativeOccur(stmt, data, occurrence)
    }

    /** FOR: assigns the start, runs while the index has not passed the end (evaluated at every pass), then steps. */
    private fun compileFor(stmt: ForStmt): NativeStmt? {
        val init = stmt.init as? AssignmentExpr ?: return null
        val index = (init.target as? DataRefExpr)?.let { intSlotOf(it) } ?: return compileOldFor(stmt, init)
        // Evaluated as the old runtime does: the start and the step once, the end before every iteration
        val start = compileIntWithCalls(init.value) ?: return null
        val end = compileIntWithCalls(stmt.endValue) ?: return null
        val step = compileIntWithCalls(stmt.byValue) ?: return null
        val body = repeated { compileBlock(stmt.body) }
        return traced(stmt, ForLoop(stmt, index, start, end, step, stmt.downward, body, slots.keys[index]))
    }

    /**
     * FOR whose index the old runtime holds (a delegated statement of the loop names it, a field of a data structure, a
     * number of more than 18 digits), in the main program: as ForStmt.execute runs it, on the value the symbol table
     * holds. The start is assigned as the old assign of the AssignmentExpr assigns it (coerce), the step read once,
     * then, while enterCondition of the index and of the end (evaluated before every pass) holds, the body runs and the
     * index is incremented by the old increment (NumberValue.increment, then set: its check of the digits). The start
     * `I = I + n` of the index itself, which the old assign turns into an increment, stays there.
     */
    private fun compileOldFor(
        stmt: ForStmt,
        init: AssignmentExpr,
    ): NativeStmt? {
        if (scope != null) return null
        val ref = init.target as? DataRefExpr ?: return null
        val data = ref.variable.referred ?: return null
        if (data.type !is NumberType || data.const) return null
        val held =
            when (data) {
                is DataDefinition -> programVariable(data)
                is FieldDefinition -> programField(ref)
                is InStatementDataDefinition -> definedInMain(ref)
                else -> null
            } ?: return null
        val value = init.value
        if (value is PlusExpr && value.right is IntLiteral && value.left.render() == ref.render()) return null
        val start = forValue(value) ?: return null
        val end = forValue(stmt.endValue) ?: return null
        // eval(byValue).asInt(): its integer part
        val step = compileIntWithCalls(stmt.byValue) ?: stmt.byValue.takeIf { !hasCalls(it) }?.let { compileIndex(it) } ?: return null
        val body = repeated { compileBlock(stmt.body) }
        val slot = slotIfAny(held)
        val synced = if (slot >= 0) intArrayOf(slot) else IntArray(0)
        return traced(stmt, OldForLoop(stmt, held, synced, start, end, step, stmt.downward, body))
    }

    /**
     * The start or the end of a FOR as the old eval gives it: an integer computed natively (its calls run at every
     * evaluation, see [compileIntWithCalls]), else a number of the old runtime as it reads it (see [compileOldValue]).
     */
    private fun forValue(expr: Expression): ValueExpr? =
        compileIntWithCalls(expr)?.let { NumberValueExpr(it) } ?: expr.takeIf { !hasCalls(it) }?.let { compileOldValue(it) }

    private fun hasCalls(expr: Expression) = expr.collectByType(FunctionCall::class.java).isNotEmpty()

    private fun compileExsr(
        stmt: ExecuteSubroutine,
        traced: Boolean = true,
    ): NativeStmt? {
        val subroutine = stmt.subroutine.referred ?: return null
        val body =
            subroutines[subroutine] ?: SubroutineBody().also {
                // Registered before compiling, so a subroutine that runs itself finds its body
                subroutines[subroutine] = it
                it.stmts = repeated { compileBlock(subroutine.stmts) }
            }
        return Exsr(stmt.subroutine, body, if (traced) JarikoTrace(JarikoTraceKind.ExecuteSubroutine, stmt.subroutine.name) else null)
    }

    private fun compileLong(expr: Expression): LongExpr? =
        when (expr) {
            is IntLiteral -> ConstExpr(expr.value, 0, decimal = false)
            is RealLiteral -> realConstant(expr.value)
            // *ZERO or *ZEROS, as a number
            is ZeroExpr -> ConstExpr(0, 0, decimal = false)
            is DataRefExpr ->
                slotOf(expr)?.let { if (isBigSlot(it)) BigVarExpr(it, slotScale(it)) else VarExpr(it, slotScale(it)) }
                    ?: compileFieldNumber(expr)
                    ?: compileLocalFieldNumber(expr)
                    ?: programConstantNumber(expr)
                    ?: localConstantOf(expr)?.let { compileLong(it) }
            is PlusExpr -> binary(expr.left, expr.right) { l, r -> AddExpr(l, r) }
            is MinusExpr -> binary(expr.left, expr.right) { l, r -> SubExpr(l, r) }
            is MultExpr -> binary(expr.left, expr.right) { l, r -> MulExpr.of(l, r) }
            is NegationExpr -> compileLong(expr.value1)?.let { NegExpr(it) }
            is RemExpr -> binary(expr.dividend, expr.divisor) { l, r -> IntDivExpr(l, r, remainder = true) }
            is DivFunctionExpr -> binary(expr.dividend, expr.divisor) { l, r -> IntDivExpr(l, r, remainder = false) }
            is ScanExpr -> compileScan(expr)
            is ArrayAccessExpr -> compileNumberElement(expr)
            is QualifiedAccessExpr -> compileQualifiedNumber(expr)
            is LookupExpr ->
                compileLookupOf(expr)
                    ?: compileLookupIndex(expr.array, expr.searchedValued, expr.start, expr.length, ComparisonOperator.EQ)
            is LookupGtExpr -> compileLookupIndex(expr.array, expr.searchedValue, expr.start, expr.length, ComparisonOperator.GT)
            is LookupGeExpr -> compileLookupIndex(expr.array, expr.searchedValue, expr.start, expr.length, ComparisonOperator.GE)
            is LookupLtExpr -> compileLookupIndex(expr.array, expr.searchedValue, expr.start, expr.length, ComparisonOperator.LT)
            is LookupLeExpr -> compileLookupIndex(expr.array, expr.searchedValue, expr.start, expr.length, ComparisonOperator.LE)
            is NumberOfElementsExpr ->
                (typeOrNull(expr.value) as? ArrayType)?.let {
                    ConstExpr(
                        it.numberOfElements().toLong(),
                        0,
                        decimal = false,
                    )
                } ?: occurrencesOf(expr.value)
            is IntExpr -> compileIntOf(expr)
            is InthExpr -> compileInthOf(expr)
            is AbsExpr -> compileLong(expr.value)?.let { AbsOf(it) }
            is SqrtExpr -> compileLong(expr.value)?.let { SqrtOf(it, expr.position) }
            is XFootExpr -> compileXFootOf(expr)
            is DiffExpr -> compileDiffOf(expr)
            is SizeExpr -> compileSize(expr)
            is CheckExpr -> compileCheckOf(expr)
            is LenExpr -> compileLen(expr)
            is DecNumericExpr -> compileDecOfString(expr) ?: compileDecOfNumber(expr)
            is DecTimeExpr -> compileDecOfTime(expr)
            is ExpExpr -> compilePower(expr)
            // The arguments of the call of the program; in a procedure, of the running call (see compileCall), as the old
            // runtime counts the arguments it received
            is ParmsExpr -> scope.let { if (it == null) ParmsOf else parmsOf(it) }
            // A result holds any value its procedure returns; one that does not fit a long fails with
            // ArithmeticException where the statement has no path beyond a long, as the old runtime fails on such values
            is FunctionCall -> callResults[expr]?.takeIf { slotScale(it) >= 0 }?.let { BigVarExpr(it, slotScale(it)) }
            else -> null
        }

    /**
     * %SCAN: the position of the first occurrence, 0 when there is none. With a length, the source is cut as the old
     * runtime cuts it, failing as it fails when the cut does not fit the source (see [ScanLongExpr]).
     */
    private fun compileScan(expr: ScanExpr): LongExpr? {
        // The old runtime reads start and length as eval(...).asInt(): the numbers of the main program it holds too
        val start = expr.start?.let { scanPositionOf(it) ?: return null }
        val value = compileStr(expr.value) ?: return null
        val length = expr.length?.let { scanPositionOf(it) ?: return null }
        val source = compileStr(expr.source) ?: return null
        // A numeric expression cannot hand its statement to the old runtime
        if (value.mayFallback || source.mayFallback) return null
        return ScanLongExpr(value, source, start, length)
    }

    /** A start or length of %SCAN: an integer, else read with the old-held numbers, its integer part (see [compileIndex]). */
    private fun scanPositionOf(expr: Expression): LongExpr? =
        compileInt(expr) ?: compileIndex(expr)?.let { if (it.scale == 0) it else IntPartOf(it) }

    /**
     * %LOOKUP of a string in an array of fixed-length strings declared without ASCEND or DESCEND, of the program (in
     * the main program or in a procedure) or a field of a data structure (see [oldArrayOf]), the old runtime's linear
     * search (see [LookupOf]). Its start and length are
     * literals: a start before the first element fails in the old runtime, which a numeric expression cannot leave to
     * it.
     */
    private fun compileLookupOf(expr: LookupExpr): LongExpr? {
        val data = oldArrayOf(expr.array) ?: return null
        val type = data.type as? ArrayType ?: return null
        val element = type.element as? StringType ?: return null
        if (element.varying || type.ascend != null) return null
        val start = expr.start?.let { (it as? IntLiteral)?.value?.takeIf { v -> v in 1..Int.MAX_VALUE } ?: return null }
        val length = expr.length?.let { (it as? IntLiteral)?.value?.takeIf { v -> v in 0..Int.MAX_VALUE } ?: return null }
        val value = compileStr(expr.searchedValued) ?: return null
        if (value.mayFallback) return null
        return LookupOf(data, value, start?.toInt() ?: 1, length?.toInt() ?: type.numberOfElements())
    }

    /**
     * %LOOKUP and %LOOKUPxx of a string or a number in an array of the program (in the main program or in a
     * procedure) or an array field of a data structure (see [oldArrayOf]; named by `DS.FIELD` too), other than those [LookupOf] searches: the searched value, start and length computed natively, the
     * search made by the old runtime's own lookupIndex on the array it holds (see [LookupIndexOf]).
     */
    private fun compileLookupIndex(
        array: Expression,
        searched: Expression,
        start: Expression?,
        length: Expression?,
        operator: ComparisonOperator,
    ): LongExpr? {
        // An array field `DS.FIELD` names: the array the old eval of the QualifiedAccessExpr gives (see OldArray)
        val qualified = (array as? QualifiedAccessExpr)?.let { wholeArrayOf(it) }
        val data = qualified?.data ?: oldArrayOf(array) ?: return null
        val type = data.type as? ArrayType ?: return null
        val value: ValueExpr =
            when (typeOrNull(searched)) {
                is StringType -> compileStr(searched)?.takeIf { !it.mayFallback }?.let { StrValueExpr(it) }
                is NumberType -> withBig { compileLong(searched) }?.let { NumberValueExpr(it) }
                else -> null
            } ?: return null
        val from = start?.let { withBig { compileLong(it) }?.let { e -> NumberValueExpr(e) } ?: return null }
        val count = length?.let { withBig { compileLong(it) }?.let { e -> NumberValueExpr(e) } ?: return null }
        return LookupIndexOf(data, type, value, searched, from, count, operator, interpreter.getLocalizationContext().charset, qualified)
    }

    /** %PARMS in [procedure]: the number of arguments of the running call, in its slot (see CallStep.run). */
    private fun parmsOf(procedure: ProcedureScope): LongExpr? {
        val slot = procedure.procedure.parmsSlot
        return if (slot < 0) null else VarExpr(slot, 0)
    }

    /** A decimal literal whose scaled value fits a long (a DecimalValue for the old runtime). */
    private fun realConstant(value: BigDecimal): LongExpr? {
        val v = if (value.scale() < 0) value.setScale(0) else value
        if (v.scale() > 18) return null
        val unscaled = v.unscaledValue()
        if (unscaled.bitLength() > 63) return null
        return ConstExpr(unscaled.toLong(), v.scale(), decimal = true)
    }

    private inline fun binary(
        left: Expression,
        right: Expression,
        build: (LongExpr, LongExpr) -> LongExpr?,
    ): LongExpr? {
        val l = compileLong(left) ?: return null
        val r = compileLong(right) ?: return null
        return build(l, r)
    }

    private fun compileBool(expr: Expression): BoolExpr? =
        when (expr) {
            is EqualityExpr ->
                compare(expr.left, expr.right) { c -> c == 0 }
                    ?: compareStrings(expr.left, expr.right, STR_EQ)
            is DifferentThanExpr ->
                compare(expr.left, expr.right) { c -> c != 0 }
                    ?: compareStrings(expr.left, expr.right, STR_NE)
            is LessThanExpr ->
                compare(expr.left, expr.right) { c -> c < 0 } ?: compareStrings(expr.left, expr.right, STR_LT)
            is LessEqualThanExpr ->
                compare(expr.left, expr.right) { c -> c <= 0 } ?: compareStrings(expr.left, expr.right, STR_LE)
            is GreaterThanExpr ->
                compare(expr.left, expr.right) { c -> c > 0 } ?: compareStrings(expr.left, expr.right, STR_GT)
            is GreaterEqualThanExpr ->
                compare(expr.left, expr.right) { c -> c >= 0 }
                    ?: compareStrings(expr.left, expr.right, STR_GE)
            is LogicalAndExpr -> compileBool(expr.left)?.let { l -> compileBool(expr.right)?.let { r -> AndExpr(l, r) } }
            is LogicalOrExpr -> compileBool(expr.left)?.let { l -> compileBool(expr.right)?.let { r -> OrExpr(l, r) } }
            is NotExpr -> compileBool(expr.base)?.let { NotBoolExpr(it) }
            is LogicalCondition -> compileLogicalCondition(expr)
            is DataRefExpr -> booleanSlotOf(expr)?.let { BooleanVar(it) } ?: booleanFieldValue(expr)?.let { BooleanOfValue(it) }
            is QualifiedAccessExpr -> booleanFieldValue(expr)?.let { BooleanOfValue(it) }
            // The indicator a native procedure returned (see compileCall)
            is FunctionCall -> callResults[expr]?.takeIf { slotScale(it) == BOOLEAN_SCALE }?.let { BooleanVar(it) }
            is IndicatorExpr -> compileIndicator(expr)
            // The status of the last file, CALL or search operation, which the old runtime keeps: in the main program,
            // whose interpreter holds it; in procedures too for %FOUND, %EOF, %EQUAL and %OPEN, whose interpreter shares
            // the flag, the last file and the files of its caller (RpgFunction.execute), not %ERROR (its own)
            is FoundExpr, is EofExpr, is EqualExpr, is OpenExpr -> StatusCondition(expr)
            is ErrorExpr -> if (scope == null) StatusCondition(expr) else errorOfProcedure()
            is OnRefExpr -> BooleanConst(true)
            is OffRefExpr -> BooleanConst(false)
            else -> null
        }

    /** An indicator, *INxx or *IN(index), read from the map the old runtime keeps (see [IndicatorRead]). */
    private fun compileIndicator(expr: IndicatorExpr): BoolExpr? {
        val index = expr.indexExpression?.let { compileInt(it) ?: return null }
        return IndicatorRead(expr.index, index)
    }

    /** The condition of a fixed-format IFxx, WHENxx or DOxxx with its ANDxx and ORxx lines. */
    private fun compileLogicalCondition(expr: LogicalCondition): BoolExpr? {
        val condition = compileBool(expr.expression) ?: return null
        val ands = expr.ands.map { compileBool(it) ?: return null }.toTypedArray()
        val ors = expr.ors.map { compileBool(it) ?: return null }.toTypedArray()
        return LogicalConditionExpr(condition, ands, ors)
    }

    /**
     * A numeric comparison (see [CompareExpr]), by value as the old runtime compares numbers (areEquals included since
     * issue #895). The numbers the old runtime holds are read there (see [compileWithOldNumbers]).
     */
    private fun compare(
        left: Expression,
        right: Expression,
        test: (Int) -> Boolean,
    ): BoolExpr? =
        withBig {
            val l = compileWithOldNumbers(left) ?: return@withBig null
            val r = compileWithOldNumbers(right) ?: return@withBig null
            CompareExpr(l, r, test)
        }

    /**
     * The factors of DOWxx and DOUxx compared as ComparisonOperator.verify compares them (compareExpressions): two
     * numbers by value, two strings as COMP compares them, and the other factors of [compileOtherComparison]; [test]
     * on the sign of the comparison.
     */
    private fun compareFactors(
        left: Expression,
        right: Expression,
        test: (Int) -> Boolean,
    ): BoolExpr? {
        val lt = typeOrNull(left)
        val rt = typeOrNull(right)
        if (lt is NumberType && rt is NumberType) return compare(left, right, test = test)
        if (lt !is StringType || rt !is StringType) return compileOtherComparison(left, right)?.let { ComparisonTest(it, test) }
        val comparison = compileComparison(left, right) as? StringComparison ?: return null
        return ComparisonTest(comparison, test)
    }

    /**
     * Factors that are neither two numbers nor two strings, compared as compareExpressions compares their values (the
     * old compare): two indicators (`*INxx`, `*ON`, `*OFF`, an indicator variable) as BooleanValue.compareTo, *OFF
     * before *ON (see [BooleanComparison]); a string and `*ON`, `*OFF` or `*BLANKS` on its right as the string and
     * *ALL'1', *ALL'0' or blanks of its length (see [FilledComparison], jariko issue 1001); a string and an indicator
     * `*INxx` or variable on its right as StringValue.compareTo, equal when the string is the digits of the 1 or 0 of
     * the indicator and else greater (see [StringBooleanComparison]); two
     * unlimited strings of the main program as the old compare compares them, on the values the old runtime holds
     * (see [OldValueComparison]): by their toString, `UnlimitedStringValue(value=abc)`, so trailing blanks count. Null for anything else: `*BLANKS` on the left, or an unlimited
     * string compared with something else, make the old runtime fail.
     */
    private fun compileOtherComparison(
        left: Expression,
        right: Expression,
    ): Comparison? {
        if (isIndicatorFactor(left) && isIndicatorFactor(right)) {
            val l = compileBool(left) ?: return null
            val r = compileBool(right) ?: return null
            return BooleanComparison(l, r)
        }
        // *ON and *OFF against a string are *ALL'1' and *ALL'0' (asOperandOf): an indicator *INxx or variable is not
        if ((right is OnRefExpr || right is OffRefExpr) && typeOrNull(left) is StringType) {
            val l = compileStr(left)?.takeIf { !it.mayFallback } ?: return null
            return FilledComparison(l, if (right is OnRefExpr) '1' else '0', interpreter.getLocalizationContext().charset)
        }
        if (isIndicatorFactor(right) && typeOrNull(left) is StringType) {
            val l = compileStr(left)?.takeIf { !it.mayFallback } ?: return null
            val r = compileBool(right) ?: return null
            return StringBooleanComparison(l, r)
        }
        if (right is BlanksRefExpr && typeOrNull(left) is StringType) {
            val l = compileStr(left)?.takeIf { !it.mayFallback } ?: return null
            return FilledComparison(l, ' ', interpreter.getLocalizationContext().charset)
        }
        if (typeOrNull(left) is UnlimitedStringType && typeOrNull(right) is UnlimitedStringType) {
            val l = heldValueOf(left) ?: return null
            val r = heldValueOf(right) ?: return null
            return OldValueComparison(l, r, interpreter.getLocalizationContext().charset)
        }
        if (right is ZeroExpr) {
            return zeroComparedValueOf(left)?.let {
                OldValueComparison(it, ConstantValue(ZeroValue), interpreter.getLocalizationContext().charset)
            }
        }
        return null
    }

    /**
     * Factor 1 of a comparison with `*ZERO` (`*IN51 COMP *ZERO`, `CF(15) CABLT *ZERO`) that is not a number, as the
     * old eval gives it: an indicator (its BooleanValue), an element of an array the old runtime keeps, a field of a
     * data structure or a variable of the program. The old compare of such a value with ZeroValue fails (compareTo:
     * "Cannot compare"): natively the same compare, so the same error.
     */
    private fun zeroComparedValueOf(left: Expression): ValueExpr? =
        when (left) {
            is IndicatorExpr -> compileIndicator(left)?.let { BooleanValueOf(it) }
            is ArrayAccessExpr -> elementValueOf(left)
            is DataRefExpr -> if (scope == null) fieldOf(left)?.let { OldValue(it) } ?: heldValueOf(left) else null
            else -> null
        }

    /** Whether the old eval gives [expr] as a BooleanValue: `*INxx`, `*ON`, `*OFF` or an indicator variable. */
    private fun isIndicatorFactor(expr: Expression): Boolean =
        expr is IndicatorExpr ||
            expr is OnRefExpr ||
            expr is OffRefExpr ||
            (expr is DataRefExpr && expr.variable.referred?.type is BooleanType)

    /**
     * COMP: the factors compared as the old runtime compares them (numbers by value, strings as they are, see
     * [orderedChars]), then its HI, LO and EQ indicators set.
     */
    private fun compileComp(stmt: CompStmt): NativeStmt? = compileComparison(stmt.left, stmt.right)?.let { Comp(stmt, it) }

    /** [left] compared to [right] as InterpreterCore.compareExpressions compares them (COMP, CABxx). */
    private fun compileComparison(
        left: Expression,
        right: Expression,
    ): Comparison? {
        // The numbers the old runtime holds are read there (see [compileWithOldNumbers]): compared by value
        withBig {
            val l = compileWithOldNumbers(left)
            val r = compileWithOldNumbers(right)
            if (l != null && r != null) return NumberComparison(l, r)
        }
        val l = compileStr(left) ?: return compileOtherComparison(left, right)
        val r = compileStr(right) ?: return compileOtherComparison(left, right)
        if (l.mayFallback || r.mayFallback) return null
        val buffer = if (l.stable) -1 else bufferCount++
        return StringComparison(l, r, interpreter.getLocalizationContext().charset, buffer)
    }

    /**
     * LOOKUP of a string in an array of strings (fixed-length or varying), or of a number in a numeric array, from its
     * first element or from an index (see [NativeLookup]): an array of the program, or an array field of a data
     * structure (see [oldArrayOf]), not varying. The array stays in the old runtime, which alone writes it: its
     * elements are read there.
     */
    private fun compileLookup(stmt: LookupStmt): NativeStmt? {
        val right = stmt.right
        val data = oldArrayOf(if (right is ArrayAccessExpr) right.array else right) ?: return null
        var value: StrExpr? = null
        var number: LongExpr? = null
        when (val element = (data.type as ArrayType).element) {
            // A varying element is compared with the shorter of the two padded with blanks, as stringComparison does
            is StringType -> {
                if (element.varying && data is FieldDefinition) return null
                value = compileStr(stmt.left) ?: return null
                if (value.mayFallback) return null
            }
            // The old runtime compares numbers by value (compareTo of IntValue and DecimalValue), whatever the scales
            is NumberType -> {
                if (typeOrNull(stmt.left) !is NumberType) return null
                number = withBig { compileLong(stmt.left) } ?: return null
            }
            else -> return null
        }
        val charset = interpreter.getLocalizationContext().charset
        // The sequence the old runtime sees: of the type of the array expression (none on a DS array field)
        val ascend = ((if (right is ArrayAccessExpr) right.array else right).type() as? ArrayType)?.ascend
        if (right !is ArrayAccessExpr) return NativeLookup(stmt, data, value, number, null, null, charset, ascend)
        val index = compileInt(right.index) ?: return null
        // The index variable gets the index found (see lookUp): a native one is written here
        val indexTarget = (right.index as? DataRefExpr)?.let { positionTargetOf(it) ?: return null }
        return NativeLookup(stmt, data, value, number, index, indexTarget, charset, ascend)
    }

    /**
     * CLEAR of a variable: the old runtime assigns it *BLANKS, coerced to its type: zero for a number, *OFF for an
     * indicator variable, blanks over the whole length for a fixed-length string; a varying string, or an array of
     * them, gets length 0 (issue #892: see [emptyVaryingOf]).
     */
    private fun compileClear(stmt: ClearStmt): NativeStmt? {
        (stmt.value as? ArrayAccessExpr)?.let { return compileElementClear(it) }
        val ref = stmt.value as? DataRefExpr ?: return null
        if (ref.variable.referred?.type is RecordFormatType) return compileRecordFormatClear(ref)
        return compileBlanking(ref, stmt.position, clear = true) ?: compileOldClear(ref, stmt.position)
    }

    /**
     * CLEAR of a record format of the main program (see [RecordFormatClear]): the old runtime (ClearStmt, then the
     * assign of a record format) assigns *BLANKS to each field of the format, in its order, to the variable the symbol
     * table of the program finds by the field's name (prefixed or renamed: the format keeps the names of the program).
     * The fields that are standalone numbers, strings or indicators go straight into their slots ([movesDirectly]),
     * the others (a subfield of a data structure, a date) through the old runtime's assign, synchronized. Null in a
     * procedure, and when a field has no variable (the old runtime fails on it).
     */
    private fun compileRecordFormatClear(ref: DataRefExpr): NativeStmt? {
        if (scope != null || rootProcedure != null) return null
        val format = ref.variable.referred as? DataDefinition ?: return null
        val table = interpreter.getGlobalSymbolTable()
        val fields = format.fields.map { table.dataDefinitionByName(it.name) ?: return null }
        val direct = fields.filterTo(HashSet()) { movesDirectly(it) }
        val named = fields.filterNotTo(HashSet()) { it in direct }
        return RecordFormatClear(fields.toTypedArray(), named, direct).also {
            delegated += it
            if (repeatDepth > 0) repeatedDelegated += it
        }
    }

    /**
     * CLEAR of an element of an array the old runtime keeps (see [elementArrayOf]), as ClearStmt assigns it: an empty
     * varying string to an element of an array (or array field) of varying strings named by itself, else *BLANKS (the
     * blank value of the element's type: zero for a number), assigned as the old assign assigns an element (see
     * [NumberElementAssign]). Not with a call in the index.
     */
    private fun compileElementClear(target: ArrayAccessExpr): NativeStmt? {
        if (target.index.collectByType(FunctionCall::class.java).isNotEmpty()) return null
        val data = elementArrayOf(target.array) ?: aloneArrayOf(target.array) ?: return null
        val index = compileIndex(target.index) ?: return null
        val array = (target.array as? DataRefExpr)?.variable?.referred
        val element = data.type.element
        val varying = (array is DataDefinition || array is FieldDefinition) && element is StringType && element.varying
        val value = if (varying) FreshValue { StringValue("", varying = true) } else ConstantValue(BlanksValue)
        return NumberElementAssign(data, data.type, index, value, null)
    }

    /**
     * CLEAR of a scalar of the main program that only the old runtime holds (no slot: a variable a delegated statement
     * in a loop names, a date or a timestamp, one a statement defines): its own assignment of *BLANKS, or of an empty
     * varying string (see [emptyVaryingOf]), in the symbol table, as ClearStmt makes it (see [StructureClear]). Not a
     * structure, an array or a record format (whose fields the native runtime may hold), compiled elsewhere or left
     * to the old runtime.
     */
    private fun compileOldClear(
        ref: DataRefExpr,
        position: Position?,
    ): NativeStmt? {
        if (scope != null || rootProcedure != null) return null
        val data = programVariable(ref) ?: definedInMain(ref) ?: return null
        val type = data.type
        if (data.const || type is AbstractDataStructureType || type is ArrayType || type is RecordFormatType) return null
        if (slotIfAny(data) >= 0) return null
        return StructureClear(ref, BlanksRefExpr(position), emptyVaryingOf(data))
    }

    /**
     * *BLANKS assigned to [ref], as CLEAR and EVAL of *BLANKS assign it (InterpreterCore.assign of a BlanksRefExpr):
     * see [compileClear]. Arrays, and the zeros of the numeric subfields of a data structure, only for CLEAR ([clear]
     * set): EVAL assigns an array element by element, and blanks a data structure whole.
     */
    private fun compileBlanking(
        ref: DataRefExpr,
        position: Position?,
        clear: Boolean,
    ): NativeStmt? {
        slotOf(ref)?.let { return Clear(it) }
        // A big number (more than 18 digits, see BigVarExpr): the zero of the type, in its long
        withBig { slotOf(ref) }?.let { return BigClear(it) }
        booleanSlotOf(ref)?.let { return BooleanAssign(it, BooleanConst(false)) }
        val empty = if (clear) emptyVaryingOf(ref.variable.referred) else null
        if (clear) {
            (compileArrayClear(ref) ?: compileOldArrayClear(ref, position, empty) ?: compileLocalArrayClear(ref, empty))
                ?.let { return it }
        }
        compileStructureClear(position, ref, clear, empty)?.let { return it }
        val slot = anyStringSlotOf(ref) ?: return null
        val type = ref.variable.referred!!.type as StringType
        return StrClear(slot, type.varying, empty != null)
    }

    /**
     * The value CLEAR gives a varying string, or an array of them, of the program or of a data structure, as the old
     * ClearStmt gives it (emptyVaryingOf): length 0 (issue #892); null for any other variable, cleared with blanks.
     */
    private fun emptyVaryingOf(referred: AbstractDataDefinition?): (() -> Value)? {
        if (referred !is DataDefinition && referred !is FieldDefinition) return null
        val type = referred.type
        val element = (type as? ArrayType)?.element
        return when {
            type is StringType && type.varying -> ({ StringValue("", varying = true) })
            type is ArrayType && element is StringType && element.varying ->
                ({ createArrayValue(element, type.nElements) { StringValue("", varying = true) } })
            else -> null
        }
    }

    /**
     * CLEAR of a plain field of a data structure, or of a whole data structure without OCCURS, of the main program
     * (see [StructureClear]); CLEAR ([clear] set) of a whole one zeroes its numeric subfields too: by copying the
     * image of the cleared structure (see [compileImageClear]), else as the old runtime does it (see
     * [DataStructureClear]).
     */
    private fun compileStructureClear(
        position: Position?,
        ref: DataRefExpr,
        clear: Boolean,
        empty: (() -> Value)? = null,
    ): NativeStmt? {
        if (fieldOf(ref) != null) return StructureClear(ref, BlanksRefExpr(position), empty)
        if (clear) compileImageClear(ref)?.let { return it }
        if (scope != null) return null
        val data = ref.variable.referred as? DataDefinition ?: return null
        if (data.type !is DataStructureType || data.type is OccurableDataStructureType || data.const) return null
        if (data !in interpreter.getGlobalSymbolTable()) return null
        return if (clear) DataStructureClear(ref, BlanksRefExpr(position), data.fields) else StructureClear(ref, BlanksRefExpr(position))
    }

    /**
     * CLEAR of a whole data structure through the image of its cleared storage (see [clearedImage]): a structure of
     * the program, or one local to a native procedure (see [structureOf]), gets new storage holding the image (see
     * [ImageClear]); the current occurrence of a structure with OCCURS of the main program gets the image in its
     * storage (see [OccurrenceClear]). Null when the image cannot be computed here.
     */
    private fun compileImageClear(ref: DataRefExpr): NativeStmt? {
        structureOf(ref, local = true)?.let { ds ->
            val type = ds.type as DataStructureType
            val image = clearedImage(ds, type.size) ?: return null
            return ImageClear(ds, type, image, defaultBuilderKind(type, image.length), structureSlot(ds))
        }
        if (scope != null) return null
        val data = ref.variable.referred as? DataDefinition ?: return null
        val type = data.type as? OccurableDataStructureType ?: return null
        if (data.const || data !in interpreter.getGlobalSymbolTable()) return null
        return OccurrenceClear(data, clearedImage(data, type.dataStructureType.size) ?: return null)
    }

    /**
     * The characters a CLEAR leaves in the storage of [ds], of [size] characters, as the old ClearStmt leaves them:
     * blanks over the whole structure, then clearFields over its fields in their order (a varying field gets length
     * 0, issue #892; a number its zero; a fixed string or a character field after the first number blanks again),
     * so that of fields overlaying each other the one cleared last wins as in the old runtime. They depend on the
     * layout only, never on the current value, so they are computed once, by the old runtime's own code. Null for a
     * structure with an unlimited string field (held outside the storage) or when the old code fails (the old
     * runtime then raises the error at every CLEAR).
     */
    private fun clearedImage(
        ds: DataDefinition,
        size: Int,
    ): String? {
        if (ds.fields.any { it.type is UnlimitedStringType }) return null
        return try {
            val cleared = DataStructValue(" ".repeat(size))
            cleared.clearFields(ds.fields)
            val chars = CharArray(cleared.value.length)
            cleared.value.getChars(0, chars.size, chars, 0)
            String(chars)
        } catch (e: Exception) {
            null
        }
    }

    /**
     * CLEAR of a global array of fixed-length strings (see [StringArrayClear]); a field of a data structure, whose
     * value lives in the structure, or a constant, whose assignment fails, stays with the old runtime.
     */
    private fun compileArrayClear(ref: DataRefExpr): NativeStmt? {
        val data = ref.variable.referred as? DataDefinition ?: return null
        val type = data.type as? ArrayType ?: return null
        val element = type.element as? StringType ?: return null
        if (element.varying || data.const || data !in interpreter.getGlobalSymbolTable()) return null
        return StringArrayClear(data, element, type.numberOfElements(), " ".repeat(element.length))
    }

    /**
     * CLEAR of an array of the procedure being compiled, one it declares or an array parameter (see
     * [arrayParameterOf]): as ClearStmt assigns it, *BLANKS (an empty varying string for an array of varying strings,
     * see [emptyVaryingOf]) coerced to the array, a new array of blank (zero for numbers) elements, which replaces the
     * array in its slot (see [LocalArrayAssign]).
     */
    private fun compileLocalArrayClear(
        ref: DataRefExpr,
        empty: (() -> Value)?,
    ): NativeStmt? {
        val array = arrayParameterOf(ref) ?: return null
        return LocalArrayAssign(array, if (empty == null) ConstantValue(BlanksValue) else FreshValue(empty))
    }

    /**
     * CLEAR of another global array (of numbers, of varying strings...), or of an array field of
     * a data structure (see [oldArrayOf]), which the old runtime holds: its own assignment of blanks, which gives each
     * element the blank value of its type, in the bytes of the data structure for a field (see [StructureClear]).
     */
    private fun compileOldArrayClear(
        ref: DataRefExpr,
        position: Position?,
        empty: (() -> Value)?,
    ): NativeStmt? {
        val data = globalVariable(ref) ?: oldArrayOf(ref)?.takeIf { it is FieldDefinition } ?: return null
        if (data.type !is ArrayType || data.const) return null
        return StructureClear(ref, BlanksRefExpr(position), empty)
    }

    /** A comparison of two string expressions (see [StrCompareExpr]); null when one is not a string computed here. */
    private fun compareStrings(
        left: Expression,
        right: Expression,
        operator: Int,
    ): BoolExpr? {
        val l = compileStr(left) ?: return null
        val r = compileStr(right) ?: return null
        // A condition has no old path to hand itself to
        if (l.mayFallback || r.mayFallback) return null
        val buffer = if (l.stable) -1 else bufferCount++
        return StrCompareExpr(l, r, operator, interpreter.getLocalizationContext().charset, buffer)
    }

    /**
     * The slot of a standalone numeric variable whose scaled value fits a long; null for any other data. A variable of
     * more than 18 digits (a big one, see [BigVarExpr]) only where [allowBig] is set: in the statements that handle a
     * value that does not fit a long.
     */
    private fun slotOf(ref: DataRefExpr): Int? {
        val data = ref.variable.referred ?: return null
        val type = data.type as? NumberType ?: return null
        // A constant stays on the old runtime, which refuses assignments to it
        if (isExcluded(data) || data is FieldDefinition || (data.const && !isConstParameter(data))) return null
        if (type.numberOfDigits > LONG_DIGITS && (!allowBig || type.decimalDigits > LONG_DIGITS)) return null
        return slotFor(data)
    }

    /**
     * Whether [data] stays on the old runtime (see [excluded]). A local of the procedure being compiled only when it is
     * resized: the other excluded data are variables of the program that delegated statements name, which data
     * definitions equal by name, though a local of that name is another variable.
     */
    private fun isExcluded(data: AbstractDataDefinition) = if (scope?.canonical(data) != null) data in resized else data in excluded

    /** The decimal digits of a numeric variable; -1 marks a string one. */
    private fun scaleOf(data: AbstractDataDefinition) =
        when (val type = data.type) {
            is NumberType -> type.decimalDigits
            is BooleanType -> BOOLEAN_SCALE
            is DataStructureType -> STRUCTURE_SCALE
            // An array parameter of a native procedure: the array, in Frame.structures (see arrayParameterOf)
            is ArrayType -> STRUCTURE_SCALE
            else -> -1
        }

    /** The slot of an indicator variable (type N), held as 1 or 0, as [slotOf] for numbers. */
    private fun booleanSlotOf(ref: DataRefExpr): Int? {
        val data = ref.variable.referred ?: return null
        if (data.type !is BooleanType || isExcluded(data) || data is FieldDefinition || data.const) return null
        return slotFor(data)
    }

    /**
     * EVAL of an indicator variable: a condition, *ON, *OFF or another indicator variable. Into one of the main program
     * that the old runtime holds (a delegated statement in a loop names it): the BooleanValue of the condition, assigned
     * by the old runtime's own assign (see [OldAssign]).
     */
    private fun compileBooleanEval(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        val slot = booleanSlotOf(targetRef)
        if (slot == null) {
            if (scope != null) return null
            val data = programVariable(targetRef)?.takeIf { !it.const } ?: return null
            return OldAssign(stmt, data, -1, BooleanValueOf(compileBool(stmt.expression) ?: return null))
        }
        return BooleanAssign(slot, compileBool(stmt.expression) ?: return null)
    }

    /** EVAL of a condition into an indicator, *INxx or *IN(index), as the old runtime assigns it (see [IndicatorAssign]). */
    private fun compileIndicatorEval(
        stmt: EvalStmt,
        target: IndicatorExpr,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        val value = compileBool(stmt.expression) ?: return null
        val index = target.indexExpression?.let { compileInt(it) ?: return null }
        return IndicatorAssign(target.index, index, value)
    }

    /** The slot of a fixed-length string variable the native runtime can hold, as [slotOf] for numbers. */
    private fun stringSlotOf(ref: DataRefExpr): Int? {
        val data = ref.variable.referred ?: return null
        val type = data.type as? StringType ?: return null
        if (type.varying || isExcluded(data) || data is FieldDefinition || (data.const && !isConstParameter(data))) return null
        return slotFor(data)
    }

    /** The slot of a string variable, fixed-length or varying, the native runtime can hold. */
    private fun anyStringSlotOf(ref: DataRefExpr): Int? {
        val data = ref.variable.referred ?: return null
        if (data.type !is StringType || isExcluded(data) || data is FieldDefinition || (data.const && !isConstParameter(data))) {
            return null
        }
        return slotFor(data)
    }

    /**
     * %SIZE of a variable: the size of its type, fixed while the program runs, except for a string that `%LEN(X) = n`
     * resizes (one of [excluded]).
     */
    private fun compileSize(expr: SizeExpr): LongExpr? {
        val data = (expr.value as? DataRefExpr)?.variable?.referred ?: return null
        if (data.type is StringType && data in excluded) return null
        return ConstExpr(data.type.size.toLong(), 0, decimal = false)
    }

    /**
     * %LEN of a variable, as the old runtime gives it: for a number its digits; for a string the native runtime holds,
     * its declared length or, when varying, its current one. Of a numeric element or expression computed on the old
     * values (see [compileOldValue]): the value, for its errors, then the digits of its result (see [NumericLength]).
     */
    private fun compileLen(expr: LenExpr): LongExpr? {
        // %LEN of a numeric element or expression (issue #926): the old runtime computes the value, for its errors (an
        // index out of the array), then gives the digits of its result (numericLenOrNull, its own function)
        if (expr.value !is DataRefExpr) {
            val digits = expr.value.numericLenOrNull()
            if (digits != null) {
                val value = withBig { compileOldValue(expr.value) }?.takeIf { !it.mayFallback } ?: return null
                return NumericLength(value, digits.toLong())
            }
        }
        // %LEN of a string expression (%TRIM, a concatenation...): the length of its value, as the old runtime gives it
        if (expr.value !is DataRefExpr && expr.value !is ArrayAccessExpr) {
            return compileStr(expr.value)?.takeIf { !it.mayFallback }?.let { StrLength(it) }
        }
        // %LEN of an element of a string array: the length of the element the old runtime reads, its current one when
        // varying
        val access = expr.value as? ArrayAccessExpr
        if (access != null) {
            val data = readArrayOf(access.array) ?: return null
            val element = data.type.element as? StringType ?: return null
            val index = compileInt(access.index) ?: return null
            return ElementLength(ArrayElementExpr(data, index, access))
        }
        val ref = expr.value as DataRefExpr
        val data = ref.variable.referred ?: return null
        return when (val type = data.type) {
            is NumberType -> ConstExpr(type.numberOfDigits.toLong(), 0, decimal = false)
            is StringType -> {
                // One the old runtime holds (a field of a data structure, a variable a delegated statement names):
                // the length of the StringValue it reads, value.length(varying) being the length of its characters
                val slot = anyStringSlotOf(ref) ?: return compileStr(ref)?.takeIf { !it.mayFallback }?.let { StrLength(it) }
                if (type.varying) VaryingLength(slot) else ConstExpr(type.length.toLong(), 0, decimal = false)
            }
            // The length of the value the old runtime holds (value.value.length)
            is UnlimitedStringType -> unlimitedOperand(ref)?.let { StrLength(it) }
            else -> null
        }
    }

    /**
     * EVAL of a string variable: the value coerced to the variable, as the old runtime assigns it. [preset] is the value
     * computed instead of the expression of [stmt] (see [compileSubstEval]).
     */
    private fun compileStringEval(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
        preset: StrExpr? = null,
    ): NativeStmt? {
        if (stmt.operator == AssignmentOperator.PLUS_ASSIGNMENT && preset == null) {
            // `S += x` is, in the old runtime, the assignment of `S + x` (InternalInterpreter.assign): a varying S keeps
            // its trailing blanks there, as in a concatenation (issue #896)
            val plus = PlusExpr(targetRef, stmt.expression, targetRef.position)
            return compileStringEval(EvalStmt(targetRef, plus, flags = stmt.flags, position = stmt.position), targetRef)
        }
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        if (preset == null && isIndicatorFactor(stmt.expression)) return compileIndicatorIntoString(stmt, targetRef)
        if (preset == null && (stmt.expression is LowValExpr || stmt.expression is HiValExpr)) {
            return compileLowOrHighIntoString(stmt, targetRef)
        }
        if (preset == null && stmt.expression is LenExpr) compileLenIntoString(stmt, targetRef)?.let { return it }
        val target = anyStringSlotOf(targetRef) ?: return compileOldStringEval(stmt, targetRef, preset)
        val type = targetRef.variable.referred!!.type as StringType
        val expression = stmt.expression
        val value =
            if (preset != null) {
                preset
            } else if (expression is AllExpr) {
                // *ALL'x' into a fixed-length string: its characters repeated to the length of the variable, as the old
                // runtime coerces it
                val chars = expression.charsToRepeat.value
                if (type.varying || chars.isEmpty()) return null
                StrLiteral(chars.repeatWithMaxSize(type.length).toCharArray())
            } else if (integerConstantOf(expression) != null) {
                // An integer (a literal, %ELEM): the old runtime coerces its IntValue to the string of its digits,
                // varying as the variable (coerce of an IntValue, which does not cut it), then sets it, completed with
                // blanks when fixed: the same as a literal of the digits when they fit; more digits stay there
                val digits = integerConstantOf(expression)!!.toString()
                if (digits.length > type.length) return null
                StrLiteral(digits.toCharArray())
            } else {
                withUnlimitedReads(expression) { compileStr(expression) } ?: structureStr(expression, type) ?: return null
            }
        return StrAssign(stmt, target, type.varying, value, DelegatedStmt(stmt, null, blocks))
    }

    /**
     * *LOVAL or *HIVAL into a string of the main program, one a statement defines too: the old runtime's own assign of
     * LowValValue or HiValValue (coerce: x'00' or x'FFFF' in every position of the declared length, a varying string
     * included), the slot, if any, read again (see [OldAssign]).
     */
    private fun compileLowOrHighIntoString(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        if (scope != null || rootProcedure != null) return null
        val data = programVariable(targetRef) ?: definedInMain(targetRef) ?: return null
        if (data.const) return null
        val value = figurativeValueOf(stmt.expression) ?: return null
        return OldAssign(stmt, data, slotIfAny(data), value)
    }

    /**
     * %LEN into a string of the main program, one a statement defines too: its IntValue computed natively, then the old
     * runtime's own assign (coerce: the string of its digits, varying as the target, which set completes with blanks
     * when fixed), the slot, if any, read again (see [OldAssign]).
     */
    private fun compileLenIntoString(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        if (scope != null || rootProcedure != null) return null
        val data = programVariable(targetRef) ?: definedInMain(targetRef) ?: return null
        if (data.const) return null
        val length = withBig { compileLong(stmt.expression) } ?: return null
        return OldAssign(stmt, data, slotIfAny(data), NumberValueExpr(length))
    }

    /**
     * An indicator value (`*INxx`, `*ON`, `*OFF`, an indicator variable) into a string of the main program, one a
     * statement defines too (`$A = *ON`): its BooleanValue assigned as the old runtime assigns it (coerceBoolean: its
     * asString, "1" or "0", then set completes a fixed string with blanks), the slot, if any, read again (see
     * [OldAssign]).
     */
    private fun compileIndicatorIntoString(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        if (scope != null || rootProcedure != null) return null
        val data = programVariable(targetRef) ?: definedInMain(targetRef) ?: return null
        if (data.const) return null
        val value = compileBool(stmt.expression) ?: return null
        return OldAssign(stmt, data, slotIfAny(data), BooleanValueOf(value))
    }

    /**
     * `EVAL %SUBST(S:start:length) = value`: the old runtime (InternalInterpreter.assign of a SubstExpr) computes the
     * string S becomes (see [StrSubstTarget]), then assigns it to S as `EVAL S = string`. S is a string variable of the
     * procedure or of the program, a string field of a data structure (of the program, `DS.FIELD`, or of a local
     * structure named without it) or an element of an array of strings, assigned as an EVAL of a string into it is.
     * Not with procedure calls in the statement, which the old runtime would call in its own order, nor `+=`.
     */
    private fun compileSubstEval(
        stmt: EvalStmt,
        target: SubstExpr,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        if (stmt.collectByType(FunctionCall::class.java).isNotEmpty()) return null
        val value = compileStr(stmt.expression) ?: return null
        val inner = target.string
        val old = compileStr(inner) ?: return null
        val start = compileInt(target.start) ?: return null
        val length = target.length?.let { compileInt(it) ?: return null }
        val replaced = StrSubstTarget(value, old, start, length, bufferCount++, bufferCount++)
        return when (inner) {
            is ArrayAccessExpr -> compileStringElementEval(stmt, inner, replaced)
            is QualifiedAccessExpr -> {
                val (ds, field) = qualifiedOf(inner, local = true)?.takeIf { it.second.type is StringType } ?: return null
                structureStringStore(ds, field, replaced, unqualified = false)
            }
            is DataRefExpr -> {
                localFieldOf(inner)?.let { (ds, field) ->
                    return if (field.type is StringType) structureStringStore(ds, field, replaced, unqualified = true) else null
                }
                when (val referred = inner.variable.referred) {
                    is FieldDefinition -> {
                        if (!isPlainField(referred) || !isCharacters(referred.type) || replaced.mayFallback) return null
                        val ds = referred.parent as? DataDefinition ?: return null
                        fixedFieldStore(ds, referred, replaced, qualified = false) ?: FieldAssign(referred, StrValueExpr(replaced))
                    }
                    else -> if (referred?.type is StringType) compileStringEval(stmt, inner, replaced) else null
                }
            }
            else -> null
        }
    }

    /**
     * A string assigned to [field] of [ds], `DS.FIELD` or a field of a local structure named without it ([unqualified]),
     * as [compileStructureFieldEval] assigns one.
     */
    private fun structureStringStore(
        ds: DataDefinition,
        field: FieldDefinition,
        value: StrExpr,
        unqualified: Boolean,
    ): NativeStmt? {
        if (value.mayFallback) return null
        val slot = structureSlot(ds)
        return fixedFieldStore(ds, field, value, qualified = true, slot, unqualified)
            ?: QualifiedFieldAssign(ds, field, StrValueExpr(value), slot, unqualified)
    }

    /**
     * EVAL into a numeric variable of the program that the old runtime keeps (no slot: see [compileOldStringEval]
     * for strings), in the main program or in a procedure that does not hide it (see [programVariable]): the value computed natively, as the old runtime computes it, assigned through the old runtime's
     * assign, with its coercion and its errors (see [OldAssign]). `X = X + n` and `X += n` (n an integer literal) are
     * the old runtime's own increment (see [OldIncrement]); a division that is the whole expression is computed to the
     * decimals of the target, as the old runtime computes it (see [EvalDivExpr]); `+=`, `-=` and `*=` of anything else
     * are the sum, difference or product of the value the old runtime holds and the expression. The numbers the old
     * runtime holds are read there (see [compileWithOldNumbers]). Not a division inside a larger expression, which the
     * old runtime computes to 34 digits, nor `/=`.
     */
    private fun compileOldNumericEval(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        val expression = stmt.expression
        val increment =
            when {
                stmt.operator == AssignmentOperator.NORMAL_ASSIGNMENT &&
                    expression is PlusExpr &&
                    expression.left.render() == targetRef.render() &&
                    expression.right is IntLiteral ->
                    (expression.right as IntLiteral).value
                stmt.operator == AssignmentOperator.PLUS_ASSIGNMENT && expression is IntLiteral -> expression.value
                else -> null
            }
        val data = programOrAloneVariable(targetRef) ?: return null
        val type = data.type as? NumberType ?: return null
        if (data.const) return null
        if (increment != null) return OldIncrement(data, increment)
        val value =
            if (expression is DivExpr) {
                // after `+=`, `-=` and `*=` the old runtime divides with 34 digits: see compileDivisionEval
                if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
                val l = withBig { compileLong(expression.left) } ?: return null
                val r = withBig { compileLong(expression.right) } ?: return null
                EvalDivExpr(l, r, type.decimalDigits, stmt.flags.halfAdjust, expression.position)
            } else {
                if (expression is DivExpr || expression.collectByType(DivExpr::class.java).isNotEmpty()) return null
                withBig { compileWithOldNumbers(expression) } ?: return null
            }
        // `X op= v` is, in the old runtime, X = X op v (InternalInterpreter.assign): X read first, as it holds it
        val result =
            when (stmt.operator) {
                AssignmentOperator.NORMAL_ASSIGNMENT -> value
                else -> {
                    val target = withBig { oldNumberOf(targetRef) } ?: return null
                    when (stmt.operator) {
                        AssignmentOperator.PLUS_ASSIGNMENT -> AddExpr(target, value)
                        AssignmentOperator.MINUS_ASSIGNMENT -> SubExpr(target, value)
                        AssignmentOperator.MULT_ASSIGNMENT -> MulExpr.of(target, value) ?: return null
                        else -> return null
                    }
                }
            }
        return OldAssign(stmt, data, -1, NumberValueExpr(halfAdjusted(stmt, result, type.decimalDigits)))
    }

    /**
     * A numeric expression of an EVAL into a number the old runtime holds (see [compileOldNumericEval]) or of a
     * comparison (see [compare], [compileComparison]): as [compileLong] compiles it, with the numeric variables of the
     * main program that only the old runtime holds read there (see [oldNumberOf]) among the operands of its sums,
     * differences, products and negations. Its value is only assigned or compared, so the scale of the old values does
     * not show.
     */
    private fun compileWithOldNumbers(expr: Expression): LongExpr? =
        when (expr) {
            is PlusExpr -> compileWithOldNumbers(expr.left)?.let { l -> compileWithOldNumbers(expr.right)?.let { r -> AddExpr(l, r) } }
            is MinusExpr -> compileWithOldNumbers(expr.left)?.let { l -> compileWithOldNumbers(expr.right)?.let { r -> SubExpr(l, r) } }
            is MultExpr -> compileWithOldNumbers(expr.left)?.let { l -> compileWithOldNumbers(expr.right)?.let { r -> MulExpr.of(l, r) } }
            is NegationExpr -> compileWithOldNumbers(expr.value1)?.let { NegExpr(it) }
            is DataRefExpr -> compileLong(expr) ?: oldNumberOf(expr)?.also { oldNumbersRead++ }
            else -> compileLong(expr)
        }

    /**
     * A numeric variable of the program that only the old runtime holds (no slot), in the main program or in a procedure
     * that does not hide it (see [programVariable]), or one a statement of the main program defines (see [definedInMain]:
     * `XFOOT NU IND 5 0`), read from its symbol table as it reads a variable (see [FieldNumber]); null for a constant
     * and for one with more than 18 decimals.
     */
    private fun oldNumberOf(ref: DataRefExpr): LongExpr? {
        val data = programOrAloneVariable(ref) ?: definedInMain(ref) ?: return null
        val type = data.type as? NumberType ?: return null
        if (data.const || slotIfAny(data) >= 0) return null
        if (type.numberOfDigits > LONG_DIGITS && (!allowBig || type.decimalDigits > LONG_DIGITS)) return null
        return FieldNumber(data, type.decimalDigits)
    }

    /**
     * EVAL of a string variable of the program that the old runtime keeps (a long one, one a delegated statement
     * in a loop names...), in the main program or in a procedure that does not hide it (see [programVariable]): the characters computed natively, then assigned as the old runtime assigns them (see
     * [StrToField]).
     */
    private fun compileOldStringEval(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
        preset: StrExpr? = null,
    ): NativeStmt? {
        val data = programVariable(targetRef) ?: return null
        if (data.const) return null
        if (preset != null) return StrToField(stmt, targetRef, preset, DelegatedStmt(stmt, null, blocks))
        // *ALL'x': the old runtime's own assign, which repeats the characters to the variable (coerce), varying or not
        if (stmt.expression is AllExpr) return allValueOf(stmt)?.let { OldAssign(stmt, data, -1, it) }
        // An integer (a literal, %ELEM): the old runtime's own assign of its IntValue (coerced to the string of its
        // digits, see compileStringEval)
        integerConstantOf(stmt.expression)?.let { return OldAssign(stmt, data, -1, ConstantValue(IntValue(it))) }
        // %LEN: its IntValue computed natively, the same old assign
        if (stmt.expression is LenExpr) {
            withBig {
                compileLong(
                    stmt.expression,
                )
            }?.let { return OldAssign(stmt, data, -1, NumberValueExpr(it)) }
        }
        val value =
            withUnlimitedReads(stmt.expression) { compileStr(stmt.expression) } ?: structureStr(stmt.expression, data.type) ?: return null
        return StrToField(stmt, targetRef, value, DelegatedStmt(stmt, null, blocks))
    }

    /**
     * The value of `EVAL target = *ALL'x'`, as the old runtime evaluates it (AllValue of the characters), for its own
     * assign to repeat them to the target; null for another operator or no characters.
     */
    private fun allValueOf(stmt: EvalStmt): ValueExpr? {
        val all = stmt.expression as? AllExpr ?: return null
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        val chars = all.charsToRepeat.value
        if (chars.isEmpty()) return null
        return ConstantValue(AllValue(chars))
    }

    /**
     * The value of `EVAL target = *BLANKS` (or `*ZEROS`, `*HIVAL`, `*LOVAL`) as the old runtime evaluates it (BlanksValue
     * and the others, ExpressionEvaluation), for an assignment that coerces it to the target as the old one does; null
     * for another operator or another value.
     */
    private fun figurativeOf(stmt: EvalStmt): ValueExpr? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT || stmt.expression is AllExpr) return null
        return figurativeValueOf(stmt.expression)
    }

    /**
     * *BLANKS, *ZEROS, *HIVAL, *LOVAL and *ALL'x' (of at least one character) as the old runtime evaluates them
     * (BlanksValue and the others, AllValue of the characters, ExpressionEvaluation); null for anything else.
     */
    private fun figurativeValueOf(value: Expression): ValueExpr? =
        when (value) {
            is BlanksRefExpr -> ConstantValue(BlanksValue)
            is ZeroExpr -> ConstantValue(ZeroValue)
            is HiValExpr -> ConstantValue(HiValValue)
            is LowValExpr -> ConstantValue(LowValValue)
            is AllExpr ->
                value.charsToRepeat.value
                    .takeIf { it.isNotEmpty() }
                    ?.let { ConstantValue(AllValue(it)) }
            else -> null
        }

    /**
     * Z-ADD of a figurative constant (*ZEROS, *BLANKS, *HIVAL, *LOVAL, *ALL'x') into a number, a numeric field, an
     * element of a numeric array or `DS.FIELD`: the old zadd evaluates the constant, cuts it to the integer digits of
     * the target (truncatedToIntegerDigitsOf, which gives back anything but a number as it is) and assigns it, as EVAL
     * and MOVE assign it (see [compileFigurativeMove]). Null for anything else, compiled as any Z-ADD (see
     * [compileFixed]).
     */
    private fun compileFigurativeZAdd(stmt: ZAddStmt): NativeStmt? {
        val expression = stmt.expression as? FigurativeConstantRef ?: return null
        if (typeOrNull(stmt.target) !is NumberType) return null
        val figurative = figurativeValueOf(expression) ?: return null
        return compileFigurativeMove(stmt, stmt.target, false, figurative)
    }

    /**
     * Z-ADD of a number into a whole numeric array the old runtime keeps (see [oldArrayOf]: of the program, or an array
     * field of one of its structures without occurrences), as the old zadd does it: the value (truncatedToIntegerDigitsOf
     * keeps it as it is for an array), then the old assign, which coerces it to the array, every element getting it
     * (see [WholeArrayAssign]). The value may read the numbers the old runtime holds (see [compileWithOldNumbers]).
     */
    private fun compileWholeArrayZAdd(stmt: ZAddStmt): NativeStmt? {
        val target = stmt.target as? DataRefExpr ?: return null
        val type = target.variable.referred?.type as? ArrayType ?: return null
        if (type.element !is NumberType || stmt.expression is FigurativeConstantRef) return null
        val data = oldArrayOf(target) ?: occursArrayFieldOf(target) ?: return null
        val value = compileWithOldNumbers(stmt.expression) ?: return null
        return WholeArrayAssign(OldArray(data, null), NumberValueExpr(value), false)
    }

    /**
     * An array field of a data structure of the main program with occurrences (`DS1_FL1 2 0 DIM(3)` of a `DS1 DS
     * OCCURS(2)`), named by itself: the old assign of a number to it (InternalInterpreter.assign, set) writes the
     * current occurrence, every element getting the number. Only assigned so: the native runtime does not read it.
     */
    private fun occursArrayFieldOf(target: DataRefExpr): FieldDefinition? {
        if (scope != null || rootProcedure != null) return null
        val field = target.variable.referred as? FieldDefinition ?: return null
        if (field.declaredArrayInLine == null || field.type !is ArrayType) return null
        val container = field.parent as? DataDefinition ?: return null
        if (container.type !is OccurableDataStructureType || container.isArray()) return null
        return field.takeIf { container in interpreter.getGlobalSymbolTable() }
    }

    /**
     * Z-ADD with ZAddLegacyFlag into a number of the main program, one a statement defines too (`Z-ADD SRC RES 4 0`),
     * as the old zadd does it: the value as the old eval gives it (see [legacyZAddSourceOf]), its integer and decimal
     * digits cut apart to those of the target (legacyZAddValue, the old runtime's own function), then the old assign,
     * the slot of the target, if any, read again (see [OldAssign]).
     */
    private fun compileLegacyZAdd(stmt: ZAddStmt): NativeStmt? {
        if (scope != null || rootProcedure != null) return null
        val target = stmt.target as? DataRefExpr ?: return null
        val data = programVariable(target) ?: definedInMain(target) ?: return null
        val type = data.type as? NumberType ?: return null
        if (data.const) return null
        val source = legacyZAddSourceOf(stmt.expression) ?: return null
        return OldAssign(stmt, data, slotIfAny(data), LegacyZAddValue(source, type))
    }

    /**
     * The value of the factor of a legacy Z-ADD (see [compileLegacyZAdd]) as the old eval gives it, its kind and scale
     * included (legacyZAddValue cuts its text): a literal, a number of the program as its symbol table holds it (from
     * its slot, see [SlotValueOf], or from the symbol table, see [OldValue]), UDATE, UYEAR, UMONTH or UDAY as their
     * integer (zadd reads them by asInt). Null for anything else.
     */
    private fun legacyZAddSourceOf(expr: Expression): ValueExpr? =
        when (expr) {
            is IntLiteral -> ConstantValue(IntValue(expr.value))
            is RealLiteral -> ConstantValue(DecimalValue(expr.value))
            is UDateRefExpr, is UYearRefExpr, is UMonthRefExpr, is UDayRefExpr -> OldIntegerOf(expr)
            is DataRefExpr -> {
                val data = programVariable(expr) ?: definedInMain(expr)
                if (data == null || data.type !is NumberType) {
                    null
                } else {
                    val slot = slotIfAny(data)
                    if (slot >= 0) SlotValueOf(slot) else OldValue(data)
                }
            }
            else -> null
        }

    /**
     * A figurative [constant], as the old runtime evaluates it (see [figurativeValueOf]), assigned by EVAL, MOVE, MOVEL
     * or Z-ADD to [data], a number held in [slot]: InternalInterpreter.assign coerces it to the type (coerce: *HIVAL and
     * *LOVAL the largest and smallest value of the declared digits, or of the size of an integer; *ALL'x' the characters
     * repeated to the digits of the type; *ZEROS and *BLANKS the zero of the type), checks it
     * (canBeAssigned) and stores it coerced again (coerceForStore). The type is fixed, so the value is computed once
     * here, by the old runtime's own functions, and the statement only stores it in the slot as the slot would load it
     * (see [StoreConstant], Sync.loadValue). Null when the old code fails or refuses the value (the old runtime raises
     * its error at every execution) or when the value does not fit a long and the variable is not a big one.
     */
    private fun figurativeNumber(
        data: AbstractDataDefinition,
        slot: Int,
        constant: Value,
    ): NativeStmt? {
        val type = data.type as? NumberType ?: return null
        val stored =
            try {
                val coerced =
                    com.smeup.rpgparser.interpreter
                        .coerce(constant, type)
                if (!data.canBeAssigned(coerced)) return null
                if (coerced is IntValue && type.decimalDigits == 0) {
                    coerced
                } else {
                    com.smeup.rpgparser.interpreter
                        .coerce(coerced, type)
                }
            } catch (e: Exception) {
                return null
            } catch (e: NotImplementedError) {
                return null
            }
        val decimal = stored is DecimalValue
        val number =
            when (stored) {
                is IntValue -> BigDecimal.valueOf(stored.value)
                is DecimalValue -> stored.value
                else -> return null
            }.setScale(slotScale(slot), RoundingMode.DOWN)
        val unscaled = number.unscaledValue()
        val fits = unscaled.bitLength() < 64
        if (!isBigSlot(slot)) return if (fits) StoreConstant(slot, unscaled.toLong(), decimal, null, big = false) else null
        return StoreConstant(slot, if (fits) unscaled.toLong() else 0, decimal, if (fits) null else number, big = true)
    }

    /**
     * MOVE or MOVEL of a figurative constant, [figurative] as [figurativeValueOf] gives it: the old runtime assigns it
     * to the target as EVAL does, whatever the extender, but for a MOVE or MOVEL ([move]) a varying string, or a varying
     * element, gets the constant over its current length, which it keeps (movel.kt, figurativeConstantFor and
     * fillCurrentLength, jariko issue 1001; EVAL and Z-ADD fill the declared length). Into `DS.FIELD` (see [qualifiedOf]), a
     * field of a data structure or a number or string only the old runtime holds: through the old assignment. Into a
     * number or string of the program the native runtime holds (in a procedure, one it does not hide): assigned by the
     * old runtime, then its slot read again. In a procedure, into a number or string of its locals, which only its slot
     * holds: coerced, checked and stored as the old assign does. Into a number held in a slot (of the program or of a
     * procedure), the value the old assign stores, computed once (see [figurativeNumber]); when it cannot be computed
     * there, *ZEROS stays with the old runtime and the other constants go to its assign at every execution.
     */
    private fun compileFigurativeMove(
        stmt: Statement,
        target: AssignableExpression,
        zeros: Boolean,
        figurative: ValueExpr,
        move: Boolean = false,
    ): NativeStmt? {
        fun valueFor(
            type: com.smeup.rpgparser.interpreter.Type,
            current: () -> ValueExpr,
        ): ValueExpr = if (move && type is StringType && type.varying) FillCurrentLength(figurative, current()) else figurative
        if (target is QualifiedAccessExpr) {
            val (ds, field) = qualifiedOf(target) ?: return null
            return QualifiedFieldAssign(ds, field, valueFor(field.type) { QualifiedFieldValue(ds, field) })
        }
        // An element of an array the old runtime keeps: the constant (for a MOVE into a varying element,
        // fillCurrentLength of the element, read with its index first) assigned as InternalInterpreter.assign assigns
        // an element. An index with a call would be computed twice by the old runtime for a MOVE: left there
        if (target is ArrayAccessExpr) {
            if (target.index.collectByType(FunctionCall::class.java).isNotEmpty()) return null
            val data = elementArrayOf(target.array) ?: return null
            val type = data.type
            val index = compileIndex(target.index) ?: return null
            return NumberElementAssign(data, type, index, valueFor(type.element) { ArrayElementExpr(data, index, target) }, null)
        }
        // A whole array the old runtime keeps: the old assignment of the constant itself (not element by element), which
        // coerce makes an array of it for *BLANKS, *HIVAL and *LOVAL; *ZEROS and *ALL'x' are coerced to something that
        // is not an array, which breaks it: left to the old runtime
        if (target is DataRefExpr && typeOrNull(target) is ArrayType) {
            val constant = (figurative as? ConstantValue)?.constant
            if (constant !is BlanksValue && constant !is HiValValue && constant !is LowValValue) return null
            // MOVE: varying elements each get the constant over their current length (jariko issue 1001), left there
            if (move && ((typeOrNull(target) as ArrayType).element as? StringType)?.varying == true) return null
            return oldArrayOf(target)?.let { WholeArrayAssign(OldArray(it, null), figurative, false) }
        }
        // A whole data structure of the program: the old assignment of *BLANKS, *HIVAL or *LOVAL itself, which coerce
        // makes new storage of (MOVE and MOVEL of a figurative constant assign it as EVAL does). *ZEROS and *ALL'x' are
        // left there, as a structure local to a procedure, which its slot holds
        if (target is DataRefExpr && typeOrNull(target) is DataStructureType) {
            val constant = (figurative as? ConstantValue)?.constant
            if (constant !is BlanksValue && constant !is HiValValue && constant !is LowValValue) return null
            val ds = structureOf(target) ?: return null
            return OldAssign(stmt, ds, -1, figurative)
        }
        val ref = target as? DataRefExpr ?: return null
        (fieldOf(ref) ?: oldScalarOf(ref))?.let { data ->
            return OldAssign(stmt, data, -1, valueFor(data.type) { OldValue(data) })
        }
        val referred = ref.variable.referred
        val local = referred != null && scope?.canonical(referred) != null
        // A variable a statement of the main program defines (Z-ADD *ZEROS C 2 0), in its symbol table as the others
        val defined = (referred as? InStatementDataDefinition)?.takeIf { scope == null && it in interpreter.getGlobalSymbolTable() }
        val data = (if (local) referred else programVariable(ref) ?: defined) ?: return null
        if (data.const || (data.type !is NumberType && !isCharacters(data.type))) return null
        val slot = slotIfAny(data).takeIf { it >= 0 } ?: return null
        (figurative as? ConstantValue)?.let { figurativeNumber(data, slot, it.constant) }?.let { return it }
        if (zeros && data.type is NumberType) return null
        val value = valueFor(data.type) { SlotValueOf(slot) }
        return if (local) LocalAssign(data, slot, value) else OldAssign(stmt, data, slot, value)
    }

    /**
     * A string variable of the program that the old runtime keeps (see [compileOldStringEval]): read from its
     * symbol table, as a field of a data structure is (see [StrField]).
     */
    private fun oldStringOf(ref: DataRefExpr): StrExpr? {
        val data = programOrAloneVariable(ref) ?: return null
        if (data.type !is StringType) return null
        return StrField(data, bufferCount++)
    }

    /**
     * A whole data structure of the program (in the main program or in a procedure that does not hide it): one
     * without occurrences that is not an array, nor a constant; null for anything else.
     */
    private fun structureOf(
        expr: Expression,
        local: Boolean = false,
    ): DataDefinition? {
        val data =
            programVariable(expr)
                ?: (if (local) ((expr as? DataRefExpr)?.variable?.referred as? DataDefinition)?.let { localStructureOf(it) } else null)
                ?: return null
        return data.takeIf { it.type is DataStructureType && !it.isArray() && !it.const }
    }

    /**
     * A whole data structure (see [structureOf]) read as a string, as the old runtime reads it into a string (coerce,
     * or valueToString for MOVE and MOVEL): all the characters of its storage (see [StrStructure]).
     */
    private fun structureStr(
        expr: Expression,
        type: com.smeup.rpgparser.interpreter.Type?,
    ): StrExpr? = structureOf(expr, local = true)?.let { StrStructure(it, bufferCount++, type, structureSlot(it)) }

    /**
     * EVAL of a whole data structure of the program (see [structureOf]) with `=`. Of another one, or of a call of a
     * native procedure returning one, as the old runtime assigns it: the target gets a new copy of the source (issue
     * #978, see [StructureAlias]). Of a string expression:
     * assigned through the old runtime's assign
     * (see [StrToField]), which makes new storage of its characters, completed with blanks to the size of the
     * structure, or blank storage for a blank value (coerce).
     */
    private fun compileStructureEval(
        stmt: EvalStmt,
        targetRef: DataRefExpr,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        val target = structureOf(targetRef, local = true) ?: return null
        val targetSlot = structureSlot(target)
        val expression = stmt.expression
        structureOf(expression, local = true)?.let { return StructureAlias(target, it, targetSlot, structureSlot(it)) }
        // A call of a native procedure giving a data structure, as its RETURN gave it (see StructureReturn): copied too
        if (expression is FunctionCall) {
            val slot = callResults[expression] ?: return null
            val result = slots.keys[slot] as? DataDefinition ?: return null
            return if (result.type is DataStructureType) StructureAlias(target, result, targetSlot, slot) else null
        }
        // A concatenation or %CHAR has no type() of its own: the string compileStr gives
        val type = typeOrNull(expression)
        if (type != null && type !is StringType) return null
        val value = compileStr(expression) ?: return null
        if (targetSlot >= 0) return if (value.mayFallback) null else StrToLocalStructure(target, targetSlot, value)
        return StrToField(stmt, targetRef, value, DelegatedStmt(stmt, null, blocks))
    }

    /**
     * MOVE or MOVEL into a whole data structure of the program or of the procedure (see [structureOf]) of a string
     * variable or literal, or of another data structure: as the old runtime moves into a scalar (see [StructureMove]).
     * Of a number variable or literal, or of an unlimited string variable or field: the characters the old runtime moves
     * into a structure (getStringOfValueBaseOfTarget: toDataStructureValue of the type of the source, the zoned or
     * packed encoding of a number, its sign in the last digit, see [StorageChars]).
     */
    private fun compileStructureMove(
        stmt: Statement,
        ds: DataDefinition,
        value: Expression,
        extender: String?,
        left: Boolean,
    ): NativeStmt? {
        val source =
            when (val type = typeOrNull(value)) {
                is StringType ->
                    if (value is StringLiteral || value is DataRefExpr) compileStr(value)?.takeIf { !it.mayFallback } else null
                is DataStructureType -> structureStr(value, null)
                is NumberType ->
                    moveSourceOf(value)?.first?.let { StorageChars(it, type, bufferCount++) }
                is UnlimitedStringType ->
                    (value as? DataRefExpr)
                        ?.let { ref ->
                            (ref.variable.referred as? FieldDefinition)?.takeIf { isProgramField(it) }?.let { OldValue(it) }
                                ?: heldValueOf(ref)
                        }?.let { StorageChars(it, type, bufferCount++) }
                else -> null
            } ?: return null
        // A local structure always holds a DataStructValue: only one of the program is checked
        val sourceStructure = if (source is StrStructure && source.slot < 0) source.ds else null
        return StructureMove(
            ds,
            ds.type.size,
            source,
            sourceStructure,
            left,
            extender != null,
            bufferCount++,
            bufferCount++,
            structureSlot(ds),
        )
    }

    /**
     * MOVE ([left] false) or MOVEL of a string variable or literal into a fixed-length string variable. Factor 1
     * ([attributes], `*ISO` or `*JUL`) is read by the old runtime only when a date is moved (see [compileDateMove]).
     */
    private fun compileMove(
        stmt: Statement,
        target: AssignableExpression,
        value: Expression,
        extender: String?,
        left: Boolean,
        attributes: Expression? = null,
    ): NativeStmt? {
        // *ON or *OFF to an indicator variable: the old runtime assigns the figurative constant
        if ((value is OnRefExpr || value is OffRefExpr) && (target as? DataRefExpr)?.variable?.referred?.type is BooleanType) {
            return booleanSlotOf(target as DataRefExpr)?.let { BooleanAssign(it, BooleanConst(value is OnRefExpr)) }
        }
        // *ON or *OFF to an indicator, *INxx or *IN(index): assigned as EVAL assigns it (see IndicatorAssign)
        if ((value is OnRefExpr || value is OffRefExpr) && target is IndicatorExpr) {
            val index = target.indexExpression?.let { compileInt(it) ?: return null }
            return IndicatorAssign(target.index, index, BooleanConst(value is OnRefExpr))
        }
        // *ON or *OFF to a string: the old MOVE and MOVEL assign the BooleanValue as EVAL does (figurativeConstantFor),
        // whose coerce gives "1" or "0" and blanks, not moved over the target (see compileFigurativeMove). Into a number
        // the old runtime fails (coerce of a BooleanValue): left there
        if ((value is OnRefExpr || value is OffRefExpr) && typeOrNull(target) is StringType) {
            val figurative = ConstantValue(if (value is OnRefExpr) BooleanValue.TRUE else BooleanValue.FALSE)
            return compileFigurativeMove(stmt, target, false, figurative, move = true)
        }
        // *BLANKS, *ZEROS, *HIVAL, *LOVAL, *ALL'x': assigned as the old runtime assigns them (see compileFigurativeMove)
        if (value is FigurativeConstantRef) {
            return figurativeValueOf(value)?.let { compileFigurativeMove(stmt, target, value is ZeroExpr, it, move = true) }
        }
        if (target is DataRefExpr && target.variable.referred?.type is ArrayType) return compileArrayMove(target, value, extender, left)
        if (target is IndicatorExpr) return compileIndicatorMove(target, value, extender, left)
        if (isDateLike(typeOrNull(value)) ||
            isDateLike(typeOrNull(target))
        ) {
            return compileDateMove(stmt, target, value, extender, left, attributes)
        }
        if (extender == null) compileNumberMove(target, value, left)?.let { return it }
        if (target is QualifiedAccessExpr) return compileQualifiedMove(target, value, extender, left)
        if (target is ArrayAccessExpr) return compileElementMove(target, value, extender, left)
        (target as? DataRefExpr)
            ?.let {
                structureOf(
                    it,
                    local = true,
                )
            }?.let { return compileStructureMove(stmt, it, value, extender, left) }
        (target as? DataRefExpr)?.let { fieldOf(it) }?.let { return compileFieldMove(stmt, it, value, extender, left) }
        (target as? DataRefExpr)?.let { oldScalarOf(it) }?.let { return compileFieldMove(stmt, it, value, extender, left) }
        (target as? DataRefExpr)?.let { oldUnlimitedOf(it) }?.let { return compileFieldMove(stmt, it, value, extender, left) }
        val slot = (target as? DataRefExpr)?.let { stringSlotOf(it) }
        if (slot != null && (value is StringLiteral || value is DataRefExpr)) {
            (compileStr(value) ?: structureStr(value, null))?.let { return MoveString(it, slot, left, extender != null) }
        }
        return (target as? DataRefExpr)?.let { compileSlotMove(stmt, it, value, extender, left) }
    }

    /**
     * An element of an array the old runtime keeps (see [elementArrayOf], or of the program in a procedure the old
     * runtime runs, see [aloneArrayOf]), read as the old eval reads it (see [ArrayElementExpr]); not with calls.
     */
    private fun elementValueOf(expr: ArrayAccessExpr): ValueExpr? {
        if (hasCalls(expr)) return null
        val data = elementArrayOf(expr.array) ?: aloneArrayOf(expr.array) ?: return null
        val index = compileIndex(expr.index) ?: return null
        return ArrayElementExpr(data, index, expr)
    }

    /**
     * MOVE or MOVEL into an element of an array of numbers or strings the old runtime keeps (see [elementArrayOf], or
     * of the program in a procedure the old runtime runs, see [aloneArrayOf]), of a source [moveSourceOf] reads: as
     * movelFactorAsScalar and move do it into a scalar, the source, then the element (the array, then the index), the
     * characters moved over it (moveString), then the element assigned as InternalInterpreter.assign assigns it (see
     * [NumberElementAssign]: the array and the index read again). Not with calls, which could change the index.
     */
    private fun compileElementMove(
        target: ArrayAccessExpr,
        value: Expression,
        extender: String?,
        left: Boolean,
    ): NativeStmt? {
        if (hasCalls(target) || hasCalls(value)) return null
        val data = elementArrayOf(target.array) ?: aloneArrayOf(target.array) ?: return null
        val element = data.type.element
        if (element !is NumberType && !isCharacters(element)) return null
        val (source, sourceType) = moveSourceOf(value, element) ?: return null
        val index = compileIndex(target.index) ?: return null
        val moved = MovedValue(source, sourceType, ArrayElementExpr(data, index, target), element, left, extender != null)
        return NumberElementAssign(data, data.type, index, moved, null)
    }

    /**
     * MOVE or MOVEL into a whole array of numbers or strings of the program (see [oldArrayOf]), as movel.kt does it on
     * the array the old runtime holds: of an array, element by element up to the shorter of the two
     * (movelFactorAsArray); of a string or number variable or literal (see [moveSourceOf]), into every element of an
     * array that is not a field of a data structure (move and movelFactorAsScalar, which read it as a
     * ConcreteArrayValue). Each element gets what a MOVE or MOVEL of its value into a scalar gives (moveString), and
     * the array is assigned again as InternalInterpreter.assign assigns it.
     */
    private fun compileArrayMove(
        target: DataRefExpr,
        value: Expression,
        extender: String?,
        left: Boolean,
    ): NativeStmt? {
        val array = oldArrayOf(target) ?: return null
        val element = (array.type as ArrayType).element
        if (element !is NumberType && element !is StringType) return null
        val sourceType = typeOrNull(value) ?: return null
        if (sourceType is ArrayType) {
            val source = oldArrayOf(value) ?: return null
            if (sourceType.element !is NumberType && sourceType.element !is StringType) return null
            return ArrayIntoArrayMove(source, sourceType.element, array, element, left, extender != null)
        }
        if (array !is DataDefinition) return null
        val (source, type) = moveSourceOf(value) ?: return null
        if (type !is NumberType && type !is StringType) return null
        return ScalarIntoArrayMove(source, type, array, element, left, extender != null)
    }

    /**
     * MOVE or MOVEL of a variable (see [heldValueOf]) into `*INxx`, as movel.kt does it into an indicator: the value as
     * a string must be 0, 1 (as an integer, `01` too), a decimal from 0 to 1 (which gives 0) or blank (0), else the
     * statement fails; moveString of those characters over the indicator, then assigned as InternalInterpreter.assign
     * assigns an indicator (`1` turns it on, anything else off).
     */
    private fun compileIndicatorMove(
        target: IndicatorExpr,
        value: Expression,
        extender: String?,
        left: Boolean,
    ): NativeStmt? {
        if (target.indexExpression != null) return null
        val type = typeOrNull(value)
        if (type !is StringType && type !is NumberType) return null
        // An element of an array the old runtime keeps (JCODFISD `MOVE SN(XC) *IN57`): as the old eval gives it
        val source = heldValueOf(value) ?: (value as? ArrayAccessExpr)?.let { elementValueOf(it) } ?: return null
        return IndicatorMove(source, target.index, left, extender != null)
    }

    /**
     * MOVE or MOVEL into a number or a string (not unlimited) of the program the native runtime holds, in the main
     * program or in a procedure that does not hide it, of a source
     * [compileFieldMove] reads (a number with decimals, a number the old runtime holds, a string into a number...): as
     * into a field of a data structure, the current value read from its slot, the result assigned as the old runtime
     * assigns it, then read again into the slot. In a procedure, into a number or a string of its locals, which only
     * its slot holds: the result coerced, checked and stored there as the old runtime's assign does it.
     */
    private fun compileSlotMove(
        stmt: Statement,
        target: DataRefExpr,
        value: Expression,
        extender: String?,
        left: Boolean,
        attributes: Expression? = null,
    ): NativeStmt? {
        val local = target.variable.referred
        if (local != null && scope?.canonical(local) != null) {
            if (local.const || (local.type !is NumberType && !isCharacters(local.type))) return null
            val slot = slotIfAny(local).takeIf { it >= 0 } ?: return null
            return compileFieldMove(stmt, local, value, extender, left, slot, intoLocal = true, attributes = attributes)
        }
        val data = programVariable(target) ?: definedInMain(target) ?: return null
        if (data.const || (data.type !is NumberType && !isCharacters(data.type))) return null
        val slot = slotIfAny(data).takeIf { it >= 0 } ?: return null
        return compileFieldMove(stmt, data, value, extender, left, slot, attributes = attributes)
    }

    /**
     * A variable a statement of the main program defines (`Z-ADD *ZEROS C 2 0`, `MOVEL X Y 8`), which the old runtime
     * keeps in the symbol table of the program as the others.
     */
    private fun definedInMain(ref: DataRefExpr): InStatementDataDefinition? =
        (ref.variable.referred as? InStatementDataDefinition)?.takeIf { scope == null && it in interpreter.getGlobalSymbolTable() }

    /**
     * MOVE or MOVEL where the source or the target is a date or a timestamp of the program, as movel.kt does it (see
     * moveIntoDateOrTimestamp and getStringOfValueBaseOfTarget): into a date, of a date or a timestamp, or, for MOVE
     * only, of a number or a string (dateMovedInto: its digits in the format of Factor 1, [attributes], or of the
     * target); a date into a timestamp (its time kept, timeStampWithDateOf); a date into a string or a number of the
     * program, a field of a data structure or `DS.FIELD`, as a string is moved (see [moveSourceOf]: the characters of
     * the date in the format of Factor 1 or of the date, only its digits into a number, dateCharsToMove). Factor 1
     * other than `*ISO` and `*JUL`, a timestamp into a string or a number (the old runtime fails), MOVEL of a number
     * or a string into a date, whole arrays and structures stay on the old runtime.
     */
    private fun compileDateMove(
        stmt: Statement,
        target: AssignableExpression,
        value: Expression,
        extender: String?,
        left: Boolean,
        attributes: Expression?,
    ): NativeStmt? {
        if (attributes != null && attributes !is IsoFormatExpr && attributes !is JulFormatExpr) return null
        val sourceType = typeOrNull(value)
        if (target is QualifiedAccessExpr) {
            return if (sourceType is DateType) {
                compileQualifiedMove(
                    target,
                    value,
                    extender,
                    left,
                    attributes,
                )
            } else {
                null
            }
        }
        val ref = target as? DataRefExpr ?: return null
        val targetType = typeOrNull(ref)
        val data = if (isDateLike(targetType)) programVariable(ref) ?: definedInMain(ref) ?: return null else null
        val temporal = (value as? DataRefExpr)?.let { programVariable(it) }?.takeIf { isDateLike(it.type) }?.let { OldValue(it) }
        return when {
            data != null && targetType is DateType -> {
                val source =
                    when {
                        isDateLike(sourceType) -> temporal
                        left -> null
                        else -> moveSourceOf(value)?.first
                    } ?: return null
                DateIntoDateMove(data, slotIfAny(data), source, attributes, targetType.format)
            }
            data != null -> if (sourceType is DateType) temporal?.let { DateIntoTimeStampMove(data, slotIfAny(data), it) } else null
            sourceType !is DateType -> null
            else ->
                (fieldOf(ref) ?: oldScalarOf(ref))?.let { compileFieldMove(stmt, it, value, extender, left, attributes = attributes) }
                    ?: compileSlotMove(stmt, ref, value, extender, left, attributes)
        }
    }

    /**
     * A number or a string (not unlimited) of the program that only the old runtime holds (no slot), in the main program
     * or in a procedure that does not hide it (see [programVariable]): MOVE and MOVEL write and read it as they write
     * and read a field of a data structure (see [compileFieldMove]).
     */
    private fun oldScalarOf(ref: DataRefExpr): AbstractDataDefinition? {
        val data = programVariable(ref) ?: definedInMain(ref) ?: return null
        if (data.const || (data.type !is NumberType && !isCharacters(data.type))) return null
        return data.takeIf { slotIfAny(it) < 0 }
    }

    /**
     * An unlimited string of the program that only the old runtime holds (see [oldScalarOf]), a field of a data
     * structure of the program too (see [isProgramField]): MOVE and MOVEL give it the characters of the source (movel
     * and move of an UnlimitedStringType), assigned as the old runtime assigns them (see [FieldMove]).
     */
    private fun oldUnlimitedOf(ref: DataRefExpr): AbstractDataDefinition? {
        val field = ref.variable.referred as? FieldDefinition
        if (field != null) return field.takeIf { it.type is UnlimitedStringType && isProgramField(it) }
        val data = programVariable(ref) ?: definedInMain(ref) ?: return null
        if (data.const || data.type !is UnlimitedStringType) return null
        return data.takeIf { slotIfAny(it) < 0 }
    }

    /**
     * MOVE or MOVEL of a string or number variable or literal into a string or numeric field of a data structure, or
     * into a number or string of the main program that only the old runtime holds (see [FieldMove]). A number source
     * the old runtime holds is read as it reads it, its value as it is (whose scale the digits moved follow).
     */
    private fun compileFieldMove(
        stmt: Statement,
        field: AbstractDataDefinition,
        value: Expression,
        extender: String?,
        left: Boolean,
        slot: Int = -1,
        intoLocal: Boolean = false,
        attributes: Expression? = null,
    ): NativeStmt? {
        val (source, sourceType) = moveSourceOf(value, field.type, attributes) ?: return null
        return FieldMove(stmt, field, source, sourceType, left, extender != null, slot, intoLocal)
    }

    /**
     * The source of a MOVE or MOVEL that [compileFieldMove] and [compileQualifiedMove] read, with its type: a string or
     * number variable or literal, or, [into] a string or a number, a decimal literal. A number source the old runtime holds is read as it reads it, its value as it is
     * (whose scale the digits moved follow). A date of the program moved [into] a string or a number gives its
     * characters (see [DateChars]), in the format of Factor 1 ([attributes]) or of the date.
     */
    private fun moveSourceOf(
        value: Expression,
        into: com.smeup.rpgparser.interpreter.Type? = null,
        attributes: Expression? = null,
    ): Pair<ValueExpr, com.smeup.rpgparser.interpreter.Type>? {
        // A decimal literal into a string or a number: the DecimalValue the old eval gives, moved by the type of the
        // literal (valueToString: its digits); into an indicator the old runtime reads it otherwise
        if (value is RealLiteral) {
            if (into !is StringType && into !is CharacterType && into !is NumberType) return null
            return ConstantValue(DecimalValue(value.value)) to (typeOrNull(value) ?: return null)
        }
        // An element of an array the old runtime keeps, of numbers, strings or data structures (IBMI978C `MOVEL ARR(1)
        // X`): the element the old eval gives (see [ArrayElementExpr]), moved by its type (valueToString)
        if (value is ArrayAccessExpr) {
            val type = typeOrNull(value) ?: return null
            if (type !is NumberType && !isCharacters(type) && type !is DataStructureType) return null
            // A structure only into a string or a number, which read it as the old runtime does (valueToString)
            if (type is DataStructureType && (into == null || (!isCharacters(into) && into !is NumberType))) return null
            return elementValueOf(value)?.let { it to type }
        }
        if (value !is StringLiteral && value !is DataRefExpr && value !is IntLiteral) return null
        val sourceType = typeOrNull(value) ?: return null
        val source: ValueExpr =
            when (sourceType) {
                // In a procedure, compileStr does not read a string of the program the old runtime holds: read as is
                is StringType ->
                    compileStr(value)?.takeIf { !it.mayFallback }?.let { StrValueExpr(it) }
                        ?: (value as? DataRefExpr)?.let { oldScalarOf(it) }?.let { OldValue(it) }
                is NumberType ->
                    withBig { compileLong(value) }?.let { NumberValueExpr(it) }
                        ?: (value as? DataRefExpr)?.let { oldScalarOf(it) }?.let { OldValue(it) }
                // A whole data structure: valueToString gives its characters, as of a string
                is DataStructureType -> structureStr(value, null)?.let { StrValueExpr(it) }
                // An unlimited string of the program, a field of a structure too, into a field or a variable: the value
                // the old runtime holds
                is UnlimitedStringType ->
                    (value as? DataRefExpr)?.takeIf { into != null }?.let { ref ->
                        (ref.variable.referred as? FieldDefinition)?.takeIf { isProgramField(it) }?.let { OldValue(it) }
                            ?: heldValueOf(ref)
                    }
                is DateType ->
                    if (into is NumberType || into is StringType || into is CharacterType) {
                        (value as? DataRefExpr)?.let { programVariable(it) }?.let { DateChars(OldValue(it), attributes, into) }
                    } else {
                        null
                    }
                else -> null
            } ?: return null
        // the characters of a date are moved as they are (valueToString of a CharacterType)
        return source to if (sourceType is DateType) CharacterType(1) else sourceType
    }

    /**
     * MOVE or MOVEL into a numeric or string `DS.FIELD` (see [qualifiedOf]), of a source [moveSourceOf] reads: as the
     * old runtime moves into a scalar (see [QualifiedFieldMove]); into a varying field, over its current value as
     * DataStructValue.get reads it (its characters up to the last that is not a blank).
     */
    private fun compileQualifiedMove(
        target: QualifiedAccessExpr,
        value: Expression,
        extender: String?,
        left: Boolean,
        attributes: Expression? = null,
    ): NativeStmt? {
        val (ds, field) = qualifiedOf(target) ?: return null
        val (source, sourceType) = moveSourceOf(value, field.type, attributes) ?: return null
        return QualifiedFieldMove(ds, field, source, sourceType, left, extender != null)
    }

    /**
     * MOVE or MOVEL of an integer variable into an integer variable, at most [LONG_DIGITS] digits each: the digits of
     * the source written over the right (MOVE) or the left (MOVEL) digits of the target, as the old runtime does on
     * their zero-padded strings.
     */
    private fun compileNumberMove(
        target: AssignableExpression,
        value: Expression,
        left: Boolean,
    ): NativeStmt? {
        val targetType = ((target as? DataRefExpr)?.variable?.referred?.type as? NumberType) ?: return null
        val sourceType = ((value as? DataRefExpr)?.variable?.referred?.type as? NumberType) ?: return null
        if (targetType.decimalDigits != 0 || sourceType.decimalDigits != 0) return null
        if (targetType.numberOfDigits > LONG_DIGITS || sourceType.numberOfDigits > LONG_DIGITS) return null
        val source = slotOf(value) ?: return null
        val slot = slotOf(target) ?: return null
        return NumberMove(source, sourceType.numberOfDigits, slot, targetType.numberOfDigits, left)
    }

    /**
     * EVAL of an element of a global array of strings (see [compileStringElement]): fixed-length or varying, also of an
     * array field of a data structure (local to the procedure too, see [qualifiedArrayOf]). Its index may have decimals or read the numbers the old runtime holds
     * (see [compileIndex]): the old runtime reads its integer part.
     *
     * `ARR(I) += v` is, in the old runtime, the assignment of `ARR(I) + v` (InternalInterpreter.assign): the element
     * is read (index first), v added (a varying element keeps its trailing blanks, issue #896),
     * then the element is assigned, reading the index again, as the native runtime does. When v calls procedures,
     * which the native runtime calls first (see [compileCalls]), the element is read once before them, which raises
     * the old error of an index out of the array before any call, and the statement makes the steps of the old assign
     * ([StrElementAssign.strict]: a fallback would call them again); the procedures do not name the array or the index
     * (see [compileNative]). `-=` and the others fail in the old runtime on strings and stay there. [preset] is the
     * value computed instead of the expression of [stmt] (see [compileSubstEval]).
     */
    private fun compileStringElementEval(
        stmt: EvalStmt,
        target: ArrayAccessExpr,
        preset: StrExpr? = null,
    ): NativeStmt? {
        var calls = false
        val expression =
            when (stmt.operator) {
                AssignmentOperator.NORMAL_ASSIGNMENT -> stmt.expression
                AssignmentOperator.PLUS_ASSIGNMENT -> {
                    calls = stmt.expression.collectByType(FunctionCall::class.java).isNotEmpty()
                    PlusExpr(target, stmt.expression, target.position)
                }
                else -> return null
            }
        val data = elementArrayOf(target.array) ?: return null
        val element = data.type.element as? StringType ?: return null
        val index = compileIndex(target.index) ?: return null
        val value =
            if (preset != null) {
                preset
            } else if (expression is AllExpr) {
                // *ALL'x' into a fixed-length element: its characters repeated to the length of the element, as the old
                // runtime coerces it (a varying element stays there)
                allValueOf(stmt)
                    ?.takeIf {
                        !element.varying
                    }?.let {
                        StrLiteral(
                            expression.charsToRepeat.value
                                .repeatWithMaxSize(element.length)
                                .toCharArray(),
                        )
                    }
            } else {
                compileStr(expression)
            } ?: return null
        return StrElementAssign(
            stmt,
            data,
            index,
            element.length,
            element.varying,
            value,
            bufferCount++,
            scope != null || calls,
            DelegatedStmt(stmt, null, blocks),
            if (calls) ArrayElementExpr(data, index, target) else null,
        )
    }

    /**
     * `EVAL ARR(I) = *ON` (or `*OFF`) into an element of an indicator array, and an integer (a literal, %ELEM) into an
     * element of a string array: assigned as the old runtime assigns any element (the BooleanValue or the IntValue
     * coerced to the element: see [NumberElementAssign]).
     */
    private fun compileConstantIntoElement(
        stmt: EvalStmt,
        target: ArrayAccessExpr,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        if (stmt.collectByType(FunctionCall::class.java).isNotEmpty()) return null
        val data = elementArrayOf(target.array) ?: return null
        val expression = stmt.expression
        val value =
            when (data.type.element) {
                is BooleanType ->
                    when (expression) {
                        is OnRefExpr -> BooleanValue.TRUE
                        is OffRefExpr -> BooleanValue.FALSE
                        else -> return null
                    }
                is StringType -> IntValue(integerConstantOf(expression) ?: return null)
                else -> return null
            }
        val index = compileIndex(target.index) ?: return null
        return NumberElementAssign(data, data.type, index, ConstantValue(value), null)
    }

    /**
     * `EVAL ARR(I) = DS`, a whole data structure (see [structureOf]) into a string element: the old runtime evaluates
     * the structure to its value, does not copy it as for a structure target (copyDataStructure), and assigns it as any
     * element (InternalInterpreter.assign of an ArrayAccessExpr: the array, the index, then coerce of the structure, a
     * copy of its characters cut to the element and not completed with blanks, then setElement), as
     * [NumberElementAssign] does; into an element of an array of data structures (`ARR(1) = A`, ARR a structure with
     * DIM) the same steps, coerce giving the structure as it is to setElement. Not with calls in the statement, which
     * could change the structure before the coerce.
     */
    private fun compileStructureIntoElement(
        stmt: EvalStmt,
        target: ArrayAccessExpr,
    ): NativeStmt? {
        if (stmt.operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
        if (stmt.collectByType(FunctionCall::class.java).isNotEmpty()) return null
        val ds = structureOf(stmt.expression, local = true) ?: return null
        val data = elementArrayOf(target.array) ?: return null
        if (data.type.element !is StringType && data.type.element !is DataStructureType) return null
        val index = compileIndex(target.index) ?: return null
        return NumberElementAssign(data, data.type, index, StructureValue(ds, structureSlot(ds)), null)
    }

    /**
     * EVAL of an element of a numeric array of the old runtime: the value computed natively, then assigned as the old
     * runtime assigns it (its index and value may read the numbers the old runtime holds, see [compileIndex]). A
     * division that is the whole expression is computed to the decimals of the element, rounded by (H), as the old
     * runtime computes it (see [EvalDivExpr]); any other result is rounded by (H) too (see [halfAdjusted]). A division
     * after `+=`, `-=`, `*=` is left to [compileDivisionEval].
     *
     * `ARR(I) += v`, `-=` and `*=` are, in the old runtime, the assignment of `ARR(I) + v` and the others
     * (InternalInterpreter.assign): the element is read (index first, with its errors), then v, then the element is
     * assigned, reading the index again, as the native runtime does. When v calls procedures, which the native runtime
     * calls first (see [compileCalls]), the element is read once before them, which raises the old error of an index
     * out of the array before any call; the procedures do not name the array or the index (see [compileNative]), so
     * the element read again after them (for its scale) is the same.
     */
    private fun compileNumericElementEval(
        stmt: EvalStmt,
        target: ArrayAccessExpr,
    ): NativeStmt? {
        val operator = stmt.operator
        if (operator != AssignmentOperator.NORMAL_ASSIGNMENT) {
            if (operator != AssignmentOperator.PLUS_ASSIGNMENT &&
                operator != AssignmentOperator.MINUS_ASSIGNMENT &&
                operator != AssignmentOperator.MULT_ASSIGNMENT
            ) {
                return null
            }
        }
        // In a procedure the old runtime runs (compiled alone), an array of the program too, which its
        // FunctionInterpreter writes in the table of the program (see aloneArrayOf)
        val data = elementArrayOf(target.array) ?: aloneArrayOf(target.array) ?: return null
        val type = data.type
        val element = type.element as? NumberType ?: return null
        val index = compileIndex(target.index) ?: return null
        // The element read by `op=`, as the old runtime reads it, before the value
        val read = { withBig { compileNumberElement(target) } }
        // The numbers the old runtime holds are read there (see [compileWithOldNumbers]): the value is only assigned
        val expression = stmt.expression
        val value =
            if (expression is DivExpr) {
                // after `+=`, `-=` and `*=` the old runtime divides with 34 digits: see compileDivisionEval
                if (operator != AssignmentOperator.NORMAL_ASSIGNMENT) return null
                val l = withBig { compileLong(expression.left) ?: compileReadingOldNumbers(expression.left) } ?: return null
                val r = withBig { compileLong(expression.right) ?: compileReadingOldNumbers(expression.right) } ?: return null
                EvalDivExpr(l, r, element.decimalDigits, stmt.flags.halfAdjust, expression.position)
            } else {
                val v = withBig { compileLong(expression) ?: compileWithOldNumbers(expression) } ?: return null
                when (operator) {
                    AssignmentOperator.NORMAL_ASSIGNMENT -> v
                    AssignmentOperator.PLUS_ASSIGNMENT -> read()?.let { AddExpr(it, v) }
                    AssignmentOperator.MINUS_ASSIGNMENT -> read()?.let { SubExpr(it, v) }
                    else -> read()?.let { MulExpr.of(it, v) }
                }?.let { halfAdjusted(stmt, it, element.decimalDigits) } ?: return null
            }
        val calls = operator != AssignmentOperator.NORMAL_ASSIGNMENT && expression.collectByType(FunctionCall::class.java).isNotEmpty()
        val old = NumberElementAssign(data, type, index, NumberValueExpr(value), if (calls) ArrayElementExpr(data, index, target) else null)
        // a zoned or packed element of an array field gets the digits of a number that fits it written in place (see
        // StoredElementAssign)
        val field = data.data as? FieldDefinition ?: return old
        val stored = StoredNumber.ofElement(field)?.takeIf { value.scale == element.decimalDigits } ?: return old
        return StoredElementAssign(data, index, stored, field.stepSize, field.declaredArrayInLine!!, element.numberOfDigits, value, old)
    }

    /** A string expression; null when it is not one the native runtime computes. */
    private fun compileStr(expr: Expression): StrExpr? =
        when (expr) {
            is StringLiteral -> StrLiteral(expr.value.toCharArray())
            is DataRefExpr ->
                anyStringSlotOf(expr)?.let { slot ->
                    if ((expr.variable.referred!!.type as StringType).varying) StrVaryingVar(slot) else StrFixedVar(slot)
                } ?: fieldOf(expr)?.takeIf { isCharacters(it.type) }?.let { storedField(it.container, it, qualified = false, -1) }
                    ?: localFieldOf(expr)?.takeIf { it.second.type is StringType }?.let { (ds, field) ->
                        storedField(ds, field, qualified = true, structureSlot(ds), unqualified = true)
                    }
                    ?: oldStringOf(expr)
                    ?: localConstantOf(expr)?.let { compileStr(it) }
                    ?: unlimitedStr(expr)
            // Of a whole data structure too: the old runtime trims or cuts its asString (see structureOperand)
            is TrimExpr -> structureOperand(expr.value)?.let { StrTrim(it, left = true, right = true) }
            is TrimrExpr ->
                when (val chars = expr.charactersToTrim) {
                    null -> structureOperand(expr.value)?.let { StrTrim(it, left = false, right = true) }
                    else -> trimmedString(chars)?.let { c -> structureOperand(expr.value)?.let { StrTrimString(it, c, left = false) } }
                }
            is TrimlExpr ->
                when (val chars = expr.charactersToTrim) {
                    null -> structureOperand(expr.value)?.let { StrTrim(it, left = true, right = false) }
                    else -> trimmedString(chars)?.let { c -> structureOperand(expr.value)?.let { StrTrimString(it, c, left = true) } }
                }
            is SubstExpr -> {
                // The old runtime reads start and length as eval(...).asInt(): the numbers of the main program it holds
                // are read there too (see compileIndex)
                val string = structureOperand(expr.string)
                val start = compileInt(expr.start) ?: compileIndex(expr.start)
                val length = expr.length?.let { compileInt(it) ?: compileIndex(it) ?: return null }
                if (string == null || start == null) null else StrSubst(string, start, length, bufferCount++)
            }
            is PlusExpr -> {
                val left = compileStr(expr.left) ?: return structurePlus(expr)
                // An unlimited string on the left gives an UnlimitedStringValue, which plusValues adds only to strings:
                // the old runtime fails with an indicator or a data structure on the right
                val unlimitedLeft = unlimitedReads && isUnlimitedValued(expr.left)
                val right = compileStr(expr.right) ?: (if (unlimitedLeft) null else booleanString(expr.right))
                if (left == null) {
                    null
                } else if (unlimitedLeft && right == null) {
                    null
                } else if (right != null) {
                    StrConcat(left, right, bufferCount++)
                } else {
                    // A whole data structure on the right: plusValues adds the characters of its storage to a
                    // StringValue on the left (on the left the old runtime fails, see StrConcatStructure)
                    structureOf(expr.right, local = true)?.let { ds ->
                        StrConcatStructure(left, ds, structureSlot(ds), expr.position, bufferCount++)
                    }
                }
            }
            is EditcExpr -> withBig { compileEditc(expr) }?.let { StrOfValue(it, null, bufferCount++) }
            is EditwExpr -> compileEditw(expr)?.let { StrOfValue(it, null, bufferCount++) }
            is CharExpr -> compileChar(expr)
            is TranslateExpr -> compileTranslate(expr)
            is ReplaceExpr -> compileReplace(expr)
            is ArrayAccessExpr -> compileStringElement(expr)
            // a varying field too: the old DataStructValue.get gives its characters, as long as the length stored
            // before them (issue #971), which QualifiedFieldValue reads as it is
            is QualifiedAccessExpr ->
                qualifiedOf(expr, local = true)
                    ?.takeIf { isCharacters(it.second.type) }
                    ?.let { (ds, field) -> storedField(ds, field, qualified = true, structureSlot(ds)) }
            // The string its procedure returned, as it is; not an indicator (see compileBool)
            is FunctionCall -> callResults[expr]?.takeIf { slotScale(it) == -1 }?.let { StrVaryingVar(it) }
            else -> null
        }

    /**
     * `DS + x`, a whole data structure of the program on the left (see [structureOf]) and a string or another whole
     * structure on the right: the values the old runtime holds added by plusValues, which has no case for a
     * DataStructValue on the left and fails as in the old runtime (see [PlusOfValues]).
     */
    private fun structurePlus(expr: PlusExpr): StrExpr? {
        val ds = structureOf(expr.left, local = true) ?: return null
        val right =
            structureOf(expr.right, local = true)?.let { StructureValue(it, structureSlot(it)) }
                ?: compileStr(expr.right)?.takeIf { !it.mayFallback }?.let { StrValueExpr(it) }
                ?: return null
        return StrOfValue(PlusOfValues(StructureValue(ds, structureSlot(ds)), right, expr.position), null, bufferCount++)
    }

    /**
     * The string operand of %TRIM, %TRIMR, %TRIML and %SUBST: a string expression, or a whole data structure (see
     * [structureOf]), which the old runtime reads by asString (evalAsString, eval of SubstExpr): all the characters of
     * its storage, or the asString of another value it holds (see [StrStructure]).
     */
    private fun structureOperand(expr: Expression): StrExpr? = compileStr(expr) ?: structureStr(expr, null) ?: occurrencesStr(expr)

    /**
     * A whole data structure with occurrences of the program read as a string: the asString of the
     * OccurableDataStructValue the old runtime holds (evalAsString), the characters of its current occurrence.
     */
    private fun occurrencesStr(expr: Expression): StrExpr? {
        if (expr !is DataRefExpr) return null
        val data = programVariable(expr)?.takeIf { it.type is OccurableDataStructureType && !it.const } ?: return null
        return StrStructure(data, bufferCount++, null)
    }

    /**
     * The characters to trim of %TRIML and %TRIMR, a literal that is not empty: the old runtime removes them as a whole
     * string, not as a set of characters (see [StrTrimString]); an empty one makes it loop for ever.
     */
    private fun trimmedString(expr: Expression): CharArray? = (expr as? StringLiteral)?.value?.takeIf { it.isNotEmpty() }?.toCharArray()

    /**
     * An indicator (*INxx, *IN(index), an indicator variable, *ON or *OFF) on the right of a concatenation: plusValues
     * adds to a StringValue on the left the characters of BooleanValue.asString, "1" or "0", not varying (see
     * [StrOfBoolean]). Only on the right: the old runtime fails on a value that is not a string on the left.
     */
    private fun booleanString(expr: Expression): StrExpr? {
        val value =
            when (expr) {
                is IndicatorExpr -> compileIndicator(expr)
                is OnRefExpr -> BooleanConst(true)
                is OffRefExpr -> BooleanConst(false)
                is DataRefExpr -> booleanSlotOf(expr)?.let { BooleanVar(it) } ?: booleanFieldValue(expr)?.let { BooleanOfValue(it) }
                is QualifiedAccessExpr -> booleanFieldValue(expr)?.let { BooleanOfValue(it) }
                else -> null
            } ?: return null
        return StrOfBoolean(value)
    }

    /**
     * An indicator field (type N, not an array) of a data structure of the program, named alone or as `DS.FIELD` (a
     * structure that is not an array, with occurrences too): its value as the old runtime reads it, a BooleanValue
     * decoded from the storage of the structure (getVar of the field, or the field of the structure named, in its
     * current occurrence: see [QualifiedFieldValue]). A structure declared LIKEDS(X) INZ has storage of its own, its
     * fields at their defaults ('0' for an indicator), not at the INZ of the fields of X.
     */
    private fun booleanFieldValue(expr: Expression): ValueExpr? =
        when (expr) {
            is DataRefExpr -> {
                val field = expr.variable.referred as? FieldDefinition
                if (field == null || !isBooleanField(field) || !isProgramField(field)) null else OldValue(field)
            }
            is QualifiedAccessExpr -> {
                val named = (expr.container as? DataRefExpr)?.variable?.referred as? DataDefinition
                val ds = named?.let { programVariable(it) }
                val field = expr.field.referred
                if (ds == null || field == null || !isBooleanField(field) || ds.isArray()) {
                    null
                } else if (ds.type !is DataStructureType && ds.type !is OccurableDataStructureType) {
                    null
                } else {
                    QualifiedFieldValue(ds, field)
                }
            }
            else -> null
        }

    private fun isBooleanField(field: FieldDefinition) = field.type is BooleanType && field.declaredArrayInLine == null

    /**
     * An element of a global array of strings, or of an array field of a data structure (see [elementArrayOf]):
     * fixed-length, or varying (then the value keeps the varying flag of the element the old runtime reads, which a
     * concatenation reads). Arrays stay in the old runtime, which alone writes them: the element is read from there.
     */
    private fun compileStringElement(expr: ArrayAccessExpr): StrExpr? {
        val data = readArrayOf(expr.array) ?: return null
        val element = data.type.element as? StringType ?: return null
        val index = compileIndex(expr.index) ?: return null
        val old = StrOfValue(ArrayElementExpr(data, index, expr), null, bufferCount++, keepVarying = element.varying)
        // a fixed-length element of an array field copied from the storage of its structure (see StrStoredElement), of
        // its current occurrence for a structure with occurrences
        val field = data.data as? FieldDefinition ?: return old
        if (element.varying || field.declaredArrayInLine == null) return old
        val size = field.elementSize()
        if (size != element.length) return old
        return StrStoredElement(data, index, field.startOffset, size, field.stepSize, field.declaredArrayInLine!!, bufferCount++, old)
    }

    /**
     * A string field of a data structure read as the old runtime reads it: a fixed-length one (see [isFixedField])
     * copied from the storage of its structure (see [StrStoredField]); any other through the old runtime, `DS.FIELD`
     * ([qualified]) through the structure named (in [slot] when local to a procedure), a plain field through the
     * symbol table.
     */
    private fun storedField(
        ds: DataDefinition,
        field: FieldDefinition,
        qualified: Boolean,
        slot: Int,
        unqualified: Boolean = false,
    ): StrExpr {
        val old =
            if (qualified) {
                StrOfValue(QualifiedFieldValue(ds, field, slot, unqualified), null, bufferCount++)
            } else {
                StrField(field, bufferCount++)
            }
        if (!isFixedField(field)) return old
        return StrStoredField(ds, field.startOffset, field.size, qualified, slot, bufferCount++, old)
    }

    /**
     * An element of a numeric array kept by the old runtime, read as it reads one (see [NumberElement]); one of more
     * than 18 digits only where [allowBig] is set, as for variables.
     */
    private fun compileNumberElement(expr: ArrayAccessExpr): LongExpr? {
        // In a procedure the old runtime runs (compiled alone), an array of the program too, read in the table of the
        // program as its FunctionInterpreter reads it (see aloneArrayOf)
        val data = elementArrayOf(expr.array) ?: aloneArrayOf(expr.array) ?: return null
        val type = data.type.element as? NumberType ?: return null
        if (type.numberOfDigits > LONG_DIGITS && (!allowBig || type.decimalDigits > LONG_DIGITS)) return null
        val index = compileIndex(expr.index) ?: return null
        val old = NumberElement(ArrayElementExpr(data, index, expr), type.decimalDigits)
        // a zoned or packed element of an array field decoded in place (see StoredElementNumber)
        val field = data.data as? FieldDefinition ?: return old
        val stored = StoredNumber.ofElement(field) ?: return old
        return StoredElementNumber(data, index, stored, field.stepSize, field.declaredArrayInLine!!, type.integer, old)
    }

    /**
     * The array an element access [expr] reads, kept by the old runtime: one [oldArrayOf] gives, or an array field of
     * a data structure named by `DS.FIELD`, global or local to the procedure (see [qualifiedArrayOf]).
     */
    private fun elementArrayOf(expr: Expression): OldArray? = arrayParameterOf(expr) ?: wholeArrayOf(expr)

    /**
     * The whole array [expr] names, as a statement on all its elements (EVAL, SORTA, %SUBARR) reads and writes it: one
     * [oldArrayOf] gives, or the array field `DS.FIELD` (see [qualifiedArrayOf]) of a data structure of the program or
     * local to the procedure.
     */
    private fun wholeArrayOf(expr: Expression): OldArray? {
        oldArrayOf(expr)?.let { return OldArray(it, null) }
        val (ds, field) = (expr as? QualifiedAccessExpr)?.let { qualifiedArrayOf(it) } ?: return null
        return OldArray(field, ds, dsSlot = structureSlot(ds))
    }

    /**
     * The array an element read [expr] reads: one [elementArrayOf] gives, or, in the main program, an array field of a
     * global data structure with occurrences (see [occursArrayFieldOf]), read from the symbol table as the old eval
     * reads it: the array of the current occurrence (SymbolTable.getLocal). Only to read an element: one assigned
     * there goes through the structure (see [compileWholeArrayZAdd]).
     */
    private fun readArrayOf(expr: Expression): OldArray? =
        elementArrayOf(expr) ?: (expr as? DataRefExpr)?.let { occursArrayFieldOf(it) }?.let { OldArray(it, null) }

    /**
     * An array of the program read in a procedure the old runtime runs (compiled alone, see [isProgramDataOfAlone]): an
     * array, an array field of a structure without occurrences, or the array field `DS.FIELD` names. Its
     * FunctionInterpreter reads it in the table of the program, by the visibility of the data (of the structure for a
     * field), as [OldArray] reads it there.
     */
    private fun aloneArrayOf(expr: Expression): OldArray? {
        if (rootProcedure == null) return null
        if (expr is QualifiedAccessExpr) {
            val ds = (expr.container as? DataRefExpr)?.variable?.referred as? DataDefinition ?: return null
            if (!isProgramDataOfAlone(ds)) return null
            if ((ds.type !is DataStructureType && ds.type !is OccurableDataStructureType) || ds.isArray()) return null
            val field = expr.field.referred ?: return null
            if (field.declaredArrayInLine == null || field.type !is ArrayType) return null
            return OldArray(field, ds)
        }
        val data = (expr as? DataRefExpr)?.variable?.referred ?: return null
        if (data.type !is ArrayType) return null
        return when (data) {
            is DataDefinition -> if (isProgramDataOfAlone(data)) OldArray(data, null) else null
            is FieldDefinition -> {
                val container = data.parent as? DataDefinition ?: return null
                if (data.declaredArrayInLine == null || container.type is OccurableDataStructureType || container.isArray()) return null
                if (isProgramDataOfAlone(container)) OldArray(data, null) else null
            }
            else -> null
        }
    }

    /**
     * The data structure and the array field `DS.FIELD` names (`QD.COD` of `QD.COD(J)`), in the main program or in a
     * procedure: a global data structure that is not an array (in a procedure, one it does not hide by data of its own
     * of that name), with or without occurrences, and a field declared with DIM. The old runtime reads the array from
     * the data structure named (ExpressionEvaluator.eval(QualifiedAccessExpr), its current occurrence), for an element
     * read and for an element assigned alike. In a procedure, also a data structure local to it (see
     * [localStructureOf]), which the old runtime reads from the procedure's symbol table the same way.
     */
    private fun qualifiedArrayOf(expr: QualifiedAccessExpr): Pair<DataDefinition, FieldDefinition>? {
        val named = (expr.container as? DataRefExpr)?.variable?.referred as? DataDefinition ?: return null
        val ds = programVariable(named) ?: localStructureOf(named) ?: return null
        if ((ds.type !is DataStructureType && ds.type !is OccurableDataStructureType) || ds.isArray()) return null
        val field = expr.field.referred ?: return null
        if (field.declaredArrayInLine == null || field.type !is ArrayType) return null
        return ds to field
    }

    /**
     * The array [expr] names, kept by the old runtime: a global array, or an array field of a global data structure
     * that has no occurrences (in the main program or in a procedure), which the old runtime reads and writes in the
     * data structure. Not an array a procedure declares, which has no storage here, even when it has the name of a
     * global one.
     */
    private fun oldArrayOf(expr: Expression): AbstractDataDefinition? {
        val data = (expr as? DataRefExpr)?.variable?.referred ?: return null
        if (data.type !is ArrayType) return null
        return when (data) {
            is DataDefinition -> programVariable(data)
            is FieldDefinition -> {
                if (data.declaredArrayInLine == null) return null
                val container = data.parent as? DataDefinition ?: return null
                if (container.type is OccurableDataStructureType || container.isArray()) return null
                // In a procedure, not a field of a structure it declares (or one hidden by its own data of that name)
                if (scope?.canonical(data) != null || scope?.canonical(container) != null) return null
                data.takeIf { container in interpreter.getGlobalSymbolTable() }
            }
            else -> null
        }
    }

    /**
     * %ERROR in the procedure being compiled: the one of the running call, off when it starts, which only its CALL(E)
     * (see [ProcedureCaller]), OPEN(E) and CLOSE(E) (see [ErrorOfProcedure]) set.
     */
    private fun errorOfProcedure(): BoolExpr? {
        val slot = scope?.procedure?.errorSlot ?: return null
        return if (slot < 0) null else BooleanVar(slot)
    }

    /** Whether [expr] is an indicator value %CHAR represents: a status, its NOT, *ON, *OFF or an indicator variable. */
    private fun isIndicatorValue(expr: Expression): Boolean =
        when (expr) {
            is NotExpr -> isIndicatorValue(expr.base)
            is FoundExpr, is EofExpr, is EqualExpr, is ErrorExpr, is OpenExpr, is OnRefExpr, is OffRefExpr -> true
            is DataRefExpr -> expr.variable.referred?.type is BooleanType
            else -> false
        }

    /**
     * %CHAR of a numeric variable, array element or integer: the representation the old runtime gives it. Not of other
     * expressions, whose representation follows the scale of the value the old runtime computes.
     */
    private fun compileChar(expr: CharExpr): StrExpr? {
        val operand = expr.value
        // An indicator: its BooleanValue, represented as the old runtime represents it
        if (operand is IndicatorExpr) return compileIndicator(operand)?.let { StrOfValue(BooleanValueOf(it), expr.format, bufferCount++) }
        // A status (%FOUND, %EOF...), its NOT, *ON, *OFF or an indicator variable: the BooleanValue the old runtime
        // evaluates, represented as it represents it ("1" or "0")
        if (isIndicatorValue(operand)) return compileBool(operand)?.let { StrOfValue(BooleanValueOf(it), expr.format, bufferCount++) }
        // A call of a native procedure: the value its RETURN gave, which the old runtime represents as it is
        if (operand is FunctionCall) return callResultValue(operand)?.let { StrOfValue(it, expr.format, bufferCount++) }
        // %XFOOT: the DecimalValue xfoot gives, represented as the old runtime represents it
        if (operand is XFootExpr) {
            return (
                compileXFootOf(
                    operand,
                ) as? XFootOf
            )?.let { StrOfValue(XFootValue(it), expr.format, bufferCount++) }
        }
        // A built-in function the old runtime computes as an IntValue: its digits
        if (isIntegerFunction(operand)) {
            val value = compileLong(operand)?.takeIf { it.scale == 0 } ?: return null
            return StrOfValue(NumberValueExpr(value), expr.format, bufferCount++)
        }
        val type = typeOrNull(operand)
        // A string: its characters, no longer varying (a StringValue of them)
        if (type is StringType) return compileStr(operand)?.let { NotVarying(it) }
        // A numeric DS.FIELD: the value read from the data structure named, represented as the old runtime represents it
        if (operand is QualifiedAccessExpr) {
            val (ds, field) = qualifiedOf(operand, local = true) ?: return null
            if (field.type !is NumberType) return null
            return StrOfValue(QualifiedFieldValue(ds, field, structureSlot(ds)), expr.format, bufferCount++)
        }
        // A sum, difference, product, negation, %ABS or %DEC: computed with the scale the old runtime gives its value
        // (%ABS, see OldAbs; %DEC with the decimals asked for, see compileOldDec)
        if (operand is PlusExpr ||
            operand is MinusExpr ||
            operand is MultExpr ||
            operand is NegationExpr ||
            operand is AbsExpr ||
            operand is DecNumericExpr
        ) {
            val value = withBig { compileOldScaled(operand)?.let { NumberValueExpr(it) } ?: compileOldValue(operand) } ?: return null
            return StrOfValue(value, expr.format, bufferCount++)
        }
        // %DEC of a date, a time or a timestamp, and %SQRT: the DecimalValue the old runtime gives, of the BigDecimal it
        // computes (see DecOfTime, SqrtOf), represented as it represents it
        if (operand is DecTimeExpr || operand is SqrtExpr) {
            val value = compileLong(operand) ?: return null
            return StrOfValue(DecimalOfBig(value), expr.format, bufferCount++)
        }
        // A division: computed on the old values, written with 10 decimals as the old runtime writes it
        if (operand is DivExpr) {
            val value = withBig { compileOldValue(operand) } ?: return null
            return StrOfValue(CharOfDivision(value, expr.format), null, bufferCount++)
        }
        if (operand !is DataRefExpr && operand !is IntLiteral && operand !is ArrayAccessExpr) return null
        // A timestamp or a date (stringRepresentation in the format asked for, as the old CharExpr gives it), or a number
        // variable that only the old runtime holds: its value as the old runtime reads it
        if (operand is DataRefExpr && (type is NumberType || type is TimeStampType || type is DateType)) {
            val value: ValueExpr =
                (if (type is NumberType) withBig { compileLong(operand) }?.let { NumberValueExpr(it) } else null)
                    ?: oldDisplayValue(operand)
                    ?: return null
            return StrOfValue(value, expr.format, bufferCount++)
        }
        if (type !is NumberType) return null
        if (operand is ArrayAccessExpr) {
            // The element as the old runtime reads it: its scale is not always the one of its type (a blank zoned
            // element gives 0), and the representation follows it
            val data = readArrayOf(operand.array) ?: return null
            if (data.type.element !is NumberType) return null
            val index = compileIndex(operand.index) ?: return null
            return StrOfValue(ArrayElementExpr(data, index, operand), expr.format, bufferCount++)
        }
        val value = withBig { compileLong(operand) } ?: return null
        return StrOfValue(NumberValueExpr(value), expr.format, bufferCount++)
    }

    /**
     * A numeric expression whose value the old runtime computes with the scale the native one gives it, as %CHAR
     * represents it: sums, differences, products (BigDecimal keeps the larger scale of the operands, or adds them) and
     * negations of numeric variables (data structure fields included), literals that are not written with an exponent
     * and built-in functions the old runtime computes as an IntValue; %XFOOT (xfoot gives the decimals of the elements)
     * and elements without decimals of an array the procedure declares (IntValue, coerced at every store into the
     * array the call made). Not another array element, whose old value may have another scale (a blank zoned element
     * gives 0: see [compileOldValue]), a division (%CHAR writes it with 10 decimals) nor a procedure call.
     * With [calls] (for the RETURN of a procedure, see [compileReturn]), a call of a native procedure too, whose RETURN
     * statements give the scale the old runtime gives them (see [oldScaledCall]).
     */
    private fun compileOldScaled(
        expr: Expression,
        calls: Boolean = false,
    ): LongExpr? =
        when (expr) {
            is PlusExpr -> compileOldScaled(expr.left, calls)?.let { l -> compileOldScaled(expr.right, calls)?.let { r -> AddExpr(l, r) } }
            is MinusExpr -> compileOldScaled(expr.left, calls)?.let { l -> compileOldScaled(expr.right, calls)?.let { r -> SubExpr(l, r) } }
            is MultExpr ->
                compileOldScaled(expr.left, calls)?.let { l ->
                    compileOldScaled(expr.right, calls)?.let { r -> MulExpr.of(l, r) }
                }
            is NegationExpr -> compileOldScaled(expr.value1, calls)?.let { NegExpr(it) }
            is IntLiteral, is DataRefExpr -> compileLong(expr)
            is QualifiedAccessExpr -> compileQualifiedNumber(expr)
            is RealLiteral -> if (expr.value.scale() >= 0) compileLong(expr) else null
            is FunctionCall -> if (calls && oldScaledCall(expr)) compileLong(expr) else null
            is XFootExpr -> compileXFootOf(expr)
            is ArrayAccessExpr -> if (isOwnIntegerArray(expr.array)) compileLong(expr) else null
            else -> if (isIntegerFunction(expr)) compileLong(expr)?.takeIf { it.scale == 0 } else null
        }

    /**
     * Whether [expr] names an array of numbers without decimals the procedure being compiled declares (see
     * [isLocalArray]), not a parameter: its elements are IntValue in the old runtime.
     */
    private fun isOwnIntegerArray(expr: Expression): Boolean {
        val array = arrayParameterOf(expr) ?: return false
        if (scope!!.procedure.parameters.any { it === array.data || it.name == array.data.name }) return false
        return (array.type.element as? NumberType)?.decimalDigits == 0
    }

    /**
     * Whether [call], whose steps run before the statement (see [compileCall]), gives a number of the scale the old
     * runtime gives it: its procedure is complete and all its numeric RETURN statements give that scale (see
     * [NativeProcedure.returnsOldScaled]), or it is the procedure being compiled (a recursive call), whose RETURN
     * statements compiled so far do: if a later one does not, the procedure does not either.
     */
    private fun oldScaledCall(call: FunctionCall): Boolean {
        val slot = callResults[call] ?: return false
        if (slotScale(slot) < 0) return false
        val procedure = procedureFor(call.function.name) ?: return false
        return procedure.returnsOldScaled && (procedure.complete || procedure === scope?.procedure)
    }

    /**
     * A sum, difference, product or negation with array elements among its operands, computed on the values of the old
     * runtime as it computes them (an element keeps the scale of its old value, a blank zoned element gives 0): the
     * operands are those of [compileOldScaled], numeric elements of arrays the old runtime holds and numeric variables
     * of the program only the old runtime holds (see [oldNumberValue]) and calls of native procedures (see
     * [callResultValue]). Divisions too, which the old runtime computes with MathContext.DECIMAL128 there, and %ABS
     * of any of them (see [OldAbs]).
     */
    private fun compileOldValue(expr: Expression): ValueExpr? =
        when (expr) {
            is PlusExpr -> compileOldValue(expr.left)?.let { l -> compileOldValue(expr.right)?.let { r -> OldArithmetic(expr, l, r) } }
            is MinusExpr -> compileOldValue(expr.left)?.let { l -> compileOldValue(expr.right)?.let { r -> OldArithmetic(expr, l, r) } }
            is MultExpr -> compileOldValue(expr.left)?.let { l -> compileOldValue(expr.right)?.let { r -> OldArithmetic(expr, l, r) } }
            is NegationExpr -> compileOldValue(expr.value1)?.let { OldNegation(it) }
            is DivExpr -> compileOldValue(expr.left)?.let { l -> compileOldValue(expr.right)?.let { r -> OldDivision(expr, l, r) } }
            // %ABS on the decimal value, as the old runtime computes it (issue #956)
            is AbsExpr -> compileOldValue(expr.value)?.let { OldAbs(it) }
            is DecNumericExpr -> compileOldDec(expr)?.let { NumberValueExpr(it) }
            is ArrayAccessExpr -> {
                val data = elementArrayOf(expr.array) ?: aloneArrayOf(expr.array)
                if (data != null && data.type.element is NumberType) {
                    compileIndex(expr.index)?.let { ArrayElementExpr(data, it, expr) }
                } else {
                    null
                }
            }
            is DataRefExpr -> compileOldScaled(expr)?.let { NumberValueExpr(it) } ?: oldNumberValue(expr)
            // A call of a native procedure: the number its RETURN computed, as the old runtime gives it (not coerced)
            is FunctionCall -> callResults[expr]?.takeIf { slotScale(it) >= 0 }?.let { callResultValue(expr) }
            else -> compileOldScaled(expr)?.let { NumberValueExpr(it) }
        }

    /**
     * A numeric variable of the program that only the old runtime holds (no slot), in the main program or in a
     * procedure that does not hide it (see [programVariable]), or in a procedure the old runtime runs (see
     * [isProgramDataOfAlone]): its value as the old runtime reads it, whose scale the value of an expression computed
     * on it follows (see [compileOldValue]).
     */
    private fun oldNumberValue(ref: DataRefExpr): ValueExpr? {
        val data = programOrAloneVariable(ref) ?: return null
        if (data.type !is NumberType || data.const || slotIfAny(data) >= 0) return null
        return OldValue(data)
    }

    /**
     * %DEC, with the value the old runtime gives it (ExpressionEvaluation.eval(DecNumericExpr)): the decimals asked
     * for (issue #963), of a string (see [compileDecOfString]) or of a number (see [compileDecOfNumber]).
     */
    private fun compileOldDec(expr: DecNumericExpr): LongExpr? = compileDecOfString(expr) ?: compileDecOfNumber(expr)

    /** Whether the old runtime computes [expr], a built-in function, as an IntValue. */
    private fun isIntegerFunction(expr: Expression) =
        when (expr) {
            is LenExpr, is ScanExpr, is LookupExpr, is RemExpr, is DivFunctionExpr -> true
            is LookupGtExpr, is LookupGeExpr, is LookupLtExpr, is LookupLeExpr -> true
            is NumberOfElementsExpr, is SizeExpr, is CheckExpr, is IntExpr, is InthExpr -> true
            // %PARMS: the count as an IntValue (Int.asValue)
            is ParmsExpr -> true
            else -> false
        }

    /** A string variable or literal, as a source of characters. */
    private fun charsOf(expr: Expression): CharSource? =
        when (expr) {
            is StringLiteral -> LiteralChars(expr.value.toCharArray())
            is DataRefExpr -> stringSlotOf(expr)?.let { VarChars(it) }
            else -> null
        }

    /** CAT, as the old runtime runs it (factor 1 keeps its trailing blanks unless a number of blanks is given). */
    private fun compileCat(stmt: CatStmt): NativeStmt? {
        val target = (stmt.target as? DataRefExpr)?.let { stringSlotOf(it) } ?: return null
        val left = stmt.left?.let { charsOf(it) ?: return null }
        val right = charsOf(stmt.right) ?: return null
        val blanks =
            when (val b = stmt.blanksInBetween) {
                null -> -1
                is IntLiteral -> b.value.takeIf { it in 0..Int.MAX_VALUE }?.toInt() ?: return null
                else -> {
                    // A number of blanks in a variable or an expression: read at every run as the old runtime reads it
                    // (eval(blanks).asInt(), see compileIntPart); a count that " ".repeat refuses (negative, or beyond
                    // an Int) hands the statement to the old runtime before anything changes, which fails there
                    val count = compileIntPart(b) ?: return null
                    if (scope != null) return null
                    return NativeCat(left, right, target, -1, stmt.operationExtender != null, count, DelegatedStmt(stmt, null, blocks))
                }
            }
        return NativeCat(left, right, target, blanks, stmt.operationExtender != null)
    }

    private fun slotScale(slot: Int) = scaleOf(slots.keys[slot])

    /** The slot of an integer variable (no decimals), as loop indexes need. */
    private fun intSlotOf(ref: DataRefExpr): Int? = slotOf(ref)?.takeIf { slotScale(it) == 0 }

    /**
     * The value of an EVAL into a number the native runtime holds that reads numbers of the program only the old
     * runtime holds (see [compileWithOldNumbers]), as of an EVAL into one the old runtime holds (see
     * [compileOldNumericEval]): the value is only assigned, so the scale of the old values does not show. Not with a
     * division, which the old runtime computes to 34 digits inside a larger expression.
     */
    private fun compileReadingOldNumbers(expr: Expression): LongExpr? {
        if (expr is DivExpr || expr.collectByType(DivExpr::class.java).isNotEmpty()) return null
        val before = oldNumbersRead
        return compileWithOldNumbers(expr).also { oldNumbersRead = before }
    }

    /** An expression without decimals, as loop limits need. */
    private fun compileInt(expr: Expression): LongExpr? = compileLong(expr)?.takeIf { it.scale == 0 }

    /**
     * A number the old runtime reads as eval(expr).asInt(): an index of an array element (read with [intOf]) or a
     * limit of a DO (see [compileIntPart]). As [compileLong] compiles it, else with the numbers of the main program the
     * old runtime holds read there (see [compileWithOldNumbers]): only its integer part is read, so the scale of the
     * value one holds does not show (nor counts as read for a comparison, whose operand it is not).
     */
    private fun compileIndex(expr: Expression): LongExpr? {
        compileLong(expr)?.let { return it }
        val before = oldNumbersRead
        return compileWithOldNumbers(expr).also { oldNumbersRead = before }
    }

    /**
     * A limit of a DO, which the old runtime reads as eval(limit).asInt() (DoStmt.execute, optimizedIntExpression):
     * the integer part of a number with decimals (see [IntPartOf]), of one the old runtime holds too (see [compileIndex]).
     */
    private fun compileIntPart(expr: Expression): LongExpr? = compileInt(expr) ?: compileIndex(expr)?.let { IntPartOf(it) }
}

// Expressions

/** True when the old runtime computes on IntValue: both operands are integers (long arithmetic). */
private fun integers(
    l: LongExpr,
    r: LongExpr,
    f: Frame,
) = !l.isDecimal(f) && !r.isDecimal(f)

/** %LEN of a numeric element or expression, as the old runtime gives it: the value computed, then [digits]. */
private class NumericLength(
    val value: ValueExpr,
    val digits: Long,
) : LongExpr(0) {
    override fun eval(f: Frame): Long {
        value.value(f)
        return digits
    }

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/** The length of the value of a string expression. */
private class StrLength(
    val value: StrExpr,
) : LongExpr(0) {
    override fun eval(f: Frame): Long {
        value.eval(f)
        return (f.viewTo - f.viewFrom).toLong()
    }

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/**
 * %CHECK, as the old runtime computes it: the position of the first character of the base, from [start], that is not
 * in the set (trailing blanks of fixed-length strings included), 0 when there is none. The start, the set and the base
 * are computed in this order; a start below 1 searches from the first character, except a negative one, with which
 * the old runtime reads the base out of its bounds and fails as reading this array there fails.
 */
private class CheckOf(
    val set: StrExpr,
    val base: StrExpr,
    val start: LongExpr?,
) : LongExpr(0) {
    private var chars = CharArray(16)

    override fun eval(f: Frame): Long = check(f, start?.eval(f))

    override fun isDecimal(f: Frame) = false

    // The start is an integer the old runtime reads with asInt: its long
    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(check(f, start?.big(f)?.toLong()))

    private fun check(
        f: Frame,
        startValue: Long?,
    ): Long {
        var first = startValue?.toInt() ?: 0
        if (first > 0) first -= 1
        set.eval(f)
        // Copied: computing the base may reuse the buffer the set is in
        val n = f.viewTo - f.viewFrom
        if (chars.size < n) chars = CharArray(n)
        System.arraycopy(f.viewArray, f.viewFrom, chars, 0, n)
        base.eval(f)
        val array = f.viewArray
        val from = f.viewFrom
        val to = f.viewTo
        if (first < 0) CharArray(to - from)[first]
        if (first >= to - from) return 0
        var i = from + first
        while (i < to) {
            val c = array[i]
            var found = false
            for (k in 0 until n) {
                if (chars[k] == c) {
                    found = true
                    break
                }
            }
            if (!found) return (i - from + 1).toLong()
            i++
        }
        return 0
    }
}

/** %REPLACE: replaceString, the function the old runtime computes it with, on the two strings. */
private class ReplaceOf(
    val replacement: StrExpr,
    val source: StrExpr,
    val start: LongExpr?,
    val length: LongExpr?,
    val maxLength: Int,
    val varying: Boolean,
) : StrExpr() {
    override fun eval(f: Frame) {
        replacement.eval(f)
        val r = String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom)
        source.eval(f)
        val s = String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom)
        val first = start?.valueAt(f, 0)?.toInt()
        val n = if (first == null) null else length?.valueAt(f, 0)?.toInt()
        val out = replaceString(r, s, first, n, maxLength).toCharArray()
        f.view(out, 0, out.size, out.size, varying)
    }
}

/** The length of a string element read as the old runtime reads it (see [ArrayElementExpr]): an integer. */
private class ElementLength(
    val element: ArrayElementExpr,
) : LongExpr(0) {
    override fun eval(f: Frame) = (element.value(f) as StringValue).value.length.toLong()

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/** The current length of the varying string in [slot]: an integer. */
private class VaryingLength(
    val slot: Int,
) : LongExpr(0) {
    override fun eval(f: Frame) = f.lens[slot].toLong()

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

private class ConstExpr(
    val value: Long,
    scale: Int,
    val decimal: Boolean,
) : LongExpr(scale) {
    override fun eval(f: Frame) = value

    override fun isDecimal(f: Frame) = decimal

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(value, scale)
}

private class VarExpr(
    val slot: Int,
    scale: Int,
) : LongExpr(scale) {
    override fun eval(f: Frame) = f.longs[slot]

    override fun isDecimal(f: Frame) = f.decimal[slot]

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(f.longs[slot], scale)
}

/** EVAL addition: exact, an integer result beyond a long being a DecimalValue (see big). */
private class AddExpr(
    val l: LongExpr,
    val r: LongExpr,
) : LongExpr(maxOf(l.scale, r.scale)) {
    override fun eval(f: Frame) = Math.addExact(rescale(l.eval(f), l.scale, scale), rescale(r.eval(f), r.scale, scale))

    override fun isDecimal(f: Frame) = l.isDecimal(f) || r.isDecimal(f)

    // Exact: an integer result beyond a long is a DecimalValue, as IntValue computes it
    override fun big(f: Frame): BigDecimal = l.big(f).add(r.big(f))
}

private class SubExpr(
    val l: LongExpr,
    val r: LongExpr,
) : LongExpr(maxOf(l.scale, r.scale)) {
    override fun eval(f: Frame) = Math.subtractExact(rescale(l.eval(f), l.scale, scale), rescale(r.eval(f), r.scale, scale))

    override fun isDecimal(f: Frame) = l.isDecimal(f) || r.isDecimal(f)

    // Exact: an integer result beyond a long is a DecimalValue, as IntValue computes it
    override fun big(f: Frame): BigDecimal = l.big(f).subtract(r.big(f))
}

private class MulExpr private constructor(
    val l: LongExpr,
    val r: LongExpr,
) : LongExpr(l.scale + r.scale) {
    override fun eval(f: Frame) = Math.multiplyExact(l.eval(f), r.eval(f))

    override fun isDecimal(f: Frame) = l.isDecimal(f) || r.isDecimal(f)

    // Exact: an integer result beyond a long is a DecimalValue, as IntValue computes it
    override fun big(f: Frame): BigDecimal = l.big(f).multiply(r.big(f))

    companion object {
        /** The product, null when its scale does not fit a long. */
        fun of(
            l: LongExpr,
            r: LongExpr,
        ): LongExpr? = if (l.scale + r.scale > 18) null else MulExpr(l, r)
    }
}

/**
 * %REM and %DIV: the integer remainder or quotient of the operands truncated to integers, an IntValue; by zero both
 * paths fail as the old runtime does.
 */
private class IntDivExpr(
    val l: LongExpr,
    val r: LongExpr,
    val remainder: Boolean,
) : LongExpr(0) {
    override fun eval(f: Frame): Long = compute(rescale(l.eval(f), l.scale, 0), rescale(r.eval(f), r.scale, 0))

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(compute(l.big(f).toLong(), r.big(f).toLong()))

    private fun compute(
        n: Long,
        m: Long,
    ) = if (remainder) n % m else n / m
}

/**
 * EVAL(H) of [value], which has more decimals than [scale]: rounded half up (away from zero) to [scale], as the old
 * runtime rounds a decimal result (BigDecimal.setScale with HALF_UP, issue #934).
 */
private class HalfAdjustExpr(
    val value: LongExpr,
    scale: Int,
) : LongExpr(scale) {
    private val drop = value.scale - scale

    override fun eval(f: Frame): Long {
        // beyond a long: the reference path rounds the BigDecimal
        if (drop >= TEN_POWERS.size) throw ArithmeticException()
        val v = value.eval(f)
        val divisor = TEN_POWERS[drop]
        val q = v / divisor
        val rem = abs(v % divisor)
        return if (rem >= divisor - rem) (if (v < 0) q - 1 else q + 1) else q
    }

    override fun isDecimal(f: Frame) = value.isDecimal(f)

    override fun big(f: Frame): BigDecimal = value.big(f).setScale(scale, RoundingMode.HALF_UP)
}

/** EVAL(H) of a value computed as the old runtime computes it: a decimal one rounded half up to [decimals] (issue #934). */
private class HalfAdjustedValue(
    val value: ValueExpr,
    val decimals: Int,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        val v = value.value(f)
        return if (v is DecimalValue) DecimalValue(v.value.setScale(decimals, RoundingMode.HALF_UP)) else v
    }

    override val mayFallback: Boolean
        get() = value.mayFallback
}

/**
 * A division that is the whole expression of an EVAL: computed to the decimals of the target, rounded half up with
 * EVAL(H) and else truncated; always a DecimalValue.
 */
private class EvalDivExpr(
    val l: LongExpr,
    val r: LongExpr,
    scale: Int,
    val halfUp: Boolean,
    val position: com.strumenta.kolasu.model.Position?,
) : LongExpr(scale) {
    override fun eval(f: Frame): Long {
        val a = l.eval(f)
        val b = r.eval(f)
        // By zero: the reference path raises the error of the old runtime
        if (b == 0L) throw ArithmeticException()
        // a / 10^la divided by b / 10^lb, scaled by 10^scale: a * 10^(lb + scale - la) / b
        val e = r.scale + scale - l.scale
        val n = if (e >= 0) Math.multiplyExact(a, TEN_POWERS[e]) else a
        val d = if (e >= 0) b else Math.multiplyExact(b, TEN_POWERS[-e])
        val q = n / d
        if (!halfUp) return q
        val rem = n % d
        // Half up: away from zero when the remainder is at least half the divisor
        return if (Math.abs(rem) >= Math.abs(d) - Math.abs(rem)) q + (if ((n < 0) == (d < 0)) 1 else -1) else q
    }

    override fun isDecimal(f: Frame) = true

    override fun big(f: Frame): BigDecimal {
        val a = l.big(f)
        val b = r.big(f)
        if (b.signum() == 0) {
            throw com.smeup.rpgparser.interpreter.ProgramStatusCode.DIVIDE_BY_ZERO.toThrowable(
                additionalInformation = "v1: ${valueOf(l, a, f)}, v2: ${valueOf(r, b, f)}",
                position = position,
            )
        }
        return a.divide(b, scale, if (halfUp) RoundingMode.HALF_UP else RoundingMode.DOWN)
    }

    /** The operand as the old runtime holds it, for the error message. */
    private fun valueOf(
        e: LongExpr,
        v: BigDecimal,
        f: Frame,
    ): Value = if (e.isDecimal(f)) DecimalValue(v) else IntValue(v.longValueExact())
}

/** ADD of the fixed-format opcodes: IntValue + IntValue wraps on long overflow, any DecimalValue makes it exact. */
private class WrapAddExpr(
    val l: LongExpr,
    val r: LongExpr,
) : LongExpr(maxOf(l.scale, r.scale)) {
    override fun eval(f: Frame) =
        if (scale == 0 && integers(l, r, f)) {
            l.eval(f) + r.eval(f)
        } else {
            Math.addExact(rescale(l.eval(f), l.scale, scale), rescale(r.eval(f), r.scale, scale))
        }

    override fun isDecimal(f: Frame) = l.isDecimal(f) || r.isDecimal(f)

    override fun big(f: Frame): BigDecimal =
        if (integers(l, r, f)) {
            BigDecimal.valueOf(l.big(f).longValueExact() + r.big(f).longValueExact())
        } else {
            l.big(f).add(r.big(f))
        }
}

private class WrapSubExpr(
    val l: LongExpr,
    val r: LongExpr,
) : LongExpr(maxOf(l.scale, r.scale)) {
    override fun eval(f: Frame) =
        if (scale == 0 && integers(l, r, f)) {
            l.eval(f) - r.eval(f)
        } else {
            Math.subtractExact(rescale(l.eval(f), l.scale, scale), rescale(r.eval(f), r.scale, scale))
        }

    override fun isDecimal(f: Frame) = l.isDecimal(f) || r.isDecimal(f)

    override fun big(f: Frame): BigDecimal =
        if (integers(l, r, f)) {
            BigDecimal.valueOf(l.big(f).longValueExact() - r.big(f).longValueExact())
        } else {
            l.big(f).subtract(r.big(f))
        }
}

/** Z-SUB: negate keeps the kind of the value, unlike the unary minus of expressions. */
private class WrapNegExpr(
    val e: LongExpr,
) : LongExpr(e.scale) {
    override fun eval(f: Frame) = if (e.isDecimal(f)) Math.negateExact(e.eval(f)) else -e.eval(f)

    override fun isDecimal(f: Frame) = e.isDecimal(f)

    override fun big(f: Frame): BigDecimal = if (e.isDecimal(f)) e.big(f).negate() else BigDecimal.valueOf(-e.big(f).longValueExact())
}

/**
 * MULT: the exact product, rounded to [targetScale] decimals (half up or truncated), without the digits beyond
 * [entireDigits], keeping the sign; always a DecimalValue.
 */
private class TruncatedMulExpr(
    val l: LongExpr,
    val r: LongExpr,
    val entireDigits: Int,
    targetScale: Int,
    val halfUp: Boolean,
) : LongExpr(targetScale) {
    // No long reaches 10^19: beyond 18 digits the target loses none of them
    private val modulus = if (entireDigits + targetScale <= LONG_DIGITS) TEN_POWERS[entireDigits + targetScale] else 0L

    override fun eval(f: Frame): Long {
        val product = Math.multiplyExact(l.eval(f), r.eval(f))
        val productScale = l.scale + r.scale
        val rounded =
            if (productScale <= scale) {
                rescale(product, productScale, scale)
            } else {
                val divisor = TEN_POWERS[productScale - scale]
                val q = product / divisor
                val rem = product % divisor
                if (halfUp && Math.abs(rem) >= divisor - Math.abs(rem)) q + (if (product < 0) -1 else 1) else q
            }
        return if (modulus == 0L) rounded else rounded % modulus
    }

    override fun isDecimal(f: Frame) = true

    override fun big(f: Frame): BigDecimal =
        l
            .big(f)
            .multiply(r.big(f))
            .setScale(scale, if (halfUp) RoundingMode.HALF_UP else RoundingMode.DOWN)
            .remainder(BigDecimal.TEN.pow(entireDigits))
            .setScale(scale)
}

/** 10^0 to 10^18. */
private val TEN_POWERS =
    LongArray(19).also { p ->
        p[0] = 1
        for (i in 1 until p.size) p[i] = p[i - 1] * 10
    }

/** The old runtime negates through asDecimal: the result is always a DecimalValue. */
private class NegExpr(
    val e: LongExpr,
) : LongExpr(e.scale) {
    override fun eval(f: Frame) = Math.negateExact(e.eval(f))

    override fun isDecimal(f: Frame) = true

    override fun big(f: Frame): BigDecimal = e.big(f).negate()
}

/**
 * A numeric comparison, as the old runtime compares numbers: by value, whatever the scales (=, <> and >= too, for which
 * the old runtime calls areEquals: an integer and a decimal number are compared by value since issue #895).
 */
private class CompareExpr(
    val l: LongExpr,
    val r: LongExpr,
    val test: (Int) -> Boolean,
) : BoolExpr() {
    private val scale = maxOf(l.scale, r.scale)

    override fun eval(f: Frame): Boolean {
        var c =
            try {
                val lv = rescale(l.eval(f), l.scale, scale)
                val rv = rescale(r.eval(f), r.scale, scale)
                lv.compareTo(rv)
            } catch (e: ArithmeticException) {
                null
            }
        if (c == null) {
            val lb = l.big(f)
            val rb = r.big(f)
            c = lb.compareTo(rb)
        }
        return test(c)
    }
}

private class AndExpr(
    val l: BoolExpr,
    val r: BoolExpr,
) : BoolExpr() {
    override fun eval(f: Frame) = l.eval(f) && r.eval(f)
}

private class OrExpr(
    val l: BoolExpr,
    val r: BoolExpr,
) : BoolExpr() {
    override fun eval(f: Frame) = l.eval(f) || r.eval(f)
}

/** A LogicalCondition, evaluated as the old runtime evaluates it (comparisons have no side effects). */
private const val STR_EQ = 0
private const val STR_NE = 1
private const val STR_LT = 2
private const val STR_LE = 3
private const val STR_GT = 4
private const val STR_GE = 5

/**
 * A comparison of strings, as the old runtime makes it on their values. = and <> compare them without trailing
 * whitespace (areEquals); <, <= and > compare them as they are, in the order of the bytes of [charset] (compare),
 * equal only when they are the same characters; >= is > or = (isGreaterThan or areEquals, as the old runtime does).
 */
private class StrCompareExpr(
    val left: StrExpr,
    val right: StrExpr,
    val operator: Int,
    val charset: java.nio.charset.Charset,
    /** The buffer the left value is copied to before the right one is computed; -1 when it is stable. */
    val buffer: Int,
) : BoolExpr() {
    override fun eval(f: Frame): Boolean {
        left.eval(f)
        var a = f.viewArray
        var aFrom = f.viewFrom
        var aTo = f.viewTo
        if (buffer >= 0) {
            val size = aTo - aFrom
            val copy = f.buffer(buffer, size, 0)
            System.arraycopy(a, aFrom, copy, 0, size)
            a = copy
            aFrom = 0
            aTo = size
        }
        right.eval(f)
        val b = f.viewArray
        val bFrom = f.viewFrom
        val bTo = f.viewTo
        return when (operator) {
            STR_EQ -> trimmedEquals(a, aFrom, aTo, b, bFrom, bTo)
            STR_NE -> !trimmedEquals(a, aFrom, aTo, b, bFrom, bTo)
            STR_LT -> ordered(a, aFrom, aTo, b, bFrom, bTo) < 0
            STR_LE -> ordered(a, aFrom, aTo, b, bFrom, bTo) <= 0
            STR_GT -> ordered(a, aFrom, aTo, b, bFrom, bTo) > 0
            else -> ordered(a, aFrom, aTo, b, bFrom, bTo) > 0 || trimmedEquals(a, aFrom, aTo, b, bFrom, bTo)
        }
    }

    private fun ordered(
        a: CharArray,
        aFrom: Int,
        aTo: Int,
        b: CharArray,
        bFrom: Int,
        bTo: Int,
    ) = orderedChars(a, aFrom, aTo, b, bFrom, bTo, charset)
}

/**
 * As stringComparison: 0 for the same characters, else the sign of StringValue.compare in [charset], the shorter
 * padded with blanks to the length of the longer one.
 */
private fun orderedChars(
    a: CharArray,
    aFrom: Int,
    aTo: Int,
    b: CharArray,
    bFrom: Int,
    bTo: Int,
    charset: java.nio.charset.Charset,
): Int {
    if (aTo - aFrom != bTo - bFrom) return compareCharsPadded(a, aFrom, aTo, b, bFrom, bTo, charset)
    if (java.util.Arrays.equals(a, aFrom, aTo, b, bFrom, bTo)) return 0
    return compareChars(a, aFrom, aTo, b, bFrom, bTo, charset)
}

/**
 * LOOKUP as lookUp does it (see ArraySearchingParameters): each element, from the starting one, compared with the
 * value (stringComparison for a string, compareTo by value for a number, the element on the left) until the first that satisfies an indicator of the statement,
 * looked for in the order EQ, LO, HI; backwards when there is a LO indicator. Without a match for EQ and from the
 * second or the last element, the elements before the start are searched too. With HI or LO (not both) on an ASCEND or
 * DESCEND array, the search follows the sequence instead (see [searchInSequence]). Then the indicators, the index
 * variable (1 when nothing is found) and %FOUND. A start out of the array fails with status 00121 as
 * arraySearchingParameters fails: after the value, the index and the array are read, before any indicator is set.
 */
private class NativeLookup(
    override val stmt: LookupStmt,
    val data: AbstractDataDefinition,
    /** The string searched, null when a number is searched. */
    val value: StrExpr?,
    /** The number searched, null when a string is searched. */
    val number: LongExpr?,
    /** The one-based starting index, null for the first element. */
    val index: LongExpr?,
    /** The index variable, null when the index is not a variable. */
    val indexTarget: PositionTarget?,
    val charset: java.nio.charset.Charset,
    /** true: ASCEND, false: DESCEND, null: no sequence (as the old runtime sees it). */
    val ascend: Boolean?,
) : NativeStmt(),
    ReportsOwnErrors {
    private val hasEq = stmt.eq != null
    private val hasLo = stmt.lo != null
    private val hasHi = stmt.hi != null

    // HI or LO alone (EQ aside) on an ASCEND or DESCEND array: lookupInSequence
    private val inSequence = ascend != null && hasHi != hasLo

    // The kind of the element found: what the first search loop met, as FoundIndexes keeps it
    private var foundEq = -1
    private var foundLo = -1
    private var foundHi = -1

    // The number searched, set by exec: its value scaled by numberScale when it fits a long (numberBig null), else
    // numberBig only; numberBig is also made, once per search, for a decimal element
    private var numberLong = 0L
    private var numberScale = 0
    private var numberBig: BigDecimal? = null
    private var numberFitsLong = false

    override fun canFallBack() = false

    override fun exec(f: Frame): Int {
        val oneBased: Int
        val array: ArrayValue
        try {
            if (number != null) evalNumber(f) else value!!.eval(f)
            oneBased = if (index == null) 1 else intOf(index, f)
            array = f.interpreter.getGlobalSymbolTable()[data] as ArrayValue
        } catch (t: Throwable) {
            throw f.statementError(stmt, t)
        }
        if (oneBased < 1 || oneBased > array.arrayLength()) {
            throw f.statementError(stmt, indexOutOfRange(oneBased, array.arrayLength()))
        }
        try {
            if (inSequence) searchInSequence(f, array, oneBased - 1) else search(f, array, oneBased - 1)
        } catch (t: Throwable) {
            throw f.statementError(stmt, t)
        }
        val found = foundEq >= 0 || foundHi >= 0 || foundLo >= 0
        val t = BooleanValue.TRUE
        val n = BooleanValue.FALSE
        f.interpreter.setIndicators(
            stmt,
            if (foundHi >= 0) t else n,
            if (foundLo >= 0) t else n,
            if (foundEq >= 0) t else n,
        )
        if (indexTarget != null) {
            val position =
                when {
                    foundEq >= 0 -> foundEq + 1
                    foundHi >= 0 -> foundHi + 1
                    foundLo >= 0 -> foundLo + 1
                    else -> 1
                }
            try {
                indexTarget.store(f, position.toLong())
            } catch (t: Throwable) {
                throw f.statementError(stmt, t)
            }
        }
        f.interpreter
            .getStatus()
            .lastFound
            .set(found)
        return NORMAL
    }

    private fun search(
        f: Frame,
        array: ArrayValue,
        start: Int,
    ) {
        foundEq = -1
        foundLo = -1
        foundHi = -1
        val last = array.arrayLength() - 1
        if (hasLo) searchIn(f, array, start, 0, -1) else searchIn(f, array, start, last, 1)
        if (hasEq && foundEq == -1 && (start == 1 || start == last)) {
            if (hasLo) searchIn(f, array, last, start + 1, -1) else searchIn(f, array, 0, start - 1, 1)
        }
    }

    /** The error of arraySearchingParameters for a starting index out of the array. */
    private fun indexOutOfRange(
        oneBased: Int,
        length: Int,
    ): Throwable =
        if (oneBased < 1) {
            com.smeup.rpgparser.interpreter.ProgramStatusCode.ARRAY_INDEX_NOT_VALID
                .toThrowable("Indexes should be >=1. Index asked: $oneBased")
        } else {
            com.smeup.rpgparser.interpreter.ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable(
                "Indexes should be less than array length. Index asked: $oneBased, Array length: $length.",
            )
        }

    /**
     * As lookupInSequence: one pass forward from [start]. An equal element, when EQ is asked, wins; else HI is the
     * nearest greater element and LO the nearest lower one, by the sequence of the array.
     */
    private fun searchInSequence(
        f: Frame,
        array: ArrayValue,
        start: Int,
    ) {
        foundEq = -1
        foundLo = -1
        foundHi = -1
        // the side of the array where the wanted elements come first
        val wantedFirst = ascend != hasHi
        var found = -1
        for (i in start until array.arrayLength()) {
            val comparison = compareElement(f, array.getElement(i + 1))
            if (comparison == 0 && hasEq) {
                foundEq = i
                return
            }
            val wanted = if (hasHi) comparison > 0 else comparison < 0
            if (wantedFirst) {
                if (!wanted) break
                found = i
            } else if (wanted) {
                found = i
                break
            }
        }
        if (found < 0) return
        if (hasHi) foundHi = found else foundLo = found
    }

    private fun searchIn(
        f: Frame,
        array: ArrayValue,
        first: Int,
        last: Int,
        step: Int,
    ) {
        var i = first
        while (if (step > 0) i <= last else i >= last) {
            val comparison = compareElement(f, array.getElement(i + 1))
            if (hasEq && comparison == 0) {
                foundEq = i
                return
            }
            if (hasLo && comparison < 0) {
                foundLo = i
                return
            }
            if (hasHi && comparison > 0) {
                foundHi = i
                return
            }
            i += step
        }
    }

    private fun evalNumber(f: Frame) {
        val n = number!!
        numberBig = null
        try {
            numberLong = n.eval(f)
            numberScale = n.scale
            numberFitsLong = true
        } catch (e: ArithmeticException) {
            numberBig = n.big(f)
            numberFitsLong = false
        }
    }

    /** The number searched as a BigDecimal, made at most once per search. */
    private fun searchedBig(): BigDecimal = numberBig ?: BigDecimal.valueOf(numberLong, numberScale).also { numberBig = it }

    /** compare of [element] and the number searched: IntValue and DecimalValue compare by value. */
    private fun compareNumber(element: Value): Int =
        when {
            element is IntValue && numberFitsLong && numberScale == 0 -> element.value.compareTo(numberLong)
            element is IntValue -> element.bigDecimal.compareTo(searchedBig())
            element is DecimalValue -> element.value.compareTo(searchedBig())
            else -> compare(element, DecimalValue(searchedBig()), charset)
        }

    /** stringComparison of [element] and the value: 0 for the same characters, else the sign of compare. */
    private fun compareElement(
        f: Frame,
        element: Value,
    ): Int {
        if (number != null) return compareNumber(element)
        val from = f.viewFrom
        val to = f.viewTo
        if (element is StringValue) {
            val text = element.value
            val length = to - from
            if (text.length != length) return compareCharsPadded(text, f.viewArray, from, to, charset)
            var same = true
            for (k in 0 until length) {
                if (text[k] != f.viewArray[from + k]) {
                    same = false
                    break
                }
            }
            if (same) return 0
            return compareChars(text, f.viewArray, from, to, charset)
        }
        return compare(element, StringValue(String(f.viewArray, from, to - from)), charset)
    }
}

/** Where SCAN, CHECK, CHECKR or LOOKUP put the position they find, as the old runtime assigns an IntValue there. */
private abstract class PositionTarget {
    abstract fun store(
        f: Frame,
        position: Long,
    )
}

/**
 * A numeric variable that gets a position, as the old runtime assigns an IntValue: coerce gives a DecimalValue when
 * the variable has decimals, and a position with more digits than its integer part fails in set, before anything is
 * changed: [store] lets the old runtime raise that error.
 */
private class SlotPositionTarget(
    val slot: Int,
    val data: AbstractDataDefinition,
    val entireDigits: Int,
) : PositionTarget() {
    override fun store(
        f: Frame,
        position: Long,
    ) {
        if (digitsOf(position) > entireDigits) f.interpreter.assign(data, IntValue(position))
        val scale = f.sync.scaleOf(slot)
        f.longs[slot] = rescale(position, 0, scale)
        f.decimal[slot] = scale > 0
        f.dirty[slot] = true
    }
}

/**
 * An indicator that gets a position (CHECK with an indicator and no result field puts it there): the old assign
 * coerces the IntValue to BooleanType, which leaves it as it is, and takes asBoolean, on when the position is above 0.
 */
private class IndicatorPositionTarget(
    val key: IndicatorKey,
) : PositionTarget() {
    override fun store(
        f: Frame,
        position: Long,
    ) {
        f.interpreter.getIndicators()[key] = if (position > 0) BooleanValue.TRUE else BooleanValue.FALSE
    }
}

/** An element of a numeric array the old runtime keeps that gets a position, as the old assign assigns it (see [NumberElementAssign]). */
private class ElementPositionTarget(
    val element: NumberElementAssign,
) : PositionTarget() {
    override fun store(
        f: Frame,
        position: Long,
    ) {
        element.assign(f, IntValue(position))
    }
}

/**
 * SCAN as the old runtime runs it: %FOUND off, the searched value cut to the length, looked for in the source from the
 * start; EQ and %FOUND on, and the position of the first occurrence in the target, when there is one, else 0 and the
 * indicators off. An empty searched value is status 00100, or sets the error (LO) indicator on when there is one. A
 * start below 1 or beyond the source, where substring fails, and a negative length, where take fails, run on the old
 * runtime. Without [fallback] (in a procedure, whose length is a literal) a start the old runtime rejects raises the
 * error of its substring, after turning %FOUND off as it does.
 */
private class NativeScan(
    override val stmt: ScanStmt,
    val needle: StrExpr,
    val length: Int?,
    val lengthExpr: LongExpr?,
    val source: StrExpr,
    val start: Int,
    val startExpr: LongExpr?,
    val target: PositionTarget?,
    val fallback: DelegatedStmt?,
    val array: AbstractDataDefinition? = null,
) : NativeStmt(),
    ReportsOwnErrors {
    override fun canFallBack() = fallback != null

    override fun exec(f: Frame): Int {
        val position: Int
        // Into a whole array: the positions of all the occurrences, as the old runtime lists them
        var positions: MutableList<Value>? = null
        try {
            // Length and start first, as the old runtime computes them; one it cannot cut with makes it fail
            val length = if (lengthExpr == null) length else intOf(lengthExpr, f)
            val start = if (startExpr == null) start else intOf(startExpr, f)
            position =
                if (start < 1 || (length != null && length < 0)) {
                    when {
                        fallback != null -> FALL_BACK
                        // The old runtime cuts the searched value first: an empty one fails before the start
                        emptyNeedle(f, length) -> EMPTY_NEEDLE
                        else -> fail(f, start)
                    }
                } else {
                    needle.eval(f)
                    // The searched value stays valid while the source is computed: no expression writes variables or its buffer
                    val needleArray = f.viewArray
                    val needleFrom = f.viewFrom
                    val needleSize = if (length == null) f.viewTo - needleFrom else minOf(length, f.viewTo - needleFrom)
                    if (needleSize == 0) {
                        EMPTY_NEEDLE
                    } else {
                        source.eval(f)
                        val sourceSize = f.viewTo - f.viewFrom
                        if (start - 1 > sourceSize) {
                            if (fallback == null) fail(f, start)
                            FALL_BACK
                        } else {
                            val first =
                                indexOf(f.viewArray, f.viewFrom, sourceSize, needleArray, needleFrom, needleSize, start - 1, f.viewTrail) +
                                    1
                            if (array != null && first > 0) {
                                // Each next one from the character after the last found, overlapping ones included
                                val found = mutableListOf<Value>(IntValue(first.toLong()))
                                var at = first
                                while (true) {
                                    val next =
                                        indexOf(f.viewArray, f.viewFrom, sourceSize, needleArray, needleFrom, needleSize, at, f.viewTrail) +
                                            1
                                    if (next <= 0) break
                                    found.add(IntValue(next.toLong()))
                                    at = next
                                }
                                positions = found
                            }
                            first
                        }
                    }
                }
            if (position == EMPTY_NEEDLE) {
                // As ScanStmt: %FOUND off, the target and the other indicators left as they are
                f.interpreter
                    .getStatus()
                    .lastFound
                    .set(false)
                val errorIndicator =
                    stmt.lo ?: throw com.smeup.rpgparser.interpreter.ProgramStatusCode.VALUE_OUT_OF_RANGE
                        .toThrowable("SCAN of an empty search string")
                f.interpreter.getIndicators()[errorIndicator] = BooleanValue.TRUE
                return NORMAL
            }
        } catch (t: Throwable) {
            throw f.statementError(stmt, t)
        }
        // Outside the try: the old runtime reports its own errors
        if (position == FALL_BACK) return fallback!!.exec(f)
        val status = f.interpreter.getStatus()
        status.lastFound.set(false)
        val found = position > 0
        f.interpreter.setIndicators(stmt, BooleanValue.FALSE, BooleanValue.FALSE, if (found) BooleanValue.TRUE else BooleanValue.FALSE)
        try {
            if (array != null) {
                // As ScanStmt: the positions completed with zeros (or cut) to the elements, else IntValue(0), assigned
                val type = array.type as ArrayType
                val value =
                    positions?.let { ConcreteArrayValue(it.resizeTo(type.numberOfElements(), IntValue.ZERO).toMutableList(), type.element) }
                        ?: IntValue(0)
                f.interpreter.assign(array, value)
            }
            target?.store(f, position.toLong())
        } catch (t: Throwable) {
            throw f.statementError(stmt, t)
        }
        if (found) status.lastFound.set(true)
        return NORMAL
    }

    /** Whether the searched value cut to [length] (none when null, else not negative) is empty. */
    private fun emptyNeedle(
        f: Frame,
        length: Int?,
    ): Boolean {
        needle.eval(f)
        return f.viewTo == f.viewFrom || length == 0
    }

    /** The error of the old runtime for a [start] out of the source (substring); the length is a literal here. */
    private fun fail(
        f: Frame,
        start: Int,
    ): Nothing {
        f.interpreter
            .getStatus()
            .lastFound
            .set(false)
        source.eval(f)
        String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom).substring(start - 1)
        throw AssertionError("SCAN from $start of a string of ${f.viewTo - f.viewFrom}")
    }
}

/**
 * CHECK and CHECKR as the old runtime runs them: %FOUND off and the target 0, then the first character, from the
 * start forward (CHECK) or from the start back to the first (CHECKR), that is not in the set: its position in the
 * target and %FOUND on. A variable is completed with blanks to [padTo]. A start below 1 or beyond the string, where
 * substring fails (CHECKR finds nothing from 0), runs on the old runtime. Without [fallback] (in a procedure) such a
 * start raises the error of that substring, after %FOUND off and the target 0, as in the old runtime.
 */
private class NativeCheck(
    override val stmt: Statement,
    val chars: StrExpr,
    val value: StrExpr,
    val padTo: Int,
    val start: Int,
    val startExpr: LongExpr?,
    val target: PositionTarget?,
    val reverse: Boolean,
    val fallback: DelegatedStmt?,
) : NativeStmt(),
    ReportsOwnErrors {
    private var set = CharArray(16)

    override fun canFallBack() = fallback != null

    override fun exec(f: Frame): Int {
        val position: Int
        try {
            // The start first, as the old runtime computes it
            val start = if (startExpr == null) start else intOf(startExpr, f)
            // CHECKR from 0 finds nothing; the fallback takes it, the strict path computes it
            position = if (start < (if (fallback == null && reverse) 0 else 1)) FALL_BACK else find(f, start)
            if (position == FALL_BACK && fallback == null) fail(f, start)
        } catch (t: Throwable) {
            throw f.statementError(stmt, t)
        }
        // Outside the try: the old runtime reports its own errors
        if (position == FALL_BACK) return fallback!!.exec(f)
        val status = f.interpreter.getStatus()
        status.lastFound.set(false)
        try {
            target?.store(f, 0)
            if (position > 0) {
                target?.store(f, position.toLong())
                status.lastFound.set(true)
            }
        } catch (t: Throwable) {
            throw f.statementError(stmt, t)
        }
        return NORMAL
    }

    /**
     * The error of the old runtime for a [start] out of the string: %FOUND off and the target 0, then the substring
     * of the value completed with blanks, from the start (CHECK) or of its first start characters (CHECKR).
     */
    private fun fail(
        f: Frame,
        start: Int,
    ): Nothing {
        f.interpreter
            .getStatus()
            .lastFound
            .set(false)
        target?.store(f, 0)
        value.eval(f)
        val text = String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom).padEnd(padTo)
        if (reverse) text.substring(0, start) else text.substring(start - 1)
        throw AssertionError("CHECK from $start of a string of ${text.length}")
    }

    /** The position found from [start], 0 when none, [FALL_BACK] when the start is beyond the string. */
    private fun find(
        f: Frame,
        start: Int,
    ): Int {
        chars.eval(f)
        val setSize = f.viewTo - f.viewFrom
        if (set.size < setSize) set = CharArray(setSize)
        System.arraycopy(f.viewArray, f.viewFrom, set, 0, setSize)
        value.eval(f)
        val array = f.viewArray
        val from = f.viewFrom
        val size = maxOf(f.viewTo - from, padTo)
        // CHECK reads from the start (substring(start - 1)), CHECKR the first start characters (substring(0, start))
        if (if (reverse) start > size else start - 1 > size) return FALL_BACK
        val valueSize = f.viewTo - from
        return if (reverse) {
            findOutside(array, from, valueSize, setSize, start - 1, -1, -1)
        } else {
            findOutside(array, from, valueSize, setSize, start - 1, size, 1)
        }
    }

    /** The one-based position of the first character from [first] to [end] (excluded) by [step] not in the set, else 0. */
    private fun findOutside(
        array: CharArray,
        from: Int,
        valueSize: Int,
        setSize: Int,
        first: Int,
        end: Int,
        step: Int,
    ): Int {
        var i = first
        while (i != end) {
            // Beyond the value, the blanks it is completed with
            val c = if (i < valueSize) array[from + i] else ' '
            var inSet = false
            for (k in 0 until setSize) {
                if (set[k] == c) {
                    inSet = true
                    break
                }
            }
            if (!inSet) return i + 1
            i += step
        }
        return 0
    }
}

/**
 * The value XLATE assigns, as the old runtime computes it: the string split at start - 1 by divideAtIndex, which
 * leaves nothing to translate when that is the last character or beyond; the characters of from paired with those
 * of to (a character given twice keeps its first place and its last replacement); then each pair replaced in that
 * order in the whole second part, so that a replacement can be replaced again by a later pair. With [startExpr]
 * (%XLATE, or XLATE through [TextPosition]), the start is that integer, computed after from and to; below 1 the
 * whole string is translated.
 */
private class XlateValue(
    val from: StrExpr,
    val to: StrExpr,
    val string: StrExpr,
    val start: Int,
    val startExpr: LongExpr? = null,
) : StrExpr() {
    private var keys = CharArray(16)
    private var values = CharArray(16)
    private var out = CharArray(16)

    override fun eval(f: Frame) {
        from.eval(f)
        val fromArray = f.viewArray
        val fromFrom = f.viewFrom
        val fromSize = f.viewTo - fromFrom
        // The values of from stay valid while to and the string are computed: no expression writes variables or its buffer
        to.eval(f)
        val toArray = f.viewArray
        val toFrom = f.viewFrom
        val pairs = minOf(fromSize, f.viewTo - toFrom)
        if (keys.size < pairs) {
            keys = CharArray(pairs)
            values = CharArray(pairs)
        }
        var n = 0
        for (k in 0 until pairs) {
            val key = fromArray[fromFrom + k]
            var at = 0
            while (at < n && keys[at] != key) at++
            keys[at] = key
            values[at] = toArray[toFrom + k]
            if (at == n) n++
        }
        val first = (if (startExpr == null) start else intOf(startExpr, f)) - 1
        string.eval(f)
        val size = f.viewTo - f.viewFrom
        if (out.size < size) out = CharArray(size)
        System.arraycopy(f.viewArray, f.viewFrom, out, 0, size)
        if (first + 1 < size) {
            for (i in maxOf(first, 0) until size) {
                var c = out[i]
                for (k in 0 until n) if (c == keys[k]) c = values[k]
                out[i] = c
            }
        }
        f.view(out, 0, size, size, false)
    }
}

/**
 * The value SUBST assigns, as the old runtime computes it: the characters of the value from start, [length] of them
 * or to its end; with (P) ([current] null) that is all, else they replace the beginning of the current value of the
 * target, which is replaced whole when it is not longer. A start below 1, or a start or length beyond the value,
 * where substring fails, hands the statement to the old runtime; when [strict] (in a procedure, which has no
 * fallback) it raises the error of that substring.
 */
private class SubstValue(
    val value: StrExpr,
    val start: Int,
    val startExpr: LongExpr?,
    val length: Int?,
    val lengthExpr: LongExpr?,
    val current: StrExpr?,
    val strict: Boolean,
) : StrExpr() {
    private var out = CharArray(16)

    override val mayFallback get() = !strict

    override fun eval(f: Frame) {
        // Start and length first, as the old runtime computes them
        val start = if (startExpr == null) start else intOf(startExpr, f)
        val length = if (lengthExpr == null) length else intOf(lengthExpr, f)
        if (start < 1 && !strict) throw NativeFallback
        value.eval(f)
        val size = f.viewTo - f.viewFrom
        val end = if (length == null) size else start - 1 + length
        if (start < 1 || start - 1 > size || end > size || end < start - 1) fail(f, start, end)
        val cut = end - (start - 1)
        if (current == null) {
            if (out.size < cut) out = CharArray(cut)
            System.arraycopy(f.viewArray, f.viewFrom + start - 1, out, 0, cut)
            f.view(out, 0, cut, cut, false)
            return
        }
        val cutArray = f.viewArray
        val cutFrom = f.viewFrom + start - 1
        // The value stays valid while the target is read: no expression writes variables or its buffer
        current.eval(f)
        val currentSize = f.viewTo - f.viewFrom
        val total = if (currentSize > cut) currentSize else cut
        if (out.size < total) out = CharArray(total)
        if (currentSize > cut) System.arraycopy(f.viewArray, f.viewFrom, out, 0, currentSize)
        System.arraycopy(cutArray, cutFrom, out, 0, cut)
        f.view(out, 0, total, total, false)
    }

    /** A start or length substring rejects: the old runtime runs the statement, or (strict) its substring fails. */
    private fun fail(
        f: Frame,
        start: Int,
        end: Int,
    ): Nothing {
        if (!strict) throw NativeFallback
        val text = String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom)
        if (length == null && lengthExpr == null) text.substring(start - 1) else text.substring(start - 1, end)
        throw AssertionError("SUBST from $start to $end of a string of ${text.length}")
    }
}

/**
 * An array as the old runtime would read it: the one a native procedure holds in [slot] (one it declares or an array
 * parameter, see Frame.structures), else the one the old runtime keeps (see [oldValueOf]).
 */
private fun arrayValueOf(
    f: Frame,
    data: AbstractDataDefinition,
    slot: Int,
): Value = if (slot >= 0) f.structures[slot]!! else oldValueOf(f, data)

/** The value of [data] in the old runtime, as getVar reads it: a parameter never passed fails. */
private fun oldValueOf(
    f: Frame,
    data: AbstractDataDefinition,
): Value {
    val value = f.interpreter.getGlobalSymbolTable()[data]
    if (value is NullValue) throw IllegalArgumentException("Void value for ${data.name}")
    return value
}

/**
 * An assignment the old runtime makes (coercion, the check that the value can be assigned, the coercion before
 * storing): [value] assigned to [data] there, then its slot, when the native runtime holds it, read again.
 */
private fun assignThroughOld(
    f: Frame,
    data: AbstractDataDefinition,
    slot: Int,
    value: Value,
) {
    f.interpreter.assign(data, value)
    if (slot >= 0) f.sync.loadValue(f, slot, f.interpreter.getGlobalSymbolTable()[data])
}

/** SORTA: sortA on the array, in place, as the old runtime runs it (an array of a native procedure in [arraySlot]). */
private class NativeSortA(
    val stmt: SortAStmt,
    val data: AbstractDataDefinition,
    val type: ArrayType,
    val arraySlot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        sortA(arrayValueOf(f, data, arraySlot), type)
        return NORMAL
    }
}

/**
 * %SUBARR of [source], an array the old runtime keeps, as ExpressionEvaluator.eval(SubarrExpr) computes it: the start,
 * the number of elements, then the array, and take on it (on an array of values, a view of its elements, which SORTA
 * sorts in place; take raises the old errors for a slice out of range).
 */
private class SubarrOf(
    val source: OldArray,
    val start: LongExpr,
    val count: LongExpr?,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        val from = intOf(start, f) - 1
        val n = count?.let { intOf(it, f) }
        val array = source.value(f)!!.asArray()
        return array.take(from, if (n == null) array.arrayLength() else from + n)
    }
}

/** An array the old runtime keeps, read whole as it reads it. */
private class OldArrayValue(
    val array: OldArray,
) : ValueExpr() {
    override fun value(f: Frame): Value = array.value(f)!!
}

/**
 * The value of `+=` of an array: [left] (the target, read as the old runtime reads it), then [right], summed by
 * sumArrays as PlusExpr sums two arrays (an error when they are not both numbers or both strings); anything but two
 * arrays fails as PlusExpr fails.
 */
private class ArraySum(
    val left: ValueExpr,
    val right: ValueExpr,
    val position: Position?,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        val l = left.value(f)
        val r = right.value(f)
        if (l !is ArrayValue || r !is ArrayValue) {
            throw UnsupportedOperationException("I do not know how to sum $l and $r at $position")
        }
        return sumArrays(l, r, position)
    }
}

/**
 * The value of EVAL `+=`, `-=`, `*=` or `/=` into an array (see [compileArrayArithmetic]), or of a sum, difference,
 * product or division with an array operand (see [compileArrayExpression], [operator] telling which): [left] (the
 * target, read as the old runtime reads it), then [right], combined by the old runtime's own functions as PlusExpr, MinusExpr, MultExpr
 * and DivExpr (with [division], the expression the old runtime builds) evaluate them, with their errors.
 */
private class ArrayArithmetic(
    val operator: AssignmentOperator,
    val left: ValueExpr,
    val right: ValueExpr,
    val position: Position?,
    val division: DivExpr?,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        val l = left.value(f)
        val r = right.value(f)
        return when (operator) {
            AssignmentOperator.PLUS_ASSIGNMENT -> plusValues(l, r, position)
            AssignmentOperator.MINUS_ASSIGNMENT -> minusValues(l, r, position)
            AssignmentOperator.MULT_ASSIGNMENT -> multValues(l, r, position)
            // ExpressionEvaluation.eval(DivExpr)
            else ->
                if (l is ArrayValue || r is ArrayValue) {
                    elementByElement(l, r) { a, b -> divideValues(division!!, a, b) }
                } else {
                    divideValues(division!!, l, r)
                }
        }
    }
}

/** A value that never changes, a figurative constant. */
private class ConstantValue(
    val constant: Value,
) : ValueExpr() {
    override fun value(f: Frame): Value = constant
}

/** The sum of an ADD into a whole array, as the old add gives it (see Compilation.compileWholeArrayAdd). */
private class OldAddValue(
    val one: ValueExpr,
    val two: ValueExpr,
    val type: com.smeup.rpgparser.interpreter.Type,
    val position: Position?,
) : ValueExpr() {
    override fun value(f: Frame): Value =
        com.smeup.rpgparser.interpreter
            .addValues(one.value(f), two.value(f), position)
            .truncatedToIntegerDigitsOf(type)
}

/** A value made anew at every evaluation by [make] (the empty varying strings CLEAR gives, see emptyVaryingOf). */
private class FreshValue(
    val make: () -> Value,
) : ValueExpr() {
    override fun value(f: Frame): Value = make()
}

/**
 * EVAL into a whole array the old runtime keeps, as the old runtime makes it: assignEachElement, which gives [value]
 * to every element, then, as for an array, assign (see [OldArray.assign]).
 */
private class WholeArrayAssign(
    val array: OldArray,
    val value: ValueExpr,
    val eachElement: Boolean,
) : NativeStmt() {
    private val type = array.type

    override fun exec(f: Frame): Int {
        val v = value.value(f)
        array.assign(f, if (eachElement && v !is ArrayValue) v.toArray(type.nElements, type.element) else v)
        return NORMAL
    }
}

/**
 * EVAL of an array a call returned into an array of a native procedure (see Compilation.arrayParameterOf), as
 * InternalInterpreter.assign does it: the value coerced to the array (a new array, each element coerced, cut or filled
 * up to its DIM), the elements of the target past the end of a shorter value kept, and the check of set.
 */
private class LocalArrayAssign(
    val target: OldArray,
    val value: ValueExpr,
) : NativeStmt() {
    private val type = target.type

    override fun exec(f: Frame): Int {
        val v = value.value(f)
        val coerced =
            com.smeup.rpgparser.interpreter
                .coerce(v, type)
        if (v is ArrayValue && coerced is ArrayValue && v.arrayLength() < type.numberOfElements()) {
            val current = f.structures[target.slot] as ArrayValue
            for (i in (v.arrayLength() + 1)..current.arrayLength()) coerced.setElement(i, current.getElement(i))
        }
        if (!target.data.canBeAssigned(coerced)) throw notAssignable(target.data.name, type, coerced)
        f.structures[target.slot] = coerced
        return NORMAL
    }
}

/**
 * EVAL into %SUBARR of an array the old runtime keeps, as InternalInterpreter.assign does it: the value (made an array
 * of the whole array's size when given to each element, as assignEachElement does), the start, the number of elements,
 * a copy of the array, each element of the slice set to the value or to the next element of the value, coerced, and
 * the copy assigned to the array.
 */
private class SubarrAssign(
    val target: OldArray,
    val type: ArrayType,
    val start: LongExpr,
    val count: LongExpr?,
    val value: ValueExpr,
    val eachElement: Boolean,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val v = value.value(f).let { if (eachElement && it !is ArrayValue) it.toArray(type.nElements, type.element) else it }
        val from = intOf(start, f)
        val n = count?.let { intOf(it, f) }
        val array = target.value(f)!!.asArray().copy() as ArrayValue
        val to = if (n == null) array.arrayLength() else from + n - 1
        var j = 1
        for (i in from..to) {
            val element = if (v is ArrayValue) v.getElement(j) else v
            array.setElement(
                i,
                com.smeup.rpgparser.interpreter
                    .coerce(element, type.element),
            )
            j++
        }
        target.assign(f, array)
        return NORMAL
    }
}

/**
 * SORTA of %SUBARR or of an array field `DS.FIELD`: sortA on the slice or on the field, both views that it sorts in
 * place, as the old runtime runs it.
 */
private class ValueSortA(
    val view: ValueExpr,
    val type: ArrayType,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        sortA(view.value(f), type)
        return NORMAL
    }
}

/**
 * MOVEA: movea, the old runtime's own code, on the values it keeps: the arrays, data structures and indicators MOVEA
 * moves between live there. The native variables MOVEA names are written there first, and its target, when the native
 * runtime holds it (a string), is read back after. Unlike a statement handed to the old runtime, it does not keep its
 * variables there when it runs in a loop.
 */
private class NativeMoveA(
    val stmt: MoveAStmt,
    override val named: Set<AbstractDataDefinition>,
    val target: AbstractDataDefinition?,
    /** An array of a native procedure moved into a data structure of the program (see [moveaOwnArray]); null for none. */
    val ownArray: OldArray? = null,
) : NativeStmt(),
    Delegation {
    private var touched = IntArray(0)
    private var targetSlot = IntArray(0)

    override fun resolve(
        slots: SlotMap,
        synced: BooleanArray,
    ) {
        touched = named.mapNotNull { slots[it] }.filter { synced[it] }.toIntArray()
        targetSlot = listOfNotNull(target?.let { slots[it] }).filter { synced[it] }.toIntArray()
    }

    override fun exec(f: Frame): Int {
        f.sync.flush(f, touched)
        try {
            if (ownArray != null) moveaOwnArray(f, ownArray) else movea(stmt.operationExtender, stmt.target, stmt.expression, f.interpreter)
        } finally {
            f.sync.load(f, targetSlot)
        }
        return NORMAL
    }

    /**
     * MOVEA of [array], which only the frame holds, into the data structure of the program the target names, as the
     * old moveaFullArray and moveaDataStructure run it: the structure, then the array as a string (its elements one
     * after the other), cut to the length of the structure, written over its first characters, then assigned to it.
     */
    private fun moveaOwnArray(
        f: Frame,
        array: OldArray,
    ) {
        val structure = f.interpreter.eval(stmt.target) as DataStructValue
        var value = array.value(f)!!.asString()
        var end = value.length()
        if (end > structure.len) {
            end = structure.len
            value = value.getSubstring(0, end)
        }
        structure.setSubstring(0, end, value)
        f.interpreter.assign(stmt.target, structure)
    }
}

/**
 * XFOOT into a local of a native procedure, which only its slot holds: the sum xfoot computes, coerced to the type of
 * the local as the old runtime's assign coerces it, then stored.
 */
private class XFootIntoLocal(
    val array: AbstractDataDefinition,
    val type: NumberType,
    val slot: Int,
    val arraySlot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val sum = xfoot(arrayValueOf(f, array, arraySlot).asArray())
        f.sync.loadValue(
            f,
            slot,
            com.smeup.rpgparser.interpreter
                .coerce(sum, type),
        )
        return NORMAL
    }
}

/**
 * XFOOT into a field of a data structure: the sum xfoot computes, assigned as InternalInterpreter.assign assigns it,
 * to the field (assign of the field) or, for `DS.FIELD`, to the field of [ds], coerced to its type.
 */
private class XFootIntoField(
    val array: AbstractDataDefinition,
    val field: FieldDefinition,
    val ds: DataDefinition?,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val sum = xfoot(oldValueOf(f, array).asArray())
        if (ds == null) {
            f.interpreter.assign(field, sum)
        } else {
            qualifiedContainer(f, ds).set(
                field,
                com.smeup.rpgparser.interpreter
                    .coerce(sum, field.type),
            )
        }
        return NORMAL
    }
}

/** XFOOT: the sum xfoot computes, assigned to the result as the old runtime assigns it. */
private class NativeXFoot(
    val stmt: XFootStmt,
    val array: AbstractDataDefinition,
    val result: AbstractDataDefinition,
    val slot: Int,
    val arraySlot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        assignThroughOld(f, result, slot, xfoot(arrayValueOf(f, array, arraySlot).asArray()))
        return NORMAL
    }
}

/**
 * The value RESET gives back to [data], as ResetStmt.execute reads it: its default value, which every activation of the
 * program, and every call of a procedure the old runtime runs, sets again (a parameter of *ENTRY or of the procedure,
 * or what receives one, has another at each): read when the statement runs, never when it is compiled. A copy (issue
 * #955): a data structure must not share its storage with it.
 */
private class DefaultValue(
    val stmt: ResetStmt,
    val data: DataDefinition,
) : ValueExpr() {
    override fun value(f: Frame): Value = (data.defaultValue ?: stmt.nodeError("Data definition ${stmt.name} has no default value")).copy()
}

/** RESET: the initial value assigned to the variable as the old runtime assigns it. */
private class NativeReset(
    val data: AbstractDataDefinition,
    val initial: ValueExpr,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        assignThroughOld(f, data, slot, initial.value(f))
        return NORMAL
    }
}

/**
 * RESET of a local of a native procedure, which only its slot holds: its initial value (already of its type, as the
 * old runtime's assign coerces it) stored.
 */
private class LocalReset(
    val initial: Value,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.sync.loadValue(f, slot, initial)
        return NORMAL
    }
}

/**
 * RESET of a data structure local to a native procedure, held in [slot]: new storage of the characters of its
 * [initial] value, as the old runtime assigns a copy of its default value (DataStructValue.copy, issue #955).
 */
private class LocalStructureReset(
    val initial: String,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.structures[slot] = DataStructValue(initial)
        return NORMAL
    }
}

/** A string expression as the old runtime would give it: a StringValue of its characters. */
private class StrValueExpr(
    val e: StrExpr,
    /** Whether the value is varying, when not as the view says (a concatenation the old runtime makes is not). */
    val varying: Boolean? = null,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        e.eval(f)
        return StringValue(String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom), varying ?: f.viewVarying)
    }
}

/**
 * DSPLY as the old runtime runs it: the factor and the response evaluated, rendered by rawRender (a negative number
 * with its sign after it) and passed to the display of the system interface.
 */
private class NativeDisplay(
    val stmt: DisplayStmt,
    val values: Array<ValueExpr>,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val list = ArrayList<Value>(values.size)
        for (v in values) list.add(v.value(f))
        f.interpreter.getSystemInterface().display(f.interpreter.rawRender(list))
        return NORMAL
    }
}

/**
 * MONITOR, as the old runtime runs it: an error of the body with a program status (the ones statements raise with a
 * ProgramStatusCode) runs the first ON-ERROR clause one of whose codes matches it, or goes on when none does; other
 * errors and LEAVE, ITER or RETURN go through.
 */
private class Monitor(
    val body: Array<NativeStmt>,
    val codes: Array<List<String>>,
    val clauses: Array<Array<NativeStmt>>,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        try {
            return execBlock(body, f)
        } catch (e: InterpreterProgramStatusErrorException) {
            for (k in codes.indices) {
                if (codes[k].any { e.statusCode.matches(it) }) return startBlock(clauses[k], f)
            }
            throw e
        }
    }
}

/**
 * IN: the value the readDataArea callback gives for the data area, assigned to its variable as the old runtime
 * assigns it; nothing when it gives none. An error turns on the LO indicator, when there is one.
 */
private class NativeIn(
    val stmt: InStmt,
    val data: AbstractDataDefinition,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val callback = MainExecutionContext.getConfiguration().jarikoCallback
        try {
            val dataArea =
                f.interpreter.getStatus().getDataArea(stmt.dataReference)
                    ?: throw Error("Data area for definition ${stmt.dataReference} not found")
            callback.readDataArea(dataArea, stmt.isLocking)?.let { assignThroughOld(f, data, slot, it.asValue()) }
        } catch (e: Throwable) {
            val errorIndicator = stmt.rightIndicators.lo ?: throw e
            f.interpreter.getIndicators()[errorIndicator] = BooleanValue.TRUE
        }
        return NORMAL
    }
}

/**
 * OUT: the value of the variable of the data area, as a string, given to the writeDataArea callback; the native
 * value is written to the old runtime first. An error turns on the LO indicator, when there is one.
 */
private class NativeOut(
    val stmt: OutStmt,
    slot: Int,
) : NativeStmt() {
    private val slots = if (slot >= 0) intArrayOf(slot) else IntArray(0)

    override fun exec(f: Frame): Int {
        val callback = MainExecutionContext.getConfiguration().jarikoCallback
        try {
            val dataArea =
                f.interpreter.getStatus().getDataArea(stmt.dataReference)
                    ?: throw Error("Data area for definition ${stmt.dataReference} not found")
            f.sync.flush(f, slots)
            callback.writeDataArea(dataArea, f.interpreter[stmt.dataReference].asString().value)
        } catch (e: Throwable) {
            val errorIndicator = stmt.rightIndicators.lo ?: throw e
            f.interpreter.getIndicators()[errorIndicator] = BooleanValue.TRUE
        }
        return NORMAL
    }
}

/** TIME: timeValue at this moment, assigned as the old runtime assigns it. */
private class NativeTime(
    val stmt: TimeStmt,
    val data: AbstractDataDefinition,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        assignThroughOld(f, data, slot, timeValue(data.type, TimeStampValue.now()))
        return NORMAL
    }
}

/**
 * TIME into a numeric local of a native procedure, which only its slot holds: timeValue at this moment (the clock read
 * once), coerced to the type of the local as the old runtime's assign coerces it, then stored. For a local of a length
 * other than 6, 12 and 14 digits, timeValue raises the old error.
 */
private class TimeIntoLocal(
    val type: NumberType,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val value = timeValue(type, TimeStampValue.now())
        f.sync.loadValue(
            f,
            slot,
            com.smeup.rpgparser.interpreter
                .coerce(value, type),
        )
        return NORMAL
    }
}

/**
 * `X = X + n` or `X += n` into a number the old runtime holds: its own increment, which adds n to the value it holds
 * without coercing the result, and fails as it does (a value that is not a number).
 */
private class OldIncrement(
    val data: AbstractDataDefinition,
    val amount: Long,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.interpreter.increment(data, amount)
        return NORMAL
    }
}

/**
 * The quotient of DIV into a number the old runtime holds, as the old div computes it (div.kt, without MVR): the
 * dividend divided with DECIMAL128, set to the decimals of the target, half up with (H) and else truncated.
 */
private class OldDivValue(
    val dividend: LongExpr,
    val divisor: LongExpr,
    val type: NumberType,
    val halfUp: Boolean,
) : ValueExpr() {
    /** The quotient on longs when operands and result fit one (see [LongQuotient]). */
    private val longQuotient = LongQuotient.of(dividend.scale, divisor.scale, type.decimalDigits, null)

    override fun value(f: Frame): Value {
        if (longQuotient != null) {
            try {
                return DecimalValue(
                    BigDecimal.valueOf(longQuotient.quotient(dividend.eval(f), divisor.eval(f), halfUp), type.decimalDigits),
                )
            } catch (e: RuntimeException) {
                // A big operand, an overflow, a division by zero: the BigDecimal path, which raises the old error
            }
        }
        val quotient = dividend.big(f).divide(divisor.big(f), MathContext.DECIMAL128)
        return DecimalValue(quotient.setScale(type.decimalDigits, if (halfUp) RoundingMode.HALF_UP else RoundingMode.DOWN))
    }
}

/** EVAL of [value] into [local], a numeric local of a native procedure, stored as the old assign stores it (see [storeInLocal]). */
private class LocalAssign(
    val local: AbstractDataDefinition,
    val slot: Int,
    val value: ValueExpr,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        storeInLocal(f, local, slot, value.value(f))
        return NORMAL
    }
}

/**
 * EVAL of [value], in a native procedure, into [data], a numeric variable of the program held in its [slot]: stored as
 * the old assign stores it (see [storeInLocal]), and marked to be written back to the symbol table.
 */
private class ProgramSlotAssign(
    val data: AbstractDataDefinition,
    val slot: Int,
    val value: ValueExpr,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        storeInLocal(f, data, slot, value.value(f))
        f.dirty[slot] = true
        return NORMAL
    }
}

/** EVAL of [value] into [data], assigned as the old runtime assigns it (see [assignThroughOld]). */
private class OldAssign(
    val stmt: Statement,
    val data: AbstractDataDefinition,
    val slot: Int,
    val value: ValueExpr,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        assignThroughOld(f, data, slot, value.value(f))
        return NORMAL
    }
}

/** %PARMS: the arguments passed to the program (or procedure) the interpreter runs, kept in its status. */
private object ParmsOf : LongExpr(0) {
    override fun eval(f: Frame): Long =
        f.interpreter
            .getStatus()
            .callerParams
            .toLong()

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/** %TIMESTAMP(): the current timestamp. */
private object TimeStampNow : ValueExpr() {
    override fun value(f: Frame): Value = TimeStampValue.now()
}

/** %TIMESTAMP of a string: the timestamp it gives, as the old runtime parses it. */
private class TimeStampOf(
    val string: ValueExpr,
) : ValueExpr() {
    override fun value(f: Frame): Value = TimeStampValue.of((string.value(f) as StringValue).value)
}

/** %DIFF: durationBetween of the two values, an IntValue in every unit, as the old runtime computes it. */
private class DiffOf(
    val first: ValueExpr,
    val second: ValueExpr,
    val code: DurationCode,
) : LongExpr(0) {
    override fun eval(f: Frame): Long {
        val v1 = first.value(f)
        val v2 = second.value(f)
        return (durationBetween(v1, v2, code) as IntValue).value
    }

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/** SUBDUR: durationBetween of the two values, as %DIFF computes it, assigned as the old runtime assigns it. */
private class NativeSubDur(
    val stmt: SubDurStmt,
    val minuend: ValueExpr,
    val subtrahend: ValueExpr,
    val target: AbstractDataDefinition,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val v1 = minuend.value(f)
        val v2 = subtrahend.value(f)
        assignThroughOld(f, target, slot, durationBetween(v1, v2, stmt.durationCode))
        return NORMAL
    }
}

/**
 * SUBDUR into a numeric local of a native procedure, which only its slot holds: durationBetween of the two values of
 * the program, coerced to the type of the local and checked as the old runtime's assign does it (a value too long for
 * the local fails with the same error), then stored.
 */
private class SubDurIntoLocal(
    val stmt: SubDurStmt,
    val minuend: ValueExpr,
    val subtrahend: ValueExpr,
    val local: AbstractDataDefinition,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val v1 = minuend.value(f)
        val v2 = subtrahend.value(f)
        storeInLocal(f, local, slot, durationBetween(v1, v2, stmt.durationCode))
        return NORMAL
    }
}

/**
 * [value] stored into [local], a local of a native procedure that only its [slot] holds, as the old runtime's assign
 * stores it: coerced to the type of the local and checked (a value too long for the local fails with the same error).
 */
private fun storeInLocal(
    f: Frame,
    local: AbstractDataDefinition,
    slot: Int,
    value: Value,
) {
    val coerced =
        com.smeup.rpgparser.interpreter
            .coerce(value, local.type)
    if (!local.canBeAssigned(coerced)) throw notAssignable(local.name, local.type, coerced)
    f.sync.loadValue(f, slot, coerced)
}

/** KLIST: its fields registered under its name, upper case, as the old runtime registers them. */
private class KList(
    val name: String,
    val fields: List<String>,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.interpreter.getStatus().klists[name] = fields
        return NORMAL
    }
}

/** PLIST: the old runtime reads each parameter it finds by name, which fails only where reading it fails. */
private class Plist(
    val names: Array<String>,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val table = f.interpreter.getGlobalSymbolTable()
        for (name in names) if (table.contains(name)) table[name]
        return NORMAL
    }
}

/** A statement that does nothing. */
private object Nop : NativeStmt() {
    override fun exec(f: Frame) = NORMAL
}

/** BITON and BITOFF, which the old runtime does not run: it calls onMockStatement, as the old runtime does. */
private class MockCall(
    val stmt: MockStatement,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        if (stmt.isMock()) {
            f.interpreter
                .getConfiguration()
                .jarikoCallback
                .onMockStatement(stmt)
        }
        return NORMAL
    }
}

/** The value of EVALR (rightAdjusted): the last [size] characters, or the value after blanks up to [size]. */
private class RightAdjusted(
    val value: StrExpr,
    val size: Int,
) : StrExpr() {
    private val out = CharArray(size)

    override fun eval(f: Frame) {
        value.eval(f)
        val n = f.viewTo - f.viewFrom
        if (n >= size) {
            System.arraycopy(f.viewArray, f.viewTo - size, out, 0, size)
        } else {
            out.fill(' ', 0, size - n)
            System.arraycopy(f.viewArray, f.viewFrom, out, size - n, n)
        }
        f.view(out, 0, size, size, false)
    }
}

/**
 * TESTN as the old runtime runs it: HI when the whole value matches -?[0-9]+(\.[0-9]+)?, else EQ when it is only
 * whitespace (Kotlin's trim), else LO when it starts with a blank, else no indicator; the indicators of the
 * statement are all set.
 */
private class Testn(
    val stmt: TestnStmt,
    val value: StrExpr,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        value.eval(f)
        val a = f.viewArray
        val from = f.viewFrom
        val to = f.viewTo
        val t = BooleanValue.TRUE
        val n = BooleanValue.FALSE
        when {
            isNumber(a, from, to) -> f.interpreter.setIndicators(stmt, t, n, n)
            (from until to).all { a[it].isWhitespace() } -> f.interpreter.setIndicators(stmt, n, n, t)
            a[from] == ' ' -> f.interpreter.setIndicators(stmt, n, t, n)
            else -> f.interpreter.setIndicators(stmt, n, n, n)
        }
        return NORMAL
    }

    /** Whether characters [from, to) match -?[0-9]+(\.[0-9]+)? as a whole. */
    private fun isNumber(
        a: CharArray,
        from: Int,
        to: Int,
    ): Boolean {
        var i = from
        if (i < to && a[i] == '-') i++
        val digits = i
        while (i < to && a[i] in '0'..'9') i++
        if (i == digits) return false
        if (i == to) return true
        if (a[i] != '.') return false
        i++
        val decimals = i
        while (i < to && a[i] in '0'..'9') i++
        return i > decimals && i == to
    }
}

/** A three-way comparison of two values: negative, zero or positive. */
private abstract class Comparison {
    abstract fun compare(f: Frame): Int
}

private class NumberComparison(
    val l: LongExpr,
    val r: LongExpr,
) : Comparison() {
    private val scale = maxOf(l.scale, r.scale)

    override fun compare(f: Frame): Int =
        try {
            rescale(l.eval(f), l.scale, scale).compareTo(rescale(r.eval(f), r.scale, scale))
        } catch (e: ArithmeticException) {
            l.big(f).compareTo(r.big(f))
        }
}

private class StringComparison(
    val left: StrExpr,
    val right: StrExpr,
    val charset: java.nio.charset.Charset,
    /** The buffer the left value is copied to before the right one is computed; -1 when it is stable. */
    val buffer: Int,
) : Comparison() {
    override fun compare(f: Frame): Int {
        left.eval(f)
        var a = f.viewArray
        var aFrom = f.viewFrom
        var aTo = f.viewTo
        if (buffer >= 0) {
            val size = aTo - aFrom
            val copy = f.buffer(buffer, size, 0)
            System.arraycopy(a, aFrom, copy, 0, size)
            a = copy
            aFrom = 0
            aTo = size
        }
        right.eval(f)
        return orderedChars(a, aFrom, aTo, f.viewArray, f.viewFrom, f.viewTo, charset)
    }
}

/** Two indicators compared as BooleanValue.compareTo compares them: *OFF before *ON. */
private class BooleanComparison(
    val l: BoolExpr,
    val r: BoolExpr,
) : Comparison() {
    override fun compare(f: Frame): Int = l.eval(f).compareTo(r.eval(f))
}

/**
 * A string compared with an indicator as StringValue.compareTo compares them: 0 when the string is an integer (isInt:
 * digits, a leading minus allowed) whose toInt is the 1 or 0 of the indicator ("1" and "01" equal *ON), else 1
 * (greater); toInt of more digits than an Int holds fails, as there.
 */
private class StringBooleanComparison(
    val l: StrExpr,
    val r: BoolExpr,
) : Comparison() {
    override fun compare(f: Frame): Int {
        l.eval(f)
        val text = String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom)
        val b = if (r.eval(f)) 1 else 0
        return if (text.isInt() && text.toInt() == b) 0 else 1
    }
}

/**
 * A string compared with a figurative constant of a single character, filled to the length of the string, as compare
 * compares them since jariko issue 1001 (compareWithFigurative): `*BLANKS` (' '), and `*ON` and `*OFF` written as such
 * ('1' and '0', see asOperandOf). 0 when every character is [fill] (an empty string included), else the order in
 * [charset] of the string and the filled constant (stringComparison).
 */
private class FilledComparison(
    val l: StrExpr,
    val fill: Char,
    val charset: java.nio.charset.Charset,
) : Comparison() {
    override fun compare(f: Frame): Int {
        l.eval(f)
        val a = f.viewArray
        val from = f.viewFrom
        val to = f.viewTo
        for (i in from until to) {
            if (a[i] != fill) {
                // Only when they differ: the filled constant, to compare from the first character that differs, read
                // from characters made once (never written) when it is not longer
                val n = to - i
                val filled = if (n <= prefilled.size) prefilled else CharArray(n) { fill }
                return compareChars(a, i, to, filled, 0, n, charset)
            }
        }
        return 0
    }

    private val prefilled = CharArray(FILLED_LENGTH) { fill }
}

/** The characters of the constant [FilledComparison] holds ready, without allocating at each comparison. */
private const val FILLED_LENGTH = 256

/** Two values the old runtime holds compared by the old compare (compareExpressions), its own function. */
private class OldValueComparison(
    val l: ValueExpr,
    val r: ValueExpr,
    val charset: java.nio.charset.Charset,
) : Comparison() {
    override fun compare(f: Frame): Int = compare(l.value(f), r.value(f), charset)
}

/** [test] on the sign of [comparison]: the condition of a DOWxx or DOUxx of strings. */
private class ComparisonTest(
    val comparison: Comparison,
    val test: (Int) -> Boolean,
) : BoolExpr() {
    override fun eval(f: Frame): Boolean = test(comparison.compare(f))
}

/** COMP: HI when factor 1 is greater, LO when it is smaller, EQ otherwise, as CompStmt sets them. */
private class Comp(
    val stmt: WithRightIndicators,
    val comparison: Comparison,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        compareAndSet(f, stmt, comparison)
        return NORMAL
    }
}

/** Compares, sets the HI, LO and EQ indicators of [stmt] as COMP and CABxx do, and gives the comparison. */
private fun compareAndSet(
    f: Frame,
    stmt: WithRightIndicators,
    comparison: Comparison,
): Int {
    val c = comparison.compare(f)
    val t = BooleanValue.TRUE
    val n = BooleanValue.FALSE
    when {
        c > 0 -> f.interpreter.setIndicators(stmt, t, n, n)
        c < 0 -> f.interpreter.setIndicators(stmt, n, t, n)
        else -> f.interpreter.setIndicators(stmt, n, n, t)
    }
    return c
}

/** GOTO: the exception the old runtime throws, which the main body or the subroutine around it stops (see Jumps). */
private class Goto(
    val jump: GotoException,
) : NativeStmt() {
    override fun exec(f: Frame): Int = throw jump
}

/**
 * CABxx: compares and sets the indicators as COMP, then jumps as GOTO when the comparison holds (always without
 * operator), as ComparisonOperator.verify decides.
 */
private class Cab(
    val stmt: WithRightIndicators,
    val comparison: Comparison,
    operator: ComparisonOperator?,
    val jump: GotoException,
) : NativeStmt() {
    private val whenEqual =
        operator == null || operator == ComparisonOperator.EQ || operator == ComparisonOperator.GE || operator == ComparisonOperator.LE
    private val whenSmaller =
        operator == null || operator == ComparisonOperator.LE || operator == ComparisonOperator.LT || operator == ComparisonOperator.NE
    private val whenGreater =
        operator == null || operator == ComparisonOperator.GE || operator == ComparisonOperator.GT || operator == ComparisonOperator.NE

    override fun exec(f: Frame): Int {
        val c = compareAndSet(f, stmt, comparison)
        if (if (c == 0) {
                whenEqual
            } else if (c < 0) {
                whenSmaller
            } else {
                whenGreater
            }
        ) {
            throw jump
        }
        return NORMAL
    }
}

/**
 * The statements of a main body or of a subroutine flattened as the old runtime's unwrap() flattens them, where a
 * GOTO resumes: from the TAG on, each statement runs whole (a nested block with all its statements), then the one
 * after it in the flat order (the statement after the block, for the last one of a block), as executeUnwrappedAt runs
 * them. So a GOTO into a loop runs the rest of its body once, and goes on after the loop.
 */
internal class Jumps(
    val stmts: Array<NativeStmt>,
    val next: IntArray,
    /** The index of the first TAG of each name, lowercase as indexOfTag compares them. */
    val tags: HashMap<String, Int>,
    /** Whether this is the main body: LEAVE and ITER out of a loop go on as the exceptions of the old runtime. */
    val isMain: Boolean,
    /** The statements [stmts] were compiled from, which the old runtime runs once handed over (see [Frame.handedOver]). */
    private val source: List<UnwrappedStatementData>,
) {
    /**
     * The last tag looked up, with its index: a GOTO throws the same exception, so the same tag string, at every pass
     * of a loop made of jumps. One immutable object, since the program may run on several threads at once.
     */
    private var last = TagIndex("", -1)

    fun indexOf(tag: String): Int {
        val hit = last
        if (hit.tag === tag) return hit.index
        val index = tags[tag.lowercase()] ?: -1
        last = TagIndex(tag, index)
        return index
    }

    fun runFrom(
        index: Int,
        f: Frame,
    ): Int {
        if (Thread.currentThread().isInterrupted) throw InterruptedException()
        if (f.handedOver) return goOnFrom(index, f)
        var i = index
        while (i < stmts.size) {
            val signal = stmts[i].exec(f)
            if (signal != NORMAL) {
                if (signal == HANDED_OVER) return goOnFrom(i + next[i] + 1, f)
                if (!isMain) return signal
                when (signal) {
                    LEAVE, HANDED_OVER_LEAVE -> throw LeaveException()
                    ITER, HANDED_OVER_ITER -> throw IterException()
                    else -> return signal
                }
            }
            i += next[i] + 1
        }
        return NORMAL
    }

    /** The statements from [index] on, on the old runtime (see [Frame.handedOver]). */
    private fun goOnFrom(
        index: Int,
        f: Frame,
    ): Int {
        if (!isMain) return f.signalOfOld { f.interpreter.executeUnwrappedAt(source, index) }
        f.interpreter.executeUnwrappedAt(source, index)
        return HANDED_OVER
    }
}

private class TagIndex(
    val tag: String,
    val index: Int,
)

/** The tag a GOTO goes to: [t] is a GotoException or a GotoTopLevelException, null otherwise. */
private fun tagOf(t: Throwable): String? =
    when (t) {
        is GotoException -> t.tag
        is GotoTopLevelException -> t.tag
        else -> null
    }

/** Whether the two ranges are the same characters once their trailing whitespace is removed (trimEnd). */
private fun trimmedEquals(
    a: CharArray,
    aFrom: Int,
    aTo: Int,
    b: CharArray,
    bFrom: Int,
    bTo: Int,
): Boolean {
    var aEnd = aTo
    while (aEnd > aFrom && a[aEnd - 1].isWhitespace()) aEnd--
    var bEnd = bTo
    while (bEnd > bFrom && b[bEnd - 1].isWhitespace()) bEnd--
    return java.util.Arrays.equals(a, aFrom, aEnd, b, bFrom, bEnd)
}

private class LogicalConditionExpr(
    val condition: BoolExpr,
    val ands: Array<BoolExpr>,
    val ors: Array<BoolExpr>,
) : BoolExpr() {
    override fun eval(f: Frame): Boolean {
        if (ands.any { !it.eval(f) } && !ors.any { it.eval(f) }) return false
        if (condition.eval(f)) return true
        return ors.any { it.eval(f) }
    }
}

private class NotBoolExpr(
    val e: BoolExpr,
) : BoolExpr() {
    override fun eval(f: Frame) = !e.eval(f)
}

// Statements

/** A native statement with the error handling the old runtime gives every statement. */
private class Wrapped(
    val stmt: Statement,
    val native: NativeStmt,
) : NativeStmt() {
    override fun exec(f: Frame): Int =
        try {
            native.exec(f)
        } catch (t: Throwable) {
            throw f.statementError(stmt, t)
        }
}

/**
 * A statement with conditioning indicators (and AND/OR lines): it runs only when they allow it. The indicators are
 * never native: they are read from the old runtime, whose map may be replaced (a procedure shares its caller's).
 * The check is the one of InternalInterpreter.isExecutable, on arrays built once: read from the last indicator to
 * the first, an indicator joins the group of the one read before it when that one has level AND, and starts a new
 * group otherwise; the statement runs when all the conditions of at least one group are true. A single indicator
 * condition is a group of one.
 */
private class Conditioned(
    stmt: Statement,
    val native: NativeStmt,
) : NativeStmt() {
    private val keys: IntArray
    private val negate: BooleanArray
    private val and: BooleanArray

    init {
        val continued = stmt.continuedIndicators
        if (continued.isEmpty()) {
            val condition = stmt.indicatorCondition!!
            keys = intArrayOf(condition.key)
            negate = booleanArrayOf(condition.negate)
            and = booleanArrayOf(false)
        } else {
            keys = IntArray(continued.size) { continued[it].key }
            negate = BooleanArray(continued.size) { continued[it].negate }
            and = BooleanArray(continued.size) { continued[it].level == "AND" }
        }
    }

    override fun exec(f: Frame): Int = if (allowed(f.interpreter.getStatus().indicators)) native.exec(f) else NORMAL

    private fun allowed(indicators: HashMap<IndicatorKey, BooleanValue>): Boolean {
        var groupIsTrue = true
        var groupIsOpen = false
        for (i in keys.size - 1 downTo 0) {
            val key = keys[i]
            val value = if (indicators is IndicatorMap) indicators.valueOf(key) else indicators[key] ?: BooleanValue.FALSE
            groupIsTrue = groupIsTrue && value.value != negate[i]
            groupIsOpen = true
            if (!and[i]) {
                if (groupIsTrue) return true
                groupIsTrue = true
                groupIsOpen = false
            }
        }
        return groupIsOpen && groupIsTrue
    }
}

/** Statements that reach data only through the DataRefExpr in them (and indicators, which never are native). */
private val TRANSPARENT =
    setOf(
        EvalStmt::class,
        EvalRStmt::class,
        SubDurStmt::class,
        MoveStmt::class,
        MoveAStmt::class,
        MoveLStmt::class,
        IfStmt::class,
        SelectStmt::class,
        SetStmt::class,
        CompStmt::class,
        ZAddStmt::class,
        ZSubStmt::class,
        AddStmt::class,
        SubStmt::class,
        MultStmt::class,
        DivStmt::class,
        MvrStmt::class,
        TimeStmt::class,
        DisplayStmt::class,
        DoStmt::class,
        DowStmt::class,
        DouStmt::class,
        DOWxxStmt::class,
        DOUxxStmt::class,
        ForStmt::class,
        LeaveStmt::class,
        IterStmt::class,
        CatStmt::class,
        ScanStmt::class,
        XFootStmt::class,
        // The array it names, or the array of the %SUBARR it names
        SortAStmt::class,
        SubstStmt::class,
        XlateStmt::class,
        CheckStmt::class,
        CheckrStmt::class,
        LookupStmt::class,
        // Jumps: CABxx names its factors, and its indicators are not data
        TagStmt::class,
        GotoStmt::class,
        CabStmt::class,
        // When it clears a variable or an array (see clearsOnlyItself)
        ClearStmt::class,
    )

/**
 * Whether [stmt] clears only the variable it names: a string or a number, or an array of them, or a data structure
 * (its fields live in its storage, reached through the structure as by EVAL DS = value). A record format clears
 * fields it names by name, which the statement does not name.
 */
private fun clearsOnlyItself(stmt: ClearStmt): Boolean {
    val type = (stmt.value as? DataRefExpr)?.variable?.referred?.type ?: return false
    val scalar = (type as? ArrayType)?.element ?: type
    return scalar is StringType || scalar is NumberType || type is DataStructureType || type is OccurableDataStructureType
}

/** A procedure that [DelegatedStmt.named] assumes a call finds by [name] (see [CallGuard.holds]). */
private class CallGuard(
    val name: String,
    val procedure: CompilationUnit,
) {
    /** Whether the call still finds that procedure: the system interface could give another function. */
    fun holds(f: Frame): Boolean =
        (f.interpreter.getSystemInterface().findFunction(f.interpreter.getGlobalSymbolTable(), name) as? RpgFunction)
            ?.compilationUnit === procedure
}

private val NO_CALLS = emptyArray<CallGuard>()

private val NO_COPY_OUT = IntArray(0)

/** CALLP run natively (see compileCallP); its value, if the procedure gives one, is not used. */
private class CallPNative(
    val step: CallStep,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        step.run(f)
        return NORMAL
    }
}

/** CALLP inside a procedure whose arguments make calls: those calls first, in the old order, then its own (last). */
private class CallsNative(
    val steps: Array<CallStep>,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        for (step in steps) step.run(f)
        return NORMAL
    }
}

/** What runs on the old runtime: it names [named] (null for any data), synchronized around it. */
private interface Delegation {
    val named: Set<AbstractDataDefinition>?

    fun resolve(
        slots: SlotMap,
        synced: BooleanArray,
    )
}

/**
 * A statement the native runtime does not support: it runs on the old one, with the values synchronized. When the
 * data it reaches is known only those native values are synchronized, else all of them.
 */
private class DelegatedStmt(
    val stmt: Statement,
    override val named: Set<AbstractDataDefinition>?,
    private val blocks: BlockSources,
    /** The procedures [named] counts on: when a call finds another function, every variable is synchronized. */
    val calls: Array<CallGuard> = NO_CALLS,
) : NativeStmt(),
    Delegation {
    private val single = listOf(stmt)

    /** The slots to synchronize, null for all of them. */
    private var touched: IntArray? = null

    override fun resolve(
        slots: SlotMap,
        synced: BooleanArray,
    ) {
        touched = named?.mapNotNull { slots[it] }?.filter { synced[it] }?.toIntArray()
    }

    override fun exec(f: Frame): Int {
        val touched = if (calls.isEmpty() || calls.all { it.holds(f) }) touched else null
        if (touched == null) f.sync.flush(f) else f.sync.flush(f, touched)
        val signal =
            try {
                f.interpreter.execute(single)
                NORMAL
            } catch (e: LeaveException) {
                LEAVE
            } catch (e: IterException) {
                ITER
            } catch (e: ControlFlowException) {
                // LEAVESR and the like: the statement may have changed variables before it
                if (touched == null) f.sync.loadOrHandOver(f, onlyChanged = false, blocks) else f.sync.load(f, touched)
                throw e
            } catch (e: InterpreterProgramStatusErrorException) {
                // An error a MONITOR can catch: the program goes on with what the statement changed before it
                if (touched == null) f.sync.loadOrHandOver(f, onlyChanged = false, blocks) else f.sync.load(f, touched)
                throw e
            }
        if (touched != null) {
            f.sync.load(f, touched)
        } else if (!f.sync.loadOrHandOver(f, onlyChanged = true, blocks)) {
            return if (signal == LEAVE) {
                HANDED_OVER_LEAVE
            } else if (signal == ITER) {
                HANDED_OVER_ITER
            } else {
                HANDED_OVER
            }
        }
        return signal
    }
}

/**
 * A CALL run without the old statement loop (see compileProgramCall): around it what InternalInterpreter.execute does
 * for a CallStmt when the native runtime may run (no logging, no statement callback, no copy blocks, no annotations):
 * the trace of the call, then [ProgramCall], the call module both runtimes share, which finds the program, passes the
 * PARM variables, runs it, gives the values back and sets the error indicator and %ERROR (which native code reads in
 * the old runtime: the frame has no copy of them). A name that is not a literal is evaluated twice, by the old
 * runtime: for the trace, before it starts (see toTracePoint), then for the call. A called program can read and assign
 * any variable of its caller through the program stack, so, as when the statement is delegated, every native variable
 * is written to the symbol table before the call and read again after it. For the same reason the caller is a
 * [SymbolTableCaller], not the frame: the values passed are already there, and the values given back must be. In a
 * native [procedure] its locals are given to a symbol table of their own around the call (see [ProcedureCaller]).
 */
private class NativeCall(
    val stmt: CallStmt,
    val procedure: ProcedureCaller?,
    private val blocks: BlockSources,
) : NativeStmt() {
    private val call = stmt.programCall

    /** The trace of a call by a literal name; null when the name is evaluated at each call. */
    private val literalTrace =
        (stmt.expression as? StringLiteral)?.let { JarikoTrace(JarikoTraceKind.CallStmt, it.value.trim()) }

    override fun exec(f: Frame): Int {
        f.sync.flush(f)
        val interpreter = f.interpreter
        val caller = procedure?.callerOf(f) ?: SymbolTableCaller(interpreter)
        try {
            val trace = literalTrace ?: JarikoTrace(JarikoTraceKind.CallStmt, caller.programName(stmt.expression))
            interpreter.getConfiguration().jarikoCallback.traceBlock(trace) { call.execute(caller) }
        } catch (e: ControlFlowException) {
            f.sync.load(f)
            throw e
        } catch (e: InterpreterProgramStatusErrorException) {
            // An error a MONITOR can catch: the program goes on with what the call gave back before it
            if (procedure == null) {
                f.sync.loadOrHandOver(f, onlyChanged = false, blocks)
            } else {
                f.sync.load(f)
                procedure.load(f)
            }
            throw e
        }
        if (procedure == null) return if (f.sync.loadOrHandOver(f, onlyChanged = true, blocks)) NORMAL else HANDED_OVER
        // The rest of a native procedure cannot be handed over: its locals are in the frame only
        f.sync.loadChanged(f)
        procedure.load(f)
        return NORMAL
    }
}

/**
 * The caller of a CALL in a native [procedure], as the old runtime would hold it: an interpreter of the procedure, whose
 * symbol table has the program's as its parent. The program called cannot see the locals (the program stack has only
 * programs), so the table gets only those the CALL names ([locals], in [localSlots]), before the call, and they are read
 * again after it: a data structure and an array are passed as the very instance the slot holds. The interpreter is
 * made once for the frame: nothing it keeps from a call to the next is read, and while a call runs no other one of this
 * procedure does in the same frame.
 */
private class ProcedureCaller(
    val procedure: NativeProcedure,
    val locals: Array<AbstractDataDefinition>,
    val localSlots: IntArray,
) {
    fun callerOf(f: Frame): CallerData {
        val interpreter = procedure.interpreterOf(f)
        val table = interpreter.getGlobalSymbolTable()
        // STATIC data is written with the variables of the program
        for (i in locals.indices) if (!locals[i].static) table[locals[i]] = f.sync.valueOf(f, localSlots[i])
        val caller = SymbolTableCaller(interpreter)
        val errorSlot = procedure.errorSlot
        if (errorSlot < 0) return caller
        return object : CallerData by caller {
            override fun setError(on: Boolean) {
                f.longs[errorSlot] = if (on) 1 else 0
            }
        }
    }

    fun load(f: Frame) {
        val table = f.procedureInterpreters[procedure.index]!!.getGlobalSymbolTable()
        for (i in locals.indices) if (!locals[i].static) f.sync.loadValue(f, localSlots[i], table[locals[i]])
    }
}

/**
 * A statement on a database file, run by the file layer of the old runtime (the DBFile of the statement, its key built
 * and its record moved into the program as the statement's own execute does: see AbstractReadEqualStmt.executeRead),
 * without the old statement loop. The variables of [direct] that have a slot are read and written in the frame (see
 * [Fields]): the fields of its KLIST ([kList]) or its key variable ([key]), the fields of the record it reads or
 * stores, with the conversions of the old runtime. Before it, the other native variables it names ([named]: its key
 * expression, the fields that cannot go straight, its INFDS) are written to the symbol table: the old runtime reads
 * them there, and the fields it does not fill stay as they are. After it, only what it may have changed is read
 * again: the fields of the record that did not go straight when it read one ([record], not when the key was not found
 * or at the end of the file) and its INFDS ([infds]). When it is delegated instead, every variable it names is read
 * again.
 */
private class FileStmt(
    val stmt: Statement,
    override val named: Set<AbstractDataDefinition>,
    val record: Set<AbstractDataDefinition>,
    val infds: Set<AbstractDataDefinition>,
    val direct: Set<AbstractDataDefinition>,
    kList: Expression?,
    val key: AbstractDataDefinition?,
) : NativeStmt(),
    Delegation {
    private var touched = IntArray(0)
    private var filled = IntArray(0)
    private var infdsSlots = IntArray(0)

    /** The slot of each variable of [direct] that has one. */
    private var directSlots: Map<AbstractDataDefinition, Int> = emptyMap()

    /** The slot of [key], -1 when the old runtime evaluates the key. */
    private var keySlot = -1

    /** The name the old runtime keeps the KLIST by (see InternalInterpreter.toSearchValues), null for none. */
    private val kListName = kList?.render()?.uppercase(java.util.Locale.getDefault())

    /**
     * The variable each database field of a record read goes into, and each field of the KLIST read, by name, found
     * the first time it is met: [NO_TARGET] for one the old runtime fills or reads. Shared by the runs of the program.
     */
    private val fieldTargets = java.util.concurrent.ConcurrentHashMap<String, Target>()
    private val kListTargets = java.util.concurrent.ConcurrentHashMap<String, Target>()

    /** The variable each field stored is read from, by its name (see [Fields.valueOf]). */
    private val storeTargets = java.util.concurrent.ConcurrentHashMap<String, Target>()

    override fun resolve(
        slots: SlotMap,
        synced: BooleanArray,
    ) {
        val directs = HashMap<AbstractDataDefinition, Int>()
        for (data in direct) slots[data]?.takeIf { synced[it] }?.let { directs[data] = it }
        directSlots = directs
        // A variable of [direct] without a slot is held by the old runtime only: read and written there
        touched = named.mapNotNull { slots[it] }.filter { synced[it] }.toIntArray()
        filled = record.mapNotNull { slots[it] }.filter { synced[it] }.toIntArray()
        infdsSlots = infds.mapNotNull { slots[it] }.filter { synced[it] }.toIntArray()
        keySlot = key?.let { directs[it] } ?: -1
    }

    override fun exec(f: Frame): Int {
        f.sync.flush(f, touched)
        val interpreter = f.interpreter
        val fields = if (directSlots.isEmpty()) null else Fields(f)
        val read =
            try {
                when (stmt) {
                    is AbstractReadEqualStmt -> !stmt.executeRead(interpreter, fields).record.isEmpty()
                    is AbstractReadStmt -> !stmt.executeRead(interpreter, fields).record.isEmpty()
                    is AbstractSetStmt -> {
                        stmt.executeSet(interpreter, fields)
                        false
                    }
                    is AbstractStoreStmt -> {
                        stmt.executeStore(interpreter, fields)
                        false
                    }
                    else -> {
                        stmt.execute(interpreter)
                        false
                    }
                }
            } catch (e: ControlFlowException) {
                f.sync.load(f, touched)
                throw e
            } catch (e: InterpreterProgramStatusErrorException) {
                // An error a MONITOR can catch: the program goes on with what the statement changed before it
                f.sync.load(f, touched)
                throw e
            }
        if (read) f.sync.load(f, filled)
        f.sync.load(f, infdsSlots)
        return NORMAL
    }

    /** The variable of a slot a field goes into or comes from. */
    private class Target(
        val slot: Int,
        val data: AbstractDataDefinition?,
    )

    private fun targetOf(data: AbstractDataDefinition?): Target {
        val slot = data?.let { directSlots[it] } ?: return NO_TARGET
        return Target(slot, data)
    }

    /** The key, the record and the stored fields of one run of the statement, in the slots of [f]. */
    private inner class Fields(
        val f: Frame,
    ) : FileFields {
        override fun keyOf(
            searchArg: Expression,
            fileMetadata: FileMetadata,
            interpreter: InterpreterCore,
        ): List<String> {
            val kListName = kListName
            if (kListName != null) {
                // As InternalInterpreter.toSearchValues, each field read from its slot when it has one
                val internal = f.interpreter
                return kListSearchValues(internal.getStatus().klists[kListName]!!, fileMetadata) { name ->
                    var target = kListTargets[name]
                    if (target == null) {
                        target = targetOf(internal.getGlobalSymbolTable().dataDefinitionByName(name))
                        kListTargets[name] = target
                    }
                    if (target === NO_TARGET) internal[name] else f.sync.valueOf(f, target.slot)
                }
            }
            if (keySlot >= 0) return searchValuesOf(f.sync.valueOf(f, keySlot), fileMetadata)
            return searchArg.createKList(fileMetadata, interpreter)
        }

        override fun fill(
            dbFile: EnrichedDBFile,
            record: Record,
            interpreter: InterpreterCore,
        ) {
            // As InternalInterpreter.fillDataFrom, each field that has a slot decoded as its assign would store it
            val internal = f.interpreter
            if (record.isEmpty()) {
                internal.getStatus().lastFound.set(false)
                return
            }
            internal.getStatus().lastFound.set(true)
            record.forEach { field ->
                var target = fieldTargets[field.key]
                if (target == null) {
                    target = targetOf(internal.dataDefinitionOfField(dbFile, field.key))
                    fieldTargets[field.key] = target
                }
                if (target === NO_TARGET) {
                    internal.fillField(dbFile, field.key, field.value)
                } else {
                    f.sync.loadValue(f, target.slot, internal.assignedValue(target.data!!, StringValue(field.value)))
                    // Changed in the frame only: written to the symbol table when something reads it there
                    f.dirty[target.slot] = true
                }
            }
        }

        override fun valueOf(
            data: AbstractDataDefinition,
            interpreter: InterpreterCore,
        ): Value {
            // By name, checked against the very variable: the hash of a data definition walks all its properties
            var target = storeTargets[data.name]
            if (target == null) {
                target = targetOf(data)
                storeTargets[data.name] = target
            } else if (target !== NO_TARGET && target.data !== data) {
                target = targetOf(data)
            }
            return if (target === NO_TARGET) interpreter[data] else f.sync.valueOf(f, target.slot)
        }
    }

    private companion object {
        val NO_TARGET = Target(-1, null)
    }
}

/**
 * OPEN(E) or CLOSE(E) ([file]) in a native [procedure]: the old runtime runs it on the interpreter of the program, whose
 * status is not the one of the procedure (see procedureInterpreter). So %ERROR of the procedure is put there while it
 * runs (a printer file leaves it as it is), then taken back, and the one of the program is as before.
 */
private class ErrorOfProcedure(
    val file: FileStmt,
    val procedure: NativeProcedure,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val error = f.interpreter.getStatus().lastError
        val ofProgram = error.get()
        val slot = procedure.errorSlot
        error.set(slot >= 0 && f.longs[slot] != 0L)
        try {
            return file.exec(f)
        } finally {
            if (slot >= 0) f.longs[slot] = if (error.get()) 1 else 0
            error.set(ofProgram)
        }
    }
}

/**
 * Whether a record field, a key field or a field of a display record [data] goes straight between the file and its
 * native variable: a standalone variable (not a field of a data structure, whose storage is the structure's), neither
 * STATIC (kept in the static symbol table) nor a constant, of a type the slots hold as values (numbers, strings,
 * indicators).
 */
private fun goesStraight(data: AbstractDataDefinition): Boolean =
    data !is FieldDefinition &&
        !data.static &&
        !data.const &&
        (data.type is NumberType || data.type is BooleanType || data.type is StringType)

/**
 * EXFMT (see compileExfmt), by the old runtime's own code ([ExfmtStmt.exchange]: the fields of the record given to
 * the onExfmt callback with the values the symbol table holds, to which the variables of the record, [named] and
 * [direct], are written first: only those changed natively since the last copy). Each field of the response is assigned to the variable of its name as the old runtime finds and
 * assigns it (copyRecordFieldsIntoDataDefinitions): one that has a slot and goes straight ([goesStraight]) gets in its
 * slot the value its assign would store (InternalInterpreter.assignedValue), marked as changed natively; any other by
 * the old runtime's assign, its slot (if it has one) written to the symbol table before and read again after. The
 * response may name any variable: its slot is found by the variable at each run.
 */
private class NativeExfmt(
    val stmt: ExfmtStmt,
    override val named: Set<AbstractDataDefinition>,
    /** The fields of the record that go straight ([goesStraight]): native in loops too. */
    val direct: Set<AbstractDataDefinition>,
    /** The display files the program was compiled with: those the old runtime reads in the status of the program. */
    val displayFiles: Map<String, com.smeup.dspfparser.linesclassifier.DSPF>,
) : NativeStmt(),
    Delegation {
    private var touched = IntArray(0)
    private var slots: SlotMap? = null
    private var synced = BooleanArray(0)

    override fun resolve(
        slots: SlotMap,
        synced: BooleanArray,
    ) {
        this.slots = slots
        this.synced = synced
        touched = (named + direct).mapNotNull { slots[it] }.filter { synced[it] }.toIntArray()
    }

    override fun exec(f: Frame): Int {
        val interpreter = f.interpreter
        // Another status (not the program's own display files): the old runtime finds the record there
        if (interpreter.getStatus().displayFiles !== displayFiles) {
            f.sync.flush(f)
            try {
                stmt.execute(interpreter)
            } finally {
                f.sync.load(f)
            }
            return NORMAL
        }
        f.sync.flush(f, touched)
        val response = stmt.exchange(interpreter)
        copyRecordFieldsIntoDataDefinitions(interpreter, response) { data, value -> assign(f, data, value) }
        return NORMAL
    }

    private fun assign(
        f: Frame,
        data: AbstractDataDefinition,
        value: Value,
    ) {
        val slot = slots?.get(data)?.takeIf { synced[it] } ?: -1
        if (slot < 0) {
            f.interpreter.assign(data, value)
        } else if (goesStraight(data)) {
            f.sync.loadValue(f, slot, f.interpreter.assignedValue(data, value))
            // Changed in the frame only: written to the symbol table when something reads it there
            f.dirty[slot] = true
        } else {
            val only = intArrayOf(slot)
            f.sync.flush(f, only)
            try {
                f.interpreter.assign(data, value)
            } finally {
                f.sync.load(f, only)
            }
        }
    }
}

/**
 * CLEAR of a record format (see compileRecordFormatClear): *BLANKS assigned to each of [fields] in its order, as the
 * old runtime's assign of a record format does: into the slot of a variable of [direct] that has one, with the value
 * its assign would store (InternalInterpreter.assignedValue: coerce, the check of set, coerceForStore), marked as
 * changed natively; any other field by the old runtime's assign, in the symbol table. The native variables of [named]
 * (the fields that do not go straight) are written to the symbol table before and read back after.
 */
private class RecordFormatClear(
    val fields: Array<AbstractDataDefinition>,
    override val named: Set<AbstractDataDefinition>,
    val direct: Set<AbstractDataDefinition>,
) : NativeStmt(),
    Delegation {
    private var touched = IntArray(0)

    /** The slot of each field, -1 for those the old runtime assigns. */
    private var fieldSlots = IntArray(fields.size) { -1 }

    override fun resolve(
        slots: SlotMap,
        synced: BooleanArray,
    ) {
        fieldSlots = IntArray(fields.size) { i -> fields[i].takeIf { it in direct }?.let { slots[it] }?.takeIf { synced[it] } ?: -1 }
        touched = named.mapNotNull { slots[it] }.filter { synced[it] }.toIntArray()
    }

    override fun exec(f: Frame): Int {
        f.sync.flush(f, touched)
        val interpreter = f.interpreter
        try {
            for (i in fields.indices) {
                val slot = fieldSlots[i]
                if (slot < 0) {
                    interpreter.assign(fields[i], BlanksValue)
                } else {
                    f.sync.loadValue(f, slot, interpreter.assignedValue(fields[i], BlanksValue))
                    // Changed in the frame only: written to the symbol table when something reads it there
                    f.dirty[slot] = true
                }
            }
        } finally {
            f.sync.load(f, touched)
        }
        return NORMAL
    }
}

private class Traced(
    val trace: JarikoTrace,
    val body: NativeStmt,
) : NativeStmt() {
    override fun exec(f: Frame): Int =
        f.interpreter
            .getConfiguration()
            .jarikoCallback
            .traceBlock(trace) { body.exec(f) }
}

private class Signal(
    val signal: Int,
) : NativeStmt() {
    override fun exec(f: Frame) = signal
}

/**
 * The largest unscaled value a numeric variable of [data] holds: InternalInterpreter.set refuses a value with more
 * digits than its type, or, for an integer (I) or unsigned (U) field, beyond its byte range (see refuseDigits and
 * NumberType.holdsIntegerPartOf). Beyond 18 digits every long fits the digits.
 */
private fun digitLimit(data: AbstractDataDefinition): Long {
    val type = data.type as? NumberType ?: return Long.MAX_VALUE
    val digits = type.numberOfDigits
    val byDigits = if (digits <= LONG_DIGITS) TEN_POWERS[digits] - 1 else Long.MAX_VALUE
    val bits = type.size * 8
    return when {
        bits >= 64 -> byDigits
        type.rpgType == RpgType.INTEGER.rpgType -> minOf(byDigits, (1L shl (bits - 1)) - 1)
        type.rpgType == RpgType.UNSIGNED.rpgType -> minOf(byDigits, (1L shl bits) - 1)
        else -> byDigits
    }
}

/** The smallest unscaled value a numeric variable of [data] holds (see [digitLimit]): 0 for an unsigned field. */
private fun lowLimit(data: AbstractDataDefinition): Long {
    val type = data.type as? NumberType ?: return Long.MIN_VALUE
    if (type.rpgType == RpgType.UNSIGNED.rpgType) return 0
    val digits = type.numberOfDigits
    val byDigits = if (digits <= LONG_DIGITS) -(TEN_POWERS[digits] - 1) else Long.MIN_VALUE
    val bits = type.size * 8
    // An integer field holds one more negative value than positive ones, as a two's complement
    return if (type.rpgType == RpgType.INTEGER.rpgType && bits < 64) maxOf(byDigits, -(1L shl (bits - 1))) else byDigits
}

/**
 * Raises the error of the old runtime for [v] (unscaled by [scale]), which has more digits than [data]: the value is
 * handed to its assign, whose check fails before anything is changed, as [PositionTarget] does.
 */
private fun refuseDigits(
    f: Frame,
    data: AbstractDataDefinition,
    v: Long,
    scale: Int,
    decimal: Boolean,
): Nothing {
    f.interpreter.assign(data, if (decimal || scale > 0) DecimalValue(BigDecimal.valueOf(v, scale)) else IntValue(rescale(v, scale, 0)))
    throw IllegalStateException("${data.name} accepted $v, which has more digits than its type")
}

/** As [refuseDigits], for a value beyond a long. */
private fun refuseBig(
    f: Frame,
    data: AbstractDataDefinition,
    v: BigDecimal,
    scale: Int,
): Nothing {
    f.interpreter.assign(data, DecimalValue(v.setScale(scale, RoundingMode.DOWN)))
    throw IllegalStateException("${data.name} accepted $v, which has more digits than its type")
}

/** Strings longer than this cost more to synchronize than a statement saves by running natively. */
private const val COSTLY_STRING_LENGTH = 1024

/** Whether copying [data] between the symbol table and the frame costs more than a native statement saves. */
private fun isCostlyToSync(data: AbstractDataDefinition) = (data.type as? StringType)?.let { it.length > COSTLY_STRING_LENGTH } ?: false

/**
 * A decimal [value] already scaled to the decimals of [slot]: in its long, or in [Frame.bigs] when it does not fit
 * (only a big variable can hold such a value).
 */
private fun storeDecimal(
    f: Frame,
    slot: Int,
    value: BigDecimal,
) {
    val unscaled = value.unscaledValue()
    if (unscaled.bitLength() < 64) {
        f.longs[slot] = unscaled.toLong()
        if (f.bigs.isNotEmpty()) f.bigs[slot] = null
    } else {
        f.bigs[slot] = value
    }
    f.decimal[slot] = true
    f.dirty[slot] = true
}

/** A decimal value, [unscaled] by the decimals of [slot], into its long (see the other [storeDecimal]). */
private fun storeDecimal(
    f: Frame,
    slot: Int,
    unscaled: Long,
) {
    f.longs[slot] = unscaled
    if (f.bigs.isNotEmpty()) f.bigs[slot] = null
    f.decimal[slot] = true
    f.dirty[slot] = true
}

/** 10 to the power of the index, up to 10^18. */
private val TEN_POWERS_LONG =
    LongArray(LONG_DIGITS + 1).also { p ->
        p[0] = 1
        for (i in 1 until p.size) p[i] = p[i - 1] * 10
    }

/** Whether [data] is a number of more than 18 digits, whose scaled value may not fit a long. */
private fun isBig(data: AbstractDataDefinition) = (data.type as? NumberType)?.let { it.numberOfDigits > LONG_DIGITS } ?: false

/**
 * A variable of more than 18 digits: its long while the value fits, else [Frame.bigs]; then [eval] raises the
 * ArithmeticException that sends the expression to its BigDecimal path, the one taken when a long overflows.
 */
private class BigVarExpr(
    val slot: Int,
    scale: Int,
) : LongExpr(scale) {
    override fun eval(f: Frame): Long {
        if (f.bigs[slot] != null) throw ArithmeticException()
        return f.longs[slot]
    }

    override fun isDecimal(f: Frame) = f.decimal[slot]

    override fun big(f: Frame): BigDecimal = f.bigs[slot] ?: BigDecimal.valueOf(f.longs[slot], scale)
}

/**
 * EVAL of a variable of more than 18 digits, coerced as [Assign] does; a value that does not fit a long goes to
 * [Frame.bigs]. An integer value that does not fit (the old runtime holds integers in a long) runs on the old runtime.
 */
private class BigAssign(
    override val stmt: Statement,
    val slot: Int,
    val value: LongExpr,
    val targetScale: Int,
    val fallback: DelegatedStmt,
    /** Whether the value is known to have at most 18 integer digits: an integer target then holds it natively. */
    val fitsLong: Boolean = false,
    /** The target: a decimal value with more digits than its type is refused as the old runtime refuses it. */
    val data: AbstractDataDefinition,
    /** ADD, SUB, Z-ADD or Z-SUB into a target that loses the high-order digits of a result too large for it. */
    val truncate: Boolean = false,
) : NativeStmt(),
    ReportsOwnErrors {
    private val low = lowLimit(data)

    // A decimal target holds any value natively
    override fun canFallBack() = targetScale == 0 && !fitsLong

    override fun exec(f: Frame): Int {
        // The fallback outside the try: the old runtime reports its own errors
        val stored =
            try {
                store(f)
            } catch (t: Throwable) {
                throw f.statementError(stmt, t)
            }
        return if (stored) NORMAL else fallback.exec(f)
    }

    /** False when the old runtime must run the statement. */
    private fun store(f: Frame): Boolean {
        // The kind first: the value may overwrite a variable the expression reads
        val decimal = value.isDecimal(f) || targetScale > 0
        val v =
            try {
                rescale(value.eval(f), value.scale, targetScale)
            } catch (e: ArithmeticException) {
                val type = data.type as NumberType
                val exact = value.big(f).setScale(targetScale, RoundingMode.DOWN)
                // An integer beyond a long: the old runtime computes it (a DecimalValue), cut if it cuts it
                if (!decimal && exact.unscaledValue().bitLength() >= 64) return false
                val number = if (truncate) exact.remainder(BigDecimal.TEN.pow(type.entireDigits)) else exact
                val unscaled = number.unscaledValue()
                if (unscaled.bitLength() >= 64) {
                    if (number.precision() > type.numberOfDigits || !type.holdsIntegerPartOf(number)) {
                        f.interpreter.assign(data, DecimalValue(number))
                    }
                    f.bigs[slot] = number
                    f.decimal[slot] = true
                    f.dirty[slot] = true
                    return true
                }
                unscaled.toLong()
            }
        // An unsigned target refuses a negative value (see lowLimit)
        if (v < low) refuseDigits(f, data, v, targetScale, decimal)
        f.longs[slot] = v
        f.bigs[slot] = null
        f.decimal[slot] = decimal
        f.dirty[slot] = true
        return true
    }
}

/**
 * `X = Y` with the same decimals: the value and its kind are copied (a decimal target always holds a DecimalValue).
 * It never fails, so it is not [Wrapped].
 */
private class CopyVar(
    val slot: Int,
    val source: Int,
    val decimalTarget: Boolean,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.decimal[slot] = decimalTarget || f.decimal[source]
        f.longs[slot] = f.longs[source]
        f.dirty[slot] = true
        return NORMAL
    }
}

/**
 * Consecutive [CopyVar] statements of a block, copied in their order, a copy reading what an earlier one wrote, with
 * the arrays of the frame read once instead of a call and three reads per copy.
 */
private class CopyRun(
    copies: List<CopyVar>,
) : NativeStmt() {
    /** How many statements it runs. */
    val size = copies.size

    private val slots = IntArray(copies.size) { copies[it].slot }
    private val sources = IntArray(copies.size) { copies[it].source }
    private val decimalTargets = BooleanArray(copies.size) { copies[it].decimalTarget }
    private val fanOut = sources.all { it == sources[0] } && slots.none { it == sources[0] }

    override fun exec(f: Frame): Int {
        val longs = f.longs
        val decimal = f.decimal
        val dirty = f.dirty
        if (fanOut) {
            val source = sources[0]
            val v = longs[source]
            val d = decimal[source]
            for (i in slots.indices) {
                val slot = slots[i]
                decimal[slot] = decimalTargets[i] || d
                longs[slot] = v
                dirty[slot] = true
            }
            return NORMAL
        }
        for (i in slots.indices) {
            val slot = slots[i]
            val source = sources[i]
            decimal[slot] = decimalTargets[i] || decimal[source]
            longs[slot] = longs[source]
            dirty[slot] = true
        }
        return NORMAL
    }
}

/**
 * ADD, SUB, Z-ADD and Z-SUB into a numeric variable of at most 18 digits that is neither integer nor unsigned: a result
 * with more integer digits than the target loses the high-order ones, and is then a DecimalValue, as
 * truncatedToIntegerDigitsOf gives it, where EVAL raises status 00103 (see Assign).
 */
private class FixedAssign(
    val slot: Int,
    val value: LongExpr,
    val targetScale: Int,
    /** The largest unscaled value the target holds (see digitLimit): 10^digits - 1. */
    val limit: Long,
) : NativeStmt() {
    private val modulus = limit + 1

    override fun exec(f: Frame): Int {
        // The kind first: the value may overwrite a variable the expression reads
        val decimal = value.isDecimal(f)
        var truncated = false
        var v =
            try {
                value.valueAt(f, targetScale)
            } catch (e: ArithmeticException) {
                truncated = true
                value
                    .big(f)
                    .setScale(targetScale, RoundingMode.DOWN)
                    .unscaledValue()
                    .remainder(BigInteger.valueOf(modulus))
                    .toLong()
            }
        if (v > limit || v < -limit) {
            v %= modulus
            truncated = true
        }
        f.longs[slot] = v
        f.decimal[slot] = decimal || truncated || targetScale > 0
        f.dirty[slot] = true
        return NORMAL
    }
}

/** The value Z-ADD assigns with ZAddLegacyFlag (legacyZAddValue, see Compilation.compileLegacyZAdd). */
private class LegacyZAddValue(
    val source: ValueExpr,
    val type: NumberType,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        val v = source.value(f)
        return if (v is NumberValue) legacyZAddValue(v, type) else v.truncatedToIntegerDigitsOf(type)
    }
}

/** UDATE, UYEAR, UMONTH or UDAY as the old zadd reads them: the old eval (the text of today's date), by asInt. */
private class OldIntegerOf(
    val expr: Expression,
) : ValueExpr() {
    override fun value(f: Frame): Value = f.interpreter.eval(expr).asInt()
}

/** A number for a field of a data structure, cut to its integer digits as ADD, SUB, Z-ADD and Z-SUB cut it. */
private class TruncatedValueExpr(
    val value: ValueExpr,
    val type: com.smeup.rpgparser.interpreter.Type,
) : ValueExpr() {
    override fun value(f: Frame): Value = value.value(f).truncatedToIntegerDigitsOf(type)
}

/**
 * An assignment, coerced as the old runtime coerces it: truncated toward zero to the decimals of the target. An
 * IntValue stays one in an integer variable; anything in a decimal variable is a DecimalValue.
 */
private class Assign(
    val slot: Int,
    val value: LongExpr,
    val targetScale: Int,
    val data: AbstractDataDefinition,
    /** The largest unscaled value the target holds (see digitLimit). */
    val limit: Long,
    /** The smallest (see lowLimit). */
    val low: Long,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        // The kind first: the value may overwrite a variable the expression reads
        val decimal = value.isDecimal(f)
        val v =
            try {
                value.valueAt(f, targetScale)
            } catch (e: ArithmeticException) {
                // Beyond a long, which no target of a long holds; big fails first where the old runtime fails
                refuseBig(f, data, value.big(f), targetScale)
            }
        if (v > limit || v < low) refuseDigits(f, data, v, targetScale, decimal)
        f.longs[slot] = v
        f.decimal[slot] = decimal || targetScale > 0
        f.dirty[slot] = true
        return NORMAL
    }
}

/** MOVE or MOVEL between integer variables (see Compilation.compileNumberMove). */
private class NumberMove(
    val source: Int,
    val sourceDigits: Int,
    val target: Int,
    val targetDigits: Int,
    val left: Boolean,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val sv = f.longs[source]
        val tv = f.longs[target]
        // The digits move without sign, as the old runtime moves them (see moveString)
        val v = abs(sv)
        val t = abs(tv)
        val digits =
            if (left) {
                if (sourceDigits <= targetDigits) {
                    val kept = TEN_POWERS[targetDigits - sourceDigits]
                    v * kept + t % kept
                } else {
                    v / TEN_POWERS[sourceDigits - targetDigits]
                }
            } else {
                if (sourceDigits <= targetDigits) {
                    val moved = TEN_POWERS[sourceDigits]
                    t / moved * moved + v
                } else {
                    v % TEN_POWERS[targetDigits]
                }
            }
        // The sign of the source when its rightmost digit is moved (MOVE always, MOVEL when the source covers the
        // whole target), otherwise the one the target had
        val negative = if (!left || sourceDigits >= targetDigits) sv < 0 else tv < 0
        f.longs[target] = if (negative) -digits else digits
        f.decimal[target] = false
        f.dirty[target] = true
        return NORMAL
    }
}

/** Characters a string statement reads. */
private abstract class CharSource {
    abstract fun get(f: Frame): CharArray
}

private class LiteralChars(
    val value: CharArray,
) : CharSource() {
    override fun get(f: Frame) = value
}

private class VarChars(
    val slot: Int,
) : CharSource() {
    override fun get(f: Frame) = f.chars[slot]!!
}

/**
 * CAT: factor 1 (the target when there is none) and factor 2, with factor 1 trimmed and that many blanks in between
 * when a number of blanks is given. The result keeps the length of the target: cut, or completed by the rest of the
 * target (by blanks with CAT(P)).
 */
private class NativeCat(
    val left: CharSource?,
    val right: CharSource,
    val target: Int,
    val fixedBlanks: Int,
    val pad: Boolean,
    val count: LongExpr? = null,
    val fallback: DelegatedStmt? = null,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        // The number of blanks, when it is not a literal (the factors, read first by the old runtime, only read data)
        var blanks = fixedBlanks
        if (count != null) {
            val n = count.eval(f)
            if (n < 0 || n > Int.MAX_VALUE) return fallback!!.exec(f)
            blanks = n.toInt()
        }
        val t = f.chars[target]!!
        val length = t.size
        val a = left?.get(f) ?: t
        val b = right.get(f)
        var from = 0
        var to = a.size
        if (blanks >= 0) {
            while (from < to && a[from].isWhitespace()) from++
            while (to > from && a[to - 1].isWhitespace()) to--
        }
        val gap = if (blanks >= 0) blanks else 0
        val total = (to - from).toLong() + gap + b.size
        // Built apart, then copied: the factors may be the target itself
        val out = f.scratch(length)
        var n = 0
        var k = from
        while (n < length && k < to) out[n++] = a[k++]
        var g = 0
        while (n < length && g < gap) {
            out[n++] = ' '
            g++
        }
        k = 0
        while (n < length && k < b.size) out[n++] = b[k++]
        System.arraycopy(out, 0, t, 0, n)
        if (pad && total < length) t.fill(' ', n, length)
        // Nothing is known about the blanks of the result; it is stored as a fixed-length value
        f.blankFrom[target] = length
        f.varyingValue[target] = false
        f.dirty[target] = true
        return NORMAL
    }
}

/**
 * A string expression computed on native characters, as the old runtime computes it. Its value is published on the
 * frame (see [Frame.view]): a view on a variable, a literal or a work buffer, valid until the next string expression.
 * [NativeFallback] means the old runtime would fail or do something unusual: the statement runs there instead.
 */
internal abstract class StrExpr {
    abstract fun eval(f: Frame)

    /**
     * Whether [eval] may raise [NativeFallback]: only a statement that can hand itself to the old runtime before
     * changing anything (see [StrAssign]) may use such an expression.
     */
    open val mayFallback: Boolean
        get() = false

    /**
     * Whether the value [eval] publishes stays as it is while another expression is evaluated: a view on a literal
     * or on a variable, which expressions do not write.
     */
    open val stable: Boolean
        get() = false
}

/** The old runtime runs this statement: it fails there, or the native runtime does not model the case. */
private object NativeFallback : RuntimeException(null, null, false, false)

private class StrLiteral(
    val value: CharArray,
) : StrExpr() {
    override val stable get() = true

    override fun eval(f: Frame) = f.view(value, 0, value.size, value.size, false)
}

/** A fixed-length string variable: all its characters, trailing blanks included. */
private class StrFixedVar(
    val slot: Int,
) : StrExpr() {
    override val stable get() = true

    override fun eval(f: Frame) {
        val chars = f.chars[slot]!!
        f.view(chars, 0, chars.size, f.blankFrom[slot], f.varyingValue[slot])
    }
}

/** A varying string variable: its current characters. */
private class StrVaryingVar(
    val slot: Int,
) : StrExpr() {
    override val stable get() = true

    override fun eval(f: Frame) {
        val length = f.lens[slot]
        f.view(f.chars[slot]!!, 0, length, length, f.varyingValue[slot])
    }
}

/** %TRIM, %TRIMR and %TRIML without characters to trim: the whitespace that Kotlin's trim removes. */
private class StrTrim(
    val value: StrExpr,
    val left: Boolean,
    val right: Boolean,
) : StrExpr() {
    override val mayFallback get() = value.mayFallback

    override fun eval(f: Frame) {
        value.eval(f)
        val array = f.viewArray
        var from = f.viewFrom
        var to = f.viewTo
        if (right) {
            // Past the trail everything is blank, hence trimmed
            to = minOf(to, maxOf(from, f.viewTrail))
            while (to > from && array[to - 1].isWhitespace()) to--
        }
        if (left) {
            while (from < to && array[from].isWhitespace()) from++
        }
        f.view(array, from, to, to, false)
    }
}

/**
 * %TRIML and %TRIMR with characters to trim, as the old runtime computes them (ExpressionEvaluation.eval(TrimlExpr),
 * eval(TrimrExpr)): [chars] is removed as a whole string, not as a set of characters as on IBM i. %TRIML removes it
 * while the value starts with it; %TRIMR, while the value ends with it, keeps what is before its FIRST occurrence
 * (substringBefore), so `%TRIMR('a!b!':'!')` gives 'a'. The result is a part of the value, not varying.
 */
private class StrTrimString(
    val value: StrExpr,
    val chars: CharArray,
    val left: Boolean,
) : StrExpr() {
    override val mayFallback get() = value.mayFallback

    override fun eval(f: Frame) {
        value.eval(f)
        val array = f.viewArray
        var from = f.viewFrom
        var to = f.viewTo
        val size = chars.size
        if (left) {
            while (to - from >= size && matches(array, from)) from += size
        } else {
            while (to - from >= size && matches(array, to - size)) {
                var first = from
                while (!matches(array, first)) first++
                to = first
            }
        }
        f.view(array, from, to, to, false)
    }

    private fun matches(
        array: CharArray,
        at: Int,
    ): Boolean {
        for (i in chars.indices) if (array[at + i] != chars[i]) return false
        return true
    }
}

/**
 * The string `EVAL %SUBST(S:start:length) = value` assigns to S, as InternalInterpreter.assign of a SubstExpr computes
 * it: the value, then S, the length and the start (read as [intOf] reads them); S with its characters from start to
 * start + length replaced by the value completed with blanks to the length but not cut (a longer value is inserted
 * whole: the assignment of the result to S then cuts S, an old-runtime difference from IBM i, which cuts the value);
 * without a length, S up to start followed by the value. A range outside S fails as there: the old computation runs
 * and raises its own exception.
 */
private class StrSubstTarget(
    val value: StrExpr,
    val string: StrExpr,
    val start: LongExpr,
    val length: LongExpr?,
    val valueBuffer: Int,
    val buffer: Int,
) : StrExpr() {
    override val mayFallback get() = value.mayFallback || string.mayFallback

    override fun eval(f: Frame) {
        value.eval(f)
        val valueSize = f.viewTo - f.viewFrom
        // Copied before S is read: the value may be a view on S
        val copied = f.buffer(valueBuffer, valueSize, 0)
        System.arraycopy(f.viewArray, f.viewFrom, copied, 0, valueSize)
        string.eval(f)
        val array = f.viewArray
        val from = f.viewFrom
        val size = f.viewTo - from
        val length = length?.let { intOf(it, f) }
        val start = intOf(start, f) - 1
        val end = if (length == null) size.toLong() else start.toLong() + length
        if (start < 0 || start > size || end < start || end > size) {
            val old = String(array, from, size)
            val text = String(copied, 0, valueSize)
            // Only reached when the old runtime does not fail either
            val result =
                if (length ==
                    null
                ) {
                    old.replaceRange(start, old.length, text)
                } else {
                    old.replaceRange(start, start + length, text.padEnd(length))
                }
            val out = f.buffer(buffer, result.length, 0)
            result.toCharArray(out, 0, 0, result.length)
            f.view(out, 0, result.length, result.length, false)
            return
        }
        val tail = size - end.toInt()
        val inserted = if (length == null) valueSize else maxOf(valueSize, length)
        val total = start + inserted + tail
        val out = f.buffer(buffer, total, 0)
        System.arraycopy(array, from, out, 0, start)
        System.arraycopy(copied, 0, out, start, valueSize)
        if (inserted > valueSize) out.fill(' ', start + valueSize, start + inserted)
        System.arraycopy(array, from + end.toInt(), out, start + inserted, tail)
        f.view(out, 0, total, total, false)
    }
}

/**
 * %SUBST, as the old runtime computes it: the string completed with blanks up to the end of the substring; with no
 * length the rest of the string, a single blank past its end. A start below 1 or a negative length fails as
 * there: the old computation runs, and raises its own exception.
 */
private class StrSubst(
    val string: StrExpr,
    val start: LongExpr,
    val length: LongExpr?,
    val buffer: Int,
) : StrExpr() {
    override val mayFallback get() = string.mayFallback

    override fun eval(f: Frame) {
        // In the order of the old runtime, converted to Int as it converts them
        val length = length?.let { intOf(it, f) }
        val start = intOf(start, f) - 1
        string.eval(f)
        val array = f.viewArray
        val from = f.viewFrom
        val size = f.viewTo - from
        val trail = f.viewTrail
        if (start < 0 || (length != null && length < 0) || start.toLong() + (length ?: 0) + 1 > Int.MAX_VALUE) {
            val text = String(array, from, size)
            val result =
                if (length == null) {
                    text.padEnd(start + 1).substring(start)
                } else {
                    text.padEnd(start + length + 1).substring(start, start + length)
                }
            // Only reached when the old runtime does not fail either
            val out = f.buffer(buffer, result.length, 0)
            result.toCharArray(out, 0, 0, result.length)
            f.view(out, 0, result.length, result.length, false)
            return
        }
        if (length == null) {
            if (start >= size) {
                f.view(ONE_BLANK, 0, 1, 0, false)
            } else {
                f.view(array, from + start, from + size, maxOf(trail, from + start), false)
            }
            return
        }
        val end = start + length
        if (end <= size) {
            f.view(array, from + start, from + end, minOf(maxOf(trail, from + start), from + end), false)
            return
        }
        val out = f.buffer(buffer, length, 0)
        val present = maxOf(0, size - start)
        if (present > 0) System.arraycopy(array, from + start, out, 0, present)
        out.fill(' ', present, length)
        val presentTrail = if (present > 0) minOf(maxOf(trail - from - start, 0), present) else 0
        f.view(out, 0, length, presentTrail, false)
    }
}

private val ONE_BLANK = charArrayOf(' ')

/**
 * %SCAN as the old runtime computes it: String.indexOf of the searched value (trailing blanks of a fixed-length variable
 * included) in the source from the start (minus 1 when positive), plus 1; 0 when not found. An empty searched value is
 * status 00100. The start, the value, the
 * length and the source are computed in this order; with a length, only the first start - 1 + length characters of the
 * source are searched, and a cut that does not fit the source fails with the exception String.substring raises there.
 */
private class ScanLongExpr(
    val value: StrExpr,
    val source: StrExpr,
    val start: LongExpr?,
    val length: LongExpr?,
) : LongExpr(0) {
    override fun eval(f: Frame): Long = scan(f, start?.eval(f), false)

    override fun isDecimal(f: Frame) = false

    // The start and the length are integers the old runtime reads with asInt: their long
    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(scan(f, start?.big(f)?.toLong(), true))

    private fun scan(
        f: Frame,
        startValue: Long?,
        big: Boolean,
    ): Long {
        var from = startValue?.toInt() ?: 0
        if (from > 0) from -= 1
        value.eval(f)
        // The searched value stays valid while the length and the source are computed: no expression writes variables
        // or its buffer
        val needle = f.viewArray
        val needleFrom = f.viewFrom
        val needleSize = f.viewTo - needleFrom
        if (needleSize == 0) {
            throw com.smeup.rpgparser.interpreter.ProgramStatusCode.VALUE_OUT_OF_RANGE
                .toThrowable("%SCAN of an empty search string")
        }
        val cut =
            when {
                length == null -> -1
                big -> length.big(f).toLong().toInt()
                else -> length.eval(f).toInt()
            }
        source.eval(f)
        var size = f.viewTo - f.viewFrom
        if (length != null) {
            val end = from + cut
            if (end < 0 || end > size) String(f.viewArray, f.viewFrom, size).substring(0, end)
            size = end
        }
        val found = indexOf(f.viewArray, f.viewFrom, size, needle, needleFrom, needleSize, from, f.viewTrail)
        return if (found == -1) 0 else found.toLong() + 1
    }
}

/**
 * %LOOKUP as the old runtime's lookupLinearSearch does it: the first element from [start] (one-based), within [length]
 * elements and the array, equal to the value as areEquals compares strings, trailing blanks ignored; 0 when none is.
 */
private class LookupOf(
    val data: AbstractDataDefinition,
    val value: StrExpr,
    val start: Int,
    val length: Int,
) : LongExpr(0) {
    override fun eval(f: Frame): Long {
        val array = f.interpreter.getGlobalSymbolTable()[data] as ArrayValue
        value.eval(f)
        val from = f.viewFrom
        val to = f.viewTo
        val end = minOf(start - 1L + length, array.arrayLength().toLong()).toInt()
        var valueEnd = to
        while (valueEnd > from && f.viewArray[valueEnd - 1].isWhitespace()) valueEnd--
        val size = valueEnd - from
        for (i in start - 1 until end) {
            val element = array.getElement(i + 1)
            if (element !is StringValue) {
                if (areEquals(element, StringValue(String(f.viewArray, from, to - from)))) return i + 1L
                continue
            }
            val text = element.value
            var textEnd = text.length
            while (textEnd > 0 && text[textEnd - 1].isWhitespace()) textEnd--
            if (textEnd == size && sameChars(text, f.viewArray, from, size)) return i + 1L
        }
        return 0
    }

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/** Whether the first [size] characters of [text] are characters [from, from + size) of [chars]. */
private fun sameChars(
    text: String,
    chars: CharArray,
    from: Int,
    size: Int,
): Boolean {
    for (k in 0 until size) {
        if (text[k] != chars[from + k]) return false
    }
    return true
}

/**
 * String.indexOf(needle, fromIndex) on character ranges, with its results for a start out of range or an empty needle.
 * The characters of the range from [hayTrail] (an index of [hay]) on are blanks, as the view of a string tells: a
 * needle with a non-blank character cannot be found from there, so the search stops before (a long fixed-length
 * variable is not read past its value).
 */
private fun indexOf(
    hay: CharArray,
    hayFrom: Int,
    haySize: Int,
    needle: CharArray,
    needleFrom: Int,
    needleSize: Int,
    fromIndex: Int,
    hayTrail: Int,
): Int {
    val from = maxOf(fromIndex, 0)
    if (from >= haySize) return if (needleSize == 0) haySize else -1
    if (needleSize == 0) return from
    val first = needle[needleFrom]
    var last = haySize - needleSize
    val trail = hayTrail - hayFrom
    if (trail < haySize) {
        // A match at i puts needle[k] on hay[i + k]: a non-blank one there needs i + k before the trail
        var k = 0
        while (k < needleSize && needle[needleFrom + k] == ' ') k++
        if (k < needleSize) last = minOf(last, trail - 1 - k)
    }
    var i = from
    while (i <= last) {
        if (hay[hayFrom + i] == first) {
            var k = 1
            while (k < needleSize && hay[hayFrom + i + k] == needle[needleFrom + k]) k++
            if (k == needleSize) return i
        }
        i++
    }
    return -1
}

/**
 * A number as text: %EDITC (formatted by [value]) or %CHAR (the representation of the value, with [format]); or a
 * string the old runtime holds, varying when [keepVarying] and its StringValue is.
 */
private class StrOfValue(
    val value: ValueExpr,
    val format: String?,
    val buffer: Int,
    val keepVarying: Boolean = false,
) : StrExpr() {
    override val mayFallback get() = value.mayFallback

    override fun eval(f: Frame) {
        val v = value.value(f)
        val text = if (v is StringValue) v.value else v.stringRepresentation(format)
        val out = f.buffer(buffer, text.length, 0)
        text.toCharArray(out, 0, 0, text.length)
        f.view(out, 0, text.length, text.length, keepVarying && v is StringValue && v.varying)
    }
}

/** "1" or "0" for [value] true or false, as BooleanValue.asString gives it: not varying. */
private class StrOfBoolean(
    val value: BoolExpr,
) : StrExpr() {
    override fun eval(f: Frame) {
        val chars = if (value.eval(f)) BOOLEAN_TRUE_CHARS else BOOLEAN_FALSE_CHARS
        f.view(chars, 0, 1, 1, false)
    }
}

private val BOOLEAN_TRUE_CHARS = charArrayOf('1')
private val BOOLEAN_FALSE_CHARS = charArrayOf('0')

/** The characters of [value], not varying: %CHAR of a string, a StringValue of its characters for the old runtime. */
private class NotVarying(
    val value: StrExpr,
) : StrExpr() {
    override val mayFallback get() = value.mayFallback

    override fun eval(f: Frame) {
        value.eval(f)
        f.viewVarying = false
    }
}

/**
 * `a + DS`, a string and a whole data structure ([ds], in [slot] when local to a native procedure), as plusValues adds
 * them: the left value, then all the characters of the storage of the structure, not varying. A structure that holds
 * another value (`EVAL DS = *ZEROS` leaves the figurative constant there) goes to plusValues itself, which fails on it
 * as in the old runtime.
 */
private class StrConcatStructure(
    val left: StrExpr,
    val ds: DataDefinition,
    val slot: Int,
    val position: Position?,
    val buffer: Int,
) : StrExpr() {
    override val mayFallback get() = left.mayFallback

    override fun eval(f: Frame) {
        left.eval(f)
        val leftSize = f.viewTo - f.viewFrom
        val leftVarying = f.viewVarying
        var out = f.buffer(buffer, leftSize, 0)
        System.arraycopy(f.viewArray, f.viewFrom, out, 0, leftSize)
        val value = structureValue(f, ds, slot)
        if (value !is DataStructValue) {
            val text = (plusValues(StringValue(String(out, 0, leftSize), leftVarying), value, position) as StringValue).value
            out = f.buffer(buffer, text.length, 0)
            text.toCharArray(out, 0, 0, text.length)
            f.view(out, 0, text.length, text.length, false)
            return
        }
        val chars = value.value
        val total = leftSize + chars.length
        out = f.buffer(buffer, total, leftSize)
        chars.getChars(0, chars.length, out, leftSize)
        f.view(out, 0, total, total, false)
    }
}

/** `a + b` of strings: a varying left value keeps its trailing blanks, as in the old runtime (issue #896). */
private class StrConcat(
    val left: StrExpr,
    val right: StrExpr,
    val buffer: Int,
) : StrExpr() {
    override val mayFallback get() = left.mayFallback || right.mayFallback

    override fun eval(f: Frame) {
        left.eval(f)
        val leftTo = f.viewTo
        val leftFrom = f.viewFrom
        val leftArray = f.viewArray
        val leftSize = leftTo - leftFrom
        // Copied before the right value is computed: it may overwrite the variable the left value is a view on
        var out = f.buffer(buffer, leftSize, 0)
        System.arraycopy(leftArray, leftFrom, out, 0, leftSize)
        right.eval(f)
        val rightSize = f.viewTo - f.viewFrom
        val total = leftSize + rightSize
        out = f.buffer(buffer, total, leftSize)
        System.arraycopy(f.viewArray, f.viewFrom, out, leftSize, rightSize)
        f.view(out, 0, total, leftSize + (maxOf(f.viewTrail, f.viewFrom) - f.viewFrom), false)
    }
}

/**
 * A statement that computes a string (EVALR, XLATE, SUBST, or EVAL into an unlimited string) into a target the old
 * runtime keeps (a field of a data structure, an unlimited string): the value, then the assignment it makes. A value the native runtime does not model hands the statement to the old
 * runtime before anything changes.
 */
private class StrToField(
    override val stmt: Statement,
    val target: DataRefExpr,
    val value: StrExpr,
    val fallback: DelegatedStmt,
) : NativeStmt(),
    ReportsOwnErrors {
    override fun canFallBack() = value.mayFallback

    override fun exec(f: Frame): Int {
        try {
            value.eval(f)
            f.interpreter.assign(target, StringValue(String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom), false))
        } catch (e: NativeFallback) {
            return fallback.exec(f)
        } catch (t: Throwable) {
            throw f.statementError(stmt, t)
        }
        return NORMAL
    }
}

/**
 * A string computed by EVALR, XLATE or SUBST into `DS.FIELD`, assigned as InternalInterpreter.assign
 * assigns a QualifiedAccessExpr (see [QualifiedFieldAssign]): the value, then the data structure named, and the value
 * coerced to the field set in it. Errors and fallbacks as for [StrToField].
 */
private class StrToQualifiedField(
    override val stmt: Statement,
    val ds: DataDefinition,
    val field: FieldDefinition,
    val value: StrExpr,
    val fallback: DelegatedStmt,
    val slot: Int = -1,
) : NativeStmt(),
    ReportsOwnErrors {
    override fun canFallBack() = value.mayFallback

    override fun exec(f: Frame): Int {
        try {
            value.eval(f)
            val v = StringValue(String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom), false)
            qualifiedContainer(f, ds, slot).set(
                field,
                com.smeup.rpgparser.interpreter
                    .coerce(v, field.type),
            )
        } catch (e: NativeFallback) {
            return fallback.exec(f)
        } catch (t: Throwable) {
            throw f.statementError(stmt, t)
        }
        return NORMAL
    }
}

/**
 * EVAL of a string variable: the value is cut to its length, and a fixed-length variable is completed with blanks
 * (only where its blank tail did not reach). What the native runtime does not model runs on the old runtime.
 */
private class StrAssign(
    override val stmt: Statement,
    val slot: Int,
    val varying: Boolean,
    val value: StrExpr,
    val fallback: DelegatedStmt,
) : NativeStmt(),
    ReportsOwnErrors {
    // Only the value can hand the statement to the old runtime
    override fun canFallBack() = value.mayFallback

    override fun exec(f: Frame): Int {
        try {
            value.eval(f)
        } catch (e: NativeFallback) {
            return fallback.exec(f)
        } catch (t: Throwable) {
            throw f.statementError(stmt, t)
        }
        val array = f.viewArray
        val from = f.viewFrom
        val target = f.chars[slot]!!
        val n = minOf(f.viewTo - from, target.size)
        System.arraycopy(array, from, target, 0, n)
        if (varying) {
            f.lens[slot] = n
            f.blankFrom[slot] = n
        } else {
            val blanks = f.blankFrom[slot]
            if (blanks > n) target.fill(' ', n, blanks)
            f.blankFrom[slot] = minOf(n, maxOf(f.viewTrail - from, 0))
        }
        f.varyingValue[slot] = varying
        f.dirty[slot] = true
        return NORMAL
    }
}

/**
 * EVAL of an element of an array of the old runtime: the value cut or completed with blanks to the length of the
 * element, as the old runtime coerces it; for a [varying] element only cut, and varying unless it was cut (coerce
 * gives a value cut a StringValue not varying). An index it would reject, or its runtime checks on assignments, hand
 * the statement to the old runtime, which reports the error; nothing is changed before. In a procedure ([strict]),
 * which has no fallback, the statement makes the steps of InternalInterpreter.assign, which raise the old errors; so
 * does a statement whose value calls procedures, whose element ([readFirst], the old runtime reads it first for `+=`)
 * is read before the calls (see WithCalls).
 */
private class StrElementAssign(
    override val stmt: EvalStmt,
    val array: OldArray,
    val index: LongExpr,
    val length: Int,
    val varying: Boolean,
    val value: StrExpr,
    val buffer: Int,
    val strict: Boolean,
    val fallback: DelegatedStmt,
    val readFirst: ArrayElementExpr?,
) : NativeStmt(),
    ReportsOwnErrors,
    ReadsBeforeCalls {
    override fun canFallBack() = !strict || value.mayFallback

    override fun readBeforeCalls(f: Frame) {
        readFirst?.value(f)
    }

    override fun exec(f: Frame): Int {
        val stored =
            try {
                if (strict) storeStrict(f) else store(f)
            } catch (e: NativeFallback) {
                false
            } catch (t: Throwable) {
                throw f.statementError(stmt, t)
            }
        return if (stored) NORMAL else fallback.exec(f)
    }

    /** False when the old runtime must run the statement. */
    private fun store(f: Frame): Boolean {
        if (InterpreterConfiguration.enableRuntimeChecksOnAssignement) return false
        // As the old runtime: the value, then the array and the index
        val element = element(f)
        val array = array.value(f) as? ArrayValue ?: return false
        // Its integer part, as the old runtime reads it (asInt); one beyond a long is left to the old runtime
        val i =
            try {
                rescale(index.eval(f), index.scale, 0)
            } catch (e: ArithmeticException) {
                return false
            }
        if (i < 1 || i > array.arrayLength()) return false
        array.setElement(i.toInt(), element)
        return true
    }

    /** As InternalInterpreter.assign: the value, the array, its check, the index, then setElement, which may fail. */
    private fun storeStrict(f: Frame): Boolean {
        val element = element(f)
        val array = array.value(f) as ArrayValue
        if (InterpreterConfiguration.enableRuntimeChecksOnAssignement) {
            require(array.assignableTo(this.array.type)) { "The value $array is not assignable to ${this.array.type}" }
        }
        array.setElement(intOf(index, f), element)
        return true
    }

    /** The value coerced to the element. */
    private fun element(f: Frame): StringValue {
        value.eval(f)
        val size = f.viewTo - f.viewFrom
        val n = minOf(size, length)
        if (varying) return StringValue(String(f.viewArray, f.viewFrom, n), size <= length)
        val out = f.buffer(buffer, length, 0)
        System.arraycopy(f.viewArray, f.viewFrom, out, 0, n)
        out.fill(' ', n, length)
        return StringValue(String(out, 0, length), false)
    }
}

/**
 * MOVEL ([left]) or MOVE of a string into a fixed-length string variable, as the old runtime does them: the value is
 * written from the left, or ending at the right, of the variable, cut when longer; the rest of the variable is kept,
 * or blanked with (P) ([clear]).
 */
private class MoveString(
    val value: StrExpr,
    val slot: Int,
    val left: Boolean,
    val clear: Boolean,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        value.eval(f)
        val from = f.viewFrom
        val size = f.viewTo - from
        // Where the blanks that end the value start, counted from its start
        val trail = minOf(maxOf(f.viewTrail - from, 0), size)
        val target = f.chars[slot]!!
        val length = target.size
        val n = minOf(size, length)
        val old = f.blankFrom[slot]
        val blanks: Int
        if (left) {
            System.arraycopy(f.viewArray, from, target, 0, n)
            if (clear && old > n) target.fill(' ', n, old)
            blanks = if (clear || old <= n) minOf(n, trail) else old
        } else {
            // A longer value loses its first characters
            val skip = size - n
            System.arraycopy(f.viewArray, from + skip, target, length - n, n)
            if (clear) target.fill(' ', 0, length - n)
            blanks =
                when {
                    trail - skip > 0 -> length - n + (trail - skip)
                    clear -> 0
                    else -> minOf(old, length - n)
                }
        }
        f.blankFrom[slot] = blanks
        f.varyingValue[slot] = false
        f.dirty[slot] = true
        return NORMAL
    }
}

/**
 * A native statement that the old runtime makes read data before the calls of its value, which the native runtime
 * makes first (see WithCalls): [readBeforeCalls] repeats that read, which raises the old errors before any call. The
 * statement reads the data again after the calls: the procedures do not name it (see Compilation.compileNative).
 */
private interface ReadsBeforeCalls {
    fun readBeforeCalls(f: Frame)
}

/** A native statement with a fallback to the old runtime: it reports its own errors (see [Wrapped]). */
private interface ReportsOwnErrors {
    val stmt: Statement

    /** Whether the fallback can run: a native procedure, which has no symbol table for it, needs one that cannot. */
    fun canFallBack(): Boolean = true
}

/** A value computed natively for an assignment to the old storage. */
private abstract class ValueExpr {
    abstract fun value(f: Frame): Value

    /** As [StrExpr.mayFallback]. */
    open val mayFallback: Boolean
        get() = false
}

/**
 * The element of [data], an array in the old runtime, at [index]: read as the old runtime reads it (the array, then the
 * index converted to an Int), which raises its own errors for an index out of range.
 */
private class ArrayElementExpr(
    val array: OldArray,
    val index: LongExpr,
    val access: ArrayAccessExpr,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        val array =
            array.value(f) as? ArrayValue
                ?: throw IllegalStateException(
                    "Array access to something that does not look like an array: ${access.render()} (${access.position})",
                )
        return array.getElement(intOf(index, f))
    }
}

/**
 * An array the old runtime keeps, as an element access reads it: [data], an array of the program or an array field of
 * a data structure, read from the program's symbol table; or, when [qualified] is set, the array field [data] of that
 * data structure, `DS.FIELD`, read as ExpressionEvaluator.eval(QualifiedAccessExpr) reads it: the field of the data
 * structure named (of its current occurrence), which LIKEDS gives storage of its own.
 */
private class OldArray(
    val data: AbstractDataDefinition,
    val qualified: DataDefinition?,
    /** The slot of the frame holding the array, an array parameter of a native procedure; -1 for the others. */
    val slot: Int = -1,
    /**
     * The slot of the frame holding [qualified] when it is a data structure local to a native procedure (see
     * [structureValue]); -1 for the others.
     */
    val dsSlot: Int = -1,
) {
    val type: ArrayType
        get() = data.type as ArrayType

    fun value(f: Frame): Value? {
        if (slot >= 0) return f.structures[slot]
        val ds = qualified ?: return f.interpreter.getGlobalSymbolTable()[data]
        return when (val value = structureValue(f, ds, dsSlot)) {
            is DataStructValue -> value[data as FieldDefinition]
            is OccurableDataStructValue -> value.value()[data as FieldDefinition]
            else -> throw ClassCastException(value::class.java.name)
        }
    }

    /**
     * [value] assigned to the whole array, which the program or [qualified] holds (not one in [slot]), as
     * InternalInterpreter.assign does it: to `DS.FIELD` coerced to the field and set in the structure named (the
     * elements an array of fewer elements does not cover become blank or zero, see [setStructureField]); to the others
     * as to a variable, which keeps them.
     */
    fun assign(
        f: Frame,
        value: Value,
    ) {
        if (qualified == null) {
            f.interpreter.assign(data, value)
        } else {
            setStructureField(qualifiedContainer(f, qualified, dsSlot), data as FieldDefinition, value, unqualified = false)
        }
    }

    /** The storage of the data structure the array field [data] is in (of its current occurrence); null when none. */
    fun storage(f: Frame): DataStructValue? =
        if (qualified != null) {
            if (dsSlot >= 0) f.structures[dsSlot] as? DataStructValue else dataStructureOf(f, qualified)
        } else {
            (data as? FieldDefinition)?.let { dataStructureOf(f, it.container) }
        }
}

/**
 * EVAL of an element of a numeric array, as InternalInterpreter.assign does it: the value, then the array, its check
 * when runtime checks are on, the index, the value coerced to the element, and setElement, which raises the old errors.
 * For `op=` whose value calls procedures, the element ([readFirst], the old runtime reads it first) is read before the
 * calls (see WithCalls).
 */
private class NumberElementAssign(
    val array: OldArray,
    val type: ArrayType,
    val index: LongExpr,
    val value: ValueExpr,
    val readFirst: ArrayElementExpr?,
) : NativeStmt(),
    ReadsBeforeCalls {
    override fun readBeforeCalls(f: Frame) {
        readFirst?.value(f)
    }

    override fun exec(f: Frame): Int = assign(f, value.value(f))

    /** The steps after the value: [v] assigned to the element. */
    fun assign(
        f: Frame,
        v: Value,
    ): Int {
        val array = array.value(f) as ArrayValue
        if (InterpreterConfiguration.enableRuntimeChecksOnAssignement) {
            require(array.assignableTo(type)) { "The value $array is not assignable to $type" }
        }
        val i = intOf(index, f)
        array.setElement(
            i,
            com.smeup.rpgparser.interpreter
                .coerce(v, type.element),
        )
        return NORMAL
    }
}

/**
 * Where the element at [index] of an array field of a data structure starts in the storage [b] of the structure: the
 * first character of the element ([start] that of the first element, [length] its size, [step] the distance between
 * two), or -1 when the
 * index is out of the [count] elements (or beyond a long), which the old runtime reads or writes with its own error.
 */
private fun elementStart(
    f: Frame,
    b: DataStructValueBuilder,
    index: LongExpr,
    start: Int,
    length: Int,
    step: Int,
    count: Int,
): Int {
    // Its integer part, as intOf reads it
    val i =
        try {
            rescale(index.eval(f), index.scale, 0)
        } catch (e: ArithmeticException) {
            return -1
        }
    if (i < 1 || i > count) return -1
    val at = start + step * (i.toInt() - 1)
    return if (at + length > b.length) -1 else at
}

/**
 * A zoned or packed element of an array field of a data structure (see [StoredNumber]), plain or `DS.FIELD(I)`, read
 * from the storage of its structure as [fallback] (a [NumberElement]) reads it: the array (its structure), then the
 * index, then the digits decoded in place; an index out of range, storage that is not a plain number, or a structure
 * that is not there, read by [fallback] with its result or error. A plain number of an integer element is an IntValue
 * (only blanks give a DecimalValue), of an element with decimals a DecimalValue.
 */
private class StoredElementNumber(
    val array: OldArray,
    val index: LongExpr,
    val stored: StoredNumber,
    val step: Int,
    val count: Int,
    val integer: Boolean,
    val fallback: LongExpr,
) : LongExpr(fallback.scale) {
    private fun raw(f: Frame): Long {
        val b = array.storage(f)?.value ?: return NOT_PLAIN
        val at = elementStart(f, b, index, stored.start, stored.length, step, count)
        return if (at < 0) NOT_PLAIN else stored.readAt(b, at)
    }

    override fun eval(f: Frame): Long {
        val v = raw(f)
        return if (v != NOT_PLAIN) v else fallback.eval(f)
    }

    override fun isDecimal(f: Frame): Boolean {
        if (!integer) return true
        return if (raw(f) != NOT_PLAIN) false else fallback.isDecimal(f)
    }

    override fun big(f: Frame): BigDecimal {
        val v = raw(f)
        return if (v != NOT_PLAIN) BigDecimal.valueOf(v, scale) else fallback.big(f)
    }
}

/**
 * EVAL of a zoned or packed element of an array field of a data structure (see [StoredNumber]), plain or
 * `DS.FIELD(I)`, from a number with its decimals that fits its digits: as [fallback] assigns it (the value, the array,
 * the index, the value coerced and encoded, see ProjectedArrayValue.setElement), the digits written in place. Any other
 * number, an index out of range, a structure that is not there, or runtime checks on assignments: assigned by
 * [fallback], with the value already computed (its calls run once), which raises the old errors.
 */
private class StoredElementAssign(
    val array: OldArray,
    val index: LongExpr,
    val stored: StoredNumber,
    val step: Int,
    val count: Int,
    digits: Int,
    val number: LongExpr,
    val fallback: NumberElementAssign,
) : NativeStmt(),
    ReadsBeforeCalls {
    private val limit = TEN_POWERS_LONG[digits]

    override fun readBeforeCalls(f: Frame) = fallback.readBeforeCalls(f)

    override fun exec(f: Frame): Int {
        val v =
            try {
                number.eval(f)
            } catch (e: ArithmeticException) {
                return fallback.assign(f, bigNumberValueOf(f, number))
            }
        if (v <= -limit || v >= limit || InterpreterConfiguration.enableRuntimeChecksOnAssignement) {
            return fallback.assign(f, numberValueOf(f, number, v))
        }
        val b = array.storage(f)?.value ?: return fallback.assign(f, numberValueOf(f, number, v))
        val at = elementStart(f, b, index, stored.start, stored.length, step, count)
        if (at < 0) return fallback.assign(f, numberValueOf(f, number, v))
        stored.writeAt(b, at, v)
        return NORMAL
    }
}

/**
 * An indicator read as the old runtime reads it: *INxx, or *IN(index) with the index computed first; off when it was
 * never set.
 */
private class IndicatorRead(
    val key: Int,
    val index: LongExpr?,
) : BoolExpr() {
    override fun eval(f: Frame): Boolean {
        val k = index?.eval(f)?.toInt() ?: key
        return f.interpreter
            .getStatus()
            .indicator(k)
            .value
    }
}

/**
 * %FOUND, %EOF, %EQUAL, %ERROR or %OPEN: the old runtime evaluates it, since it reads only the status it keeps, so
 * the value, the log and the errors (a file that is not declared, a file name %FOUND does not support) are its own.
 */
private class StatusCondition(
    val expr: Expression,
) : BoolExpr() {
    override fun eval(f: Frame): Boolean = (f.interpreter.eval(expr) as BooleanValue).value
}

/**
 * A condition the old runtime evaluates, as its IF, DOW or WHEN does: the native variables it names are written to the
 * symbol table first. It only reads them (it has no calls), so nothing is read back.
 */
private class OldCondition(
    val expr: Expression,
    override val named: Set<AbstractDataDefinition>,
) : BoolExpr(),
    Delegation {
    private var touched = IntArray(0)

    override fun resolve(
        slots: SlotMap,
        synced: BooleanArray,
    ) {
        touched = named.mapNotNull { slots[it] }.filter { synced[it] }.toIntArray()
    }

    override fun eval(f: Frame): Boolean {
        f.sync.flush(f, touched)
        return f.interpreter
            .eval(expr)
            .asBoolean()
            .value
    }
}

/** EVAL into an indicator, as InternalInterpreter.assign makes it: the value, then the index, then the map. */
private class IndicatorAssign(
    val key: Int,
    val index: LongExpr?,
    val value: BoolExpr,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val v = if (value.eval(f)) BooleanValue.TRUE else BooleanValue.FALSE
        val k = index?.eval(f)?.toInt() ?: key
        f.interpreter.getIndicators()[k] = v
        return NORMAL
    }
}

/** A variable or field the old runtime keeps, read as it reads it (see [oldValueOf]). */
private class OldValue(
    val data: AbstractDataDefinition,
) : ValueExpr() {
    override fun value(f: Frame): Value = oldValueOf(f, data)
}

/** The value of a [slot] as the symbol table would hold it (see Sync.valueOf). */
private class SlotValueOf(
    val slot: Int,
) : ValueExpr() {
    override fun value(f: Frame): Value = f.sync.valueOf(f, slot)
}

/**
 * A figurative constant ([figurative]: *BLANKS, *ZEROS, *HIVAL, *LOVAL, *ALL'x', *ON, *OFF) moved into a varying string
 * whose value [current] reads: fillCurrentLength, as the old MOVE and MOVEL give it (jariko issue 1001).
 */
private class FillCurrentLength(
    val figurative: ValueExpr,
    val current: ValueExpr,
) : ValueExpr() {
    override fun value(f: Frame): Value = fillCurrentLength(figurative.value(f), current.value(f))
}

/** An indicator read as the old runtime reads a condition: asBoolean of the value it holds (see booleanFieldValue). */
private class BooleanOfValue(
    val value: ValueExpr,
) : BoolExpr() {
    override fun eval(f: Frame): Boolean = value.value(f).asBoolean().value
}

/** `a + b` of two values the old runtime holds, as plusValues adds them (with its errors). */
private class PlusOfValues(
    val left: ValueExpr,
    val right: ValueExpr,
    val position: Position?,
) : ValueExpr() {
    override fun value(f: Frame): Value = plusValues(left.value(f), right.value(f), position)
}

/** %ELEM of a data structure with occurrences: the occurs of the value the old runtime holds, an IntValue. */
private class OccurrencesCount(
    val ds: AbstractDataDefinition,
) : LongExpr(0) {
    override fun eval(f: Frame): Long = (oldValueOf(f, ds) as OccurableDataStructValue).occurs.toLong()

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/** A condition as the BooleanValue the old runtime would give. */
private class BooleanValueOf(
    val e: BoolExpr,
) : ValueExpr() {
    override fun value(f: Frame): Value = if (e.eval(f)) BooleanValue.TRUE else BooleanValue.FALSE
}

/** The scale that marks an indicator variable (type N): its long is 1 or 0. */
private const val BOOLEAN_SCALE = -2

/** The scale of a string slot (see Compilation.scaleOf). */
private const val STRING_SCALE = -1

/** The scale of a slot that holds a data structure (see [Frame.structures]). */
private const val STRUCTURE_SCALE = -3

private class BooleanVar(
    val slot: Int,
) : BoolExpr() {
    override fun eval(f: Frame) = f.longs[slot] != 0L
}

private class BooleanConst(
    val value: Boolean,
) : BoolExpr() {
    override fun eval(f: Frame) = value
}

/** An assignment to an indicator variable. */
private class BooleanAssign(
    val slot: Int,
    val value: BoolExpr,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.longs[slot] = if (value.eval(f)) 1 else 0
        f.dirty[slot] = true
        return NORMAL
    }
}

/** A numeric expression as the old runtime would give it: an IntValue or a DecimalValue. */
private class NumberValueExpr(
    val e: LongExpr,
) : ValueExpr() {
    override fun value(f: Frame): Value =
        try {
            numberValueOf(f, e, e.eval(f))
        } catch (x: ArithmeticException) {
            bigNumberValueOf(f, e)
        }
}

/** The value of [e], whose eval has just given [v], as the old runtime holds it. */
private fun numberValueOf(
    f: Frame,
    e: LongExpr,
    v: Long,
): Value = if (e.isDecimal(f)) DecimalValue(BigDecimal.valueOf(v, e.scale)) else IntValue(rescale(v, e.scale, 0))

/** The value of [e], whose eval has just overflowed a long, as the old runtime holds it. */
private fun bigNumberValueOf(
    f: Frame,
    e: LongExpr,
): Value {
    val big = e.big(f)
    // An integer beyond a long is a DecimalValue, as IntValue computes it
    return if (e.isDecimal(f) || big.unscaledValue().bitLength() >= 64) DecimalValue(big) else IntValue(big.longValueExact())
}

/**
 * A sum, difference or product ([expr]) of the old values [left] and [right], computed as the old runtime computes it:
 * IntValue of two IntValues, else DecimalValue of their BigDecimals (keeping the scales BigDecimal gives), else its error.
 */
private class OldArithmetic(
    val expr: Expression,
    val left: ValueExpr,
    val right: ValueExpr,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        val l = left.value(f)
        val r = right.value(f)
        return when (expr) {
            is PlusExpr ->
                when {
                    l is IntValue && r is IntValue -> l + r
                    l is NumberValue && r is NumberValue -> DecimalValue(l.bigDecimal.plus(r.bigDecimal))
                    else -> throw UnsupportedOperationException("I do not know how to sum $l and $r at ${expr.position}")
                }
            is MinusExpr ->
                when {
                    l is IntValue && r is IntValue -> l - r
                    l is NumberValue && r is NumberValue -> DecimalValue(l.bigDecimal.minus(r.bigDecimal))
                    else -> throw UnsupportedOperationException("I do not know how to sum $l and $r at ${expr.position}")
                }
            else ->
                when {
                    l is IntValue && r is IntValue -> l * r
                    l is NumberValue && r is NumberValue -> DecimalValue(l.bigDecimal.multiply(r.bigDecimal))
                    else -> throw UnsupportedOperationException("I do not know how to multiply $l and $r at ${expr.position}")
                }
        }
    }
}

/**
 * The division [expr] of the old values [left] and [right], computed by the function of the old runtime (outside an
 * EVAL that it is the whole expression of: with MathContext.DECIMAL128), with its errors (by zero).
 */
private class OldDivision(
    val expr: DivExpr,
    val left: ValueExpr,
    val right: ValueExpr,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        val l = left.value(f)
        return divideValues(expr, l, right.value(f))
    }
}

/** %CHAR of a division whose old value is [value]: its text as the old runtime writes it (10 decimals). */
private class CharOfDivision(
    val value: ValueExpr,
    val format: String?,
) : ValueExpr() {
    override fun value(f: Frame): Value = StringValue(charOfDivision(value.value(f), format))
}

/** The negation of the old value [value], as the old runtime computes it: a DecimalValue of its decimal value. */
private class OldNegation(
    val value: ValueExpr,
) : ValueExpr() {
    override fun value(f: Frame): Value = DecimalValue(-value.value(f).asDecimal().value)
}

/**
 * %ABS of the old value [value], as the old runtime computes it (eval of AbsExpr, issue #956): the absolute value of
 * the decimal, with its scale (a negative one, of a quotient such as 2E+2, set to 0).
 */
private class OldAbs(
    val value: ValueExpr,
) : ValueExpr() {
    override fun value(f: Frame): Value = DecimalValue(absoluteOf(value.value(f).asDecimal().value))

    override val mayFallback get() = value.mayFallback
}

/**
 * The type %EDITC and %EDITW edit a number with, as Expression.editedType gives it: [type], or, for an expression of
 * [literals] only, the type editedType gives for its value.
 */
private class EditedType(
    val type: NumberType,
    val literals: Expression?,
) {
    fun of(n: Value): NumberType = if (literals == null) type else literals.editedType(n) as NumberType
}

/** %EDITC of a number, formatted by the function of the old runtime. */
private class EditcValue(
    e: LongExpr,
    val format: String,
    val edited: EditedType,
) : ValueExpr() {
    private val number = NumberValueExpr(e)

    private val type = edited.type

    /** Z of an integer: computed on its long when the decimal format allows it (see [editZ]). */
    private val integerZ = format == "Z" && edited.literals == null && type.decimalDigits == 0 && e.scale == 0

    private val long = e

    override fun value(f: Frame): Value {
        val decedit = f.interpreter.getLocalizationContext().decedit
        if (integerZ && (decedit == DecEdit.DOT || decedit == DecEdit.COMMA)) {
            val v =
                try {
                    long.eval(f)
                } catch (x: ArithmeticException) {
                    Long.MIN_VALUE
                }
            if (v != Long.MIN_VALUE) return StringValue(editZ(v, type.entireDigits))
        }
        val n = number.value(f)
        return n.asDecimal().formatAs(format, edited.of(n), decedit)
    }
}

/** %EDITW: [value] formatted with [format], the edit word, as the old runtime formats it. */
private class EditwValue(
    val value: ValueExpr,
    val format: String,
    val edited: EditedType,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        val n = value.value(f)
        return n.asDecimal().formatAsWord(format, edited.of(n))
    }
}

/**
 * %EDITC with an edit code computed at run time, as the old runtime runs it: the number, then the code, then the
 * number formatted with the code (an unknown code fails in formatAs, as there).
 */
private class EditcComputedValue(
    e: LongExpr,
    val format: ValueExpr,
    val edited: EditedType,
) : ValueExpr() {
    private val number = NumberValueExpr(e)

    override fun value(f: Frame): Value {
        val n = number.value(f)
        val code = format.value(f).asString().value
        return n.asDecimal().formatAs(code, edited.of(n), f.interpreter.getLocalizationContext().decedit)
    }
}

/** %EDITW with an edit word computed at run time, as the old runtime runs it: the number, then the word. */
private class EditwComputedValue(
    val value: ValueExpr,
    val format: ValueExpr,
    val edited: EditedType,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        val n = value.value(f)
        val word = format.value(f).asString().value
        return n.asDecimal().formatAsWord(word, edited.of(n))
    }
}

/**
 * %EDITC with Z of an integer of [digits] digits, with the DOT or COMMA decimal format, as the old runtime formats
 * it: the digits without sign, completed with blanks on the left to [digits]; blanks for zero.
 */
internal fun editZ(
    v: Long,
    digits: Int,
): String {
    if (v == 0L) return " ".repeat(digits)
    return (if (v < 0) -v else v).toString().padStart(digits)
}

/** The storage of the global data structure [ds] (of its current occurrence); null when it is not one. */
private fun dataStructureOf(
    f: Frame,
    ds: DataDefinition,
): DataStructValue? =
    when (val value = f.structureOf(ds)) {
        is DataStructValue -> value
        is OccurableDataStructValue -> value.value()
        else -> null
    }

/** What [StoredNumber.read] gives when the bytes of a field are not a plain number: the old runtime reads it instead. */
private const val NOT_PLAIN = Long.MIN_VALUE

/**
 * A zoned or packed numeric field of a data structure, read and written as its digits in the characters of the
 * structure, without the substring, coerce and BigDecimal of the old runtime. Only what the old runtime decodes the
 * same way is read here (see [read]); anything else is [NOT_PLAIN], read by the old runtime with its own result or
 * error. Only zoned fields of 1 to 18 digits and packed fields of 2 to 9 bytes (at most 17 digits) are taken (see [of]).
 */
private class StoredNumber(
    val start: Int,
    val length: Int,
    val packed: Boolean,
) {
    /**
     * The value of the field times 10^decimals, as the old runtime decodes it (DataStructValue.get, coerce): for a
     * zoned field, digits with the last one possibly negative ('I' to 'R' for -0 to -9, as encodeToZoned writes it);
     * for a packed field, digit nibbles with a sign nibble A to F (B and D negative), with at least one character that
     * is neither a blank nor part of a number, so that the old runtime does decode it (decodeFromPacked) and does not
     * take it as blank (isBlank) or as a number written in characters (isNumber). [NOT_PLAIN] for anything else.
     */
    fun read(b: DataStructValueBuilder): Long = readAt(b, start)

    /** As [read], for the same number stored from [from] (an element of an array field, see [StoredElementNumber]). */
    fun readAt(
        b: DataStructValueBuilder,
        from: Int,
    ): Long {
        val start = from
        if (start + length > b.length) return NOT_PLAIN
        val last = start + length - 1
        var v = 0L
        if (!packed) {
            for (i in start until last) {
                val c = b.charAt(i)
                if (c < '0' || c > '9') return NOT_PLAIN
                v = v * 10 + (c - '0')
            }
            val c = b.charAt(last)
            return when (c) {
                in '0'..'9' -> v * 10 + (c - '0')
                in 'I'..'R' -> -(v * 10 + (c - 'I'))
                else -> NOT_PLAIN
            }
        }
        var decoded = false
        for (i in start until last) {
            val c = b.charAt(i)
            val code = c.code
            if (code > 0xFF || code ushr 4 > 9 || code and 0x0F > 9) return NOT_PLAIN
            v = v * 100 + (code ushr 4) * 10 + (code and 0x0F)
            if (!decoded) decoded = !isNumberOrBlank(c)
        }
        val c = b.charAt(last)
        val code = c.code
        val sign = code and 0x0F
        if (code > 0xFF || code ushr 4 > 9 || sign < 0x0A) return NOT_PLAIN
        if (!decoded && isNumberOrBlank(c)) return NOT_PLAIN
        v = v * 10 + (code ushr 4)
        return if (sign == 0x0B || sign == 0x0D) -v else v
    }

    /** Whether the old runtime may take [c] as part of a number written in characters, or as a blank. */
    private fun isNumberOrBlank(c: Char) = c in '0'..'9' || c == '.' || c == '-' || c == '+' || c == 'e' || c == 'E' || c.isWhitespace()

    /**
     * Writes [v] (times 10^decimals, less than 10^digits in absolute value) into the field, as the old runtime
     * encodes it (encodeToZoned, encodeToPacked): zoned, the digits with the sign of a negative in the last one;
     * packed, two digit nibbles a byte (a leading zero nibble when the digits are even) and the sign nibble F or D.
     */
    fun write(
        b: DataStructValueBuilder,
        v: Long,
    ) = writeAt(b, start, v)

    /** As [write], for the same number stored from [from] (an element of an array field, see [StoredElementAssign]). */
    fun writeAt(
        b: DataStructValueBuilder,
        from: Int,
        v: Long,
    ) {
        val start = from
        var rest = if (v < 0) -v else v
        val last = start + length - 1
        if (!packed) {
            for (i in last downTo start) {
                b.setCharAt(i, '0' + (rest % 10).toInt())
                rest /= 10
            }
            if (v < 0) b.setCharAt(last, b.charAt(last) + (0x0049 - 0x030))
            return
        }
        b.setCharAt(last, (((rest % 10).toInt() shl 4) or (if (v < 0) 0x0D else 0x0F)).toChar())
        rest /= 10
        for (i in last - 1 downTo start) {
            val low = (rest % 10).toInt()
            rest /= 10
            b.setCharAt(i, (((rest % 10).toInt() shl 4) or low).toChar())
            rest /= 10
        }
    }

    companion object {
        /**
         * How each element of the array field [field] is stored, from the first one ([start]), when its elements are
         * zoned or packed numbers of a size [read] and [write] handle; else null.
         */
        fun ofElement(field: FieldDefinition): StoredNumber? {
            val type = (field.type as? ArrayType)?.element as? NumberType ?: return null
            if (field.declaredArrayInLine == null) return null
            val start = runCatching { field.startOffset }.getOrNull() ?: return null
            val length = runCatching { field.elementSize() }.getOrNull() ?: return null
            return when (type.rpgType) {
                RpgType.ZONED.rpgType ->
                    StoredNumber(start, length, false).takeIf { length == type.numberOfDigits && length in 1..LONG_DIGITS }
                RpgType.PACKED.rpgType ->
                    StoredNumber(start, length, true).takeIf { length == type.size && length in 2..9 }
                else -> null
            }
        }

        /** How [field] is stored, when it is a zoned or a packed number of a size [read] and [write] handle; else null. */
        fun of(field: FieldDefinition): StoredNumber? {
            val type = field.type as? NumberType ?: return null
            if (field.declaredArrayInLine != null) return null
            val start = runCatching { field.startOffset }.getOrNull() ?: return null
            val length = (runCatching { field.endOffset }.getOrNull() ?: return null) - start
            return when (type.rpgType) {
                RpgType.ZONED.rpgType ->
                    StoredNumber(start, length, false).takeIf { length == type.numberOfDigits && length in 1..LONG_DIGITS }
                RpgType.PACKED.rpgType ->
                    StoredNumber(start, length, true).takeIf { length == type.size && length in 2..9 }
                else -> null
            }
        }
    }
}

/**
 * A numeric field of a data structure (see [StoredNumber]) read from the storage of its structure (its current
 * occurrence), as [fallback] reads it: the digits decoded in place; storage that is not a plain number, or a structure
 * that is not there, read by [fallback]. Whether it is a decimal comes from its type, as the old runtime decides it:
 * a field with decimals always gives a DecimalValue, a packed integer always an IntValue; a zoned integer gives a
 * DecimalValue (zero) only when blank, so only one that does not start with a digit is asked to [fallback].
 */
private class StoredFieldNumber(
    val container: DataDefinition,
    val stored: StoredNumber,
    val integer: Boolean,
    val fallback: LongExpr,
    /** Whether the structure is that of a `DS.FIELD`, taken as the old runtime takes it (see [qualifiedStructure]). */
    val qualified: Boolean,
    /** The slot of a `DS.FIELD` of a data structure local to a native procedure, -1 for none (see [structureValue]). */
    val slot: Int = -1,
) : LongExpr(fallback.scale) {
    private fun storage(f: Frame): DataStructValueBuilder? =
        if (qualified) {
            qualifiedStructure(f, container, slot)?.value
        } else {
            dataStructureOf(f, container)?.value
        }

    private fun raw(f: Frame): Long = storage(f)?.let { stored.read(it) } ?: NOT_PLAIN

    override fun eval(f: Frame): Long {
        val v = raw(f)
        return if (v != NOT_PLAIN) v else fallback.eval(f)
    }

    override fun isDecimal(f: Frame): Boolean {
        if (!integer) return true
        if (stored.packed) return false
        val b = storage(f) ?: return fallback.isDecimal(f)
        if (stored.start < b.length && b.charAt(stored.start) in '0'..'9') return false
        return fallback.isDecimal(f)
    }

    override fun big(f: Frame): BigDecimal {
        val v = raw(f)
        return if (v != NOT_PLAIN) BigDecimal.valueOf(v, scale) else fallback.big(f)
    }
}

/**
 * EVAL of a zoned or packed field (see [StoredNumber]) from a number with its decimals that fits its digits: coercion
 * keeps such a number as it is, so the field gets the encoding the old runtime gives it, written in place in the
 * storage of the data structure. Any other number, or a structure that is not there, is assigned as [FieldAssign]
 * (or, for `DS.FIELD`, [QualifiedFieldAssign]) assigns it, with the value already computed (its calls run once).
 */
private class StoredFieldAssign(
    val ds: DataDefinition,
    val field: FieldDefinition,
    val stored: StoredNumber,
    digits: Int,
    val number: LongExpr,
    /** Whether the target is a `DS.FIELD`, whose structure is taken as the old runtime takes it (see [qualifiedStructure]). */
    val qualified: Boolean,
    /** The slot of a `DS.FIELD` of a data structure local to a native procedure, -1 for none (see [structureValue]). */
    val slot: Int = -1,
    /** A field of a local structure named without it (see [setStructureField]). */
    val unqualified: Boolean = false,
) : NativeStmt() {
    private val limit = TEN_POWERS_LONG[digits]

    override fun exec(f: Frame): Int {
        val v =
            try {
                number.eval(f)
            } catch (e: ArithmeticException) {
                return assignOld(f, bigNumberValueOf(f, number))
            }
        if (v <= -limit || v >= limit) return assignOld(f, numberValueOf(f, number, v))
        val storage =
            if (qualified) {
                qualifiedStructure(f, ds, slot)
            } else {
                dataStructureOf(f, ds)
            }
        if (storage == null || stored.start + stored.length > storage.value.length) {
            return assignOld(f, numberValueOf(f, number, v))
        }
        stored.write(storage.value, v)
        return NORMAL
    }

    private fun assignOld(
        f: Frame,
        value: Value,
    ): Int {
        if (qualified) {
            setStructureField(qualifiedContainer(f, ds, slot), field, value, unqualified)
        } else {
            f.interpreter.assign(field, value)
        }
        return NORMAL
    }
}

/**
 * EVAL of a fixed-length string field: a string value cut or completed with blanks to the field, as the old runtime
 * coerces it, written in the storage of the data structure. Any other value goes through [generic].
 */
private class StringFieldAssign(
    val ds: DataDefinition,
    val start: Int,
    val length: Int,
    val value: ValueExpr,
    val generic: FieldAssign,
    val blanks: LongFieldBlanks?,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val v = value.value(f) as? StringValue ?: return generic.exec(f)
        val storage = dataStructureOf(f, ds) ?: return generic.exec(f)
        val chars = storage.value
        if (start + length > chars.length) return generic.exec(f)
        // as the old coerce (cut, or completed with blanks) and replace, without building the field's whole string
        val text = v.value
        val n = minOf(text.length, length)
        if (n < length) blankField(chars, start, length, n, blanks)
        if (n > 0) chars.replace(start, start + n, if (n == text.length) text else text.substring(0, n))
        return NORMAL
    }
}

/**
 * The blanks after the first [n] characters of a fixed-length field of [length] characters at [start] in [chars]: for
 * a short field ([long] null) set one by one; for a long one see [LongFieldBlanks].
 */
private fun blankField(
    chars: DataStructValueBuilder,
    start: Int,
    length: Int,
    n: Int,
    long: LongFieldBlanks?,
) {
    if (long == null) chars.fill(start + n, start + length, ' ') else long.blank(chars, start, length, n)
}

/**
 * The blanks of a long fixed-length field. StringBuilder.replace moves all the characters after the range, whatever
 * its length (see StringBuilderWrapper), and one by one is slow for a long field: the characters after the value are
 * read in blocks and compared with blanks (Arrays.mismatch), and only those that are not blank are set, one by one
 * when they are few, else the whole field is blanked with one replace of [blanks]. A field rewritten after the
 * structure was blanked, or after a value as long, writes nothing more than its value.
 */
private class LongFieldBlanks(
    val blanks: String,
) {
    // one per statement, as the buffer of RightAdjusted
    private val block = CharArray(BLANK_BLOCK.size)

    fun blank(
        chars: DataStructValueBuilder,
        start: Int,
        length: Int,
        n: Int,
    ) {
        val end = start + length
        var first = -1
        var last = -1
        var p = start + n
        while (p < end) {
            val k = minOf(block.size, end - p)
            chars.getChars(p, p + k, block, 0)
            val i = java.util.Arrays.mismatch(block, 0, k, BLANK_BLOCK, 0, k)
            if (i >= 0) {
                if (first < 0) first = p + i
                var j = k - 1
                while (block[j] == ' ') j--
                last = p + j
            }
            p += k
        }
        if (first < 0) return
        if (last - first < SHORT_FIELD) chars.fill(first, last + 1, ' ') else chars.replace(start, end, blanks)
    }
}

/** The blanks [LongFieldBlanks] compares a block of a field with. */
private val BLANK_BLOCK = CharArray(1024) { ' ' }

/** Up to this many characters a fixed-length field is blanked one character at a time (see [blankField]). */
private const val SHORT_FIELD = 64

/**
 * A string computed natively stored into a fixed-length string field of a data structure (see
 * [Compilation.fixedFieldStore]), plain ([qualified] false: the structure of the program, its current occurrence) or
 * `DS.FIELD` (the structure named, local in [slot] or of the program): the characters of the value, cut to the field,
 * and blanks after them, written straight into the storage of the structure (DataStructValueBuilder.setChars and
 * fill), as the old runtime leaves it after coercing the value to the field (cut, or completed with blanks) and
 * replacing the field's characters (DataStructValue.set), but without building a string of the whole field. As the old
 * runtime, the value first, then the structure. Storage that is not a structure, or shorter than the field (a
 * structure that `EVAL DS = STR` gave a longer string), gets the value through the old runtime's assign, with its result or error.
 */
private class FixedFieldStore(
    val ds: DataDefinition,
    val field: FieldDefinition,
    val value: StrExpr,
    val qualified: Boolean,
    val slot: Int,
    /** The blanks of a long field (see [blankField]), null for a short one. */
    val blanks: LongFieldBlanks?,
    /** A field of a local structure named without it (see [setStructureField]). */
    val unqualified: Boolean = false,
) : NativeStmt() {
    private val start = field.startOffset
    private val length = field.size

    override fun exec(f: Frame): Int {
        value.eval(f)
        val storage = if (qualified) qualifiedContainer(f, ds, slot) else dataStructureOf(f, ds)
        val chars = storage?.value
        if (chars == null || start + length > chars.length) {
            val v = StringValue(String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom), f.viewVarying)
            if (storage != null && qualified) {
                setStructureField(storage, field, v, unqualified)
            } else {
                f.interpreter.assign(field, v)
            }
            return NORMAL
        }
        val from = f.viewFrom
        val n = minOf(f.viewTo - from, length)
        if (n < length) blankField(chars, start, length, n, blanks)
        chars.setChars(start, f.viewArray, from, from + n)
        return NORMAL
    }
}

/**
 * A numeric field of a data structure (or a number of the main program that only the old runtime holds), read as the
 * old runtime reads a variable (the field decoded from the data structure, coerced to its type, a void value refused): an IntValue or a DecimalValue, which the stored bytes decide
 * (a blank zoned integer gives a DecimalValue), so it is read again for each question asked about it. A value with
 * more decimals than the field, or beyond a long, goes the BigDecimal path.
 */
private class FieldNumber(
    val field: AbstractDataDefinition,
    scale: Int,
) : LongExpr(scale) {
    private fun read(f: Frame) = oldValueOf(f, field) as NumberValue

    override fun eval(f: Frame): Long =
        when (val v = read(f)) {
            is IntValue -> rescale(v.value, 0, scale)
            else -> v.bigDecimal.movePointRight(scale).longValueExact()
        }

    override fun isDecimal(f: Frame) = read(f) is DecimalValue

    override fun big(f: Frame): BigDecimal = read(f).bigDecimal
}

/**
 * An element of a numeric array of the old runtime, read as it reads one (getElement, with its errors on an index out
 * of range): an IntValue or a DecimalValue, read again for each question asked about it, as [FieldNumber].
 */
private class NumberElement(
    val element: ArrayElementExpr,
    scale: Int,
) : LongExpr(scale) {
    private fun read(f: Frame) = element.value(f) as NumberValue

    override fun eval(f: Frame): Long =
        when (val v = read(f)) {
            is IntValue -> rescale(v.value, 0, scale)
            else -> v.bigDecimal.movePointRight(scale).longValueExact()
        }

    override fun isDecimal(f: Frame) = read(f) is DecimalValue

    override fun big(f: Frame): BigDecimal = read(f).bigDecimal
}

/**
 * An unlimited string the old runtime holds (see Compilation.unlimitedStr): the characters of its value (asString, as
 * evalAsString and plusValues give them), published not varying, as the StringValue the assignment coerces it to.
 */
private class StrUnlimited(
    val data: AbstractDataDefinition,
    val buffer: Int,
) : StrExpr() {
    override fun eval(f: Frame) {
        val text = oldValueOf(f, data).asString().value
        val out = f.buffer(buffer, text.length, 0)
        text.toCharArray(out, 0, 0, text.length)
        f.view(out, 0, text.length, text.length, false)
    }
}

/**
 * A string the old runtime keeps, a field of a data structure or a variable, read as it reads a variable: its
 * characters, varying or not.
 */
private class StrField(
    val field: AbstractDataDefinition,
    val buffer: Int,
) : StrExpr() {
    override fun eval(f: Frame) {
        val v = oldValueOf(f, field) as StringValue
        val text = v.value
        val out = f.buffer(buffer, text.length, 0)
        text.toCharArray(out, 0, 0, text.length)
        f.view(out, 0, text.length, text.length, v.varying)
    }
}

/**
 * The characters from [start] to [end] of the storage [b] copied into work buffer [buffer] and published as a fixed
 * value (not varying), with its trailing blanks found: a copy, so a later write to the structure (`EVAL A = B` where A
 * and B overlap) does not change the value read.
 */
private fun viewStored(
    f: Frame,
    b: DataStructValueBuilder,
    start: Int,
    length: Int,
    buffer: Int,
) {
    val out = f.buffer(buffer, length, 0)
    b.getChars(start, start + length, out, 0)
    var trail = length
    while (trail > 0 && out[trail - 1] == ' ') trail--
    f.view(out, 0, length, trail, false)
}

/**
 * A fixed-length string field of a data structure (see isFixedField), plain or `DS.FIELD` ([qualified], of [ds] in
 * [slot] when local to a procedure), read as [fallback] reads it (the characters of the field, coerced to a type of
 * that very length, so unchanged), copied straight from the storage of the structure: of its current occurrence for a
 * plain field, as the symbol table reads it, as [qualifiedStructure] takes it for `DS.FIELD`. A structure that is not there,
 * or storage too short for the field, read by [fallback] with its result or error.
 */
private class StrStoredField(
    val ds: DataDefinition,
    val start: Int,
    val length: Int,
    val qualified: Boolean,
    val slot: Int,
    val buffer: Int,
    val fallback: StrExpr,
) : StrExpr() {
    override fun eval(f: Frame) {
        val storage = if (qualified) qualifiedStructure(f, ds, slot) else dataStructureOf(f, ds)
        val b = storage?.value
        if (b == null || start + length > b.length) return fallback.eval(f)
        viewStored(f, b, start, length, buffer)
    }
}

/**
 * A fixed-length string element of an array field of a data structure, plain or `DS.FIELD(I)`, read as [fallback]
 * (ProjectedArrayValue.getElement) reads it: the array (its structure), the index, then the [length] characters of
 * the element ([start] those of the first, [step] apart, [count] elements) copied from the storage of the structure;
 * an index out of range, or a structure that is not there, read by [fallback] with its result or error.
 */
private class StrStoredElement(
    val array: OldArray,
    val index: LongExpr,
    val start: Int,
    val length: Int,
    val step: Int,
    val count: Int,
    val buffer: Int,
    val fallback: StrExpr,
) : StrExpr() {
    override fun eval(f: Frame) {
        val b = array.storage(f)?.value ?: return fallback.eval(f)
        val at = elementStart(f, b, index, start, length, step, count)
        if (at < 0) return fallback.eval(f)
        viewStored(f, b, at, length, buffer)
    }
}

/**
 * A whole data structure as a string: all the characters of its storage, copied in bulk into a work buffer, as the
 * old runtime reads it into a string (coerce of a DataStructValue to a string, valueToString for MOVE and MOVEL: its
 * asString, whatever the length of the storage, which `EVAL DS = STR` of a longer string may give it). Varying
 * subfields give their stored length too (issue #971). A structure that holds another value (`EVAL DS = *ZEROS` leaves
 * the figurative constant there) is read as the old runtime reads it: coerced to [type], the string an EVAL assigns
 * it to, or else (MOVE and MOVEL) by its asString.
 */
private class StrStructure(
    val ds: DataDefinition,
    val buffer: Int,
    val type: com.smeup.rpgparser.interpreter.Type?,
    /** The slot of a data structure local to a native procedure, -1 for none (see [structureValue]). */
    val slot: Int = -1,
) : StrExpr() {
    override fun eval(f: Frame) {
        val value = structureValue(f, ds, slot)
        if (value is DataStructValue) {
            val chars = value.value
            val n = chars.length
            val out = f.buffer(buffer, n, 0)
            chars.getChars(0, n, out, 0)
            f.view(out, 0, n, n, false)
            return
        }
        val text =
            (
                if (type != null) {
                    com.smeup.rpgparser.interpreter
                        .coerce(value, type)
                } else {
                    value
                }
            ).asString().value
        val out = f.buffer(buffer, text.length, 0)
        text.toCharArray(out, 0, 0, text.length)
        f.view(out, 0, text.length, text.length, false)
    }
}

/**
 * EVAL of a whole data structure into another, as the old runtime assigns it (InternalInterpreter.copyDataStructure,
 * issue #978): the target gets a new copy of the storage of the source (DataStructValue.copyAs), cut or completed
 * with blanks to the size of the target, so that a later change of either is not seen in the other. A source that
 * holds another value is assigned by the old runtime's assign.
 */
private class StructureAlias(
    val target: DataDefinition,
    val source: DataDefinition,
    /** The slots of the target and of the source when they are local to a native procedure, -1 for none. */
    val targetSlot: Int = -1,
    val sourceSlot: Int = -1,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val value = structureValue(f, source, sourceSlot)
        if (value is DataStructValue) {
            val copy = value.copyAs(target.type as DataStructureType)
            if (targetSlot >= 0) {
                if (!target.canBeAssigned(copy)) throw notAssignable(target.name, target.type, copy)
                f.structures[targetSlot] = copy
            } else {
                f.interpreter.getGlobalSymbolTable()[target] = copy
            }
        } else if (targetSlot >= 0) {
            assignLocalStructure(f, targetSlot, target, value)
        } else {
            f.interpreter.assign(target, if (sourceSlot >= 0) value else oldValueOf(f, source))
        }
        return NORMAL
    }
}

/**
 * EVAL of a whole data structure of the main program into another, one of them with occurrences, as the old runtime
 * copies it (InternalInterpreter.copyDataStructure, issue #978): of a structure with occurrences its current one is
 * read; the target gets a new copy of it (DataStructValue.copyAs its structure type), into its current occurrence when
 * it has occurrences (replaceCurrent). A source that holds another value is assigned by the old runtime's assign.
 */
private class OccurrenceCopy(
    val target: DataDefinition,
    val source: DataDefinition,
) : NativeStmt() {
    private val type =
        when (val t = target.type) {
            is OccurableDataStructureType -> t.dataStructureType
            else -> t as DataStructureType
        }

    override fun exec(f: Frame): Int {
        val table = f.interpreter.getGlobalSymbolTable()
        val structure =
            when (val value = table[source]) {
                is DataStructValue -> value
                is OccurableDataStructValue -> value.value()
                else -> {
                    f.interpreter.assign(target, value)
                    return NORMAL
                }
            }
        val copy = structure.copyAs(type)
        val current = table[target]
        table[target] = if (current is OccurableDataStructValue) current.apply { replaceCurrent(copy) } else copy
        return NORMAL
    }
}

/**
 * The assignment of [value] to [ds], a data structure local to a native procedure held in [slot], as the old runtime
 * assigns a variable (InternalInterpreter.assign and set): coerced to the structure (a string as new storage; a
 * DataStructValue is copied by [StructureAlias] first, issue #978), refused when it cannot be assigned.
 */
private fun assignLocalStructure(
    f: Frame,
    slot: Int,
    ds: DataDefinition,
    value: Value,
) {
    val coerced =
        com.smeup.rpgparser.interpreter
            .coerce(value, ds.type)
    if (!ds.canBeAssigned(coerced)) throw notAssignable(ds.name, ds.type, coerced)
    f.structures[slot] = coerced.forType(ds.type)
}

/**
 * EVAL of a string into a data structure local to a native procedure, held in [slot]: the characters computed
 * natively, assigned as the old runtime assigns them (see [assignLocalStructure]).
 */
private class StrToLocalStructure(
    val ds: DataDefinition,
    val slot: Int,
    val value: StrExpr,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        value.eval(f)
        assignLocalStructure(f, slot, ds, StringValue(String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom), false))
        return NORMAL
    }
}

/**
 * The characters a value of [type] has in the storage of a data structure (toDataStructureValue), as the old MOVE and
 * MOVEL move a number or an unlimited string into a whole structure (getStringOfValueBaseOfTarget).
 */
private class StorageChars(
    val value: ValueExpr,
    val type: com.smeup.rpgparser.interpreter.Type,
    val buffer: Int,
) : StrExpr() {
    override fun eval(f: Frame) {
        val text = type.toDataStructureValue(value.value(f)).value
        val out = f.buffer(buffer, text.length, 0)
        text.toCharArray(out, 0, 0, text.length)
        f.view(out, 0, text.length, text.length, false)
    }
}

/**
 * MOVE or MOVEL of a string or of a data structure ([sourceStructure]) into a whole data structure, as the old runtime
 * does it on a scalar (movel.kt, move and movelFactorAsScalar): the characters of the source (of a varying string its
 * data, without the length that a varying subfield stores, issue #971) written over the left (MOVEL) or the right
 * (MOVE) of all the characters of the structure (with (P) [clear], of blanks of its [size]), or a longer source cut to
 * the length of the structure; the result is new storage the structure holds (stringToValue makes a DataStructValue of
 * it), no longer shared with a parameter it was passed to; a structure local to a procedure ([slot]) gets it as the old
 * runtime assigns a value to one (see [assignLocalStructure]). The old errors are raised as the old
 * runtime raises them: a source longer than the blanks of (P) but not than the storage, a source structure that holds
 * another value than a DataStructValue (toDataStructureValue).
 */
private class StructureMove(
    val ds: DataDefinition,
    val size: Int,
    val source: StrExpr,
    val sourceStructure: DataDefinition?,
    val left: Boolean,
    val clear: Boolean,
    val buffer: Int,
    val currentBuffer: Int,
    /** The slot of a data structure local to a native procedure, -1 for one of the program (see [structureValue]). */
    val slot: Int = -1,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val table = f.interpreter.getGlobalSymbolTable()
        if (sourceStructure != null &&
            table[sourceStructure] !is DataStructValue
        ) {
            throw NotImplementedError("An operation is not implemented: Not implemented")
        }
        source.eval(f)
        val array = f.viewArray
        val from = f.viewFrom
        val n = f.viewTo - from
        // The current characters of the structure: its storage, or the asString of another value it holds
        val value = if (slot >= 0) f.structures[slot]!! else table[ds]
        val storage = (value as? DataStructValue)?.value
        val text = if (storage == null) (if (slot >= 0) value else oldValueOf(f, ds)).asString().value else null
        val length = storage?.length ?: text!!.length
        val out: CharArray
        val result: Int
        if (n > length) {
            // The characters of the source that fit, from its left (MOVEL) or its right (MOVE)
            out = f.buffer(buffer, length, 0)
            System.arraycopy(array, if (left) from else from + n - length, out, 0, length)
            result = length
        } else {
            // What the source is written over: the storage, or with (P) blanks of the size of the structure, which
            // the old runtime cuts where the source ends (MOVEL) or before it (MOVE), failing when that is beyond them
            result = if (clear) size else length
            if (result < n) {
                val blanks = " ".repeat(size)
                if (left) blanks.substring(n) else blanks.substring(0, size - n)
            }
            out = f.buffer(buffer, result, 0)
            val current = if (clear) null else currentChars(f, storage, text, length)
            if (left) {
                System.arraycopy(array, from, out, 0, n)
                if (current == null) out.fill(' ', n, result) else System.arraycopy(current, n, out, n, result - n)
            } else {
                val kept = result - n
                if (current == null) out.fill(' ', 0, kept) else System.arraycopy(current, 0, out, 0, kept)
                System.arraycopy(array, from, out, kept, n)
            }
        }
        val moved = DataStructValue(String(out, 0, result))
        if (slot >= 0) assignLocalStructure(f, slot, ds, moved) else table[ds] = moved
        return NORMAL
    }

    /** The current characters of the structure, in a work buffer of their own (the source may be the structure). */
    private fun currentChars(
        f: Frame,
        storage: DataStructValueBuilder?,
        text: String?,
        length: Int,
    ): CharArray {
        val chars = f.buffer(currentBuffer, length, 0)
        if (storage != null) storage.getChars(0, length, chars, 0) else text!!.toCharArray(chars, 0, 0, length)
        return chars
    }
}

/**
 * MOVE or MOVEL into a field of a data structure, a scalar the old runtime holds or one of the main program the native
 * runtime holds, as the old runtime does it on a scalar (movel.kt, move and movelFactorAsScalar): the source as a string (by its type), moveString over the current
 * value of the target, assigned as the old runtime assigns it.
 */
private class FieldMove(
    val stmt: Statement,
    val field: AbstractDataDefinition,
    val source: ValueExpr,
    val sourceType: com.smeup.rpgparser.interpreter.Type,
    val left: Boolean,
    val clear: Boolean,
    /** The slot of the target when the native runtime holds it (its current value is read there), else -1. */
    val slot: Int,
    /** Whether the target is a local of a native procedure, which only its slot holds (see [storeInLocal]). */
    val intoLocal: Boolean = false,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val value = source.value(f)
        val valueToMove = valueToString(value, sourceType)
        val negative = value is NumberValue && value.isNegative()
        val current = if (slot >= 0) f.sync.valueOf(f, slot) else oldValueOf(f, field)
        val moved = moveString(valueToMove, current, field.type, left, clear, negative)
        if (intoLocal) storeInLocal(f, field, slot, moved) else assignThroughOld(f, field, slot, moved)
        return NORMAL
    }
}

/**
 * What a MOVE or MOVEL of [source] gives over [current], the value of a target of [targetType], as [FieldMove]
 * computes it: the source, its characters (valueToString of [sourceType]) moved over those of the target (moveString).
 */
private class MovedValue(
    val source: ValueExpr,
    val sourceType: com.smeup.rpgparser.interpreter.Type,
    val current: ValueExpr,
    val targetType: com.smeup.rpgparser.interpreter.Type,
    val left: Boolean,
    val clear: Boolean,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        val value = source.value(f)
        val valueToMove = valueToString(value, sourceType)
        val negative = value is NumberValue && value.isNegative()
        return moveString(valueToMove, current.value(f), targetType, left, clear, negative)
    }
}

/**
 * The characters a MOVE or MOVEL of the date [date] reads moves into a target of [targetType], as
 * getStringOfValueBaseOfTarget gives them (dateCharsToMove: in the format of Factor 1, [attributes], or of the date,
 * only the digits into a number); a value that is no date fails as there (valueToString of a date).
 */
private class DateChars(
    val date: ValueExpr,
    val attributes: Expression?,
    val targetType: com.smeup.rpgparser.interpreter.Type,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        val value = date.value(f)
        return StringValue(
            if (value is DateValue) dateCharsToMove(value, attributes, targetType) else valueToString(value, DateType(DateFormat.ISO)),
        )
    }
}

/**
 * MOVE (or MOVEL of a date or a timestamp) into the date [data], as movel.kt does it (moveIntoDateOrTimestamp): the
 * date [dateMovedInto] gives of the source, in the format of the target, assigned as the old runtime assigns it.
 */
private class DateIntoDateMove(
    val data: AbstractDataDefinition,
    val slot: Int,
    val source: ValueExpr,
    val attributes: Expression?,
    val format: DateFormat,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        assignThroughOld(f, data, slot, dateMovedInto(source.value(f), attributes, format))
        return NORMAL
    }
}

/**
 * MOVE or MOVEL of a date into the timestamp [data], as movel.kt does it (moveIntoDateOrTimestamp): the source read
 * first, then the timestamp, whose date it replaces keeping its time (timeStampWithDateOf).
 */
private class DateIntoTimeStampMove(
    val data: AbstractDataDefinition,
    val slot: Int,
    val source: ValueExpr,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val date = source.value(f) as DateValue
        assignThroughOld(f, data, slot, timeStampWithDateOf(date, oldValueOf(f, data) as TimeStampValue))
        return NORMAL
    }
}

/**
 * MOVE or MOVEL of a string or a number into every element of [array], as movel.kt does it (move and
 * movelFactorAsScalar): the source as a string (by its type), then, element by element, moveString over the element of
 * the array the old runtime holds (read as a ConcreteArrayValue, as there), set in place, and the array assigned again.
 */
private class ScalarIntoArrayMove(
    val source: ValueExpr,
    val sourceType: com.smeup.rpgparser.interpreter.Type,
    val array: AbstractDataDefinition,
    val element: com.smeup.rpgparser.interpreter.Type,
    val left: Boolean,
    val clear: Boolean,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val value = source.value(f)
        val valueToMove = valueToString(value, sourceType)
        val negative = value is NumberValue && value.isNegative()
        val target = oldValueOf(f, array) as ConcreteArrayValue
        target.elements.forEachIndexed { index, el ->
            target.setElement(index + 1, moveString(valueToMove, el, element, left, clear, negative))
        }
        f.interpreter.assign(array, target)
        return NORMAL
    }
}

/**
 * MOVE or MOVEL of an array into an array, as movel.kt does it (movelFactorAsArray): element by element, up to the
 * shorter of the two, each element of the source as a string (by its type) moved over the element of the target
 * (moveString), set in place in the array the old runtime holds, which is then assigned again.
 */
private class ArrayIntoArrayMove(
    val source: AbstractDataDefinition,
    val sourceElement: com.smeup.rpgparser.interpreter.Type,
    val array: AbstractDataDefinition,
    val element: com.smeup.rpgparser.interpreter.Type,
    val left: Boolean,
    val clear: Boolean,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val from = oldValueOf(f, source) as ArrayValue
        val target = oldValueOf(f, array) as ArrayValue
        val size = minOf(from.arrayLength(), target.arrayLength())
        for (i in 1..size) {
            val value = from.getElement(i)
            val negative = value is NumberValue && value.isNegative()
            target.setElement(i, moveString(valueToString(value, sourceElement), target.getElement(i), element, left, clear, negative))
        }
        f.interpreter.assign(array, target)
        return NORMAL
    }
}

/**
 * MOVE or MOVEL into `*INxx`, as movel.kt does it (getStringOfValueBaseOfTarget of an indicator, then moveString): the
 * source as a string, 0 or 1 as an integer kept as it is, a decimal from 0 to 1 or blank giving 0, else an error; the
 * result coerced to an indicator (`1` on, anything else off).
 */
private class IndicatorMove(
    val source: ValueExpr,
    val key: Int,
    val left: Boolean,
    val clear: Boolean,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val interpreted = source.value(f).asString().value
        val valueToMove =
            when {
                interpreted.isInt() && interpreted.toInt() in 0..1 -> interpreted
                interpreted.isDecimal() && interpreted.toDecimal() in 0.0..1.0 -> "0"
                interpreted.isBlank() -> "0"
                else -> throw UnsupportedOperationException("MOVE/MOVEL for $BooleanType have to be 0, 1 or blank")
            }
        val indicators = f.interpreter.getIndicators()
        val current = indicators[key] ?: BooleanValue.FALSE
        val moved = moveString(valueToMove, current, BooleanType, left, clear)
        indicators[key] =
            com.smeup.rpgparser.interpreter
                .coerce(moved, BooleanType)
                .asBoolean()
        return NORMAL
    }
}

/**
 * MOVE or MOVEL into `DS.FIELD`, as the old runtime does it on a scalar (movel.kt, move and movelFactorAsScalar): the
 * source as a string (by its type), moveString over the current value of the field read from the data structure named
 * (eval of the QualifiedAccessExpr), then the result assigned as InternalInterpreter.assign assigns a qualified field:
 * coerced to the field and set in the data structure named.
 */
private class QualifiedFieldMove(
    val ds: DataDefinition,
    val field: FieldDefinition,
    val source: ValueExpr,
    val sourceType: com.smeup.rpgparser.interpreter.Type,
    val left: Boolean,
    val clear: Boolean,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val value = source.value(f)
        val valueToMove = valueToString(value, sourceType)
        val negative = value is NumberValue && value.isNegative()
        val current = qualifiedContainer(f, ds)[field]
        val moved = moveString(valueToMove, current, field.type, left, clear, negative)
        qualifiedContainer(f, ds).set(
            field,
            com.smeup.rpgparser.interpreter
                .coerce(moved, field.type),
        )
        return NORMAL
    }
}

/**
 * CLEAR of a data structure or of one of its fields, which live in the storage of the old runtime: the assignment of
 * blanks the old runtime makes, which blanks strings and zeroes numbers in the bytes of the data structure; of a
 * varying field or array, the assignment of its [empty] value (see Compilation.emptyVaryingOf).
 */
private class StructureClear(
    val target: DataRefExpr,
    val blanks: BlanksRefExpr,
    val empty: (() -> Value)? = null,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        if (empty != null) f.interpreter.assign(target, empty()) else f.interpreter.assign(target, blanks)
        return NORMAL
    }
}

/**
 * CLEAR of a whole data structure, as the old runtime makes it: blanks over the structure, then each numeric subfield
 * gets the zero of its encoding (see clearFields).
 */
private class DataStructureClear(
    val target: DataRefExpr,
    val blanks: BlanksRefExpr,
    val fields: List<FieldDefinition>,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        (f.interpreter.assign(target, blanks) as? DataStructValue)?.clearFields(fields)
        return NORMAL
    }
}

/**
 * CLEAR of a whole data structure [ds] through the [image] of its cleared storage (see Compilation.clearedImage): as
 * the old runtime, the structure gets new storage (the builder the configuration creates for [type], as
 * DataStructValue.blank gives it; see [newStorage], [kind] from [defaultBuilderKind]), so that it no longer shares its
 * storage with a parameter it was passed to; in the symbol table of the program, or in its [slot] for
 * a structure local to a native procedure.
 */
private class ImageClear(
    val ds: DataDefinition,
    val type: DataStructureType,
    val image: String,
    val kind: Int,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val value = DataStructValue(newStorage(f, image, type, kind))
        if (slot >= 0) f.structures[slot] = value else f.interpreter.getGlobalSymbolTable()[ds] = value
        return NORMAL
    }
}

/**
 * Which builder the configuration's default builder callback (defaultCreateDataStructValueBuilder) creates for storage
 * of [length] characters of a structure of [type], decided once when compiling as the callback decides it at every
 * call: 0 a StringBuilderWrapper; n > 0 an IndexedStringBuilder of chunks of n characters (100 fields or more, all
 * arrays); -1 the callback itself (chunks of 0 characters, which the IndexedStringBuilder refuses: the same error).
 */
private fun defaultBuilderKind(
    type: DataStructureType,
    length: Int,
): Int {
    val totalFields = type.totalFields()
    if (totalFields < 100 || !type.containsOnlyArrays()) return 0
    val chunks = length / totalFields
    return if (chunks > 0) chunks else -1
}

/**
 * New storage holding [image] for a structure of [type], as the configuration's builder callback creates it. A callback
 * set by the client is called, as the old runtime calls it; the default one is not: the builder it would choose
 * ([kind], see [defaultBuilderKind]) is created directly, without counting the fields of the type at every call.
 */
private fun newStorage(
    f: Frame,
    image: String,
    type: DataStructureType,
    kind: Int,
): DataStructValueBuilder {
    val create =
        f.interpreter
            .getConfiguration()
            .jarikoCallback.createDataStructValueBuilder
    return when {
        create !== defaultCreateDataStructValueBuilder || kind < 0 -> create(image, type)
        kind == 0 -> StringBuilderWrapper(image)
        else -> IndexedStringBuilder(image, kind)
    }
}

/**
 * CLEAR of a data structure with OCCURS: as the old runtime, its current occurrence only, cleared in its own storage,
 * here by copying the [image] of a cleared occurrence (see Compilation.clearedImage) over it; an occurrence of
 * another length is cleared as the old runtime clears it (blanks, then clearFields).
 */
private class OccurrenceClear(
    val ds: DataDefinition,
    val image: String,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val current = (f.structureOf(ds) as OccurableDataStructValue).value()
        val storage = current.value
        if (storage.length == image.length) {
            storage.replace(0, image.length, image)
        } else {
            current.setSubstring(0, current.len, StringValue(" ".repeat(current.len)))
            current.clearFields(ds.fields)
        }
        return NORMAL
    }
}

/**
 * The value data structure [ds] holds: in the symbol table of the program, or for a data structure local to a native
 * procedure, in its [slot] (see [Frame.structures]; -1 for none).
 */
private fun structureValue(
    f: Frame,
    ds: DataDefinition,
    slot: Int,
): Value = if (slot < 0) f.structureOf(ds) else f.structures[slot]!!

/**
 * The data structure [ds] (local in [slot], see [structureValue]), as the old runtime evaluates the container of
 * `DS.FIELD` (ExpressionEvaluator.eval and InternalInterpreter.assign of a QualifiedAccessExpr): the structure, or its
 * current occurrence.
 */
private fun qualifiedContainer(
    f: Frame,
    ds: DataDefinition,
    slot: Int = -1,
): DataStructValue =
    when (val value = structureValue(f, ds, slot)) {
        is DataStructValue -> value
        is OccurableDataStructValue -> value.value()
        else -> throw ClassCastException(value::class.java.name)
    }

/** A whole data structure (local in [slot], see [structureValue]), its value as the old runtime evaluates a DataRefExpr of it. */
private class StructureValue(
    val ds: DataDefinition,
    val slot: Int,
) : ValueExpr() {
    override fun value(f: Frame): Value = structureValue(f, ds, slot)
}

/**
 * The storage of [ds] as the container of `DS.FIELD` (see [qualifiedContainer]): the structure, or its current
 * occurrence; null when it holds another value, which the old runtime reads or writes with its own error.
 */
private fun qualifiedStructure(
    f: Frame,
    ds: DataDefinition,
    slot: Int,
): DataStructValue? =
    when (val value = structureValue(f, ds, slot)) {
        is DataStructValue -> value
        is OccurableDataStructValue -> value.value()
        else -> null
    }

/** `DS.FIELD`, read as ExpressionEvaluator.eval(QualifiedAccessExpr) reads it: the field of the data structure named. */
private class QualifiedFieldValue(
    val ds: DataDefinition,
    val field: FieldDefinition,
    val slot: Int = -1,
    /** A field of a local structure named without it: read as a variable, coerced to its type (SymbolTable.getLocal). */
    val unqualified: Boolean = false,
) : ValueExpr() {
    override fun value(f: Frame): Value {
        val v = qualifiedContainer(f, ds, slot)[field]
        return if (unqualified) {
            com.smeup.rpgparser.interpreter
                .coerce(v, field.type)
        } else {
            v
        }
    }
}

/** A numeric `DS.FIELD`, read as [QualifiedFieldValue] reads it, and asked about as [FieldNumber] is. */
private class QualifiedFieldNumber(
    val ds: DataDefinition,
    val field: FieldDefinition,
    scale: Int,
    val slot: Int = -1,
    /** A field of a local structure named without it, read as [QualifiedFieldValue] reads one. */
    val unqualified: Boolean = false,
) : LongExpr(scale) {
    private fun read(f: Frame): NumberValue {
        val v = qualifiedContainer(f, ds, slot)[field]
        return (
            if (unqualified) {
                com.smeup.rpgparser.interpreter
                    .coerce(v, field.type)
            } else {
                v
            }
        ) as NumberValue
    }

    override fun eval(f: Frame): Long =
        when (val v = read(f)) {
            is IntValue -> rescale(v.value, 0, scale)
            else -> v.bigDecimal.movePointRight(scale).longValueExact()
        }

    override fun isDecimal(f: Frame) = read(f) is DecimalValue

    override fun big(f: Frame): BigDecimal = read(f).bigDecimal
}

/**
 * EVAL to `DS.FIELD`, as InternalInterpreter.assign does it: the value, then the data structure named, and the value
 * coerced to the field set in it.
 */
private class QualifiedFieldAssign(
    val ds: DataDefinition,
    val field: FieldDefinition,
    val value: ValueExpr,
    val slot: Int = -1,
    /** A field of a local structure named without it (see [setStructureField]). */
    val unqualified: Boolean = false,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val v = value.value(f)
        setStructureField(qualifiedContainer(f, ds, slot), field, v, unqualified)
        return NORMAL
    }
}

/**
 * [value] set into [field] of [container] as the old runtime assigns it: for `DS.FIELD` coerced to the field
 * (InternalInterpreter.assign of a QualifiedAccessExpr); for a field named without its structure ([unqualified]) as a
 * variable (InternalInterpreter.assign of the data, then SymbolTable.setLocal: coerced, refused when the field cannot
 * take it, set as Value.forType gives it).
 */
private fun setStructureField(
    container: DataStructValue,
    field: FieldDefinition,
    value: Value,
    unqualified: Boolean,
) {
    val coerced =
        com.smeup.rpgparser.interpreter
            .coerce(value, field.type)
    if (!unqualified) {
        container.set(field, coerced)
        return
    }
    if (!field.type.canBeAssigned(coerced)) throw notAssignable(field.name, field.type, coerced)
    container.set(field, coerced.forType(field.type))
}

/** Assignments to fields of data structures, in order, each through the interpreter as the old runtime does it. */
private class FieldsAssign(
    val fields: Array<FieldDefinition>,
    val values: Array<ValueExpr>,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        for (i in fields.indices) f.interpreter.assign(fields[i], values[i].value(f))
        return NORMAL
    }
}

/** An assignment to [target], through the interpreter as the old runtime does it (InternalInterpreter.assign). */
private class TargetAssign(
    val target: AssignableExpression,
    val value: ValueExpr,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.interpreter.assign(target, value.value(f))
        return NORMAL
    }
}

/** An assignment to a data structure field, through the interpreter as the old runtime does it. */
private class FieldAssign(
    val field: FieldDefinition,
    val value: ValueExpr,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.interpreter.assign(field, value.value(f))
        return NORMAL
    }
}

/**
 * OCCUR: the occurrence of the data structure becomes the value, as in the old runtime (with the error indicator, if
 * any, set when it is out of range); one beyond an Int fails as the old runtime fails, which reads it from its text.
 */
private class NativeOccur(
    val stmt: OccurStmt,
    val data: DataDefinition,
    val occurrence: LongExpr,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val ds = f.structureOf(data) as OccurableDataStructValue
        val v = occurrence.eval(f)
        ds.pos(if (v < Int.MIN_VALUE || v > Int.MAX_VALUE) v.toString().toInt() else v.toInt(), f.interpreter, stmt.errorIndicator)
        return NORMAL
    }
}

/**
 * OCCUR of a data structure without OCCURS: the old runtime's require fails (OccurStmt.execute), with its message (an
 * error of the statement, see [Wrapped]).
 */
private class OccurNotSupported(
    val stmt: OccurStmt,
) : NativeStmt() {
    override fun exec(f: Frame): Int =
        throw IllegalArgumentException("OCCUR not supported. ${stmt.dataStructure} must be a DS defined with OCCURS keyword")
}

/** CLEAR of a number: the old runtime stores zero as a DecimalValue, whatever the decimals of the variable. */
private class Clear(
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.longs[slot] = 0
        f.decimal[slot] = true
        f.dirty[slot] = true
        return NORMAL
    }
}

/** CLEAR of a big number (see [Clear]): the zero of its type, a DecimalValue, held in its long (see Sync.loadValue). */
private class BigClear(
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.longs[slot] = 0
        f.bigs[slot] = null
        f.decimal[slot] = true
        f.dirty[slot] = true
        return NORMAL
    }
}

/**
 * A number held in [slot] given a value computed once (see Compilation.figurativeNumber): its unscaled long [v] and
 * whether the old runtime holds it as a DecimalValue ([decimal]); a big variable ([big] set) gets [bigValue] when the
 * value does not fit a long, else null there, as Sync.loadValue loads it.
 */
private class StoreConstant(
    val slot: Int,
    val v: Long,
    val decimal: Boolean,
    val bigValue: BigDecimal?,
    val big: Boolean,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.longs[slot] = v
        if (big) f.bigs[slot] = bigValue
        f.decimal[slot] = decimal
        f.dirty[slot] = true
        return NORMAL
    }
}

/**
 * CLEAR of an array of fixed-length strings: the value the old runtime stores, *BLANKS coerced to the array and then
 * again by coerceForStore, a new array of new blank elements, not varying. Its elements share [blanks]: a StringValue
 * replaces its string, which it never changes in place.
 */
private class StringArrayClear(
    val data: AbstractDataDefinition,
    val element: StringType,
    val size: Int,
    val blanks: String,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val elements = ArrayList<Value>(size)
        repeat(size) { elements.add(StringValue(blanks, false)) }
        f.interpreter.getGlobalSymbolTable()[data] = ConcreteArrayValue(elements, element)
        return NORMAL
    }
}

/**
 * CLEAR of a string variable: blanks over its whole length, not varying, as coerce gives *BLANKS (blankString) for a
 * varying variable too (EVAL V = *BLANKS); CLEAR of a varying one ([empty]) gives it length 0, a varying value (issue
 * #892). A fixed-length one only blanks what was not blank already.
 */
private class StrClear(
    val slot: Int,
    val varying: Boolean,
    val empty: Boolean,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        if (empty) {
            f.lens[slot] = 0
            f.blankFrom[slot] = 0
            f.varyingValue[slot] = true
            f.dirty[slot] = true
            return NORMAL
        }
        val chars = f.chars[slot]!!
        if (varying) {
            chars.fill(' ')
            f.lens[slot] = chars.size
            f.blankFrom[slot] = chars.size
        } else {
            chars.fill(' ', 0, f.blankFrom[slot])
            f.blankFrom[slot] = 0
        }
        f.varyingValue[slot] = false
        f.dirty[slot] = true
        return NORMAL
    }
}

/**
 * A division on longs that gives what the old runtime gives on BigDecimal: the dividend (scaled by [dividendScale])
 * divided by the divisor (scaled by [divisorScale]) with DECIMAL128, then set to [scale] decimals, truncated or rounded
 * half up; and the remainder of DIV's MVR, the dividend minus that quotient truncated times the divisor, truncated to
 * [restScale] decimals. Exact, not only close: with N = the dividend times 10^(divisorScale + scale - dividendScale)
 * and D = the divisor (times 10^-that when negative), the quotient times 10^scale is N / D. Rounding it to 34 digits
 * changes its truncation, or its rounding at a half, only if it is not exact and closer to an integer or a half than
 * half a unit of its 34th digit: the distance is at least 1 / (2D), the half unit 10^(e - 33) / 2 with
 * 10^e <= |N| / D, so that needs |N| >= D * 10^e > 10^33, which a long never is. Operands,
 * products and results that do not fit a long raise ArithmeticException, which sends the caller to the BigDecimal path,
 * as does a division by zero (the old error is raised there).
 */
private class LongQuotient private constructor(
    /** The power of ten that brings dividend and divisor to the quotient's scale: on the dividend when positive. */
    private val shift: Int,
    private val dividendScale: Int,
    private val divisorScale: Int,
    private val scale: Int,
    private val restScale: Int,
) {
    /** The common scale of the dividend and the truncated quotient times the divisor, for the remainder. */
    private val commonScale = maxOf(dividendScale, scale + divisorScale)

    /** The quotient, scaled by [scale]: truncated, or rounded half up (away from zero at a half) with [halfUp]. */
    fun quotient(
        a: Long,
        b: Long,
        halfUp: Boolean,
    ): Long {
        if (b == 0L) throw ArithmeticException()
        val n = if (shift >= 0) Math.multiplyExact(a, TEN_POWERS[shift]) else a
        val d = if (shift >= 0) b else Math.multiplyExact(b, TEN_POWERS[-shift])
        // Long.MIN_VALUE has no absolute value (and MIN_VALUE / -1 overflows)
        if (n == Long.MIN_VALUE || d == Long.MIN_VALUE) throw ArithmeticException()
        val q = n / d
        if (!halfUp) return q
        val r = Math.abs(n % d)
        return if (r != 0L && r >= Math.abs(d) - r) (if ((n < 0) == (d < 0)) q + 1 else q - 1) else q
    }

    /** The remainder of MVR, scaled by [restScale]: dividend minus the truncated quotient times the divisor. */
    fun remainder(
        a: Long,
        b: Long,
    ): Long {
        val t = quotient(a, b, false)
        val dividend = Math.multiplyExact(a, TEN_POWERS[commonScale - dividendScale])
        val product = Math.multiplyExact(Math.multiplyExact(t, b), TEN_POWERS[commonScale - scale - divisorScale])
        return rescale(Math.subtractExact(dividend, product), commonScale, restScale)
    }

    companion object {
        /** Null when a power of ten the division needs is beyond a long (more than 18 digits apart). */
        fun of(
            dividendScale: Int,
            divisorScale: Int,
            scale: Int,
            restScale: Int?,
        ): LongQuotient? {
            val shift = divisorScale + scale - dividendScale
            if (Math.abs(shift) > LONG_DIGITS) return null
            if (restScale != null) {
                val common = maxOf(dividendScale, scale + divisorScale)
                if (common - dividendScale > LONG_DIGITS || common - scale - divisorScale > LONG_DIGITS) return null
                if (Math.abs(common - restScale) > LONG_DIGITS) return null
            }
            return LongQuotient(shift, dividendScale, divisorScale, scale, restScale ?: 0)
        }
    }
}

/**
 * Whether the old assign accepts a value scaled by the decimals of [type], on its long (see [fitsOld]): its digits
 * and, for an integer or unsigned type, its byte range; an integer or unsigned type with decimals goes through [fitsOld].
 */
private class LongBounds private constructor(
    private val type: NumberType,
    private val low: Long,
    private val high: Long,
    private val exact: Boolean,
) {
    fun fits(v: Long) = if (exact) v in low..high else fitsOld(type, BigDecimal.valueOf(v, type.decimalDigits))

    companion object {
        fun of(type: NumberType): LongBounds {
            val digits = type.numberOfDigits
            var high = if (digits <= LONG_DIGITS) TEN_POWERS[digits] - 1 else Long.MAX_VALUE
            var low = if (digits <= LONG_DIGITS) -high else Long.MIN_VALUE
            val integer = type.rpgType == RpgType.INTEGER.rpgType
            val unsigned = type.rpgType == RpgType.UNSIGNED.rpgType
            if (!integer && !unsigned) return LongBounds(type, low, high, true)
            if (type.decimalDigits != 0) return LongBounds(type, low, high, false)
            val bits = type.size * 8
            if (unsigned) {
                low = 0
                if (bits < 64) high = minOf(high, (1L shl bits) - 1)
            } else if (bits < 64) {
                high = minOf(high, (1L shl (bits - 1)) - 1)
                low = maxOf(low, -(1L shl (bits - 1)))
            }
            return LongBounds(type, low, high, true)
        }
    }
}

/**
 * DIV and its MVR, as `div` in the old runtime computes them: the quotient to 34 digits, then truncated (or rounded
 * half up with DIV(H)) to the decimals of the target; the remainder, dividend minus the truncated quotient times the
 * divisor, is assigned first, truncated to the decimals of its own target. Both are DecimalValues.
 */
private class NativeDiv(
    override val stmt: DivStmt,
    val dividend: LongExpr,
    val divisor: LongExpr,
    val slot: Int,
    val type: NumberType,
    val halfUp: Boolean,
    val restSlot: Int,
    val restType: NumberType?,
    /** The statement on the old runtime, for a result too long for its target: it reports the error. */
    val fallback: DelegatedStmt,
    /** Whether the result is known to fit its target (see Compilation.quotientFits): then there is no fallback. */
    val fits: Boolean = false,
    /** The target when the native runtime does not hold it ([slot] -1): assigned as the old runtime assigns it. */
    val oldTarget: AbstractDataDefinition? = null,
    /** The MVR target when the native runtime does not hold it ([restSlot] -1): assigned as the old runtime does. */
    val oldRest: AbstractDataDefinition? = null,
    /**
     * In a procedure, which has no fallback: the target ([slot]) and the MVR target ([restSlot]) the native runtime
     * holds, checked as the old assign checks them, the remainder first (see [storeStrict]); null otherwise.
     */
    val strictTarget: AbstractDataDefinition? = null,
    val strictRest: AbstractDataDefinition? = null,
    /** The target when it is a `DS.FIELD` ([slot] -1): assigned as the old runtime assigns it. */
    val qualifiedTarget: Pair<DataDefinition, FieldDefinition>? = null,
) : NativeStmt(),
    ReportsOwnErrors {
    /** Only a slot needs the fallback: the old assign of the others reports the error of a result too long itself. */
    private val slotChecked = (slot >= 0 && !fits) || restSlot >= 0

    private val strict = strictTarget != null || strictRest != null

    override fun canFallBack() = slotChecked && !strict

    /** The quotient and the remainder on longs (see [LongQuotient]); null when their scales are too far apart. */
    private val longQuotient = LongQuotient.of(dividend.scale, divisor.scale, type.decimalDigits, restType?.decimalDigits)

    /** Only slots, checked here: the long path stores into them without making BigDecimals. */
    private val slotsOnly = !strict && slot >= 0 && (restType == null || restSlot >= 0)

    private val resultBounds = LongBounds.of(type)
    private val restBounds = restType?.let { LongBounds.of(it) }

    override fun exec(f: Frame): Int {
        val quotient = longQuotient
        if (quotient != null) {
            // The common case: operands, quotient and remainder that fit a long, computed exactly as the old runtime
            // computes them; anything else (a big operand, an overflow, a division by zero) takes the BigDecimal path
            val a: Long
            val b: Long
            val result: Long
            val rest: Long
            try {
                a = dividend.eval(f)
                b = divisor.eval(f)
                result = quotient.quotient(a, b, halfUp)
                rest = if (restType == null) 0 else quotient.remainder(a, b)
            } catch (e: RuntimeException) {
                return execBig(f)
            }
            if (slotsOnly) {
                if (!resultBounds.fits(result) || (restBounds != null && !restBounds.fits(rest))) return fallback.exec(f)
                // As the old div: the remainder first, then the quotient
                if (restType != null) storeDecimal(f, restSlot, rest)
                storeDecimal(f, slot, result)
                return NORMAL
            }
            return store(f, BigDecimal.valueOf(result, type.decimalDigits), restType?.let { BigDecimal.valueOf(rest, it.decimalDigits) })
        }
        return execBig(f)
    }

    /** As the old div computes them: on BigDecimal, the quotient with DECIMAL128. */
    private fun execBig(f: Frame): Int {
        val rest: BigDecimal?
        val result: BigDecimal
        try {
            val a = dividend.big(f)
            val b = divisor.big(f)
            val quotient = a.divide(b, MathContext.DECIMAL128)
            rest =
                restType?.let {
                    val truncated = quotient.setScale(type.decimalDigits, RoundingMode.DOWN)
                    a.subtract(truncated.multiply(b)).setScale(it.decimalDigits, RoundingMode.DOWN)
                }
            result = quotient.setScale(type.decimalDigits, if (halfUp) RoundingMode.HALF_UP else RoundingMode.DOWN)
        } catch (t: Throwable) {
            throw f.statementError(stmt, t)
        }
        return store(f, result, rest)
    }

    private fun store(
        f: Frame,
        result: BigDecimal,
        rest: BigDecimal?,
    ): Int {
        if (strict) return storeStrict(f, result, rest)
        if ((slot >= 0 && !fitsOld(type, result)) || (restSlot >= 0 && !fitsOld(restType!!, rest!!))) {
            return fallback.exec(f)
        }
        // As the old div: the remainder first, then the quotient (an old assign may fail after the first one)
        if (rest != null) {
            if (restSlot >= 0) storeDecimal(f, restSlot, rest) else assignOld(f, oldRest!!, rest)
        }
        if (slot >= 0) storeDecimal(f, slot, result) else assignTarget(f, result)
        return NORMAL
    }

    /**
     * As the old div, which assigns the remainder, then the quotient: each one, into a slot, refused with the error of
     * the old assign when it does not fit (the remainder may be stored before the quotient fails).
     */
    private fun storeStrict(
        f: Frame,
        result: BigDecimal,
        rest: BigDecimal?,
    ): Int {
        if (rest != null) {
            if (restSlot >= 0) storeChecked(f, restSlot, strictRest!!, restType!!, rest) else assignOld(f, oldRest!!, rest)
        }
        if (slot >= 0) storeChecked(f, slot, strictTarget!!, type, result) else assignTarget(f, result)
        return NORMAL
    }

    private fun storeChecked(
        f: Frame,
        slot: Int,
        data: AbstractDataDefinition,
        type: NumberType,
        value: BigDecimal,
    ) {
        if (!fitsOld(type, value)) {
            // The steps of InternalInterpreter.assign and SymbolTable.setLocal: coerce (the value already has the
            // decimals of the type), then the check that fails
            val coerced =
                com.smeup.rpgparser.interpreter
                    .coerce(DecimalValue(value), data.type)
            if (!data.canBeAssigned(coerced)) throw f.statementError(stmt, notAssignable(data.name, data.type, coerced))
        }
        storeDecimal(f, slot, value)
    }

    /** The quotient, into [oldTarget] or [qualifiedTarget] (see [assignOld], [assignQualified]). */
    private fun assignTarget(
        f: Frame,
        value: BigDecimal,
    ) {
        val qualified = qualifiedTarget
        if (qualified == null) assignOld(f, oldTarget!!, value) else assignQualified(f, qualified.first, qualified.second, value)
    }

    /**
     * [value] into `DS.FIELD`, as InternalInterpreter.assign assigns a QualifiedAccessExpr: coerced to the field and set
     * in the data structure named.
     */
    private fun assignQualified(
        f: Frame,
        ds: DataDefinition,
        field: FieldDefinition,
        value: BigDecimal,
    ) {
        try {
            qualifiedContainer(f, ds).set(
                field,
                com.smeup.rpgparser.interpreter
                    .coerce(DecimalValue(value), field.type),
            )
        } catch (t: Throwable) {
            throw f.statementError(stmt, t)
        }
    }

    private fun assignOld(
        f: Frame,
        data: AbstractDataDefinition,
        value: BigDecimal,
    ) {
        try {
            f.interpreter.assign(data, DecimalValue(value))
        } catch (t: Throwable) {
            throw f.statementError(stmt, t)
        }
    }
}

/**
 * Whether the old assign accepts [value], which has the decimals of [type]: the check of DecimalValue.assignableTo,
 * its digits and, for an integer or unsigned type, its byte range.
 */
private fun fitsOld(
    type: NumberType,
    value: BigDecimal,
) = value.precision() <= type.entireDigits + type.decimalDigits && type.holdsIntegerPartOf(value)

/** `X = X + n` and `X += n`: the old runtime increments the value, which keeps its kind. */
private class Increment(
    val slot: Int,
    amount: Long,
    val targetScale: Int,
    val data: AbstractDataDefinition,
) : NativeStmt() {
    private val scaledAmount = rescale(amount, 0, targetScale)
    private val limit = digitLimit(data)
    private val low = lowLimit(data)

    override fun exec(f: Frame): Int {
        val current = f.longs[slot]
        val v =
            try {
                Math.addExact(current, scaledAmount)
            } catch (e: ArithmeticException) {
                refuseBig(f, data, BigDecimal.valueOf(current, targetScale).add(BigDecimal.valueOf(scaledAmount, targetScale)), targetScale)
            }
        if (v > limit || v < low) refuseDigits(f, data, v, targetScale, f.decimal[slot])
        f.longs[slot] = v
        f.dirty[slot] = true
        return NORMAL
    }
}

/** IF/ELSEIF/ELSE and SELECT/WHEN/OTHER: the body of the first true condition, else the otherwise body. */
private class Branches(
    val conditions: Array<BoolExpr>,
    val bodies: Array<Array<NativeStmt>>,
    val otherwise: Array<NativeStmt>?,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        for (i in conditions.indices) {
            if (conditions[i].eval(f)) return execBlock(bodies[i], f)
        }
        return otherwise?.let { execBlock(it, f) } ?: NORMAL
    }
}

/** DO without an index: runs the body while a counter from start reaches the end limit, evaluated at every pass. */
private class DoCount(
    val stmt: Statement,
    val start: LongExpr,
    val end: LongExpr,
    val body: Array<NativeStmt>,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        var counter = start.eval(f)
        while (counter <= end.eval(f)) {
            val signal = execBlock(body, f)
            if (signal == LEAVE) break
            if (signal >= RETURN) return if (signal == RETURN) RETURN else goOnWithLoop(stmt, f, signal, counter)
            counter++
        }
        return NORMAL
    }
}

/** DO with an index: the index starts at start and grows by 1 after every pass, while it reaches the end limit. */
private class DoIndex(
    val stmt: Statement,
    val index: Int,
    val start: LongExpr,
    val end: LongExpr,
    val body: Array<NativeStmt>,
    val data: AbstractDataDefinition,
) : NativeStmt() {
    private val limit = digitLimit(data)
    private val low = lowLimit(data)

    override fun exec(f: Frame): Int {
        val decimal = start.isDecimal(f)
        val first = start.eval(f)
        if (first > limit || first < low) refuseDigits(f, data, first, 0, decimal)
        f.decimal[index] = decimal
        f.longs[index] = first
        f.dirty[index] = true
        while (f.longs[index] <= end.eval(f)) {
            val signal = execBlock(body, f)
            if (signal == LEAVE) break
            if (signal >= RETURN) return if (signal == RETURN) RETURN else goOnWithLoop(stmt, f, signal)
            val next = Math.addExact(f.longs[index], 1L)
            if (next > limit) refuseDigits(f, data, next, 0, f.decimal[index])
            f.longs[index] = next
            f.dirty[index] = true
        }
        return NORMAL
    }
}

/**
 * DO with an index with decimals (see Compilation.compileDecimalIndexDo): [start] assigns the start, then, while the
 * integer part of the index reaches the end limit (both evaluated at every pass, the index first), the body and the
 * increment of the index by 1 ([next]).
 */
private class DecimalIndexDo(
    val stmt: Statement,
    val start: NativeStmt,
    val index: LongExpr,
    val end: LongExpr,
    val body: Array<NativeStmt>,
    val next: NativeStmt,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        start.exec(f)
        while (index.eval(f) <= end.eval(f)) {
            val signal = execBlock(body, f)
            if (signal == LEAVE) break
            if (signal >= RETURN) return if (signal == RETURN) RETURN else goOnWithLoop(stmt, f, signal)
            next.exec(f)
        }
        return NORMAL
    }
}

/**
 * DO with an index the old runtime holds (see Compilation.compileOldIndexDo): the start assigned there, then, while
 * the integer part of the index reaches the end limit (both evaluated at every pass, the index first), the body and
 * the old increment of the index by 1.
 */
private class OldIndexDo(
    val stmt: Statement,
    val data: AbstractDataDefinition,
    val start: ValueExpr,
    val index: LongExpr,
    val end: LongExpr,
    val body: Array<NativeStmt>,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        assignThroughOld(f, data, -1, start.value(f))
        while (index.eval(f) <= end.eval(f)) {
            val signal = execBlock(body, f)
            if (signal == LEAVE) break
            if (signal >= RETURN) return if (signal == RETURN) RETURN else goOnWithLoop(stmt, f, signal)
            f.interpreter.increment(data, 1)
        }
        return NORMAL
    }
}

/** FOR: the index is compared with the end, evaluated at every pass; ITER goes on with the next step. */
private class ForLoop(
    val stmt: Statement,
    val index: Int,
    val start: LongExpr,
    val end: LongExpr,
    val step: LongExpr,
    val downward: Boolean,
    val body: Array<NativeStmt>,
    val data: AbstractDataDefinition,
) : NativeStmt() {
    private val limit = digitLimit(data)
    private val low = lowLimit(data)

    override fun exec(f: Frame): Int {
        // Evaluated before isDecimal reads its kind: its calls, if any, run in eval (see IntWithCalls)
        val first = start.eval(f)
        val decimal = start.isDecimal(f)
        if (first > limit || first < low) refuseDigits(f, data, first, 0, decimal)
        f.decimal[index] = decimal
        f.longs[index] = first
        f.dirty[index] = true
        val by = if (downward) -step.eval(f) else step.eval(f)
        while (if (downward) f.longs[index] >= end.eval(f) else f.longs[index] <= end.eval(f)) {
            val signal = execBlock(body, f)
            if (signal == LEAVE) break
            if (signal >= RETURN) return if (signal == RETURN) RETURN else goOnWithLoop(stmt, f, signal, by)
            val next = Math.addExact(f.longs[index], by)
            if (next > limit || next < low) refuseDigits(f, data, next, 0, f.decimal[index])
            f.longs[index] = next
            f.dirty[index] = true
        }
        return NORMAL
    }
}

/**
 * FOR on an index the old runtime holds (see compileOldFor): each step as ForStmt.execute makes it, on the symbol
 * table; the slot of the index, if the native runtime holds one too ([synced]: a number with decimals), read again
 * after the start and after each increment, and written to the symbol table before the increment (the body may
 * change it natively).
 */
private class OldForLoop(
    val stmt: Statement,
    val data: AbstractDataDefinition,
    val synced: IntArray,
    val start: ValueExpr,
    val end: ValueExpr,
    val step: LongExpr,
    val downward: Boolean,
    val body: Array<NativeStmt>,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val interpreter = f.interpreter
        interpreter.assign(data, start.value(f))
        f.sync.load(f, synced)
        val by = if (downward) -step.eval(f) else step.eval(f)
        // The slot, if any, is written to the symbol table before each increment and read again after it: the
        // symbol table holds the index at each test
        while (interpreter.enterCondition(interpreter[data], end.value(f), downward)) {
            val signal = execBlock(body, f)
            if (signal == LEAVE) break
            if (signal >= RETURN) return if (signal == RETURN) RETURN else goOnWithLoop(stmt, f, signal, by)
            f.sync.flush(f, synced)
            interpreter.increment(data, by)
            f.sync.load(f, synced)
        }
        return NORMAL
    }
}

/** DOW and DOWxx. As in the old runtime, an ITER ends the pass: the loop goes on with the test of its condition. */
private class Dow(
    val stmt: Statement,
    val condition: BoolExpr,
    val body: Array<NativeStmt>,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        while (condition.eval(f)) {
            val signal = execBlock(body, f)
            if (signal == NORMAL || signal == ITER) continue
            if (signal == LEAVE) break
            return if (signal == RETURN) RETURN else goOnWithLoop(stmt, f, signal)
        }
        return NORMAL
    }
}

/** DOU and DOUxx: an ITER ends the pass as in [Dow], the condition is then tested. */
private class Dou(
    val stmt: Statement,
    val condition: BoolExpr,
    val body: Array<NativeStmt>,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        do {
            val signal = execBlock(body, f)
            if (signal == NORMAL || signal == ITER) continue
            if (signal == LEAVE) break
            return if (signal == RETURN) RETURN else goOnWithLoop(stmt, f, signal)
        } while (!condition.eval(f))
        return NORMAL
    }
}

/** The compiled statements of a subroutine, set once compiled. */
private class SubroutineBody {
    lateinit var stmts: Array<NativeStmt>

    /** Where a GOTO resumes in the subroutine; null when the program has no GOTO, TAG or CABxx. */
    var jumps: Jumps? = null

    /** The jump table of the main body of the program, whose TAGs come first. */
    var main: Jumps? = null

    /** The TAG of its ENDSR, a GOTO to which ends it. */
    var tag: String? = null
}

/**
 * EXSR: the same subroutine stack, trace, LEAVESR handling and analytics as the old runtime. As there, a LEAVE or
 * ITER reached in the subroutine is not stopped by it: it goes to the loop around the EXSR.
 */
private class Exsr(
    val subroutine: com.strumenta.kolasu.model.ReferenceByName<com.smeup.rpgparser.parsing.ast.Subroutine>,
    val body: SubroutineBody,
    /** The trace of an EXSR statement; null for the subroutine of a CASxx, which the old runtime runs without it. */
    val trace: JarikoTrace?,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        if (trace == null) return run(f)
        // JarikoCallback.traceBlock written out, without a lambda to allocate at every run
        val callback = f.interpreter.getConfiguration().jarikoCallback
        val accepted = callback.acceptJarikoTrace(trace)
        if (accepted) callback.startJarikoTrace(trace)
        try {
            return run(f)
        } finally {
            if (accepted) callback.finishJarikoTrace()
        }
    }

    private fun run(f: Frame): Int {
        val start = System.nanoTime()
        val stack = f.subroutineStack
        stack.push(subroutine)
        try {
            val jumps = body.jumps ?: return execBlock(body.stmts, f)
            return runWithJumps(f, jumps)
        } catch (e: LeaveSrException) {
            // LEAVESR ends the subroutine
            return f.ended()
        } finally {
            stack.pop()
            // As AnalyticsLoggingContext.recordSubroutine, without looking the subroutine up in its map at every run
            f.analytics?.let { usage(it).add(System.nanoTime() - start) }
        }
    }

    /** The analytics context and what it records for the subroutine, as last used: one pair, read and written whole. */
    private class Usage(
        val analytics: AnalyticsLoggingContext,
        val usage: SubroutineUsage,
    )

    // The program, and so this statement, may run in several threads at once, each with its own analytics context
    @Volatile
    private var lastUsage: Usage? = null

    private fun usage(analytics: AnalyticsLoggingContext): SubroutineUsage {
        val last = lastUsage
        if (last != null && last.analytics === analytics) return last.usage
        return analytics.subroutineUsage(subroutine.name).also { lastUsage = Usage(analytics, it) }
    }

    /**
     * The subroutine, resumed after a GOTO as ExecuteSubroutine.execute does: a GOTO to the TAG of its ENDSR ends it,
     * one to a TAG of the main body goes there (GotoTopLevelException), one to a TAG of its own resumes there.
     */
    private fun runWithJumps(
        f: Frame,
        jumps: Jumps,
    ): Int {
        var index = -1
        while (true) {
            try {
                return if (index < 0) execBlock(body.stmts, f) else jumps.runFrom(index, f)
            } catch (e: GotoException) {
                if (e.tag.equals(body.tag, true)) return f.ended()
                // The old runtime finds the main body from the first statement: an empty subroutine has none
                if (body.stmts.isNotEmpty() && body.main!!.indexOf(e.tag) >= 0) throw GotoTopLevelException(e.tag)
                index = jumps.indexOf(e.tag)
                require(index >= 0) { "Offset $index is not valid." }
            }
        }
    }
}

/** LEAVESR: the exception the old runtime throws, which the [Exsr] around it stops. */
private object LeaveSr : NativeStmt() {
    override fun exec(f: Frame): Int = throw LeaveSrException()
}

/** SETON and SETOFF of fixed indicators. */
private class SetIndicators(
    val keys: IntArray,
    val value: BooleanValue,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        val indicators = f.interpreter.getIndicators()
        for (key in keys) indicators[key] = value
        return NORMAL
    }
}

/** CASxx (see compileCase): a null body is a subroutine that does not exist. */
private class CaseSubroutines(
    val conditions: Array<BoolExpr>,
    val bodies: Array<NativeStmt?>,
    val other: NativeStmt?,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        for (k in conditions.indices) {
            if (conditions[k].eval(f)) return bodies[k]?.exec(f) ?: NORMAL
        }
        return other?.exec(f) ?: NORMAL
    }
}

/** A statement of a procedure that cannot run natively: neither can the procedure (see Compilation.procedureFor). */
private object NotNative : RuntimeException(null, null, false, false)

/** The digits of a call result: as many as RPG allows, so that it holds any value its procedure returns. */
private const val RESULT_DIGITS = 63

/** What compiling the statements of a native procedure needs: the procedure and its data. */
private class ProcedureScope(
    val procedure: NativeProcedure,
    /** The data the procedure declares, parameters included. */
    val locals: Set<AbstractDataDefinition>,
) {
    private val byName = locals.associateBy { it.name }

    /** The local [data] names, as the procedure declares it: the one instance its slot is kept for; null for others. */
    fun canonical(data: AbstractDataDefinition) = byName[data.name]

    /** The slots of its calls (arguments and results) and its return value: saved with its locals. */
    val temps = mutableListOf<AbstractDataDefinition>()

    /** Its STATIC data that has a slot. */
    val statics = LinkedHashSet<AbstractDataDefinition>()
}

/**
 * The slots of a program and of the procedures it calls natively, numbered in order. Data definitions are equal when
 * their names are: the variables of the program are found by name, so that every reference to one gets its slot,
 * while the locals of procedures are found by identity (each by the instance its procedure declares), so that
 * procedures with data of the same name, or with the name of a variable of the program, do not share a slot.
 */
private class SlotMap {
    private val byName = HashMap<AbstractDataDefinition, Int>()
    private val byIdentity = java.util.IdentityHashMap<AbstractDataDefinition, Int>()

    /** The data of each slot, by number. */
    val keys = ArrayList<AbstractDataDefinition>()

    val size get() = keys.size

    fun isEmpty() = keys.isEmpty()

    operator fun get(data: AbstractDataDefinition): Int? = byIdentity[data] ?: byName[data]

    operator fun contains(data: AbstractDataDefinition) = get(data) != null

    /** Whether the [local] of a procedure has a slot of its own (not the slot of data of the program of that name). */
    fun hasLocal(local: AbstractDataDefinition) = byIdentity.containsKey(local)

    /** The slot of [data], added when it has none; a [local] one is kept apart from data of the same name. */
    fun put(
        data: AbstractDataDefinition,
        local: Boolean,
    ): Int {
        val map = if (local) byIdentity else byName
        return map.getOrPut(data) {
            keys.add(data)
            keys.size - 1
        }
    }

    /** Forgets the slots from [count] on. */
    fun truncate(count: Int) {
        while (keys.size > count) {
            val data = keys.removeAt(keys.size - 1)
            if (byIdentity[data] == keys.size) byIdentity.remove(data) else byName.remove(data)
        }
    }
}

/**
 * A procedure that runs natively, in the frame of the program that calls it: its locals are slots of that frame,
 * initialized at every call, and saved while the procedure calls itself.
 */
private class NativeProcedure(
    val name: String,
    /** The function the calls must find to run natively. */
    val function: RpgFunction,
    val parameters: List<DataDefinition>,
    /** Whether it gives no value: it has no RETURN with a value. */
    val void: Boolean,
) {
    /** Whether a parameter is passed by reference, giving its value back to the variable passed (see compileCallP). */
    val byReference = parameters.any { it.paramPassedBy == ParamPassedBy.Reference }

    lateinit var body: Array<NativeStmt>

    /** Where a GOTO resumes in its body; null when it has no GOTO, TAG or CABxx. */
    var jumps: Jumps? = null

    /**
     * The body, resumed at its TAG after every GOTO, as InternalInterpreter.execute(MainBody) does on FunctionInterpreter;
     * a TAG it does not have raises the error the old runtime raises there.
     */
    fun run(f: Frame) {
        val jumps = jumps
        if (jumps == null) {
            execBlock(body, f)
            return
        }
        var index = -1
        while (true) {
            try {
                if (index < 0) execBlock(body, f) else jumps.runFrom(index, f)
                return
            } catch (e: ControlFlowException) {
                val tag = tagOf(e) ?: throw e
                index = jumps.indexOf(tag)
                if (index < 0) function.compilationUnit.main.nodeError("GOTO offset $index is not valid. Cannot find TAG '$tag'")
            }
        }
    }

    /** The name its errors give the program, as FunctionInterpreter does. */
    val programName = "FunctionInterpreter.${function.compilationUnit.procedureName}.static"

    /** The decimals of the values its RETURN statements give, -1 until one is compiled. */
    var returnScale = -1

    /** Whether its RETURN statements give strings, held as they are in [returnSlot] (see [storeRawString]). */
    var returnsString = false

    /** Whether its RETURN statements give indicators, held as 1 or 0 in [returnSlot] (see BooleanReturn). */
    var returnsBoolean = false

    /**
     * The type of the array or of the data structure its RETURN statements give, held as it is in [returnSlot] (see
     * HeldReturn, StructureReturn); null when they give neither.
     */
    var returnsHeld: com.smeup.rpgparser.interpreter.Type? = null

    /** The slot of the number of arguments of the running call, which %PARMS reads; -1 when it has no %PARMS. */
    var parmsSlot = -1

    /** The slot of %ERROR of the running call, 1 or 0; -1 when it does not read it (see Compilation.errorOfProcedure). */
    var errorSlot = -1

    /** For each parameter, the value it has when a call leaves it out: null when it is not *NOPASS. */
    var blankParameters: Array<Value?> = emptyArray()

    /**
     * Whether a call with [count] arguments can run natively: not more than its parameters, the ones left out *NOPASS
     * (as FunctionWrapper.checkParamsSize requires) and not arrays.
     */
    fun accepts(count: Int): Boolean {
        if (count > parameters.size) return false
        for (k in count until parameters.size) if (blankParameters[k] == null) return false
        return true
    }

    /**
     * Whether its numeric RETURN statements give values of the scale the old runtime gives them (see
     * compileOldScaled), so that %CHAR of a call, which shows that scale, can read [returnSlot].
     */
    var returnsOldScaled = true

    /** Whether all its statements are compiled: a recursive call is compiled before its later RETURN statements. */
    var complete = false

    /** The slot its RETURN statements write. */
    var returnSlot = -1

    /** The slot of each parameter, -1 for one the procedure never reads. */
    lateinit var parameterSlots: IntArray
    lateinit var localData: List<AbstractDataDefinition>
    lateinit var initialValues: List<Pair<AbstractDataDefinition, Value>>
    lateinit var staticData: List<AbstractDataDefinition>
    lateinit var staticInitialValues: Map<AbstractDataDefinition, Value>
    private lateinit var staticSlots: IntArray
    private val procedureName = function.compilationUnit.procedureName!!

    /** Its index in [Frame.depths]. */
    var index = -1
    private lateinit var localSlots: IntArray
    private lateinit var initialSlots: IntArray
    private lateinit var initial: Array<Value>

    /** For each local of [initialSlots] that is a data structure, its type, the storage of its initial value in [initialStorage]. */
    private lateinit var initialStructures: Array<DataStructureType?>
    private lateinit var initialStorage: Array<String?>

    /** For each local of [initialSlots] that is a data structure, the builder its new storage gets (see [newStorage]). */
    private lateinit var initialKinds: IntArray

    /** For each local of [initialSlots] that is an array (see Compilation.isLocalArray), its type; null for the others. */
    private lateinit var initialArrays: Array<ArrayType?>

    fun resolve(
        index: Int,
        slots: SlotMap,
        synced: BooleanArray,
    ) {
        this.index = index
        localSlots = localData.mapNotNull { slots[it] }.toIntArray()
        staticSlots = staticData.mapNotNull { slots[it] }.toIntArray()
        initialSlots = initialValues.map { slots[it.first]!! }.toIntArray()
        initial = initialValues.map { it.second }.toTypedArray()
        initialStructures = Array(initialValues.size) { initialValues[it].first.type as? DataStructureType }
        initialStorage = Array(initialValues.size) { (initialValues[it].second as? DataStructValue)?.value?.toString() }
        initialKinds =
            IntArray(initialValues.size) {
                val type = initialStructures[it]
                if (type == null) 0 else defaultBuilderKind(type, initialStorage[it]!!.length)
            }
        initialArrays = Array(initialValues.size) { initialValues[it].first.type as? ArrayType }
        check(localSlots.none { synced[it] }) { "A local of $name is synchronized" }
    }

    /**
     * Prepares the STATIC data at the first call in [f], as FunctionInterpreter does at a call (see prepareStaticData),
     * and reads it into its slots; true when this is that first call.
     */
    fun prepareStatics(f: Frame): Boolean {
        if (f.staticsReady[index]) return false
        if (staticInitialValues.isNotEmpty()) {
            prepareStaticData(procedureName, staticInitialValues, f.interpreter.getGlobalSymbolTable())
            f.sync.load(f, staticSlots)
        }
        f.staticsReady[index] = true
        return true
    }

    /** Gives every local, parameters aside, its initial value. */
    fun initialize(f: Frame) {
        for (i in initialSlots.indices) {
            val type = initialStructures[i]
            // A data structure gets new storage at every call, as FunctionInterpreter gives it a copy of its initial
            // value (through the template of initial values, built by the configuration's builder callback)
            if (type != null) {
                f.structures[initialSlots[i]] = DataStructValue(newStorage(f, initialStorage[i]!!, type, initialKinds[i]))
                continue
            }
            // An array gets a new one, as InternalInterpreter.initialize gives it: its INZ, or its blank value,
            // coerced to its type (see Compilation.initialValue)
            val array = initialArrays[i]
            if (array != null) {
                f.structures[initialSlots[i]] =
                    com.smeup.rpgparser.interpreter
                        .coerce(initial[i], array)
            } else {
                f.sync.loadValue(f, initialSlots[i], initial[i])
            }
        }
    }

    /**
     * The interpreter the old runtime would run it on, whose symbol table has the program's as its parent and only the
     * locals given to it (see [ProcedureCaller]): made once for the frame.
     */
    fun interpreterOf(f: Frame): InternalInterpreter =
        f.procedureInterpreters[index]
            ?: procedureInterpreter(f.interpreter.getSystemInterface(), procedureName, f.interpreter.getStatus())
                .also { f.procedureInterpreters[index] = it }

    /** The values of the locals of the running call, which a call of the same procedure would overwrite. */
    fun save(f: Frame): SavedSlots = SavedSlots(f, localSlots)
}

/** The values of some slots, put back by [restore]. */
private class SavedSlots(
    f: Frame,
    private val slots: IntArray,
) {
    private val longs = LongArray(slots.size) { f.longs[slots[it]] }
    private val decimal = BooleanArray(slots.size) { f.decimal[slots[it]] }
    private val bigs = if (f.bigs.isEmpty()) NO_BIGS else Array(slots.size) { f.bigs[slots[it]] }
    private val chars = Array(slots.size) { f.chars[slots[it]]?.copyOf() }
    private val lens = IntArray(slots.size) { f.lens[slots[it]] }
    private val blankFrom = IntArray(slots.size) { f.blankFrom[slots[it]] }
    private val varyingValue = BooleanArray(slots.size) { f.varyingValue[slots[it]] }

    // The storage itself: the call that runs gives its local structures new storage (see NativeProcedure.initialize)
    private val structures = if (f.structures.isEmpty()) NO_STRUCTURES else Array(slots.size) { f.structures[slots[it]] }

    fun restore(f: Frame) {
        for (k in slots.indices) {
            val i = slots[k]
            f.longs[i] = longs[k]
            f.decimal[i] = decimal[k]
            if (bigs.isNotEmpty()) f.bigs[i] = bigs[k]
            if (structures.isNotEmpty()) f.structures[i] = structures[k]
            val saved = chars[k]
            if (saved != null) {
                // A slot of a string held as it is gets a larger array for a longer value (see storeRawString)
                val current = f.chars[i]
                if (current != null && current.size == saved.size) {
                    System.arraycopy(saved, 0, current, 0, saved.size)
                } else {
                    f.chars[i] = saved
                }
            }
            f.lens[i] = lens[k]
            f.blankFrom[i] = blankFrom[k]
            f.varyingValue[i] = varyingValue[k]
        }
    }
}

private val NO_CALL_STEPS = emptyArray<CallStep>()

/** In Compilation.reached: the procedure reaches data that is not known (procedureData gave null). */
private val NOT_REACHABLE = Reached(emptySet(), callsPrograms = true)

/** What a procedure reaches: the [data] it and the procedures it calls name, and any data of the program when it [callsPrograms]. */
private class Reached(
    val data: Set<AbstractDataDefinition>,
    /** Whether it, or a procedure it calls, has a CALL: the program called can reach any data through the program stack. */
    val callsPrograms: Boolean,
)

/** Tells whether Compilation.procedureData found a CALL. */
private class ProgramCalls {
    var found = false
}

/** The position NativeScan and NativeCheck give when the statement goes to the old runtime. */
private const val FALL_BACK = -1

/** The position NativeScan gives for an empty searched value (status 00100). */
private const val EMPTY_NEEDLE = -2

/** No start or length given (see NativeRuntime.positionOf). */
private val NO_POSITION: Pair<Int?, LongExpr?> = null to null

/** A condition whose calls run first, in order, every time it is evaluated (see Compilation.compileCondition). */
private class BoolWithCalls(
    val calls: Array<CallStep>,
    val condition: BoolExpr,
) : BoolExpr() {
    override fun eval(f: Frame): Boolean {
        for (call in calls) call.run(f)
        return condition.eval(f)
    }
}

/**
 * An integer whose calls run first, in order, every time it is evaluated (see Compilation.compileIntWithCalls). Only
 * [eval] runs them: [isDecimal] and [big] read the value [eval] has just computed, without calling again.
 */
private class IntWithCalls(
    val calls: Array<CallStep>,
    val value: LongExpr,
) : LongExpr(value.scale) {
    override fun eval(f: Frame): Long {
        for (call in calls) call.run(f)
        return value.eval(f)
    }

    override fun isDecimal(f: Frame) = value.isDecimal(f)

    override fun big(f: Frame) = value.big(f)
}

/**
 * A statement whose calls run first, in order (see Compilation.compileCalls); before them, what the statement reads
 * before its value in the old runtime ([before]).
 */
private class WithCalls(
    val calls: Array<CallStep>,
    val stmt: NativeStmt,
    val before: ReadsBeforeCalls?,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        before?.readBeforeCalls(f)
        for (call in calls) call.run(f)
        return stmt.exec(f)
    }
}

/**
 * A call of a native procedure: its arguments, assigned to slots with the types of its parameters, then its body in
 * the frame, which leaves its value in [result]. The old runtime makes the call instead when the callbacks of the
 * configuration have to see it, when the function found for the name is not the procedure compiled, or when an
 * argument does not fit its parameter (the old runtime reports the error).
 */
private class CallStep(
    val procedure: NativeProcedure,
    val call: FunctionCall,
    val arguments: Array<NativeStmt>,
    val argumentSlots: IntArray,
    val result: Int,
    /** The data of the program the procedure names, synchronized when the old runtime makes the call. */
    val named: Set<AbstractDataDefinition>,
    /** For each parameter, the slot its value goes back to when it changed, -1 for none (see Compilation.copyOutOf). */
    val copyOut: IntArray,
    /**
     * The procedure that makes the call, null for the main program: what it passes may be its locals and parameters,
     * which the old runtime finds in the symbol table of the procedure, not in the one of the program (see
     * runOnOldRuntime).
     */
    val caller: NativeProcedure?,
    /** For each argument, the variable of the program it is, passed from the symbol table on the old runtime. */
    val oldArguments: Array<AbstractDataDefinition?>,
    /**
     * For each parameter, the data structure of the program passed to it by reference, which gets its value back at
     * the end of the call (see Compilation.structuresGivenBack); null when there is none.
     */
    val structuresOut: Array<DataDefinition?>? = null,
    /**
     * For each array parameter, the array of the calling procedure passed to it (one of its parameters or locals, in a
     * slot of the frame); null for the others, and when there is none.
     */
    val localArrays: Array<OldArray?>? = null,
    /** Whether the procedure ends up calling a program, which can change the strings passed in place (see [heldStrings]). */
    val callsPrograms: Boolean = false,
    /** For each argument passed by reference, the field of a data structure it is, null for the others; null for none. */
    val fields: Array<PassedField?>? = null,
    /** For each argument passed by reference, the local of the procedure making the call it names, or is a field of. */
    val locals: Array<LocalArgument?>? = null,
) {
    private val name = call.function.name

    /** The type of each string parameter, null for a numeric one. */
    private val stringTypes = Array(procedure.parameters.size) { procedure.parameters[it].type as? StringType }

    /** The type of each variable a string parameter gives its value back to (see copyOut); null when there is none. */
    private val callerTypes =
        Array(copyOut.size) { k ->
            if (copyOut[k] >= 0 && stringTypes[k] != null) (call.args[k] as DataRefExpr).variable.referred!!.type else null
        }.takeIf { types -> types.any { it != null } }

    /** Whether each parameter is an indicator, held as 1 or 0 as its argument (see Compilation.compileCall). */
    private val booleans = BooleanArray(procedure.parameters.size) { procedure.parameters[it].type is BooleanType }

    /** The type of each array parameter (null for the others); null when it has none. */
    private val arrayTypes =
        Array(procedure.parameters.size) { procedure.parameters[it].type as? ArrayType }.takeIf { types -> types.any { it != null } }

    fun run(f: Frame) {
        for (argument in arguments) argument.exec(f)
        val interpreter = f.interpreter
        val fieldValues = if (fields == null) null else Array(fields.size) { k -> fields[k]?.read(f) }
        // The arrays passed, as the old runtime reads them after the other arguments (which cannot change them), and
        // the copies the procedure gets
        val passed =
            if (arrayTypes ==
                null
            ) {
                null
            } else {
                Array(arrayTypes.size) { k ->
                    if (arrayTypes[k] == null) return@Array null
                    fieldValues?.getOrNull(k)?.let { return@Array it }
                    val local = localArrays?.getOrNull(k)
                    if (local != null) f.structures[local.slot] else oldArguments.getOrNull(k)?.let { oldValueOf(f, it) }
                }
            }
        val copies = if (passed == null) null else arrayCopies(passed)
        if (!isQuiet(interpreter.getConfiguration().jarikoCallback) ||
            interpreter.getSystemInterface().findFunction(interpreter.getGlobalSymbolTable(), name) !== procedure.function ||
            !argumentsFit(f) ||
            (passed != null && copies == null)
        ) {
            runOnOldRuntime(f, fieldValues)
            return
        }
        val occurrences = if (fields == null) null else Array(fields.size) { k -> fields[k]?.occurrence(f) }
        val held = if (callsPrograms && callerTypes != null) heldStrings(f) else null
        val depth = f.depths[procedure.index]
        val saved = if (depth > 0) procedure.save(f) else null
        var string: CharArray? = null
        var varying = false
        // The array a procedure giving one returned, taken before the locals are put back
        var array: Value? = null
        f.depths[procedure.index] = depth + 1
        val caller = f.programName
        f.programName = procedure.programName
        procedure.prepareStatics(f)
        // The value is taken before the locals of the running call are put back: the return slot, and the result
        // slot of a call the procedure makes of itself, are among them
        val value: Long
        val decimal: Boolean
        val big: BigDecimal?
        // The values of the parameters given back to structures, taken before the locals are put back
        var givenBack: Array<String?>? = null
        var takenOut: TakenOut? = null
        // The values of the parameters given back to fields, taken before the locals are put back too
        var fieldsOut: Array<Value?>? = null
        try {
            procedure.initialize(f)
            val parms = procedure.parmsSlot
            if (parms >= 0) {
                f.longs[parms] = argumentSlots.size.toLong()
                f.decimal[parms] = false
            }
            if (procedure.errorSlot >= 0) f.longs[procedure.errorSlot] = 0
            val parameterSlots = procedure.parameterSlots
            for (k in parameterSlots.indices) {
                val slot = parameterSlots[k]
                if (slot < 0) continue
                if (k >= argumentSlots.size) {
                    // A *NOPASS parameter left out (see NativeProcedure.accepts)
                    f.sync.loadValue(f, slot, procedure.blankParameters[k]!!)
                    continue
                }
                if (copies != null && copies[k] != null) {
                    f.structures[slot] = copies[k]
                    continue
                }
                val type = stringTypes[k]
                if (type == null) copyNumber(f, argumentSlots[k], slot) else copyStringArgument(f, argumentSlots[k], slot, type)
            }
            procedure.run(f)
            // The values given back, taken before the locals of a running call of the same procedure are put back: its
            // parameters are among them, and so may be the variables that get the values (see copyOut)
            if (saved != null && copyOut.isNotEmpty()) takenOut = takeOut(f, parameterSlots)
            // The arrays the parameters hold at the end, taken before the locals are put back (the copy itself for a
            // parameter the procedure never names)
            if (copies != null) {
                for (k in copies.indices) if (copies[k] != null && parameterSlots[k] >= 0) copies[k] = f.structures[parameterSlots[k]]
            }
            if (structuresOut != null) givenBack = parameterValues(f, parameterSlots)
            if (fieldValues != null) fieldsOut = fieldParameters(f, fieldValues, copies)
            val slot = procedure.returnSlot
            // A procedure without a value has no return slot
            value = if (slot < 0) 0 else f.longs[slot]
            decimal = slot >= 0 && f.decimal[slot]
            big = if (slot < 0 || f.bigs.isEmpty()) null else f.bigs[slot]
            if (procedure.returnsHeld != null) array = f.structures[slot]
            // Put back with the locals below: copied first
            if (procedure.returnsString) {
                varying = f.varyingValue[slot]
                if (saved != null) string = f.chars[slot]!!.copyOf(f.lens[slot])
            }
        } catch (t: Throwable) {
            throw f.interpreter.procedureFailure(t, procedure.programName)
        } finally {
            f.programName = caller
            f.depths[procedure.index] = depth
            saved?.restore(f)
        }
        if (copyOut.isNotEmpty()) {
            if (held != null) takenOut = comparedWithHeld(f, held, takenOut)
            copyOut(f, procedure.parameterSlots, takenOut)
        }
        if (givenBack != null) giveBack(f, givenBack)
        if (copies != null) giveArraysBack(f, passed!!, copies)
        if (fieldsOut != null) giveFieldsBack(f, fieldValues!!, fieldsOut, occurrences!!)
        if (result < 0) return
        if (array != null) {
            f.structures[result] = array
            return
        }
        if (procedure.returnsString) {
            if (string != null) {
                storeRawString(f, result, string, 0, string.size, varying)
            } else {
                val slot = procedure.returnSlot
                storeRawString(f, result, f.chars[slot]!!, 0, f.lens[slot], varying)
            }
            return
        }
        f.longs[result] = value
        f.decimal[result] = decimal
        if (f.bigs.isNotEmpty()) f.bigs[result] = big
    }

    /**
     * The parameters passed by reference give their values back to the variables passed, as FunctionWrapper does once
     * the call has ended: when the value differs from the one passed (an IntValue and a DecimalValue differ), coerced
     * to the variable, of the same type. The values are the ones the parameters hold, or, for a call made while the
     * procedure runs (recursion), the ones [taken] before its locals were put back: the variables may be locals of the
     * running call, which get the value after they are put back, and the arguments passed are among them too.
     */
    private fun copyOut(
        f: Frame,
        parameterSlots: IntArray,
        taken: TakenOut?,
    ) {
        for (k in copyOut.indices) {
            val target = copyOut[k]
            if (target < 0) continue
            val slot = parameterSlots[k]
            val string = stringTypes[k]
            if (string != null) {
                giveStringBack(f, k, slot, target, string, taken?.chars?.get(k))
                continue
            }
            if (slot < 0) continue
            val passed = argumentSlots[k]
            val value = if (taken == null) f.longs[slot] else taken.longs[k]
            val decimal = if (taken == null) f.decimal[slot] else taken.decimal[k]
            if (value == f.longs[passed] && decimal == f.decimal[passed]) continue
            f.longs[target] = value
            f.decimal[target] = decimal
            f.dirty[target] = true
        }
    }

    /**
     * The value the symbol table holds for each string variable of the program passed by reference (null for the
     * others), written there first when the frame has a newer one. The old runtime passes that very value and compares
     * the parameter with it at the end: a program the procedure calls can change it in place, through the program
     * stack.
     */
    private fun heldStrings(f: Frame): Array<HeldString?> =
        Array(copyOut.size) { k ->
            if (copyOut[k] < 0 || stringTypes[k] == null) null else f.sync.heldValue(f, copyOut[k])?.let { HeldString(it, it.value) }
        }

    /**
     * After a call: for each of [held] changed in place meanwhile, the argument the parameter is compared with gets the
     * new text (see copyOut), so that the parameter goes back to the variable though the procedure did not change it, as
     * on the old runtime. The values the parameters hold are the ones in [taken], if any: a parameter the procedure never
     * names holds the argument, taken here before it changes.
     */
    private fun comparedWithHeld(
        f: Frame,
        held: Array<HeldString?>,
        taken: TakenOut?,
    ): TakenOut? {
        var result = taken
        for (k in held.indices) {
            val string = held[k] ?: continue
            val text = string.value.value
            if (text === string.text) continue
            val passed = argumentSlots[k]
            if (result == null) result = takeOut(f, procedure.parameterSlots)
            if (procedure.parameterSlots[k] < 0) {
                val type = stringTypes[k]!!
                val value = StringValue(String(f.chars[passed]!!, 0, f.lens[passed]))
                val coerced =
                    com.smeup.rpgparser.interpreter
                        .coerce(value, type) as StringValue
                result.chars[k] = coerced.value.toCharArray()
            }
            storeRawString(f, passed, text.toCharArray(), 0, text.length, f.varyingValue[passed])
        }
        return result
    }

    /** The values the parameters of [copyOut] hold at the end of a call made while the procedure runs (see copyOut). */
    private fun takeOut(
        f: Frame,
        parameterSlots: IntArray,
    ): TakenOut {
        val taken = TakenOut(copyOut.size)
        for (k in copyOut.indices) {
            val slot = parameterSlots[k]
            if (copyOut[k] < 0 || slot < 0) continue
            val string = stringTypes[k]
            if (string != null) {
                taken.chars[k] = f.chars[slot]!!.copyOf(if (string.varying) f.lens[slot] else string.length)
            } else {
                taken.longs[k] = f.longs[slot]
                taken.decimal[k] = f.decimal[slot]
            }
        }
        return taken
    }

    /**
     * A string parameter [k] passed by reference gives its value back to the string variable of slot [target], as
     * FunctionWrapper does: when its value at the end of the call (in [slot]; for a parameter the procedure never
     * names, the argument coerced to it: cut, a fixed-length one padded) differs from the value passed (StringValue
     * equals by content), completed with the bytes of the variable after a shorter parameter (keepBytesAfterParameter)
     * and coerced to the variable (callerTypes); [taken]: its value at the end of the call, taken before
     * the locals were put back (see copyOut).
     */
    private fun giveStringBack(
        f: Frame,
        k: Int,
        slot: Int,
        target: Int,
        type: StringType,
        taken: CharArray?,
    ) {
        val passed = argumentSlots[k]
        val n = f.lens[passed]
        val chars: CharArray
        val length: Int
        if (taken != null) {
            chars = taken
            length = taken.size
        } else if (slot >= 0) {
            chars = f.chars[slot]!!
            length = if (type.varying) f.lens[slot] else type.length
        } else {
            val m = minOf(n, type.length)
            length = if (type.varying) m else type.length
            chars = f.chars[passed]!!.copyOf(maxOf(length, n))
            if (m < length) chars.fill(' ', m, length)
        }
        if (length == n && java.util.Arrays.equals(chars, 0, length, f.chars[passed]!!, 0, n)) return
        val callerType = callerTypes!![k]!!
        // A parameter shorter than the variable changes only its own bytes: the variable keeps the following ones, read
        // now (jariko issue 998)
        val returned =
            keepBytesAfterParameter(
                StringValue(String(chars, 0, length), type.varying),
                type,
                true,
                { f.sync.valueOf(f, target) },
                callerType,
            )
        val value =
            com.smeup.rpgparser.interpreter
                .coerce(returned, callerType)
        f.sync.loadValue(f, target, value)
        f.dirty[target] = true
    }

    /**
     * The value each parameter passed a structure by reference has at the end of the call (null for the others), as
     * the old runtime holds it: its characters, or for a parameter the procedure never names the argument coerced to it
     * (cut to its length, padded with blanks).
     */
    private fun parameterValues(
        f: Frame,
        parameterSlots: IntArray,
    ): Array<String?> {
        val out = structuresOut!!
        return Array(out.size) { k ->
            if (out[k] == null) return@Array null
            val length = stringTypes[k]!!.length
            val slot = parameterSlots[k]
            if (slot >= 0) {
                String(f.chars[slot]!!, 0, length)
            } else {
                val passed = argumentSlots[k]
                String(f.chars[passed]!!, 0, minOf(f.lens[passed], length)).padEnd(length)
            }
        }
    }

    /**
     * The structures passed by reference get the values of their parameters back, as FunctionWrapper gives them: the
     * string, completed with the bytes of the structure after a shorter parameter (keepBytesAfterParameter), coerced
     * to the structure, new storage it then holds (no longer shared with the parameter).
     */
    private fun giveBack(
        f: Frame,
        values: Array<String?>,
    ) {
        val out = structuresOut!!
        val table = f.interpreter.getGlobalSymbolTable()
        for (k in out.indices) {
            val ds = out[k] ?: continue
            // A parameter shorter than the structure changes only its own bytes, the structure keeps the others; a
            // longer one is cut to the structure (jariko issue 998)
            val returned = keepBytesAfterParameter(StringValue(values[k]!!, false), stringTypes[k]!!, true, { table[ds] }, ds.type)
            table[ds] =
                com.smeup.rpgparser.interpreter
                    .coerce(returned, ds.type)
        }
    }

    /**
     * The value each parameter a field is passed to has at the end of the call (null for the others), as the symbol
     * table of the old runtime holds it: for one the procedure never names, the value [passed] coerced to it; an array
     * is among [copies].
     */
    private fun fieldParameters(
        f: Frame,
        passed: Array<Value?>,
        copies: Array<Value?>?,
    ): Array<Value?> =
        Array(passed.size) { k ->
            val value = passed[k] ?: return@Array null
            copies?.get(k)?.let { return@Array it }
            val slot = procedure.parameterSlots[k]
            if (slot >= 0) {
                f.sync.valueOf(f, slot)
            } else {
                com.smeup.rpgparser.interpreter
                    .coerce(value, procedure.parameters[k].type)
            }
        }

    /**
     * The fields passed by reference get what their parameters hold at the end of the call ([held]), as FunctionWrapper
     * gives it (issue #957): only when it differs from the value [passed], so that what the procedure wrote to the field
     * itself is kept otherwise, into the structure as it is now, in the occurrence current at the call.
     */
    private fun giveFieldsBack(
        f: Frame,
        passed: Array<Value?>,
        held: Array<Value?>,
        occurrences: Array<Int?>,
    ) {
        for (k in held.indices) {
            val value = held[k] ?: continue
            if (value == passed[k]) continue
            val field = fields!![k]!!
            giveBackToField(structureValue(f, field.ds, field.slot), occurrences[k], field.field, value, procedure.parameters[k].type, true)
        }
    }

    /**
     * The copy of each array [passed] (null for the other parameters) the procedure gets, as the old runtime makes it:
     * FunctionWrapper checks the array coerced to its parameter, initialize checks the array itself when runtime checks
     * are on, then stores it coerced (a new array, with each element coerced), which the symbol table checks; null when
     * a check fails, for the old runtime to report the error.
     */
    private fun arrayCopies(passed: Array<Value?>): Array<Value?>? {
        val types = arrayTypes!!
        val copies = arrayOfNulls<Value>(passed.size)
        for (k in passed.indices) {
            val value = passed[k] ?: continue
            val type = types[k]!!
            val copy =
                com.smeup.rpgparser.interpreter
                    .coerce(value, type)
            if (!copy.assignableTo(type)) return null
            if (InterpreterConfiguration.enableRuntimeChecksOnAssignement && !value.assignableTo(type)) return null
            if (!type.canBeAssigned(copy)) return null
            copies[k] = copy.forType(type)
        }
        return copies
    }

    /**
     * The arrays passed get back what their parameters hold at the end of the call ([held]), as FunctionWrapper gives
     * it: only when it differs from the array [passed] (the instance read before the call, which the procedure may have
     * changed in place), coerced to the variable the caller finds by its name: an array of the calling procedure (see
     * [localArrays]) or of the program; not an array field (see [giveFieldsBack]).
     */
    private fun giveArraysBack(
        f: Frame,
        passed: Array<Value?>,
        held: Array<Value?>,
    ) {
        val table = f.interpreter.getGlobalSymbolTable()
        for (k in held.indices) {
            val value = held[k] ?: continue
            if (value == passed[k] || fields?.get(k) != null) continue
            val local = localArrays?.getOrNull(k)
            if (local != null) {
                f.structures[local.slot] =
                    com.smeup.rpgparser.interpreter
                        .coerce(value, local.type)
                continue
            }
            val ref = call.args[k] as DataRefExpr
            val target = table.dataDefinitionByName(ref.variable.name)!!
            table[target] =
                com.smeup.rpgparser.interpreter
                    .coerce(value, target.type)
        }
    }

    /** Whether each argument passes the check of FunctionWrapper: no more digits than its parameter. */
    private fun argumentsFit(f: Frame): Boolean {
        val parameters = procedure.parameters
        for (k in argumentSlots.indices) {
            if (argumentSlots[k] < 0) continue
            if (booleans[k]) {
                // With these checks on the old runtime refuses the value passed, a string, before coercing it
                if (InterpreterConfiguration.enableRuntimeChecksOnAssignement && call.args[k] is StringLiteral) return false
                continue
            }
            val string = stringTypes[k]
            if (string != null) {
                // The old runtime checks the value passed, before coercing it, only with these checks on
                if (InterpreterConfiguration.enableRuntimeChecksOnAssignement && f.lens[argumentSlots[k]] > string.length) return false
                continue
            }
            val digits = (parameters[k].type as NumberType).numberOfDigits
            if (digitsOf(f.longs[argumentSlots[k]]) > digits) return false
        }
        return true
    }

    /**
     * The call as ExpressionEvaluation makes it, with the arguments already evaluated ([fieldValues]: those that are
     * fields given back). In a procedure, on its interpreter (see [NativeProcedure.interpreterOf]), whose symbol table
     * gets the [locals] passed by reference: FunctionWrapper finds them there and gives them their values back.
     */
    private fun runOnOldRuntime(
        f: Frame,
        fieldValues: Array<Value?>?,
    ) {
        // All the data when the function is not the procedure compiled, whose data is known
        f.sync.flush(f)
        val interpreter = caller?.interpreterOf(f) ?: f.interpreter
        val table = interpreter.getGlobalSymbolTable()
        if (locals != null) for (local in locals) if (local != null) table[local.data] = f.sync.valueOf(f, local.slot)
        val values =
            call.args.mapIndexed { k, arg ->
                val field = fields?.get(k)
                if (field != null) {
                    // With its definition, which FunctionWrapper gives the value back to (issue #957)
                    return@mapIndexed FunctionValue(
                        variableName = field.field.name,
                        value = fieldValues!![k]!!,
                        definition = field.field,
                        dataStructure = if (field.unqualified) null else field.ds,
                    )
                }
                val slot = argumentSlots[k]
                // A variable as the old runtime holds it (*ZEROS stays a ZeroValue, issue #884): the slots were written
                // to the symbol table above, which keeps what they did not change
                val old = oldArguments[k]
                val local = locals?.get(k)
                val value =
                    if (old != null) {
                        oldValueOf(f, old)
                    } else if (local != null) {
                        table[local.data]
                    } else if (booleans[k]) {
                        // A string literal as it is: FunctionWrapper coerces it
                        (arg as? StringLiteral)?.let { StringValue(it.value) }
                            ?: if (f.longs[slot] != 0L) BooleanValue.TRUE else BooleanValue.FALSE
                    } else if (stringTypes[k] != null) {
                        StringValue(String(f.chars[slot]!!, 0, f.lens[slot]), f.varyingValue[slot])
                    } else {
                        numberValue(f, slot)
                    }
                // STATIC data with its definition, as ExpressionEvaluation passes it: it is not found by name
                val variable = (arg as? DataRefExpr)?.variable
                FunctionValue(variableName = variable?.name, value = value, definition = variable?.referred?.neededToGiveBack())
            }
        val system = interpreter.getSystemInterface()
        val value =
            interpreter.getConfiguration().jarikoCallback.traceBlock(JarikoTrace(JarikoTraceKind.FunctionCall, name)) {
                val function =
                    system.findFunction(table, name)
                        ?: throw RuntimeException("Function $name cannot be found (${call.position.line()})")
                FunctionWrapper(
                    function = function,
                    functionName = name,
                    functionNode = call,
                ).execute(system, values, interpreter.getStatus())
            }
        f.sync.load(f)
        if (locals != null) for (local in locals) if (local != null) f.sync.loadValue(f, local.slot, table[local.data])
        if (result < 0) return
        if (procedure.returnsString) {
            val string = value as? StringValue ?: value.asString()
            val text = string.value
            storeRawString(f, result, text.toCharArray(), 0, text.length, string.varying)
        } else {
            f.sync.loadValue(f, result, value)
        }
    }
}

/** A local of a native procedure passed by reference to another one, and its slot (see CallStep.runOnOldRuntime). */
private class LocalArgument(
    val data: AbstractDataDefinition,
    val slot: Int,
)

/**
 * The field [field] of the data structure [ds] passed by reference, named by itself ([unqualified]) or as `DS.FIELD`
 * (see Compilation.passedFieldOf); [slot]: the one of [ds] when it is local to a procedure, else -1.
 */
private class PassedField(
    val ds: DataDefinition,
    val field: FieldDefinition,
    val slot: Int,
    val unqualified: Boolean,
) {
    /**
     * The value passed, as the old runtime evaluates the argument and FunctionWrapper keeps it to compare it with the
     * one given back: of an array, a view of the structure that the procedure may change directly, a copy.
     */
    fun read(f: Frame): Value {
        val value =
            when {
                !unqualified -> qualifiedContainer(f, ds, slot)[field]
                slot < 0 -> oldValueOf(f, field)
                // SymbolTable.getLocal
                else ->
                    (f.structures[slot] as DataStructValue)[field].let {
                        if (it is ArrayValue) {
                            it
                        } else {
                            com.smeup.rpgparser.interpreter
                                .coerce(it, field.type)
                        }
                    }
            }
        return if (value is ProjectedArrayValue) value.copy() else value
    }

    /** The occurrence current now, the one the value goes back to; null for a structure without occurrences. */
    fun occurrence(f: Frame): Int? = (structureValue(f, ds, slot) as? OccurableDataStructValue)?.occurrence
}

/** The [value] of a string variable the symbol table held at the start of a call, and its [text] then (see CallStep.heldStrings). */
private class HeldString(
    val value: StringValue,
    val text: String,
)

/** The values of the parameters given back by a call made while its procedure runs (see CallStep.copyOut). */
private class TakenOut(
    size: Int,
) {
    val longs = LongArray(size)
    val decimal = BooleanArray(size)

    /** For a string parameter, its characters: as long as its value. */
    val chars = arrayOfNulls<CharArray>(size)
}

/**
 * The type of a slot that holds a string as an expression gives it, of any length and with its varying flag: an
 * argument of a call, a value returned or the result of a call. It is read as a varying variable (StrVaryingVar).
 */
private val RAW_STRING = StringType(0, varying = true)

/** Puts characters [from, to) of [array] in [slot], a [RAW_STRING] one, with the varying flag [varying]. */
private fun storeRawString(
    f: Frame,
    slot: Int,
    array: CharArray,
    from: Int,
    to: Int,
    varying: Boolean,
) {
    val n = to - from
    var target = f.chars[slot]
    if (target == null || target.size < n) {
        target = CharArray(maxOf(n, 16))
        f.chars[slot] = target
    }
    System.arraycopy(array, from, target, 0, n)
    f.lens[slot] = n
    f.blankFrom[slot] = n
    f.varyingValue[slot] = varying
}

/** The value of a string expression, as it is, in a [RAW_STRING] slot: an argument of a call. */
private class StrStore(
    val value: StrExpr,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        value.eval(f)
        storeRawString(f, slot, f.viewArray, f.viewFrom, f.viewTo, f.viewVarying)
        return NORMAL
    }
}

/**
 * A string argument, held as it is in [from], given to the parameter [to] of [type] as the old runtime coerces it:
 * cut to the length of the parameter, a fixed-length one completed with blanks. A value cut loses its varying flag.
 */
private fun copyStringArgument(
    f: Frame,
    from: Int,
    to: Int,
    type: StringType,
) {
    val n = f.lens[from]
    val length = type.length
    val target = f.chars[to] ?: CharArray(length).also { f.chars[to] = it }
    val m = minOf(n, length)
    System.arraycopy(f.chars[from]!!, 0, target, 0, m)
    if (type.varying) {
        f.lens[to] = m
        f.blankFrom[to] = m
        f.varyingValue[to] = n <= length
    } else {
        if (m < length) target.fill(' ', m, length)
        var blanks = m
        while (blanks > 0 && target[blanks - 1] == ' ') blanks--
        f.blankFrom[to] = blanks
        f.varyingValue[to] = false
    }
    f.dirty[to] = false
}

/** RETURN of a string by a native procedure (RT untouched, jariko issue 1007): the value as it is in the return slot. */
private class StrReturn(
    val value: StrExpr,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        value.eval(f)
        storeRawString(f, slot, f.viewArray, f.viewFrom, f.viewTo, f.viewVarying)
        return RETURN
    }
}

/** [e] as an Int, as the old runtime converts a number (asInt, then toInt): an integer part beyond a long wraps. */
private fun intOf(
    e: LongExpr,
    f: Frame,
): Int =
    try {
        rescale(e.eval(f), e.scale, 0).toInt()
    } catch (x: ArithmeticException) {
        e.big(f).toLong().toInt()
    }

/**
 * The integer part of [value], as Value.asInt gives it (IntValue as it is; DecimalValue.asInt: BigDecimal.toLong,
 * truncated toward zero, the low-order 64 bits beyond a long): a limit of a DO (see Compilation.compileIntPart).
 */
private class IntPartOf(
    val value: LongExpr,
) : LongExpr(0) {
    override fun eval(f: Frame): Long =
        try {
            rescale(value.eval(f), value.scale, 0)
        } catch (x: ArithmeticException) {
            value.big(f).toLong()
        }

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/**
 * A start or a length of SCAN, CHECK, CHECKR, XLATE or SUBST, an integer [value] the old runtime reads as the text of
 * its value parsed as an Int: the same number when it fits, else the error of that parsing.
 */
private class TextPosition(
    val value: LongExpr,
) : LongExpr(0) {
    override fun eval(f: Frame): Long {
        val v =
            try {
                value.eval(f)
            } catch (x: ArithmeticException) {
                return parse(f)
            }
        if (v < Int.MIN_VALUE || v > Int.MAX_VALUE || value.isDecimal(f)) return parse(f)
        return v
    }

    /** As the old runtime reads it: an IntValue as its digits, a DecimalValue as toPlainString. */
    private fun parse(f: Frame): Long {
        val big = value.big(f)
        val text = if (value.isDecimal(f)) big.toPlainString() else big.toBigInteger().toString()
        return text.toInt().toLong()
    }

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/** %INT of a string, read as the old runtime reads it: its errors are the old ones. */
private class IntOfString(
    val value: StrExpr,
    val position: Position?,
) : LongExpr(0) {
    override fun eval(f: Frame): Long {
        value.eval(f)
        return intOfString(String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom), position)
    }

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/**
 * %ABS, as the old runtime computes it (issue #956): the absolute value of the decimal value of its operand, a
 * DecimalValue with the scale of that value (see [absoluteOf]). Its value is held at the decimals of the operand. The
 * scale of the old value of the operand is not always the one of the native one, which only a representation shows:
 * DSPLY leaves it to the old runtime, %CHAR and %EDITC do not take it.
 */
private class AbsOf(
    val value: LongExpr,
) : LongExpr(value.scale) {
    override fun eval(f: Frame): Long = value.eval(f).let { if (it < 0) Math.negateExact(it) else it }

    override fun isDecimal(f: Frame) = true

    override fun big(f: Frame): BigDecimal = absoluteOf(value.big(f))
}

/** The absolute value of [v] as the old %ABS gives it: a negative scale (a quotient such as 2E+2) set to 0. */
private fun absoluteOf(v: BigDecimal): BigDecimal {
    val result = v.abs()
    return if (result.scale() < 0) result.setScale(0) else result
}

/**
 * %SQRT, as the old runtime computes it: the square root of a double, the DecimalValue of BigDecimal.valueOf; a
 * negative value is status 00101, as there (issue #893). Its decimals depend on the value, as
 * those of %ABS do (see [AbsOf]): held at the decimals of the operand when the root has no more, otherwise computed
 * on the BigDecimal path.
 */
private class SqrtOf(
    val value: LongExpr,
    val position: Position?,
) : LongExpr(value.scale) {
    override fun eval(f: Frame): Long =
        root(f)
            .setScale(scale)
            .unscaledValue()
            .longValueExact()

    override fun isDecimal(f: Frame) = true

    override fun big(f: Frame): BigDecimal = root(f)

    private fun root(f: Frame): BigDecimal {
        val v =
            try {
                BigDecimal.valueOf(value.eval(f), value.scale)
            } catch (e: ArithmeticException) {
                value.big(f)
            }
        val root = sqrt(v.toDouble())
        if (root.isNaN()) {
            throw com.smeup.rpgparser.interpreter.ProgramStatusCode.NEGATIVE_SQUARE_ROOT.toThrowable(
                additionalInformation = "value: $v",
                position = position,
            )
        }
        return BigDecimal.valueOf(root)
    }
}

/**
 * %XFOOT: the sum the old runtime computes (xfoot), of the array as the old runtime holds it, as XFOOT reads it. The
 * sum has the decimals of the elements.
 */
private class XFootOf(
    val array: AbstractDataDefinition,
    decimals: Int,
    /** The slot holding [array] when it is an array of a native procedure (see Frame.structures); -1 for the others. */
    val arraySlot: Int,
) : LongExpr(decimals) {
    override fun eval(f: Frame): Long = big(f).unscaledValue().longValueExact()

    override fun isDecimal(f: Frame) = true

    override fun big(f: Frame): BigDecimal = xfoot(arrayValueOf(f, array, arraySlot).asArray()).value
}

/** The value of [sum], %XFOOT, as the old runtime gives it: the DecimalValue of xfoot, of the decimals of the elements. */
private class XFootValue(
    val sum: XFootOf,
) : ValueExpr() {
    override fun value(f: Frame): Value = xfoot(arrayValueOf(f, sum.array, sum.arraySlot).asArray())
}

/**
 * %LOOKUP or %LOOKUPxx through the old runtime's own search (lookupIndex), on the array as the old runtime holds it:
 * the same index, the same errors (an array without ASCEND or DESCEND for %LOOKUPxx), the same bugs (issue #894).
 */
private class LookupIndexOf(
    val array: AbstractDataDefinition,
    val type: ArrayType,
    val value: ValueExpr,
    /** The searched expression, which tells *ON and *OFF from an indicator (see asOperandOf). */
    val searched: Expression,
    val start: ValueExpr?,
    val length: ValueExpr?,
    val operator: ComparisonOperator,
    val charset: java.nio.charset.Charset,
    /** The array field `DS.FIELD` names, read through its structure; null for [array] read as a variable. */
    val qualified: OldArray? = null,
) : LongExpr(0) {
    override fun eval(f: Frame): Long {
        val values = (if (qualified != null) qualified.value(f) else oldValueOf(f, array)) as ArrayValue
        val searchedValue = value.value(f)
        val from = start?.value(f)?.asInt()
        val count = length?.value(f)?.asInt()
        return lookupIndex(values, type, searchedValue, searched, from, count, operator, charset).value
    }

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/** %INTH of a string: its characters read as a double, rounded (its errors are the old ones). */
private class InthOfString(
    val value: StrExpr,
    val position: Position?,
) : LongExpr(0) {
    override fun eval(f: Frame): Long {
        value.eval(f)
        return inthOfString(String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom), position)
    }

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/**
 * %INTH of an expression computed as the old runtime computes it (see [compileOldValue]; a division with
 * MathContext.DECIMAL128): the old eval of InthExpr rounds a DecimalValue as a double and fails on any other value.
 */
private class InthOfOld(
    val value: ValueExpr,
) : LongExpr(0) {
    override fun eval(f: Frame): Long =
        when (val v = value.value(f)) {
            is DecimalValue -> v.value.toDouble().roundToLong()
            else -> throw UnsupportedOperationException("I do not know how to handle $v with %INTH")
        }

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/**
 * %INT of a value computed as the old runtime computes it (see Compilation.compileOldValue): of a DecimalValue its asInt,
 * anything else refused with the old error.
 */
private class IntOfOld(
    val value: ValueExpr,
) : LongExpr(0) {
    override fun eval(f: Frame): Long =
        when (val v = value.value(f)) {
            is DecimalValue -> v.asInt().value
            else -> throw UnsupportedOperationException("I do not know how to handle $v with %INT")
        }

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/** %INTH of a decimal number: its value as a double, rounded. */
private class InthOfNumber(
    val value: LongExpr,
) : LongExpr(0) {
    override fun eval(f: Frame): Long = value.big(f).toDouble().roundToLong()

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/**
 * %DEC(value:digits:decimals), as the old runtime computes it (ExpressionEvaluation.eval(DecNumericExpr), issue #963):
 * the value truncated to the decimals asked for ([scale]), status 00103 when its integer part does not fit in digits -
 * decimals positions; an IntValue with no decimals, else a DecimalValue.
 */
private abstract class DecTo(
    val digits: Int,
    decimals: Int,
    val position: Position?,
) : LongExpr(decimals) {
    override fun isDecimal(f: Frame) = scale > 0

    /** Whether [truncated], the value with [scale] decimals, has an integer part that fits. */
    protected fun fits(truncated: BigDecimal) = truncated.precision() - truncated.scale() <= digits - scale

    /** [truncated] as the old runtime gives it: with no decimals an IntValue of toLong, which wraps beyond a long. */
    protected fun result(truncated: BigDecimal): BigDecimal = if (scale == 0) BigDecimal.valueOf(truncated.toLong()) else truncated

    /** Whether [unscaled], the value times 10^[scale], has an integer part that fits (a long has at most 19 digits). */
    protected fun fits(unscaled: Long) = digits > LONG_DIGITS || (unscaled < TEN_POWERS[digits] && unscaled > -TEN_POWERS[digits])

    protected fun tooSmall(text: String) =
        com.smeup.rpgparser.interpreter.ProgramStatusCode.INTERMEDIATE_RESULT_TOO_SMALL.toThrowable(
            additionalInformation = "%DEC($text:$digits:$scale)",
            position = position,
        )
}

/** %DEC of a number (see [DecTo]): its old value written as the old runtime writes it (asString), then read back. */
private class DecOfNumberTo(
    val value: LongExpr,
    digits: Int,
    decimals: Int,
    position: Position?,
) : DecTo(digits, decimals, position) {
    override fun eval(f: Frame): Long {
        val unscaled = rescale(value.eval(f), value.scale, scale)
        if (!fits(unscaled)) throw tooSmall(text(f))
        return unscaled
    }

    override fun big(f: Frame): BigDecimal {
        val truncated = value.big(f).setScale(scale, RoundingMode.DOWN)
        if (!fits(truncated)) throw tooSmall(text(f))
        return result(truncated)
    }

    /** As the old runtime writes the value: an IntValue as its digits, a DecimalValue as toPlainString. */
    private fun text(f: Frame): String {
        val big = value.big(f)
        return if (value.isDecimal(f)) big.toPlainString() else big.toBigInteger().toString()
    }
}

/**
 * `**`: as the old runtime computes it, Math.pow on doubles, exactly converted to a decimal. A result with a fraction or
 * beyond a long takes the BigDecimal path.
 */
private class Power(
    val base: LongExpr,
    val exponent: LongExpr,
) : LongExpr(0) {
    override fun eval(f: Frame): Long {
        val power = exact(f)
        if (power.scale() > 0) throw ArithmeticException("A power with decimals")
        return power.longValueExact()
    }

    override fun isDecimal(f: Frame) = true

    override fun big(f: Frame): BigDecimal = exact(f)

    private fun exact(f: Frame) = BigDecimal(base.eval(f).toDouble().pow(exponent.eval(f).toDouble()))
}

/**
 * The number [value] reads as in the old runtime (ExpressionEvaluation.eval(DecNumericExpr)): its string as a
 * BigDecimal; a string that is not a number raises status 00105, as there.
 */
private fun decimalOfString(
    value: StrExpr,
    position: Position?,
    f: Frame,
): BigDecimal {
    value.eval(f)
    val string = String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom)
    return string.asBigDecimal() ?: throw com.smeup.rpgparser.interpreter.ProgramStatusCode.INVALID_CHARACTERS.toThrowable(
        additionalInformation = "value: $string",
        position = position,
    )
}

/** %DEC of a string (see [DecTo]): the string read as a BigDecimal (see [decimalOfString]). */
private class DecOfStringTo(
    val value: StrExpr,
    digits: Int,
    decimals: Int,
    position: Position?,
) : DecTo(digits, decimals, position) {
    override fun eval(f: Frame): Long = big(f).unscaledValue().longValueExact()

    override fun big(f: Frame): BigDecimal {
        val truncated = decimalOfString(value, position, f).setScale(scale, RoundingMode.DOWN)
        if (!fits(truncated)) throw tooSmall(String(f.viewArray, f.viewFrom, f.viewTo - f.viewFrom))
        return result(truncated)
    }
}

/**
 * %DEC of a date, time or timestamp: the decimal value the old evaluator gives (TimeStampValue.toDecimal, a number of
 * 20 digits, beyond a long: computed again on BigDecimal; DateValue.toDecimalIn), with its errors.
 */
private class DecOfTime(
    val value: ValueExpr,
    val format: Expression?,
) : LongExpr(0) {
    private fun decimal(f: Frame): BigDecimal =
        when (val v = value.value(f)) {
            is TimeStampValue -> {
                if (format != null) error("%DEC(time:format) is allowed only when time is DateValue")
                v.toDecimal().value
            }
            is DateValue -> v.toDecimalIn(format).value
            else -> error("%DEC(time{:format}) is allowed only when time is TimeStampValue or DateValue")
        }

    override fun eval(f: Frame): Long = decimal(f).longValueExact()

    override fun isDecimal(f: Frame) = true

    override fun big(f: Frame): BigDecimal = decimal(f)
}

/** The DecimalValue of the BigDecimal [value] computes, as it is (the old %DEC of a date and %SQRT give it so). */
private class DecimalOfBig(
    val value: LongExpr,
) : ValueExpr() {
    override fun value(f: Frame): Value = DecimalValue(value.big(f))
}

/**
 * %INT of a number: a decimal value truncated toward zero (its integer part wraps beyond a long, as there); the old
 * runtime refuses an integer value.
 */
private class IntOfNumber(
    val value: LongExpr,
) : LongExpr(0) {
    override fun eval(f: Frame): Long =
        try {
            val v = value.eval(f)
            if (!value.isDecimal(
                    f,
                )
            ) {
                throw UnsupportedOperationException("I do not know how to handle ${IntValue(rescale(v, value.scale, 0))} with %INT")
            }
            rescale(v, value.scale, 0)
        } catch (e: ArithmeticException) {
            val big = value.big(f)
            if (!value.isDecimal(f)) throw UnsupportedOperationException("I do not know how to handle ${IntValue(big.toLong())} with %INT")
            big.toLong()
        }

    override fun isDecimal(f: Frame) = false

    override fun big(f: Frame): BigDecimal = BigDecimal.valueOf(eval(f))
}

/** The value of a numeric slot, as the old runtime holds it. */
private fun numberValue(
    f: Frame,
    slot: Int,
): Value {
    val scale = f.sync.scaleOf(slot)
    val big = if (f.bigs.isEmpty()) null else f.bigs[slot]
    return when {
        big != null -> DecimalValue(big)
        f.decimal[slot] -> DecimalValue(BigDecimal.valueOf(f.longs[slot], scale))
        else -> IntValue(rescale(f.longs[slot], scale, 0))
    }
}

/** Copies a numeric value between slots with the same decimals. */
private fun copyNumber(
    f: Frame,
    from: Int,
    to: Int,
) {
    f.longs[to] = f.longs[from]
    f.decimal[to] = f.decimal[from]
    if (f.bigs.isNotEmpty()) f.bigs[to] = f.bigs[from]
}

/** The digits of [v], as BigDecimal.precision counts them: 1 for zero. */
private fun digitsOf(v: Long): Int {
    if (v == Long.MIN_VALUE) return 19
    var n = if (v < 0) -v else v
    var digits = 1
    while (n >= 10) {
        n /= 10
        digits++
    }
    return digits
}

/** RETURN of an array by a native procedure (RT untouched): the array itself (not a copy) in the return slot. */
private class HeldReturn(
    val array: Int,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.structures[slot] = f.structures[array]
        return RETURN
    }
}

/**
 * RETURN of a data structure by a native procedure, local to it ([dsSlot]) or of the program (RT untouched): the
 * value the structure holds (not a copy) in the return slot.
 */
private class StructureReturn(
    val ds: DataDefinition,
    val dsSlot: Int,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.structures[slot] = structureValue(f, ds, dsSlot)
        return RETURN
    }
}

/** The value a slot of [Frame.structures] holds: the array a call gave (see Compilation.compileArrayOperand). */
private class StructureSlotValue(
    val slot: Int,
) : ValueExpr() {
    override fun value(f: Frame): Value = f.structures[slot]!!
}

/** RETURN of an indicator by a native procedure (RT untouched): the condition as 1 or 0 in the return slot. */
private class BooleanReturn(
    val condition: BoolExpr,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.longs[slot] = if (condition.eval(f)) 1L else 0L
        return RETURN
    }
}

/** RETURN of a native procedure (RT untouched, as FunctionInterpreter.onReturnStatement): the value in the return slot, as the old runtime gives it. */
private class NativeReturn(
    val value: LongExpr,
    val slot: Int,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        try {
            f.longs[slot] = value.eval(f)
            if (f.bigs.isNotEmpty()) f.bigs[slot] = null
        } catch (e: ArithmeticException) {
            f.bigs[slot] = value.big(f).setScale(value.scale, RoundingMode.DOWN)
        }
        f.decimal[slot] = value.isDecimal(f)
        return RETURN
    }
}

private val LR_INDICATOR = IndicatorType.LR.name.toIndicatorKey()

/**
 * RETURN outside a native procedure, as ReturnStmt.execute: the interpreter's onReturnStatement (RT on in a program), then [value] (none without one) read, and the
 * ReturnException thrown, which ends the main program (InternalInterpreter.execute keeps its value as the return value
 * of the program) or the procedure the old runtime runs (its FunctionInterpreter gives the value to the caller).
 */
private class OldReturn(
    val value: ValueExpr?,
) : NativeStmt() {
    override fun exec(f: Frame): Int {
        f.interpreter.onReturnStatement()
        throw ReturnException(value?.value(f))
    }
}

/**
 * A variable of the symbol table read as the old eval reads it (InterpreterStatus.getVar): its slot, when the native
 * runtime holds one, written to the symbol table first (as before a statement handed to the old runtime), then the
 * value the symbol table holds, the same instance; a variable without a value fails as there.
 */
private class FlushedValue(
    val data: AbstractDataDefinition,
    slot: Int,
) : ValueExpr() {
    private val only = if (slot >= 0) intArrayOf(slot) else IntArray(0)

    override fun value(f: Frame): Value {
        f.sync.flush(f, only)
        return oldValueOf(f, data)
    }
}

/**
 * RETURN without a value, in a procedure without a value: it ends the procedure (RT untouched, jariko issue 1007), as ReturnStmt.execute
 * does (its ReturnException ends the call normally: the parameters passed by reference give their values back).
 */
private object VoidReturn : NativeStmt() {
    override fun exec(f: Frame): Int = RETURN
}

/** The callbacks of a default configuration: a call that none of the others has to see can run natively. */
private val DEFAULT_CALLBACK = JarikoCallback()

private fun isQuiet(callback: JarikoCallback) =
    callback.onEnterFunction === DEFAULT_CALLBACK.onEnterFunction &&
        callback.onExitFunction === DEFAULT_CALLBACK.onExitFunction &&
        callback.acceptJarikoTrace === DEFAULT_CALLBACK.acceptJarikoTrace &&
        callback.startJarikoTrace === DEFAULT_CALLBACK.startJarikoTrace &&
        callback.finishJarikoTrace === DEFAULT_CALLBACK.finishJarikoTrace

/** Entry point of the native runtime for the interpreter. */
object NativeRuntime {
    /**
     * The system property listing the programs that always run on the old runtime, separated by commas: the way
     * back for one program while the others stay native (see docs/native_runtime.md). Read at every program call.
     */
    const val EXCLUDE_PROPERTY = "jariko.nativeRuntime.exclude"

    /**
     * For tests: the statements kept on the old runtime, as statements the native runtime cannot run are, so that a test
     * can check how native statements work with them whatever the native runtime comes to run. Read when compiling.
     */
    @Volatile
    internal var keptOnOldRuntime: ((Statement) -> Boolean)? = null

    /**
     * For tests: called after compiling a program, with the statements it hands whole to the old runtime, or null when
     * the program cannot run natively.
     */
    @Volatile
    internal var compiled: ((CompilationUnit, List<Statement>?) -> Unit)? = null

    /** How many programs and procedures the native runtime has started, for tests and diagnostics. */
    internal val nativeRuns = AtomicLong()

    /** Runs [main] natively when possible; false when the old runtime has to run it. */
    fun executeMain(
        interpreter: InternalInterpreter,
        main: MainBody,
    ): Boolean {
        // The cheap checks first: the flag is off by default
        if (!interpreter.nativeRuntimeAllowed()) return false
        // The program stack is read only when some program is excluded
        if (System.getProperty(EXCLUDE_PROPERTY) != null && isExcluded(runningProgram())) return false
        val cu = main.ancestor(CompilationUnit::class.java) ?: return false
        if (main !== cu.main) return false
        val program = NativeCompiler.programFor(cu, interpreter) ?: return false
        nativeRuns.incrementAndGet()
        return program.run(interpreter)
    }

    /** The names [EXCLUDE_PROPERTY] last gave, and the text they came from. */
    @Volatile
    private var excluded: Pair<String, Set<String>> = "" to emptySet()

    /**
     * Whether [program], the program running (its procedures included), is one [EXCLUDE_PROPERTY] lists: compared by
     * name, without folders, extension or case.
     */
    internal fun isExcluded(program: String?): Boolean {
        val property = System.getProperty(EXCLUDE_PROPERTY)
        if (property.isNullOrBlank() || program == null) return false
        val cached = excluded
        val names =
            if (cached.first == property) {
                cached.second
            } else {
                property
                    .split(',')
                    .map { programKey(it) }
                    .filter { it.isNotEmpty() }
                    .toSet()
                    .also { excluded = property to it }
            }
        return programKey(program) in names
    }

    /** The program running: its procedures run in its frame, on its stack entry. */
    private fun runningProgram(): String? = MainExecutionContext.getProgramStack().lastOrNull()?.name

    private fun programKey(name: String) =
        name
            .trim()
            .substringAfterLast('/')
            .substringBefore('.')
            .uppercase()
}
