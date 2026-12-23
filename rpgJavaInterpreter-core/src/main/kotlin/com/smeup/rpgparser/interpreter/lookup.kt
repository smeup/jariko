package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.parsing.ast.ArrayAccessExpr
import com.smeup.rpgparser.parsing.ast.DataRefExpr
import com.smeup.rpgparser.parsing.ast.LookupStmt
import com.smeup.rpgparser.parsing.ast.WithRightIndicators
import java.nio.charset.Charset

sealed class LookupSearchResult {
    abstract val oneBasedIndex: Int

    abstract fun setIndicators(
        interpreterCore: InterpreterCore,
        statement: LookupStmt,
    )
}

object NotFound : LookupSearchResult() {
    override val oneBasedIndex = 1

    override fun setIndicators(
        interpreterCore: InterpreterCore,
        statement: LookupStmt,
    ) = interpreterCore.setIndicators(statement, BooleanValue.FALSE, BooleanValue.FALSE, BooleanValue.FALSE)
}

class FoundAtIndex(
    override val oneBasedIndex: Int,
    val hi: BooleanValue,
    val lo: BooleanValue,
    val eq: BooleanValue,
) : LookupSearchResult() {
    override fun setIndicators(
        interpreterCore: InterpreterCore,
        statement: LookupStmt,
    ) = interpreterCore.setIndicators(statement, hi, lo, eq)
}

class ArraySearchingParameters(
    val arrayValue: ArrayValue,
    private val oneBasedIndex: Int,
    private val withRightIndicators: WithRightIndicators,
    private val charset: Charset,
    val indexVar: DataRefExpr?,
    // true: ASCEND, false: DESCEND, null: no sequence declared (or not known)
    private val ascend: Boolean? = null,
) {
    fun lookup(valueToSearch: Value): LookupSearchResult {
        if (ascend != null && (withRightIndicators.hi != null) != (withRightIndicators.lo != null)) {
            return lookupInSequence(valueToSearch, ascend)
        }
        val searchedArray = arrayValue.elements()
        val zeroBasedStartingIndex = oneBasedIndex - 1
        val lastIndex = searchedArray.size - 1
        val foundIndexes = FoundIndexes(-1, -1, -1)

        val (indices, remainingIndices) =
            if (withRightIndicators.lo != null) {
                Pair(zeroBasedStartingIndex downTo 0, lastIndex downTo zeroBasedStartingIndex + 1)
            } else {
                Pair(zeroBasedStartingIndex..lastIndex, 0..zeroBasedStartingIndex - 1)
            }
        searchIn(indices, searchedArray, valueToSearch, foundIndexes)
        if (withRightIndicators.eq != null &&
            foundIndexes.eq == -1 &&
            (zeroBasedStartingIndex == 1 || zeroBasedStartingIndex == lastIndex)
        ) {
            searchIn(remainingIndices, searchedArray, valueToSearch, foundIndexes)
        }
        return if (!foundIndexes.found()) {
            NotFound
        } else {
            FoundAtIndex(
                foundIndexes.foundIndex() + 1,
                foundIndexes.hiBooleanValue(),
                foundIndexes.loBooleanValue(),
                foundIndexes.eqBooleanValue(),
            )
        }
    }

    /**
     * HI or LO (alone or with EQ) on an ASCEND/DESCEND array, as IBM i does: one pass forward from the starting index.
     * HI is the nearest greater element and LO the nearest lower one: on ASCEND the first greater and the last lower
     * before the first one not lower, on DESCEND the last greater before the first one not greater and the first lower.
     * An equal element, when EQ is asked, wins over HI/LO.
     */
    private fun lookupInSequence(
        valueToSearch: Value,
        ascend: Boolean,
    ): LookupSearchResult {
        val searchedArray = arrayValue.elements()
        val searchEq = withRightIndicators.eq != null
        val searchHi = withRightIndicators.hi != null
        var found = -1
        for (i in oneBasedIndex - 1 until searchedArray.size) {
            val comparison = compare(searchedArray[i], valueToSearch, charset)
            if (comparison == EQUAL && searchEq) {
                return FoundAtIndex(i + 1, BooleanValue.FALSE, BooleanValue.FALSE, BooleanValue.TRUE)
            }
            val wanted = if (searchHi) GREATER else SMALLER
            // the side of the array where the wanted elements come first
            val wantedFirst = ascend != searchHi
            if (wantedFirst) {
                if (comparison != wanted) break
                found = i
            } else if (comparison == wanted) {
                found = i
                break
            }
        }
        if (found < 0) return NotFound
        return if (searchHi) {
            FoundAtIndex(found + 1, BooleanValue.TRUE, BooleanValue.FALSE, BooleanValue.FALSE)
        } else {
            FoundAtIndex(found + 1, BooleanValue.FALSE, BooleanValue.TRUE, BooleanValue.FALSE)
        }
    }

    private fun searchIn(
        idx: IntProgression,
        searchedArray: List<Value>,
        valueToSearch: Value,
        foundIndexes: FoundIndexes,
    ) {
        for (i in idx) {
            val comparison = compare(searchedArray[i], valueToSearch, charset)
            if (withRightIndicators.eq != null) {
                if (comparison == EQUAL) {
                    foundIndexes.eq = i
                    break
                }
            }
            if (withRightIndicators.lo != null) {
                if (comparison == SMALLER) {
                    foundIndexes.lo = i
                    break
                }
            }
            if (withRightIndicators.hi != null) {
                if (comparison == GREATER) {
                    foundIndexes.hi = i
                    break
                }
            }
        }
    }
}

fun LookupStmt.arraySearchingParameters(
    interpreterCore: InterpreterCore,
    charset: Charset,
) = // ArrayValue...
    if (right is DataRefExpr) {
        ArraySearchingParameters(
            interpreterCore.eval(right).asArray(),
            1,
            rightIndicators,
            charset,
            null,
            (right.type() as? ArrayType)?.ascend,
        )
    } else {
        // ... or ArrayAccessExpr (ie. factor2(index) )
        val arrayAccessExpr = (right as ArrayAccessExpr)
        val indexExpression = arrayAccessExpr.index
        val oneBasedIndex =
            interpreterCore
                .eval(indexExpression)
                .asInt()
                .value
                .toInt()
        val dataRef = if (indexExpression is DataRefExpr) indexExpression else null
        val arrayValue = interpreterCore.eval(right.array) as ArrayValue
        // A starting index out of the array is status 00121, whatever the indicators
        if (oneBasedIndex < 1) {
            throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable("Indexes should be >=1. Index asked: $oneBasedIndex")
        }
        if (oneBasedIndex > arrayValue.arrayLength()) {
            throw ProgramStatusCode.ARRAY_INDEX_NOT_VALID.toThrowable(
                "Indexes should be less than array length. Index asked: $oneBasedIndex, Array length: ${arrayValue.arrayLength()}.",
            )
        }
        ArraySearchingParameters(
            arrayValue,
            oneBasedIndex,
            rightIndicators,
            charset,
            dataRef,
            (right.array.type() as? ArrayType)?.ascend,
        )
    }

fun lookUp(
    statement: LookupStmt,
    interpreterCore: InterpreterCore,
    charset: Charset,
) {
    // TODO
    // - add more MUTE tests;
    // - check/handle searches due to to ascend/descend array declaration;
    // - test performance
    val value = interpreterCore.eval(statement.left)
    val arraySearchingParameters = statement.arraySearchingParameters(interpreterCore, charset)
    // *ON and *OFF are searched in a character array as *ALL'1' and *ALL'0'
    val factor1 = value.asOperandOf(statement.left) { arraySearchingParameters.arrayValue.getElement(1) }
    val searchResult = arraySearchingParameters.lookup(factor1)
    searchResult.setIndicators(interpreterCore, statement)
    arraySearchingParameters.indexVar?.let {
        interpreterCore.assign(it, searchResult.oneBasedIndex.asValue())
    }

    // Lookup is relevant for %FOUND
    interpreterCore.getStatus().lastFound.set(searchResult !is NotFound)
}

class FoundIndexes(
    var hi: Int,
    var lo: Int,
    var eq: Int,
) {
    fun found(): Boolean = hi >= 0 || lo >= 0 || eq >= 0

    fun hiBooleanValue() = if (hi >= 0) BooleanValue.TRUE else BooleanValue.FALSE

    fun loBooleanValue() = if (lo >= 0) BooleanValue.TRUE else BooleanValue.FALSE

    fun eqBooleanValue() = if (eq >= 0) BooleanValue.TRUE else BooleanValue.FALSE

    fun foundIndex(): Int =
        when {
            eq >= 0 -> eq
            hi >= 0 -> hi
            lo >= 0 -> lo
            else -> -1
        }
}
