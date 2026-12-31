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

import com.smeup.rpgparser.AbstractTest
import com.smeup.rpgparser.CollectorSystemInterface
import com.smeup.rpgparser.DummyProgramFinder
import com.smeup.rpgparser.ExtendedCollectorSystemInterface
import com.smeup.rpgparser.execute
import com.smeup.rpgparser.execution.CallProgramHandler
import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.execution.Options
import com.smeup.rpgparser.execution.getProgram
import com.smeup.rpgparser.interpreter.DataStructValue
import com.smeup.rpgparser.interpreter.DataStructureType
import com.smeup.rpgparser.interpreter.DecimalValue
import com.smeup.rpgparser.interpreter.FeatureFlag
import com.smeup.rpgparser.interpreter.FieldType
import com.smeup.rpgparser.interpreter.Function
import com.smeup.rpgparser.interpreter.ISymbolTable
import com.smeup.rpgparser.interpreter.IndexedStringBuilder
import com.smeup.rpgparser.interpreter.IntValue
import com.smeup.rpgparser.interpreter.JarikoTraceKind
import com.smeup.rpgparser.interpreter.MemoryStorage
import com.smeup.rpgparser.interpreter.NumberType
import com.smeup.rpgparser.interpreter.Program
import com.smeup.rpgparser.interpreter.ProgramParam
import com.smeup.rpgparser.interpreter.ProgramStatusCode
import com.smeup.rpgparser.interpreter.RpgFunction
import com.smeup.rpgparser.interpreter.RpgProgram
import com.smeup.rpgparser.interpreter.StringType
import com.smeup.rpgparser.interpreter.StringValue
import com.smeup.rpgparser.interpreter.Value
import com.smeup.rpgparser.jvminterop.JavaSystemInterface
import com.smeup.rpgparser.jvminterop.JvmMockProgram
import com.smeup.rpgparser.mute.executeMuteAnnotations
import com.smeup.rpgparser.parsing.ast.CallPStmt
import com.smeup.rpgparser.parsing.ast.CompilationUnit
import com.smeup.rpgparser.parsing.ast.Statement
import com.strumenta.kolasu.model.ancestor
import org.junit.Ignore
import java.math.BigDecimal
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertFails
import kotlin.test.assertFalse
import kotlin.test.assertTrue

/** The native runtime must give the same results as the old one. */
@Ignore("The native runtime is stopped: its tests are disabled until it is resumed")
open class NativeRuntimeTest : AbstractTest() {
    private fun outputWithNativeRuntime(
        programName: String,
        on: Boolean,
        initialValues: Map<String, Value> = mapOf(),
        si: CollectorSystemInterface = ExtendedCollectorSystemInterface(),
        configure: (Configuration) -> Unit = {},
    ): List<String> {
        val configuration = Configuration()
        configure(configuration)
        val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
        configuration.jarikoCallback.featureFlagIsOn = { flag ->
            if (flag == FeatureFlag.NativeRuntimeFlag) on else defaultFlags(flag)
        }
        return outputOf(programName, initialValues = initialValues, si = si, configuration = configuration)
    }

    private fun assertSameOutput(
        programName: String,
        expected: List<String>,
    ) {
        assertEquals(expected, outputWithNativeRuntime(programName, on = false), "old runtime")
        assertEquals(expected, outputWithNativeRuntime(programName, on = true), "native runtime")
    }

    /** Native and delegated statements on the same variables, LEAVESR from a delegated statement included. */
    @Test
    fun mixedNativeAndDelegatedStatements() = assertSameOutput("runtime/NATIVE01", listOf("25", "3", "15", "63"))

    /** ADD, SUB, Z-ADD, Z-SUB, MULT (losing the high-order digits) and FOR loops on integers. */
    @Test
    fun fixedArithmeticAndFor() =
        assertSameOutput(
            "runtime/NATIVE02",
            listOf("1", "7", "3", "6", "42", "20-", "22", "13", "24", "0", "5"),
        )

    /** CAT with and without factor 1, blanks and (P), on fixed-length strings. */
    @Test
    fun cat() =
        assertSameOutput(
            "runtime/NATIVE05",
            listOf(
                "[HELLO WORLD!XXXXXXXX]",
                "[HELLO WORLD!        ]",
                "[HELLO WORLD!        ]",
                "[HELLOWOR]",
                "[ABABABHE]",
            ),
        )

    /** OCCUR and EVAL to the fields of a data structure with occurrences, out-of-range OCCUR with its indicator. */
    @Test
    fun dataStructureFields() =
        assertSameOutput(
            "runtime/NATIVE06",
            listOf(
                "[10 1.50   1       ]",
                "[20 3.00   2       ]",
                "[30 4.50   3       ]",
                "ERROR",
                "30",
            ),
        )

    /** The local variables of a procedure get their initial values again at every call, after changes in place. */
    @Test
    fun procedureInitialValuesAtEveryCall() =
        assertSameOutput(
            "runtime/NATIVE07",
            listOf("ABCDEFGHIJ|AAA|HELLO|7|0", "1", "ABCDEFGHIJ|AAA|HELLO|7|0", "2"),
        ).also { assertEquals(listOf(), delegatedStatements("runtime/NATIVE07")) }

    /**
     * From the second call of a procedure its local data structure is copied from the initial-values template: the
     * copy is still built by the value builder of the configuration, as the first call builds it.
     */
    @Test
    fun templateCopyOfDataStructureUsesTheConfiguredBuilder() {
        var built = 0
        val output =
            outputWithNativeRuntime("runtime/NATIVE07", on = false) { configuration ->
                val default = configuration.jarikoCallback.createDataStructValueBuilder
                configuration.jarikoCallback.createDataStructValueBuilder = { value, type ->
                    // DS of NATIVE07: F1 (5 characters) and F2 (3 digits)
                    if (type.size == 8) built++
                    default(value, type)
                }
            }
        assertEquals(listOf("ABCDEFGHIJ|AAA|HELLO|7|0", "1", "ABCDEFGHIJ|AAA|HELLO|7|0", "2"), output)
        // First call: the DS and the copy recorded in the template; second call: the copy taken from the template
        assertEquals(3, built, "every DS value of the two calls is built by the configured builder")
    }

    /** DIV with and without (H), MVR, CLEAR, %REM and %DIV. */
    @Test
    fun divisionAndClear() =
        assertSameOutput(
            "runtime/NATIVE04",
            listOf("3.33", ".010", "3.33-", "6", "1", "2.000", "3-", "2-", "8", ".00"),
        )

    /**
     * String EVAL: literals, variables, %TRIM, %TRIMR, %TRIML, %SUBST and +, varying variables, a variable assigned
     * from itself, a long variable whose blank tail must be refilled, statements of the old runtime in between.
     */
    @Test
    fun stringAssignments() =
        assertSameOutput(
            "runtime/NATIVE08",
            listOf(
                "[HELLO ]",
                "[AB C]",
                "[  AB C]",
                "[AB C  ]",
                "[ELL]",
                "[O ]",
                "[O   ]",
                "[ ]",
                "[]",
                "[AB  ]",
                "[AB  X]",
                "[ABCDEFGHIJ]",
                "ABCDEFGHIJ",
                "[CDEFGH  ]",
                "[CDEFGH  ]",
                "[EFGHCDEF]",
                "[XXX]",
                "[A]",
                "[A" + " ".repeat(29) + "]",
                "[ZZGHCDEF]",
                "2",
            ),
        )

    /** Fixed-format comparisons: IFxx with ANDxx and ORxx lines, WHENxx with an ORxx line. */
    @Test
    fun fixedFormatConditions() = assertSameOutput("runtime/NATIVE09", listOf("3", "4", "222"))

    /**
     * Numbers of more than 18 digits: values that fit a long and values that do not, compared, grown in a loop, as
     * text (%CHAR, %EDITC), read and changed by statements of the old runtime.
     */
    @Test
    fun numbersOfMoreThan18Digits() =
        assertSameOutput(
            "runtime/NATIVE10",
            listOf(
                "4281236.64",
                "9999999999999000000.00",
                "GT",
                "9999999999999370370.55",
                "9999999999999370370.55",
                "7.000000",
                // %EDITC right-aligns the number in the length of N3: the leading blanks stay
                " ".repeat(25) + "1,234.50",
            ),
        )

    /** Procedures, called directly or by other procedures, that change variables of the program. */
    @Test
    fun proceduresChangingProgramVariables() = assertSameOutput("runtime/NATIVE15", listOf("3 6 12", "20 20", "101 2 204"))

    /** Procedures the native runtime runs itself: parameters, locals, recursion, nested calls, calls in an IF. */
    @Test
    fun nativeProcedures() =
        assertSameOutput(
            "runtime/NATIVE16",
            listOf("385", "3628800 126", "13 27", "14.00 1.50", "GT", "6 3", "8", "44"),
        )

    /** Callbacks on procedure calls see the same calls, with the same values, on both runtimes. */
    @Test
    fun procedureCallbacks() {
        fun calls(on: Boolean): List<String> {
            val calls = mutableListOf<String>()
            outputWithNativeRuntime("runtime/NATIVE16", on) { configuration ->
                configuration.jarikoCallback.onEnterFunction = { name, params, _ -> calls += "> $name ${params.map { it.value }}" }
                configuration.jarikoCallback.onExitFunction = { name, value -> calls += "< $name $value" }
            }
            return calls
        }
        val old = calls(on = false)
        assertEquals(old, calls(on = true))
        assertEquals(45, old.count { it.startsWith(">") })
    }

    /** An error in a procedure the native runtime runs itself: the same error as on the old runtime. */
    @Test
    fun errorInNativeProcedure() {
        val old = assertFails { outputWithNativeRuntime("runtime/NATIVE17", on = false) }
        val native = assertFails { outputWithNativeRuntime("runtime/NATIVE17", on = true) }
        assertEquals(old.message, native.message)
        assertEquals(old.cause?.message, native.cause?.message)
    }

    /** A procedure like P_RND of PERFPROC01: %SUBST, %INT of a string, %REM, a counter of the program; %ELEM. */
    @Test
    fun procedureLikePerfProc() = assertSameOutput("runtime/NATIVE21", listOf("ADCBADCBAD", "11", "42 -12 3 9", "7 -7"))

    /** %INT of an integer: refused with the same error on both runtimes. */
    @Test
    fun intOfInteger() = assertSameError("runtime/NATIVE22")

    /** EVAL of elements of numeric arrays: decimals cut, results of procedures, values beyond a long. */
    @Test
    fun numericArrayElementWrites() = assertSameOutput("runtime/NATIVE23", listOf("18.518515", "7 14 21 28 35", "123456789012345.500000"))

    /** EVAL of an element of a numeric array out of range: the same error on both runtimes. */
    @Test
    fun numericArrayWriteOutOfRange() = assertSameError("runtime/NATIVE24")

    /** Indicator variables: MOVE of *ON and *OFF, EVAL of a condition, IF and NOT, INZ(*ON) in a procedure. */
    @Test
    fun indicatorVariables() {
        assertSameOutput("runtime/NATIVE25", listOf("398", "ON OFF ON", "1"))
        // DSPLY of the indicator variable the native runtime holds too (since NATIVE403)
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE25"))
    }

    /** STATIC data of a native procedure: kept between calls, set to its INZ once, shared with the old runtime. */
    @Test
    fun staticData() = assertSameOutput("runtime/NATIVE26", listOf("33", "OLD 13", "29"))

    /** %DEC of a string with no decimals, MOVE and MOVEL between integer variables. */
    @Test
    fun decOfStringAndNumberMoves() =
        assertSameOutput(
            "runtime/NATIVE27",
            listOf("30 123456", "150124102030 102030 150124 30", "942 420987 456 123", "100987"),
        )

    /** MOVE and MOVEL of negative numbers: the sign follows the rightmost digit, zoned into characters (#880). */
    @Test
    fun moveOfNegativeNumber() =
        assertSameOutput("runtime/NATIVE28", listOf("-905 -50987 -12 -4305 [ab0N]", "-910 -100987 -12 -4310 [ab1}]"))

    /** RandNext, RandInt and RandDec of PERFPROC01, run whole by the native runtime. */
    @Test
    fun perfProcRandomProcedures() =
        assertSameOutput(
            "runtime/NATIVE29",
            listOf(
                "1136.48521",
                "1 1.000000000 -2 49.00000",
                "2 2.000000000 -8 94.00000",
                "3 3.000000000 -18 135.00000",
                "4 4.000000000 -32 172.00000",
                "5 5.000000000 -50 205.00000",
                "6 6.000000000 -72 234.00000",
            ),
        )

    /** Procedures with data of the same names, of other types, and a variable of the program with that name too. */
    @Test
    fun sameNamesInProcedures() = assertSameOutput("runtime/NATIVE30", listOf("84.00000 7"))

    /**
     * Procedures with string parameters, fixed-length and varying, and string values, varying ones joined, a long
     * argument cut and a procedure calling itself.
     */
    @Test
    fun stringParametersAndValues() =
        assertSameOutput(
            "runtime/NATIVE31",
            listOf("[AB        ]", "[ABCDEFGHIJ]", "XY  |", "N1N2N3", "ababab."),
        )

    /**
     * Conditions on strings: trailing blanks ignored by = and <>, the EBCDIC order of <, <= and > with the shorter
     * string padded with blanks, in IF, DOW, WHEN and fixed-format IFxx.
     */
    @Test
    fun stringConditions() =
        assertSameOutput(
            "runtime/NATIVE32",
            listOf("YNNYYNYNYYYY", "4 XXXX", "YY", "LOWER A"),
        )

    /**
     * A parameter not passed (run as executePgm runs it, without parameters: it has no value), then read: the same
     * error on both runtimes.
     */
    @Test
    fun parameterNotPassed() {
        fun run(on: Boolean) =
            assertFails {
                val configuration = Configuration()
                val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
                configuration.jarikoCallback.featureFlagIsOn = { flag ->
                    if (flag == FeatureFlag.NativeRuntimeFlag) on else defaultFlags(flag)
                }
                executePgm("runtime/NATIVE33", configuration = configuration)
            }
        val old = run(on = false)
        val native = run(on = true)
        assertEquals(old.message, native.message)
        assertEquals(old.cause?.message, native.cause?.message)
    }

    /**
     * Procedure calls in the conditions of DOW, DOU, IF/ELSEIF and WHEN and in the end value of FOR: made every time
     * the condition or the value is evaluated, and only then.
     */
    @Test
    fun callsInConditions() =
        assertSameOutput(
            "runtime/NATIVE34",
            listOf("5 6", "6 10", "3 13", "ELSEIF 14", "WHEN 16"),
        )

    /** COMP of numbers and strings, and a statement left to the old runtime skipped while its indicator is off. */
    @Test
    fun compAndConditionedDelegation() = assertSameOutput("runtime/NATIVE35", listOf("LEHELE", "ON"))

    /**
     * LOOKUP of a character in an array: from an index, the search before the start, backwards with LO, the HI, LO
     * and EQ indicators, a longer value padded with blanks, the EBCDIC order and %FOUND.
     */
    @Test
    fun lookups() =
        assertSameOutput(
            "runtime/NATIVE36",
            listOf("E0", "-0", "-1", "E7", "E1", "E1", "H1", "L10", "H0", "E0", "-0", "FOUND"),
        )

    /** LOOKUP from element 0: the same error on both runtimes. */
    @Test
    fun lookupBeforeFirstElement() = assertSameError("runtime/NATIVE37")

    /** CLEAR of fixed-length and varying strings, of an indicator variable, and of a variable it defines. */
    @Test
    fun clearOfStringsAndIndicators() = assertSameOutput("runtime/NATIVE38", listOf("[     ]", "[]", "OFF", "ABABA 3"))

    /** %LOOKUP of a string: start, length, out of range, case, trailing blanks, in a loop and in a condition. */
    @Test
    fun lookupFunction() = assertSameOutput("runtime/NATIVE39", listOf("1 3 3 0 0 0 0 0", "4 4 5 1", "6-6-6-3"))

    /** CLEAR of an array of strings: blank elements, each changed on its own afterwards. */
    @Test
    fun clearOfStringArray() =
        assertSameOutput(
            "runtime/NATIVE40",
            listOf("[    |AB  |  CD]", "[    |AB  |  CD]", "[    |AB  |  CD]", "1"),
        )

    /** SETON and SETOFF, the DOUxx comparisons and LEAVE, CASxx with CAS, LEAVESR in a loop of a subroutine. */
    @Test
    fun indicatorsAndControlFlow() = assertSameOutput("runtime/NATIVE41", listOf("10-30", "5 8 3 4 2", "ABXX", "3"))

    /**
     * SCAN with length and start, CHECK and CHECKR with start, a varying string, nothing found, %FOUND. The old
     * runtime gives the IBM i output (CHECK of a varying string and CHECKR without a start, jariko issue 1094); the
     * native one was not changed.
     */
    @Test
    fun scanAndCheck() {
        val start = listOf("2:FE", "5:FE", "2:FE", "0:--", "0:--", "7:F-", "8:F-", "0:--")
        assertEquals(
            start + listOf("0:--", "0:--", "6:F-", "3:F-", "10:F-"),
            outputWithNativeRuntime("runtime/NATIVE42", on = false),
            "old runtime",
        )
        assertEquals(
            start + listOf("4:F-", "0:--", "6:F-", "3:F-", "1:F-"),
            outputWithNativeRuntime("runtime/NATIVE42", on = true),
            "native runtime",
        )
    }

    /** LOOKUP whose index variable is too small for the index found: the same error on both runtimes. */
    @Test
    fun lookupIndexTooLarge() = assertSameError("runtime/NATIVE43")

    /**
     * XLATE: chained and repeated characters, start, cut target. SUBST: length, (P), shorter and varying targets.
     * The old runtime follows IBM i for XLATE since issue #1086 (see Ibmi1086Test), the native one does not: its output only.
     */
    @Test
    fun xlateAndSubst() {
        assertEquals(
            listOf(
                "[cccccc]",
                "[yybbcc]",
                "[aaBBCC]",
                "[aabbcc]",
                "[AAB]",
                "[AABBCC]",
                "[bbXXXX]",
                "[ccXXXX]",
                "[cc    ]",
                "[abb]",
                "[abbc]",
                "[abbcZZ]",
            ),
            outputWithNativeRuntime("runtime/NATIVE44", on = true),
        )
    }

    /** SUBST of more characters than the value has: the same error on both runtimes. */
    @Test
    fun substBeyondValue() = assertSameError("runtime/NATIVE45")

    /** EVALR shorter and longer, TESTN of numbers, blanks and letters, DIV with MVR, BITON and BITOFF. */
    @Test
    fun evalrTestnMvrAndBits() = assertSameOutput("runtime/NATIVE46", listOf("[    AB]", "[CDEFGH]", "NN-BL--", "3 2 ."))

    /** SORTA ascending and DESCEND, XFOOT into fewer decimals, RESET of numbers, strings and a variable of Z-ADD. */
    @Test
    fun sortaXfootAndReset() =
        assertSameOutput(
            "runtime/NATIVE47",
            listOf("10203040 40302010", "7.5", "42 INIT [VAR] 0", "10203040 40302010", "7.5", "42 INIT [VAR] 0"),
        )

    /** DSPLY of negative and decimal numbers, a 25-digit one, fixed and varying strings, with a response. */
    @Test
    fun display() =
        assertSameOutput(
            "runtime/NATIVE48",
            List(2) { listOf("42-", "3.50", ".25-", "1234567890120000000000000", "AB", "CD", "XCD") }.flatten(),
        )

    /** SUBDUR in days, hours, months, years, seconds and microseconds, both ways; TIME into a timestamp and a number. */
    @Test
    fun timeAndSubdur() =
        assertSameOutput(
            "runtime/NATIVE49",
            List(2) { listOf("396 9506 13 1 -396", "34223415 34223415000250", "OK OK") }.flatten(),
        )

    /** *ENTRY PLIST, *LIKE DEFINE, KLIST and DEALLOC among statements that run natively. */
    @Test
    fun declarationsAmongStatements() = assertSameOutput("runtime/NATIVE50", listOf("[1.50]", "[2.50]", "[3.50]", "[]"))

    /** MONITOR: the ON-ERROR chosen by status code, errors in a subroutine and in a nested MONITOR, LEAVE through it. */
    @Test
    fun monitor() = assertSameOutput("runtime/NATIVE51", List(2) { listOf("DIV 7", "BAD", "OUTER", "OK 1") }.flatten())

    /** IN and OUT of a data area through the callbacks, and IN of a variable that is no data area. */
    @Test
    fun dataAreas() {
        for (on in listOf(false, true)) {
            val written = mutableListOf<String>()
            val output =
                outputWithNativeRuntime("runtime/NATIVE52", on) {
                    it.jarikoCallback.readDataArea = { name, _ -> "R:$name" }
                    it.jarikoCallback.writeDataArea = { name, value -> written += "$name=$value" }
                }
            assertEquals(List(2) { listOf("R:AREA1", "1") }.flatten(), output, "native runtime $on")
            assertEquals(List(2) { "AREA1=CHANGED   " }, written, "native runtime $on")
        }
    }

    /** %LEN of fixed and varying strings and of numbers, %SIZE of strings, numbers, an array and a data structure. */
    @Test
    fun lenAndSize() = assertSameOutput("runtime/NATIVE53", List(2) { listOf("-7-0-2-5", "-7-5-7-11-4-5-12-6") }.flatten())

    /** %XLATE (from a position, chained), %REPLACE (at the start, from a position, inserting, deleting), %CHECK. */
    @Test
    fun xlateReplaceAndCheckFunctions() =
        assertSameOutput(
            "runtime/NATIVE54",
            List(2) { listOf("AABBCC-aaBBCC-ccc-[bb  ]", "XYbbcc-aaXYcc-aaXYbb-ADE", "5-0-3-3") }.flatten(),
        )

    /** Zoned, packed, integer and string fields of a data structure read in arithmetic, strings and conditions. */
    @Test
    fun dataStructureFieldReads() =
        assertSameOutput(
            "runtime/NATIVE55",
            List(2) { listOf("98.25", "[AB    ]", "[AB-AB]", "GT", "123-124.00") }.flatten(),
        )

    /** EVAL of string expressions into fixed and varying string fields of a data structure, seen through an overlay. */
    @Test
    fun dataStructureStringFieldEval() =
        assertSameOutput(
            "runtime/NATIVE56",
            List(2) { listOf("[ABCDExyz]", "[X    xyz]", "[xyzZ xyz]", "[Q    xyz]", "[HI]", "[HI-HO]") }.flatten(),
        )

    /** MOVE and MOVEL, with and without (P), of strings and numbers into string, zoned and packed fields. */
    @Test
    fun dataStructureFieldMoves() =
        assertSameOutput(
            "runtime/NATIVE57",
            List(2) { listOf("abcdXY-XYcdXY-XY    -    XY-    QQ", "12789-72789-100.99", "[ 72789]") }.flatten(),
        )

    /** CLEAR of a string, a zoned and a packed field, and of the whole data structure. */
    @Test
    fun dataStructureClear() =
        assertSameOutput(
            "runtime/NATIVE58",
            listOf("[         ] .00", "[abcd12345] 77.50").flatMap { first ->
                listOf(first, "[    12345] 77.50", "[abcd00000] 77.50", "[abcd12345] .00", "[         ] .00")
            },
        )

    /** EVALR, XLATE and SUBST, with and without (P), into a field of a data structure. */
    @Test
    fun stringStatementsIntoFields() =
        assertSameOutput(
            "runtime/NATIVE59",
            List(2) { listOf("[    ABzz]", "[AABBcczz]", "[abbBcczz]", "[abb   zz]") }.flatten(),
        )

    /** SUBST beyond the value into a field: handed to the old runtime, the same error on both runtimes. */
    @Test
    fun substBeyondValueIntoField() = assertSameError("runtime/NATIVE60")

    /**
     * Fields declared with a length and A (CharacterType): EVAL, reads, a condition, XLATE and MOVEL.
     * The old runtime follows IBM i for XLATE since issue #1086 (see Ibmi1086Test), the native one does not: its output only.
     */
    @Test
    fun characterFields() {
        assertEquals(
            List(2) { listOf("[XY   ][zzz]", "[zzzq ][zzz]", "EQ", "[ZZZ  ][zzz]", "[ZZZ  ][Mzz]") }.flatten(),
            outputWithNativeRuntime("runtime/NATIVE61", on = true),
        )
    }

    /** A value longer than a field declared with a length and A is cut, a shorter one padded (#881). */
    @Test
    fun characterFieldTooLong() = assertSameOutput("runtime/NATIVE62", listOf("[ABCDE]", "[XY   ]"))

    /** Numeric array elements, and array fields of a data structure, read and written. */
    @Test
    fun arrayElementsAndArrayFields() =
        assertSameOutput(
            "runtime/NATIVE63",
            listOf("94.25", "GT", "41.00", "[   ][XY ]", "97.25", "GT", "42.00", "[   ][XY ]"),
        )

    /** %CHAR of elements of standalone arrays and of array fields of a data structure. */
    @Test
    fun charOfArrayElements() =
        assertSameOutput(
            "runtime/NATIVE64",
            List(2) { k ->
                listOf("0/-${42 * (k + 1)}/1.500/.00/.000/12345.60/-.125/.00", "9.5/0/-3.25/.0")
            }.flatten(),
        )

    /** EVAL of string expressions into an unlimited string variable. */
    @Test
    fun evalIntoUnlimitedString() =
        assertSameOutput(
            "runtime/NATIVE65",
            List(2) { k ->
                listOf("first", "[ab   x${k + 1}]", "[mid]", "[ab   ab   ab   ab   ab   ab   ab   ab   z]")
            }.flatten(),
        )

    /** EVAL of string expressions into unlimited string fields of a data structure. */
    @Test
    fun evalIntoUnlimitedStringFields() = assertSameOutput("runtime/NATIVE101", listOf("[first1][ab   x]", "[first2][ab   x]"))

    /** %SQRT of integers and decimals, exact roots and not, in sums and comparisons. */
    @Test
    fun squareRoots() =
        assertSameOutput(
            "runtime/NATIVE102",
            listOf("2.50 4 2.995352 15 1000000000", "exact", "5.00 5 4.236067 22 2000000000", "not exact"),
        )

    /** %SQRT of a negative value: the same error on both runtimes. */
    @Test
    fun squareRootOfANegativeValue() = assertSameError("runtime/NATIVE103")

    /** %LOOKUPLT, LE, GE and GT in arrays in order, and %LOOKUP in other arrays, with start and count. */
    @Test
    fun lookupsOfAllKinds() =
        assertSameOutput(
            "runtime/NATIVE104",
            listOf("1 1 2 2 / 5 5 4 4", "0 0 1 3 2 4 2", "2 2 3 3 / 4 4 3 3", "0 0 2 0 0 4 3"),
        )

    /** %LOOKUPGT of an array not in order: the same error on both runtimes. */
    @Test
    fun lookupGtOfAnArrayNotInOrder() = assertSameError("runtime/NATIVE105")

    /** An integer compared with a decimal number: by value, = <> and >= too, as the old runtime does (#895). */
    @Test
    fun integerComparedWithADecimal() = assertSameOutput("runtime/NATIVE106", listOf("<>;<;<=;P>=I;", "<>;<;<=;P>=I;"))

    /** %DEC of a string: a number is converted, one that is not raises status 00105, caught by MONITOR (#875). */
    @Test
    fun decOfAStringCaughtByMonitor() = assertSameOutput("runtime/NATIVE107", listOf("43", "CAUGHT"))

    /** I and U fields hold their byte range, status 00103 beyond it; integers beyond a long are decimals (#878, #913). */
    @Test
    fun integerByteRangesAndBigProducts() =
        assertSameOutput(
            "runtime/NATIVE108",
            listOf(
                "YYYYYYNYY",
                "25000000000000000000 9223372036854775807 0",
                "NNNNNNYNN",
                "50000000000000000000 9223372036854775807 0",
            ),
        )

    /** Indicators read in conditions and %CHAR, and assigned by EVAL, by name and by number. */
    @Test
    fun indicators() = assertSameOutput("runtime/NATIVE66", listOf("1 0 Y", "0 1 1", "ON", "1 0 Y", "0 1 1", "OFF"))

    /** ADD, SUB, Z-ADD and Z-SUB into numeric fields of a data structure. */
    @Test
    fun fixedArithmeticIntoFields() =
        assertSameOutput(
            "runtime/NATIVE67",
            listOf("9.50 8.25 -1 99", "19.00 -98.75 107 99", "9.50 8.25 -2 98", "19.00 -97.75 106 98"),
        )

    /** ADD, SUB, Z-ADD and Z-SUB drop the high-order digits of a result too large, but not into an I field (#883). */
    @Test
    fun fixedArithmeticOverflowIntoField() =
        assertSameOutput(
            "runtime/NATIVE68",
            listOf(
                ".99 .99 -.99 9991 Y 99999999999999999999999.99 -991.00",
                "1.99 1.99 -1.99 9992 N .99 -992.00",
            ),
        )

    /** EVAL with +=, -= and *= into numeric fields of a data structure. */
    @Test
    fun compoundEvalIntoFields() = assertSameOutput("runtime/NATIVE69", listOf("13.25 3.000 194", "16.50 4.500 376", "19.75 6.750 734"))

    /** DSPLY of an unlimited string, a data structure, a field, an indicator and a string left to the old runtime. */
    @Test
    fun displayOfOldRuntimeData() =
        assertSameOutput(
            "runtime/NATIVE70",
            listOf("xy1", "[xy1]", "ab  00015", "1.5", "1", "xy2", "[xy2]", "ab  00030", "3.0", "0"),
        )

    /** %ERROR after a CALL(E), %EOF and %EQUAL with no file read, and %FOUND after a SCAN, in conditions. */
    @Test
    fun statusConditions() = assertSameOutput("runtime/NATIVE71", listOf("-E--F", "EE---"))

    /** Z-ADD, EVAL and comparisons with *ZEROS, and MOVE or MOVEL of *ON and *OFF into indicators. */
    @Test
    fun zerosAndMovesIntoIndicators() =
        assertSameOutput(
            "runtime/NATIVE72",
            listOf("0 0 Z", "LT", "EQ", "GT", "1 0 1", "0 0 Z", "LT", "EQ", "GT", "0 1 0"),
        )

    /** EVAL of *ALL'x' into fixed-length strings, and into a varying one. */
    @Test
    fun evalOfAll() =
        assertSameOutput(
            "runtime/NATIVE73",
            listOf("[ABABA][xyz]", "[-----][QQQQ]", "[ABABA][xyz]", "[-----][QQQQ]"),
        )

    /** Increments of a 20-digit integer, and %EDITC of it into an array element. */
    @Test
    fun bigIntegerIncrements() = assertSameOutput("runtime/NATIVE74", listOf("E 11,000 E 12,001", "E 13,002", "9223372036854775807"))

    /** An increment of a 20-digit integer beyond a long: the same error on both runtimes. */
    @Test
    fun bigIntegerIncrementOverflow() = assertSameError("runtime/NATIVE75")

    /** A sum with more digits than its target, in a loop: the same error on both runtimes. */
    @Test
    fun sumTooLongForItsTarget() = assertSameError("runtime/NATIVE76")

    /** X = X + 1 with more digits than X: the same error on both runtimes. */
    @Test
    fun incrementTooLongForItsTarget() = assertSameError("runtime/NATIVE77")

    /** A FOR index with more digits than its variable: the same error on both runtimes. */
    @Test
    fun forIndexTooLong() = assertSameError("runtime/NATIVE78")

    /** A DO index with more digits than its variable: the same error on both runtimes. */
    @Test
    fun doIndexTooLong() = assertSameError("runtime/NATIVE79")

    /** A variable copied into one with fewer digits: the same error on both runtimes. */
    @Test
    fun copyTooLongForItsTarget() = assertSameError("runtime/NATIVE80")

    /** A decimal sum with more digits than its target: the same error on both runtimes. */
    @Test
    fun decimalSumTooLongForItsTarget() = assertSameError("runtime/NATIVE81")

    /** %LEN of trimmed and joined strings, and a loop on such a length. */
    @Test
    fun lengthOfStringExpressions() = assertSameOutput("runtime/NATIVE82", listOf("2 8 4", "13 5 0", "4 abababab"))

    /** DOW, DOU, IF and ELSEIF conditions left to the old runtime, reading variables changed natively. */
    @Test
    fun conditionsLeftToTheOldRuntime() =
        keepingOnTheOldRuntime("runtime/NATIVE83", "%SQRT") {
            assertSameOutput("runtime/NATIVE83", listOf("10", "13", "<>=><", "OK"))
        }

    /** EVALs reading and assigning long strings, which the old runtime keeps. */
    @Test
    fun longStringsKeptByTheOldRuntime() =
        keepingOnTheOldRuntime("runtime/NATIVE84", "%SQRT") {
            assertSameOutput("runtime/NATIVE84", listOf("9 6 ababab 3 xxx", "7 xababab"))
        }

    /** %INTH of fixed-length and varying strings and of a decimal number, halves included. */
    @Test
    fun inthOfStringsAndDecimals() = assertSameOutput("runtime/NATIVE85", listOf("12346 -3 3 -2", "12346 -3 3 -2"))

    /** %INTH of a string that is not a number: the same error on both runtimes. */
    @Test
    fun inthOfAStringThatIsNotANumber() = assertSameError("runtime/NATIVE86")

    /** %CHAR of built-in functions that give integers. */
    @Test
    fun charOfIntegerFunctions() = assertSameOutput("runtime/NATIVE87", listOf("3 3 2 -1 -3 3 5 3 7 8", "3 3 2 -1 -3 3 5 3 7 8"))

    /** CALLP of procedures with parameters passed by reference, a STATIC counter, and a value not used. */
    @Test
    fun callpWithParametersByReference() = assertSameOutput("runtime/NATIVE88", listOf("5", "6 6 2.50"))

    /** A division by zero in a procedure called by CALLP: the same error on both runtimes. */
    @Test
    fun errorInAProcedureCalledByCallp() = assertSameError("runtime/NATIVE89")

    /** The programs jariko.nativeRuntime.exclude lists: named without folders, extension or case. */
    @Test
    fun exclusionListMatchesProgramNames() =
        withExcluded(" PGM1 , runtime/NATIVE01.rpgle,") {
            assertTrue(NativeRuntime.isExcluded("NATIVE01"))
            assertTrue(NativeRuntime.isExcluded("runtime/native01"))
            assertTrue(NativeRuntime.isExcluded("pgm1.rpgle"))
            assertFalse(NativeRuntime.isExcluded("PGM2"))
            assertFalse(NativeRuntime.isExcluded(null))
        }

    /** An excluded program runs on the old runtime with the flag on, with the same output; the others stay native. */
    @Test
    fun excludedProgramRunsOnTheOldRuntime() {
        val expected = listOf("25", "3", "15", "63")
        val before = NativeRuntime.nativeRuns.get()
        withExcluded("NATIVE01") { assertEquals(expected, outputWithNativeRuntime("runtime/NATIVE01", on = true)) }
        assertEquals(before, NativeRuntime.nativeRuns.get(), "excluded program run natively")
        withExcluded("OTHER") { assertEquals(expected, outputWithNativeRuntime("runtime/NATIVE01", on = true)) }
        assertTrue(NativeRuntime.nativeRuns.get() > before, "program not excluded run on the old runtime")
    }

    private fun withExcluded(
        programs: String,
        block: () -> Unit,
    ) {
        val previous = System.getProperty(NativeRuntime.EXCLUDE_PROPERTY)
        System.setProperty(NativeRuntime.EXCLUDE_PROPERTY, programs)
        try {
            block()
        } finally {
            if (previous == null) {
                System.clearProperty(NativeRuntime.EXCLUDE_PROPERTY)
            } else {
                System.setProperty(NativeRuntime.EXCLUDE_PROPERTY, previous)
            }
        }
    }

    /** %ABS of integers and decimals, an 18-digit one exact (issue #956: no longer through a double). */
    @Test
    fun absOfNumbers() =
        assertSameOutput(
            "runtime/NATIVE90",
            listOf("7 2.50 3.50 123456789012345678 123456789012345.67 Y", "7 2.50 3.50 123456789012345678 123456789012345.67 Y"),
        )

    /** %XFOOT of decimal arrays changed between the sums, in assignments, expressions and conditions. */
    @Test
    fun xfootOfArrays() = assertSameOutput("runtime/NATIVE91", listOf("3.75 5.75 -4.5 Y", "7.50 9.50 6.5 Y", "11.25 13.25 28.0 Y"))

    /** %CHAR of fixed, varying and literal strings, of a timestamp, and of a number only the old runtime holds. */
    @Test
    fun charOfStringsTimestampsAndOldNumbers() =
        keepingOnTheOldRuntime("runtime/NATIVE92", "%SQRT") {
            assertSameOutput(
                "runtime/NATIVE92",
                listOf(
                    "(ab   )(cd  )(ef)",
                    "cd  |",
                    "(ab   )(cd  )(ef)",
                    "cd  |",
                    "2024-01-02-03.04.05.000000 20240102030405000000",
                    "N=3.00",
                    "N=4.00",
                    "N=5.00",
                ),
            )
        }

    /** %EDITW of decimals and integers, positive, negative and zero, and of a number only the old runtime holds. */
    @Test
    fun editwOfNumbers() =
        keepingOnTheOldRuntime("runtime/NATIVE93", "%SQRT") {
            assertSameOutput(
                "runtime/NATIVE93",
                listOf(
                    "[   1.234,56 ][ 1234,56][ 12:34:56][123456 ][    5,00]",
                    "[   1.234,56-][ 1234,56][ 00:00:45][ 00045-][    5,00]",
                    "[  98.765,43 ][98765,43][ 00:00:00][ 00000 ][    5,00]",
                    "[    3,00]",
                    "[    4,00]",
                ),
            )
        }

    /** %DIFF of timestamps and dates in each unit, and %TIMESTAMP of literals, string variables and the current time. */
    @Test
    fun diffAndTimestamps() =
        assertSameOutput(
            "runtime/NATIVE94",
            listOf(
                "1 25 1501 90061 90061000000",
                "2024-03-05-10.20.30.500000 63",
                "2024-03-06-10.20.30.500000 64",
                "2024-03-07-10.20.30.500000 65",
                "0",
            ),
        )

    /** %TIMESTAMP of a string that is not a timestamp: the same error on both runtimes. */
    @Test
    fun timestampOfAStringThatIsNotATimestamp() = assertSameError("runtime/NATIVE95")

    /** An error of a statement run through the old runtime (SUBDUR): the same error, reported once. */
    @Test
    fun errorOfAStatementRunThroughTheOldRuntime() = assertSameError("runtime/NATIVE96")

    /** EVAL of *BLANKS into strings, numbers, an indicator variable, fields and a data structure, as CLEAR assigns it. */
    @Test
    fun evalOfBlanks() =
        assertSameOutput(
            "runtime/NATIVE97",
            listOf(
                "abcdxyzqrs3.5",
                "[    ][          ]10 [   ] 3.5 [    ]",
                "[        ]",
                "abcdxyzqrs7.0",
                "[    ][          ]10 [   ] 7.0 [    ]",
                "[        ]",
            ),
        )

    /** EVAL into numbers the old runtime holds: computed natively, coerced by the old runtime's assignment. */
    @Test
    fun evalIntoNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE98", "%SQRT") {
            assertSameOutput(
                "runtime/NATIVE98",
                listOf("2.50 3.00 1.23 3 13 123456789012345677", "2.50 3.00 2.46 6 14 123456789012345676"),
            )
        }

    /** EVAL into a number the old runtime holds of a value too large for it: the same error on both runtimes. */
    @Test
    fun evalOfTooLargeAValueIntoANumberTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE99", "%SQRT") { assertSameError("runtime/NATIVE99") }

    /** CLEAR of arrays of numbers, through the old runtime's assignment of blanks. */
    @Test
    fun clearOfArraysTheOldRuntimeHolds() =
        assertSameOutput("runtime/NATIVE100", listOf("1.25 -2.50 7", ".00 .00 0", "2.50 -2.50 14", ".00 .00 0"))

    /** Reading an array element out of range: the same error on both runtimes. */
    @Test
    fun arrayReadOutOfRange() = assertSameError("runtime/NATIVE19")

    /** %SUBST from position 0: the same error on both runtimes. */
    @Test
    fun substOutOfRange() = assertSameError("runtime/NATIVE20")

    /**
     * Runs [check] with the statements of [programName] that start on a line containing [text] (comments excluded) kept
     * on the old runtime (see NativeRuntime.keptOnOldRuntime).
     */
    private fun keepingOnTheOldRuntime(
        programName: String,
        text: String,
        check: () -> Unit,
    ) {
        val source = javaClass.getResource("/$programName.rpgle")!!.readText().lines()
        val lines =
            source.indices
                .filter { source[it].contains(text) && source[it].getOrNull(6) != '*' }
                .map { it + 1 }
                .toSet()
        assertTrue(lines.isNotEmpty(), "no statement of $programName contains $text")
        val outer = NativeRuntime.keptOnOldRuntime
        NativeRuntime.keptOnOldRuntime = { it.position?.start?.line in lines || outer?.invoke(it) == true }
        try {
            check()
        } finally {
            NativeRuntime.keptOnOldRuntime = outer
        }
    }

    /**
     * Runs [check] with every CALLP inside a procedure kept on the old runtime (see NativeRuntime.keptOnOldRuntime), as
     * the native runtime ran them before a CALLP inside a procedure was native: a procedure with a CALLP then runs on
     * the old runtime, which tests use as an old-runtime caller of native procedures and statements.
     */
    private fun keepingCallPInProceduresOnTheOldRuntime(check: () -> Unit) {
        val outer = NativeRuntime.keptOnOldRuntime
        NativeRuntime.keptOnOldRuntime = {
            (it is CallPStmt && it.ancestor(CompilationUnit::class.java)?.procedureName != null) || outer?.invoke(it) == true
        }
        try {
            check()
        } finally {
            NativeRuntime.keptOnOldRuntime = outer
        }
    }

    /**
     * DIV by zero: status 00102 on the old runtime, as on IBM i (jariko issue 1004), and natively a Java
     * ArithmeticException as before, the native runtime not being changed.
     */
    private fun assertDivByZero(programName: String) {
        val old = assertFails { outputWithNativeRuntime(programName, on = false) }
        assertTrue(causes(old).any { it.contains("Divide by zero") }, causes(old).toString())
        val native = assertFails { outputWithNativeRuntime(programName, on = true) }
        assertTrue(causes(native).any { it.startsWith("ArithmeticException") }, causes(native).toString())
    }

    /**
     * The old runtime raises status 00100, as IBM i does (jariko issue 1094, Ibmi1094Test); natively it is a Java
     * StringIndexOutOfBoundsException as before, the native runtime not being changed.
     */
    private fun assertStartBeyondString(programName: String) {
        val old = assertFails { outputWithNativeRuntime(programName, on = false) }
        assertTrue(causes(old).any { it.contains("Value out of range for string operation") }, causes(old).toString())
        val native = assertFails { outputWithNativeRuntime(programName, on = true) }
        assertTrue(causes(native).any { it.startsWith("StringIndexOutOfBoundsException") }, causes(native).toString())
    }

    private fun assertSameError(programName: String) {
        val old = assertFails { outputWithNativeRuntime(programName, on = false) }
        val native = assertFails { outputWithNativeRuntime(programName, on = true) }
        assertEquals(causes(old), causes(native))
    }

    /** The class and the message of an error and of each of its causes, the status code of the program included. */
    private fun causes(error: Throwable): List<String> =
        generateSequence(error) { it.cause.takeIf { cause -> cause !== it } }.map { "${it::class.simpleName}: ${it.message}" }.toList()

    /** An argument with more digits than its parameter: the same error on both runtimes. */
    @Test
    fun argumentTooLong() {
        val old = assertFails { outputWithNativeRuntime("runtime/NATIVE18", on = false) }
        val native = assertFails { outputWithNativeRuntime("runtime/NATIVE18", on = true) }
        assertEquals(old.message, native.message)
        assertEquals(old.cause?.message, native.cause?.message)
    }

    /** Zoned, packed and string fields of data structures, occurrences included; %EDITC with Z of integers. */
    @Test
    fun dataStructureFieldWrites() =
        assertSameOutput(
            "runtime/NATIVE14",
            listOf(
                "123 -12.34",
                "00123000123M",
                "99999",
                "-99999",
                "77.00 77",
                "|  123 |",
                "|123456|",
                "|      |",
                "|   45 |",
                "10 20 30",
            ),
        )

    /** Elements of string arrays read and written, MOVE and MOVEL with and without (P), CLEAR of an array. */
    @Test
    fun arrayElementsAndMoves() =
        assertSameOutput(
            "runtime/NATIVE12",
            listOf(
                "[ABCDEHI   ]",
                "XYZ|",
                "XYZDEFGH|",
                "XYZ|",
                "ABCDEXYZ|",
                "|     XYZ|",
                "R-THAN-8",
                "LONGER-T",
                "ABCDEFX|",
                "Q       |",
                "ABCDEF|",
                "Q       |",
                "CD|",
                "MNCDEFGH",
                "[     ]",
            ),
        )

    /** An array index out of range fails with the same error on both runtimes. */
    @Test
    fun arrayIndexOutOfRange() {
        val old = assertFails { outputWithNativeRuntime("runtime/NATIVE13", on = false) }
        val native = assertFails { outputWithNativeRuntime("runtime/NATIVE13", on = true) }
        assertEquals(old.message, native.message)
        assertEquals(old.cause?.message, native.cause?.message)
    }

    /** DIV and MVR on numbers of more than 18 digits; %SCAN with and without start, in a condition, on %SUBST. */
    @Test
    fun bigDivisionAndScan() =
        assertSameOutput(
            "runtime/NATIVE11",
            listOf(
                "3560.091412",
                "3560.091412",
                ".00",
                "9999999999999990.00",
                "3",
                "6",
                "0",
                "5",
                "2",
                "0",
                "FOUND",
                "2",
            ),
        )

    /** Decimal arithmetic, truncation, division with and without (H), MULT, ADD, SUB and BigDecimal fallbacks. */
    @Test
    fun decimals() = assertSameOutput("runtime/NATIVE03", EXPECTED_NATIVE03)

    /**
     * GOTO, TAG and CABxx: at the top level, out of nested loops, into an IF and a DO, in and out of subroutines; they
     * run natively, with no statement of the program handed to the old runtime.
     */
    @Test
    fun jumps() {
        assertSameOutput("runtime/NATIVE109", EXPECTED_NATIVE109)
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE109"))
    }

    /** The GOTOs, then the CABxx, run by the old runtime: the native main body and subroutines resume at their TAG. */
    @Test
    fun jumpsThrownByTheOldRuntime() {
        keepingOnTheOldRuntime("runtime/NATIVE109", "GOTO") { assertSameOutput("runtime/NATIVE109", EXPECTED_NATIVE109) }
        keepingOnTheOldRuntime("runtime/NATIVE109", "CAB") { assertSameOutput("runtime/NATIVE109", EXPECTED_NATIVE109) }
    }

    /** A GOTO from a subroutine to a TAG of another subroutine: the same error. */
    @Test
    fun gotoToATagOfAnotherSubroutine() = assertSameError("runtime/NATIVE110")

    /** A GOTO from the main body to a TAG only a subroutine has: the same error. */
    @Test
    fun gotoFromTheMainBodyToASubroutineTag() = assertSameError("runtime/NATIVE111")

    /**
     * MOVEA between native strings, arrays, numbers and indicators, in a loop too; no statement is delegated. Into
     * indicators it sets one indicator per character, on both runtimes (issue #919).
     */
    @Test
    fun movea() {
        assertSameOutput("runtime/NATIVE112", listOf("VXZ", "VQXYZ!", "VQMNZ", "VQAB |", "123B |", "389", "[31 33]"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE112"))
    }

    /** %PARMS with 0, 1 and 2 parameters passed, in an expression and in conditions; the program runs natively. */
    @Test
    fun parms() {
        val expected = listOf("0 NONE", "10 ONE", "20 TWO")
        for (count in 0..2) {
            val parameters = listOf("P1", "P2").take(count).associateWith { IntValue(count.toLong()) as Value }
            assertEquals(expected[count], outputWithNativeRuntime("runtime/NATIVE113", on = false, initialValues = parameters).single())
            val before = NativeRuntime.nativeRuns.get()
            assertEquals(expected[count], outputWithNativeRuntime("runtime/NATIVE113", on = true, initialValues = parameters).single())
            assertTrue(NativeRuntime.nativeRuns.get() > before, "NATIVE113 with $count parameters not run natively")
        }
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE113"))
    }

    /** %DEC of a date (plain, *JUL, *ISO) and of a timestamp (20 digits), in a condition too; nothing is delegated. */
    @Test
    fun decOfDatesAndTimestamps() {
        assertSameOutput("runtime/NATIVE114", listOf("20241231", "24366", "20241231", "20240315102030123456", "AFTER"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE114"))
    }

    /**
     * GOTO, TAG and CABxx in a procedure that runs in the frame of its caller, a jump from its subroutine to its body
     * included; nothing of the program is delegated, so the procedure runs natively.
     */
    @Test
    fun jumpsInProcedures() {
        assertSameOutput("runtime/NATIVE115", listOf("-15 210"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE115"))
    }

    /** A GOTO in a procedure to a TAG it does not have: the same error. */
    @Test
    fun gotoToAMissingTagInAProcedure() = assertSameError("runtime/NATIVE116")

    /**
     * %SUBARR read, assigned (a slice, a figurative constant, a computed value, in a loop too) and sorted, EVAL of whole
     * arrays, a slice of an array field of a data structure; no statement is delegated. Case 12 shows issue #896.
     */
    @Test
    fun subarr() {
        assertSameOutput(
            "runtime/NATIVE117",
            listOf(
                "5,16,13,7,7,7,7,7,",
                "5 16 13",
                "5,16,13,3,7,7,7,7,",
                "5,16,13,3,7,60,60,7,",
                "5,16,13,3,7,60,0,0,",
                "3,5,7,13,16,60,0,0,",
                "3,5,7,13,16,",
                "AB|  |  |AB|AB|",
                "AB|  |  |X |X |",
                "  |AB|QQ|X |X |",
                "1 |2 |3 |X |X |",
                "[  KZKZ  ]",
            ),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE117"))
    }

    /** %PARMS in procedures that run natively: the number of their parameters, which every native call passes. */
    @Test
    fun parmsInProcedures() {
        assertSameOutput("runtime/NATIVE119", listOf("207 3 X"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE119"))
    }

    /**
     * Qualified names of data structure fields (DS.FIELD), numbers and strings, read, assigned, in conditions and in a
     * loop, a LIKEDS copy with its own storage included; no statement is delegated.
     */
    @Test
    fun qualifiedFields() {
        assertSameOutput("runtime/NATIVE120", listOf("8", "3.25", "12.34", "[ABC|ABC]", "8 16", "23 BIG", "SAME"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE120"))
    }

    /** %SCAN with a length: literal, from variables in a loop, computed; no statement is delegated. */
    @Test
    fun scanWithLength() {
        assertSameOutput("runtime/NATIVE121", listOf("6", "0", "0 3", "3", "7"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE121"))
    }

    /** %SCAN with a length past the end of the source: the same error. */
    @Test
    fun scanLengthOutOfRange() = assertSameError("runtime/NATIVE122")

    /** %CHECK and %XLATE with a start from variables in loops, 0, negative, past the end; no statement is delegated. */
    @Test
    fun checkAndXlateStart() {
        assertSameOutput(
            "runtime/NATIVE123",
            listOf("3-3-3-4-", "3 0", "8", "ABCABC-aBCABC-abCABC-", "ABC ABC abc abc"),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE123"))
    }

    /** %CHECK with a negative start: the same error. */
    @Test
    fun checkNegativeStart() = assertSameError("runtime/NATIVE124")

    /**
     * SCAN, CHECK, CHECKR, XLATE and SUBST with a start or a length from variables, in loops; nothing delegated.
     * The old runtime follows IBM i for XLATE since issue #1086 (see Ibmi1086Test), the native one does not: its output only.
     */
    @Test
    fun positionsFromVariables() {
        assertEquals(
            listOf("3-3-3-6-", "3 7", "3-3-3-4-", "8 3 0 0", "ABcAB-aBcAB-abcAB-ABcAB", "A-BC-CAB-", "[BCABCABC Z]"),
            outputWithNativeRuntime("runtime/NATIVE125", on = true),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE125"))
    }

    /** XLATE with a start that does not fit an Int: the same error. */
    @Test
    fun xlateStartTooBig() = assertSameError("runtime/NATIVE126")

    /** SCAN with a start of 0 from a variable: the same error. */
    @Test
    fun scanStartZero() = assertSameError("runtime/NATIVE127")

    /**
     * LOOKUP of a number in arrays of integers, decimals and numbers beyond a long: from an index, the search before
     * the start, backwards with LO, HI, numbers equal by value with other decimals, in a loop; nothing delegated.
     */
    @Test
    fun numericLookups() {
        assertSameOutput(
            "runtime/NATIVE128",
            listOf("E0", "E4", "-1", "E1", "H5", "L3", "E3", "H2", "E2", "E3", "E2", "L3", "YYYYYN"),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE128"))
    }

    /**
     * DOWxx and DOUxx comparing fixed and varying strings, literals, with every operator, LEAVE and lowercase
     * against uppercase letters; nothing delegated.
     */
    @Test
    fun stringLoops() {
        assertSameOutput("runtime/NATIVE129", listOf("XXXXX 5", "ABD", "[ABC] 3", "1", "- Y 1 1"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE129"))
    }

    /**
     * ITER in DOWxx, DOUxx and DOW: as in the old runtime it goes on with that loop (its condition tested again),
     * while an ITER of a DO inside them stays in that DO; nothing delegated.
     */
    @Test
    fun iterInCompareLoops() {
        assertSameOutput("runtime/NATIVE130", listOf("A1345B1345C1345", "A1245B1245", "1313", " x2 x2 x2", "A1345B1345C1345"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE130"))
    }

    /**
     * XFOOT into a local and into a variable of the program, %XFOOT and SORTA, of arrays of the program, in procedures
     * that run natively, in loops; nothing delegated.
     */
    @Test
    fun xfootAndSortaInProcedures() {
        assertSameOutput("runtime/NATIVE131", listOf("200 60", "3.6", "-5,2,9,16,23,", "ANT,CAT,DOG,EMU,"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE131"))
    }

    /**
     * %LOOKUP and %LOOKUPGE in procedures that run natively, of arrays of the program (fixed and varying strings,
     * numbers, an ASCEND array), with a start and a count, in loops; nothing delegated, the calls of the procedures
     * included.
     */
    @Test
    fun lookupsInProcedures() {
        assertSameOutput("runtime/NATIVE133", listOf("1234-0 213 0 3 5 1", "2 0 0 5", "1,2,3,4,0,"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE133"))
    }

    /** %LOOKUPGT in a procedure, of an array of the program without ASCEND or DESCEND: the same error. */
    @Test
    fun lookupGtInProcedure() = assertSameError("runtime/NATIVE134")

    /** A procedure with an array of the name of one of the program: the array it declares, on both runtimes. */
    @Test
    fun localArrayHidesProgramArray() {
        assertSameOutput("runtime/NATIVE132", listOf("134 18 6"))
        // LOC, with XFOOT and %XFOOT of its own array, runs natively since NATIVE395
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE132"))
    }

    /** %SUBARR past the end of the array: the same error. */
    @Test
    fun subarrOutOfRange() = assertSameError("runtime/NATIVE118")

    /** EVAL into elements of an array of varying strings and those elements read, in loops and in a procedure. */
    @Test
    fun varyingArrayElements() {
        assertSameOutput("runtime/NATIVE135", listOf("A  |BB |CCC|", "AB   ||XY  |", "1 1", "Z|ZZ|ZZZ|"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE135"))
    }

    /** EVAL into an element of an array of varying strings past its end: the same error. */
    @Test
    fun varyingArrayElementOutOfRange() = assertSameError("runtime/NATIVE136")

    /** The same in a procedure, which runs natively and has no old runtime to hand the statement to. */
    @Test
    fun varyingArrayElementOutOfRangeInProcedure() = assertSameError("runtime/NATIVE137")

    /**
     * LOOKUP of fixed and varying strings in an array of varying strings: the shorter padded with blanks, from an index,
     * the search before the start, HI, LO backwards to an empty element, in a loop; nothing delegated.
     */
    @Test
    fun varyingLookups() {
        assertSameOutput("runtime/NATIVE138", listOf("E2", "E1", "-1", "E1", "H3", "L5", "E5", "YYYYYY"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE138"))
    }

    /**
     * LOOKUP in array fields of a data structure: strings, zoned and packed numbers, from an index, the search before
     * the start, HI, LO backwards, in loops; nothing delegated.
     */
    @Test
    fun dataStructureLookups() {
        assertSameOutput(
            "runtime/NATIVE145",
            listOf("E2", "E4", "E1", "H3", "-1", "E2", "E3", "E1", "L4", "H2", "YNYYYNY"),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE145"))
    }

    /**
     * %LEN of elements of string arrays: fixed-length, an array field of a data structure, varying in a loop and in an
     * expression; nothing delegated.
     */
    @Test
    fun elementLengths() {
        assertSameOutput("runtime/NATIVE139", listOf("7", "4", "5-1-0-2-", "8"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE139"))
    }

    /** %LEN of an element beyond the array, in a loop: the same error on both runtimes. */
    @Test
    fun elementLengthOutOfRange() = assertSameError("runtime/NATIVE140")

    /**
     * RESET of the locals of a procedure (number, fixed and varying strings, a variable defined by Z-ADD) in a loop,
     * TIME into locals of 6, 12 and 14 digits and into a variable of the program, in procedures; nothing delegated.
     */
    @Test
    fun resetAndTimeInProcedures() {
        assertSameOutput("runtime/NATIVE141", listOf("7 ABC [XY] 0 /7 ABC [XY] 0 /7 ABC [XY] 0 / 27", "OK OK"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE141"))
    }

    /** TIME into a local of a procedure of a length TIME does not support: the same error, natively. */
    @Test
    fun timeIntoWrongLocal() {
        assertSameError("runtime/NATIVE142")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE142", failing = true))
    }

    /** SUBDUR in a procedure, in a loop: of dates of the program, into its locals and into a variable of the program. */
    @Test
    fun subDurInProcedures() {
        val line = "396 9506 13 1 -396 34223415000250 1023 /"
        assertSameOutput("runtime/NATIVE143", listOf("$line$line", "34223415000250"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE143"))
    }

    /** SUBDUR into a local of a procedure too short for the result: the same error. */
    @Test
    fun subDurIntoShortLocal() = assertSameError("runtime/NATIVE144")

    /**
     * %LOOKUP of array fields of a data structure: strings in a loop, with a start and a length, numbers zoned and
     * packed; nothing delegated.
     */
    @Test
    fun dataStructureLookupFunctions() {
        assertSameOutput(
            "runtime/NATIVE146",
            listOf("1,2,0,3,", "4 0 2", "2 4 3 0", "1,0,3,4,0,"),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE146"))
    }

    /** %LOOKUPGT of an array field of a data structure without ASCEND or DESCEND: the same error. */
    @Test
    fun dataStructureLookupGtWithoutAscend() = assertSameError("runtime/NATIVE147")

    /** CLEAR of array fields of a data structure (strings, zoned and packed numbers) in a loop; nothing delegated. */
    @Test
    fun dataStructureArrayClear() {
        assertSameOutput(
            "runtime/NATIVE148",
            listOf("<<|   |   |2.00|4.00|10.00|>>", "<<|AB |AB |.00|.00|20.00|>>", "<<|AB |AB |4.00|6.00|.00|>>"),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE148"))
    }

    /**
     * Array fields of a data structure of the program in a procedure, in a loop: elements assigned, %LOOKUP, LOOKUP and
     * CLEAR; nothing delegated (a CALLP of a procedure that does not run natively would be).
     */
    @Test
    fun dataStructureArraysInProcedures() {
        val lines = listOf("4/4/1;3/3/2;2/2/3;1/1/4;C111", "<<   |.00>>")
        assertSameOutput("runtime/NATIVE149", lines + lines)
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE149"))
    }

    /** LOOKUP in a procedure from the index 0 of an array field of a data structure: the same error. */
    @Test
    fun dataStructureLookupFromZeroInProcedure() = assertSameError("runtime/NATIVE150")

    /** Plain fields of a data structure of the program read and written in a procedure, in a loop: natively. */
    @Test
    fun dataStructureFieldsInProcedures() {
        assertSameOutput(
            "runtime/NATIVE151",
            listOf("3", "ZBA  |3.00|6.00|3|0", "3", "ZBAZB|6.00|12.00|3|0", "1.50", "ZBAZB|6.00>>", "   ab;   bc;   cd;"),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE151"))
    }

    /** A numeric field of a data structure that overflows in a procedure: the same error. */
    @Test
    fun dataStructureFieldOverflowInProcedure() = assertSameError("runtime/NATIVE152")

    /** Qualified fields (DS.FIELD) of the program read, assigned and compared in procedures; none delegated. */
    @Test
    fun qualifiedFieldsInProcedures() {
        assertSameOutput("runtime/NATIVE153", listOf("6|1.50|3.00|CBA", "12|3.00|6.00|CBA", "12>10|CBA", "12 3.00"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE153"))
    }

    /** A numeric qualified field that overflows in a procedure: the same error. */
    @Test
    fun qualifiedFieldOverflowInProcedure() = assertSameError("runtime/NATIVE154")

    /** A procedure's own LIKEDS structure hides the program's one of that name. */
    @Test
    fun qualifiedFieldHiddenInProcedure() = assertSameOutput("runtime/NATIVE155", listOf("99", "7"))

    /** SUBST in procedures: locals fixed and varying, (P), a program string, a data structure field; none delegated. */
    @Test
    fun substInProcedures() {
        val rot = "abXXXX:abcdef:abZZZZZZ;bcXXXX:bcdef:bcZZZZZZ;cdXXXX:cdef:cdZZZZZZ;"
        assertSameOutput("runtime/NATIVE156", listOf(rot, rot, "cGGG|cdeT"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE156"))
    }

    /** SUBST from position 0 in a procedure: the same error. */
    @Test
    fun substFromZeroInProcedure() = assertSameError("runtime/NATIVE157")

    /** SUBST beyond the value in a procedure: the same error. */
    @Test
    fun substBeyondValueInProcedure() = assertSameError("runtime/NATIVE158")

    /** EVAL += of whole arrays: an array, %SUBARR, a data structure array field, strings; none delegated. */
    @Test
    fun arrayPlusAssign() {
        assertSameOutput(
            "runtime/NATIVE159",
            listOf(
                "31,62,93,4,5",
                "31,62,93,14,25",
                "51,92,93,14,25",
                "[Ax x ][By y ][Cz z ] [ab ][cd ]",
                "20.25,40.25,60.25",
            ),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE159"))
    }

    /** EVAL += of whole arrays of the program in a procedure; none delegated. */
    @Test
    fun arrayPlusAssignInProcedures() {
        assertSameOutput("runtime/NATIVE160", listOf("GROWN:3,7,11|.75,1.50,2.25", "GROWN:6,14,22|1.50,3.00,4.50"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE160"))
    }

    /** EVAL += of a string array to a numeric array: the same error. */
    @Test
    fun arrayPlusAssignOfStrings() = assertSameError("runtime/NATIVE161")

    /** SCAN, CHECK and CHECKR in a procedure, in a loop: EQ indicator, %FOUND, CHECKR from 0; none delegated. */
    @Test
    fun scanAndCheckInProcedures() {
        val look = "3:3:2:1+:3+;3:3:2:1+:3+;3:3:5:1+:3+;6:4:5:1+:0-;6:5:5:1+:0-;6:8:8:0-:0-;"
        assertSameOutput("runtime/NATIVE162", listOf(look, "8"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE162"))
    }

    /** SCAN from position 0 in a procedure: the same error. */
    @Test
    fun scanFromZeroInProcedure() = assertSameError("runtime/NATIVE163")

    /** CHECK from beyond the string in a procedure: an error on both runtimes, status 00100 on the old one. */
    @Test
    fun checkBeyondStringInProcedure() = assertStartBeyondString("runtime/NATIVE164")

    /** CHECKR from beyond the string in a procedure: an error on both runtimes, status 00100 on the old one. */
    @Test
    fun checkrBeyondStringInProcedure() = assertStartBeyondString("runtime/NATIVE165")

    /**
     * LOOKUP with HI or LO, alone or with EQ, in ASCEND and DESCEND arrays of numbers and strings, from the first
     * element and from an index, in a loop: the search follows the sequence of the array; nothing delegated.
     */
    @Test
    fun sequenceLookups() {
        assertSameOutput(
            "runtime/NATIVE218",
            listOf("H2,L1,H4,L5,E1,", "H3,L2,H3,L4,E2,", "H4,L3,H2,L3,E3,", "-1,H4,H4,H3,L2,E2,"),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE218"))
    }

    /**
     * SCAN of an empty value with an error indicator, in the main program and in a procedure, in loops: the indicator
     * on, %FOUND off, the result field and the found indicator unchanged; nothing delegated.
     */
    @Test
    fun emptyScans() {
        assertSameOutput("runtime/NATIVE219", listOf("1,1,-,9,0,1,+,2,0,1,+,2,", "1,1,-,9,0,1,+,2,0,1,+,2,1,1,-,9,"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE219"))
    }

    /** LOOKUP from an index beyond the end of the array: the same error (status 00121). */
    @Test
    fun lookupBeyondLastElement() = assertSameError("runtime/NATIVE220")

    /** LOOKUP in a procedure from an index beyond the end of an array of the program: the same error. */
    @Test
    fun lookupBeyondLastElementInProcedure() = assertSameError("runtime/NATIVE221")

    /**
     * LOOKUP in the main program from starting indexes in and out of arrays of strings, of numbers with decimals and
     * of array fields of a data structure, in a loop: MONITOR catches status 00121, raised natively before the
     * indicators, %FOUND and the index change; nothing delegated.
     */
    @Test
    fun lookupsOutOfRangeCaught() {
        assertSameOutput(
            "runtime/NATIVE232",
            listOf(
                "C OK 4 EQ F",
                "N OK 3 EQ F",
                "F OK 1",
                "C ERR 0 EQ",
                "N ERR 0 EQ",
                "F ERR 0 EQ",
                "C ERR -1 EQ",
                "N ERR -1 EQ",
                "F ERR -1 EQ",
                "C ERR 5 EQ",
                "N ERR 5 EQ",
                "F ERR 5 EQ",
                "C OK 2 EQ F",
                "N OK 1 EQ F",
                "F OK 1",
            ),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE232"))
    }

    /** SCAN of an empty value without an error indicator in a procedure: the same error (status 00100). */
    @Test
    fun emptyScanInProcedure() = assertSameError("runtime/NATIVE222")

    /** %SCAN of an empty value: the same error (status 00100). */
    @Test
    fun emptyScanFunction() = assertSameError("runtime/NATIVE223")

    /**
     * EVAL and EVAL(H) into fields of a data structure and into numeric array elements run natively: (H) rounds any
     * decimal result (issue #934); a procedure called natively or by the old runtime writes the field, not a same-named
     * local of its caller. P3 calls P2 by CALLP. The test also runs it keeping CALLP inside procedures on the old
     * runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as
     * before CALLP inside procedures was native.
     */
    @Test
    fun evalHalfAdjustIntoFieldsAndElements() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE224",
                listOf(
                    "-2.53 -2.52 -5.61 -3.367 -3.366 -3 -2",
                    "-2.53 -2.52 -5.61 -3 -2",
                    "9.99",
                    "-3.37",
                    "-9.99",
                    "-3.37",
                    "2.53 2.52 5.61 3.370 3.370 3 2",
                    "2.53 2.52 5.61 3 2",
                    "9.99",
                    "3.37",
                    "-9.99",
                    "3.37",
                ),
            )
            assertEquals(listOf("CallPStmt at line 68"), delegatedStatements("runtime/NATIVE224"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE224",
            listOf(
                "-2.53 -2.52 -5.61 -3.367 -3.366 -3 -2",
                "-2.53 -2.52 -5.61 -3 -2",
                "9.99",
                "-3.37",
                "-9.99",
                "-3.37",
                "2.53 2.52 5.61 3.370 3.370 3 2",
                "2.53 2.52 5.61 3 2",
                "9.99",
                "3.37",
                "-9.99",
                "3.37",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE224"))
    }

    /** EVAL(H) into a field of a data structure of a division by zero: the same error. */
    @Test
    fun evalHalfAdjustIntoFieldByZero() = assertSameError("runtime/NATIVE225")

    /**
     * EVAL and EVAL(H) into qualified fields of a data structure: (H) rounds any decimal result (issue #934); P2 called
     * from P1 (native) and from P3 (by CALLP) writes Q.F1, not the callers' local F1. The test also runs it keeping
     * CALLP inside procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old
     * runtime calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun evalHalfAdjustIntoQualifiedFields() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE226",
                listOf(
                    "-2.53 -2.52 -5.61 -3.367 -3.366 -3 -2 -3 -2",
                    "9.99",
                    "-3.37",
                    "-9.99",
                    "-3.37",
                    "2.53 2.52 5.61 3.370 3.370 3 2 3 2",
                    "9.99",
                    "3.37",
                    "-9.99",
                    "3.37",
                ),
            )
            assertEquals(listOf("CallPStmt at line 59"), delegatedStatements("runtime/NATIVE226"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE226",
            listOf(
                "-2.53 -2.52 -5.61 -3.367 -3.366 -3 -2 -3 -2",
                "9.99",
                "-3.37",
                "-9.99",
                "-3.37",
                "2.53 2.52 5.61 3.370 3.370 3 2 3 2",
                "9.99",
                "3.37",
                "-9.99",
                "3.37",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE226"))
    }

    /** EVAL(H) into a qualified field of a data structure of a division by zero: the same error. */
    @Test
    fun evalHalfAdjustIntoQualifiedFieldByZero() = assertSameError("runtime/NATIVE227")

    /**
     * Runs [programName] on the old and on the native runtime with data area callbacks that number the reads, and
     * checks the output and the writes; [native] runs it again to check that no statement goes to the old runtime.
     */
    private fun assertSameDataAreas(
        programName: String,
        expected: List<String>,
        writes: List<String>,
        native: Boolean,
    ) {
        val written = mutableListOf<String>()
        var reads = 0
        val callbacks = { configuration: Configuration ->
            written.clear()
            reads = 0
            configuration.jarikoCallback.readDataArea = { name, _ -> "R${++reads}:$name" }
            configuration.jarikoCallback.writeDataArea = { name, value -> written += "$name=${value.trim()}" }
        }
        for (on in listOf(false, true)) {
            assertEquals(expected, outputWithNativeRuntime(programName, on, configure = callbacks), "native runtime $on")
            assertEquals(writes, written, "native runtime $on")
        }
        if (native) assertEquals(emptyList(), delegatedStatements(programName, callbacks))
    }

    /** IN and OUT in a procedure, in a loop, an IN failing on its LO indicator included; none delegated. */
    @Test
    fun dataAreasInProcedures() =
        assertSameDataAreas(
            "runtime/NATIVE166",
            listOf("R1:AREA1,1;R2:AREA1,1;R3:AREA1,1;", "W3"),
            listOf("AREA1=W1", "AREA1=W2", "AREA1=W3"),
            native = true,
        )

    /** IN and OUT in a procedure of a local named as the variable of the data area: left to the old runtime. */
    @Test
    fun dataAreaNameOfALocal() =
        assertSameDataAreas(
            "runtime/NATIVE167",
            listOf("R1:AR,R2:AR,", "PROGRAM"),
            listOf("AREA1=L1", "AREA1=L2"),
            native = false,
        )

    /**
     * EVAL into numbers the old runtime holds of an increment (`X = X + n`, `X += n`) and of a division that is the
     * whole expression (EVAL(H) included): the same output, and only the statement kept on the old runtime delegated.
     */
    @Test
    fun incrementAndDivisionIntoNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE168", "%SQRT") {
            assertSameOutput("runtime/NATIVE168", listOf("3.00,12,3,.925,6.67", "13.59,8,6,.925,6.67"))
            assertEquals(listOf("EvalStmt at line 43"), delegatedStatements("runtime/NATIVE168"))
        }

    /** `P = P + 1` into a number the old runtime holds, until it has too many digits: the same error on both runtimes. */
    @Test
    fun incrementBeyondTheDigitsOfANumberTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE169", "%SQRT") { assertSameError("runtime/NATIVE169") }

    /** A division by zero into a number the old runtime holds: the same error on both runtimes. */
    @Test
    fun divisionByZeroIntoANumberTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE170", "%SQRT") { assertSameError("runtime/NATIVE170") }

    /**
     * %EDITW of an array element, sums, a difference, a product, a negation and a literal, edited with the decimals of
     * the precision IBM i gives them, in the main program and in a procedure; none delegated.
     */
    @Test
    fun editwOfExpressions() {
        assertSameOutput(
            "runtime/NATIVE171",
            listOf(
                "[   1,25][   1.235,81][  11,75][ 1233,31 ][ 370368][ 123456][  0][ 42]",
                "[   2,50][   1.232,06][   8,00][ 1237,06 ][ 370368][ 123456][  1][ 42]",
                "[    ,00][   1.234,56][  10,50][ 1234,56 ][ 370368][ 123456][  2][ 42]",
                "[   5,50][   8,00][  10,50]",
            ),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE171"))
    }

    /**
     * %EDITC of an array element, sums, a difference, a product, a negation and %ABS with several edit codes, and Y
     * of a variable, edited with the precision IBM i gives them, in the main program and in a procedure; none
     * delegated.
     */
    @Test
    fun editcOfExpressions() {
        assertSameOutput(
            "runtime/NATIVE172",
            listOf(
                "[  1.25][  1,235.81 ][   11.75][00123331][  370368][ 1,234.56][  1.25][    ]",
                "[  2.50][  1,232.06 ][    8.00][00123706][  370368][ 1,234.56][  2.50][   1]",
                "[   .00][  1,234.56 ][   10.50][00123456][  370368][ 1,234.56][      ][   2]",
                "[18/12/26]",
                "[             5.50][             8.00][            10.50]",
            ),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE172"))
    }

    /**
     * %EDITC and %EDITW with an edit code or an edit word that is not a literal (array elements, variables, a varying
     * string, locals of a procedure), in the main program and in a procedure; none delegated.
     */
    @Test
    fun editCodeAndEditWordNotLiteral() {
        assertSameOutput(
            "runtime/NATIVE173",
            listOf(
                "[ 1,234.56][ 98.70][181,226]",
                "[ 1,234.56 ][ 98.70-][181,226 ]",
                "[ 1234.56][ 98.70][181226]",
                "[ 12/34/56][ 9/87/0][18/12/26]",
                "[   1.233,56][  98,70-][ 987,0]",
                "[  1.232,56 ][  98,70-][ 987,0]",
                "[  2.50-][    ,50 ][  5.00-][   2,00-][  7.50-][   4,50-]",
            ),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE173"))
    }

    /** %EDITC with an unknown edit code read from a variable: the same error on both runtimes. */
    @Test
    fun unknownEditCodeNotLiteral() = assertSameError("runtime/NATIVE174")

    /**
     * %CHAR of sums, differences, products and negations (of decimals, negative values, decimal literals, a field of a
     * data structure, %LEN), written with the decimals of the value the old runtime computes, in the main program and
     * in a procedure; none delegated.
     */
    @Test
    fun charOfExpressions() {
        assertSameOutput(
            "runtime/NATIVE175",
            listOf(
                "[-4.50][2.625][-17.50][-2.50][-.31250][.375][0][.00][19.5]",
                "[-11.50][2.625][-17.50][-2.50][-.31250][.875][1][.00][18.5]",
                "[-18.50][2.625][-17.50][-2.50][-.31250][1.375][2][.00][17.5]",
                "[7][-10.50]",
                "[-3.75][-7.50][-11.25]",
            ),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE175"))
    }

    /** %CHAR of sums, differences, products and negations of array elements: each element with the scale of its value. */
    @Test
    fun charOfExpressionsWithElements() {
        assertSameOutput(
            "runtime/NATIVE176",
            listOf(
                "[4.000][-10.500][-1.500][8.500][33][-6][1][9.5]",
                "[2.375][.000][.125][15.500][33][1][1][19.0]",
                "[2.500][60.000][.000][22.500][33][121][1][28.5]",
            ),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE176"))
    }

    /** %CHAR of a sum with an element beyond its array: the same error on both runtimes. */
    @Test
    fun charOfExpressionWithElementOutOfRange() = assertSameError("runtime/NATIVE177")

    /**
     * EVAL into numbers the old runtime holds with `+=`, `-=` and `*=` of anything but an integer literal, and with `=`
     * of an expression reading such numbers, decimals and negative values included: the same output, and only the
     * statement kept on the old runtime delegated.
     */
    @Test
    fun compoundAssignmentsIntoNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE178", "%SQRT") {
            assertSameOutput("runtime/NATIVE178", listOf("-5.68,-11,-11.562,33", "-3.56,-29,-11.657,43"))
            assertEquals(listOf("EvalStmt at line 40"), delegatedStatements("runtime/NATIVE178"))
        }

    /** `M *= 10` into a number the old runtime holds, until it has too many digits: the same error on both runtimes. */
    @Test
    fun productBeyondTheDigitsOfANumberTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE179", "%SQRT") { assertSameError("runtime/NATIVE179") }

    /**
     * %CHAR of divisions (alone, of array elements, inside a sum, of a division), decimals and negative values
     * included: a division alone written with at least 10 decimals, a sum with a division in it as the old runtime
     * renders its value; the same output and nothing delegated.
     */
    @Test
    fun charOfDivisions() {
        assertSameOutput(
            "runtime/NATIVE180",
            listOf(
                "[7.5000000000][-10.0000000000][.1250000000][-1.333333333333333333333333333333333][8.50][-5.0000000000]",
                "[3.7500000000][-5.0000000000][-1.0625000000][-1.333333333333333333333333333333333][4.75][-2.5000000000]",
                "[2.5000000000][-3.333333333333333333333333333333333][.7500000000][-1.333333333333333333333333333333333]" +
                    "[3.50][-1.666666666666666666666666666666666]",
            ),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE180"))
    }

    /** %CHAR of a division by zero: the same error on both runtimes. */
    @Test
    fun charOfDivisionByZero() = assertSameError("runtime/NATIVE181")

    /**
     * IF, SELECT/WHEN, IFxx with ANDxx, COMP, CABxx, DOWxx and DOU comparing numbers the old runtime holds (decimals and
     * negative values included, and = between a number with decimals and an integer, compared by value since issue
     * #895): the same output, and only the statement kept on the old runtime
     * delegated.
     */
    @Test
    fun conditionsOnNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE182", "%SQRT") {
            assertSameOutput("runtime/NATIVE182", listOf("1:ADFGL,11", "2:ADFL,11", "3:BCDEGLX,11"))
            assertEquals(listOf("EvalStmt at line 84"), delegatedStatements("runtime/NATIVE182"))
        }

    /**
     * DO limits (with and without an index), indexes of array elements (read, assigned, in %CHAR) and values assigned
     * to array elements reading numbers the old runtime holds, decimals and negative values included, and a DO limited by a number with decimals the
     * native runtime holds: the old runtime reads them by their integer part. The same output, and only the statement
     * kept on the old runtime delegated.
     */
    @Test
    fun doLimitsAndIndexesOfNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE183", "%SQRT") {
            assertSameOutput("runtime/NATIVE183", listOf("1:5,S1 S2 DD,S3 S2 ,2.50,5.00,6.25", "2:4,S1 S2 S3 DD,S4 S3 ,3.75,10.00,8.00"))
            assertEquals(listOf("EvalStmt at line 65"), delegatedStatements("runtime/NATIVE183"))
        }

    /** An array index reading a number the old runtime holds, out of the array: the same error. */
    @Test
    fun indexOfANumberTheOldRuntimeHoldsOutOfTheArray() =
        keepingOnTheOldRuntime("runtime/NATIVE184", "%SQRT") {
            assertSameError("runtime/NATIVE184")
        }

    /**
     * DO loops whose index is a number the old runtime holds (an integer and one with decimals), from starts reading
     * numbers it holds, decimals and negative values included, with ITER and LEAVE: the same output, and only the
     * statement kept on the old runtime delegated.
     */
    @Test
    fun doIndexOfANumberTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE185", "%SQRT") {
            assertSameOutput(
                "runtime/NATIVE185",
                listOf("1:S2 S4 S5 =6,S3 ,S4 ,4,S3 ,S4 =5/S2 /S3 /S4", "2:S2 S4 S5 =6,S4 ,1,S4 =5/S1 /S2 /S3 /S4"),
            )
            assertEquals(listOf("EvalStmt at line 76"), delegatedStatements("runtime/NATIVE185"))
        }

    /** A DO whose index is a number the old runtime holds, growing beyond its digits: the same error. */
    @Test
    fun doIndexOfANumberTheOldRuntimeHoldsBeyondItsDigits() =
        keepingOnTheOldRuntime("runtime/NATIVE186", "%SQRT") {
            assertSameError("runtime/NATIVE186")
        }

    /** A DO whose index is a number the old runtime holds, from a start it cannot hold: the same error. */
    @Test
    fun doIndexOfANumberTheOldRuntimeHoldsFromTooBigAStart() =
        keepingOnTheOldRuntime("runtime/NATIVE187", "%SQRT") {
            assertSameError("runtime/NATIVE187")
        }

    /**
     * ADD, SUB, Z-ADD and Z-SUB into and from numbers the old runtime holds (with decimals, negative, an integer, one
     * losing its high-order digits), and from them into a number held natively and a field of a data structure: the
     * same output, and only the statement kept on the old runtime delegated.
     */
    @Test
    fun fixedArithmeticOfNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE188", "%SQRT") {
            assertSameOutput(
                "runtime/NATIVE188",
                listOf("1:2.25 -2 -23.456 999 .50 .25 -998.50", "2:1.75 -1 -23.456 3 1.50 .75 -1.50"),
            )
            assertEquals(listOf("EvalStmt at line 55"), delegatedStatements("runtime/NATIVE188"))
        }

    /** ADD into an integer the old runtime holds, beyond what it holds: the same error. */
    @Test
    fun addIntoAnIntegerTheOldRuntimeHoldsBeyondItsDigits() =
        keepingOnTheOldRuntime("runtime/NATIVE189", "%SQRT") {
            assertSameError("runtime/NATIVE189")
        }

    /**
     * MULT and DIV into and from numbers the old runtime holds (with decimals, negative, an integer, one losing its
     * high-order digits, with (H)), and from them into numbers held natively (with MVR) and a field of a data
     * structure: the same output, and only the statement kept on the old runtime delegated.
     */
    @Test
    fun multAndDivOfNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE190", "%SQRT") {
            assertSameOutput(
                "runtime/NATIVE190",
                listOf("1:-5.63 7.50 985 -6.667 8.44 1.876 .00 4.50", "2:8.45 -11.26 955 2.222 -12.67 -2.816 .00 4.50"),
            )
            assertEquals(listOf("EvalStmt at line 61"), delegatedStatements("runtime/NATIVE190"))
        }

    /** DIV by zero into a number the old runtime holds, natively. */
    @Test
    fun divByZeroIntoANumberTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE191", "%SQRT") {
            assertDivByZero("runtime/NATIVE191")
        }

    /**
     * MOVE and MOVEL into and from numbers and strings the old runtime holds (from a negative number with decimals, an
     * integer, a literal, with (P)), from numbers and strings held natively and into a field of a data structure: the
     * same output, and only the statement kept on the old runtime delegated.
     */
    @Test
    fun moveOfDataTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE192", "%SQRT") {
            assertSameOutput(
                "runtime/NATIVE192",
                listOf("1:10.17 -1234 000123MHIJ    ab 000123 -1234", "2:20.27 1017 0001017HIJ    ab 000101 1017"),
            )
            assertEquals(listOf("EvalStmt at line 49"), delegatedStatements("runtime/NATIVE192"))
        }

    /**
     * MOVE and MOVEL into numbers and strings the native runtime holds, from a negative number with decimals, digits in
     * a string, a number the old runtime holds (with (P)) and a literal into a varying string: the same output, and
     * only the statement kept on the old runtime delegated.
     */
    @Test
    fun moveIntoDataTheNativeRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE194", "%SQRT") {
            assertSameOutput(
                "runtime/NATIVE194",
                listOf("1:-1234 000123MHIJ 345678 3.21 XYcd 12300321", "2:-11284 001128MHIJ 300321 4.21 XYcd 12300421"),
            )
            assertEquals(listOf("EvalStmt at line 46"), delegatedStatements("runtime/NATIVE194"))
        }

    /** MOVE of `A.`, whose point gives no digit, into a number the native runtime holds: the same error. */
    @Test
    fun moveOfLettersIntoANumberTheNativeRuntimeHolds() = assertSameError("runtime/NATIVE195")

    /** MOVE of `A.`, whose point gives no digit, into a number the old runtime holds: the same error. */
    @Test
    fun moveOfLettersIntoANumberTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE193", "%SQRT") {
            assertSameError("runtime/NATIVE193")
        }

    /**
     * DIV with MVR into numbers the old runtime holds (quotient, remainder or both, with decimals, negative) and DIV
     * into fields of a data structure (with (H), with MVR into a field): the same output, and only the statement kept
     * on the old runtime delegated.
     */
    @Test
    fun divWithMvrIntoNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE196", "%SQRT") {
            assertSameOutput(
                "runtime/NATIVE196",
                listOf("1:-5.8 .10 4.37 .02 .10 -5.83 .01", "-2.91", "2:7.0 -.25 -5.31 -.01 -.25 7.08 -.01", "3.54"),
            )
            assertEquals(listOf("EvalStmt at line 54"), delegatedStatements("runtime/NATIVE196"))
        }

    /** DIV with MVR whose quotient does not fit its target, a number the old runtime holds: the same error. */
    @Test
    fun divWithMvrTooLongForTheOldRuntime() =
        keepingOnTheOldRuntime("runtime/NATIVE197", "%SQRT") {
            assertSameError("runtime/NATIVE197")
        }

    /**
     * MOVE and MOVEL into locals of a native procedure, in a loop: of numbers with decimals (negative too), of a number
     * of the program, of digits in a string, of literals, with (P); into numbers, strings and a varying string.
     */
    @Test
    fun moveIntoLocalsOfNativeProcedures() {
        assertSameOutput(
            "runtime/NATIVE198",
            listOf(
                "567 -123.4 0000567HIJ .09 1234123M XYcd 5.42 1234.111 /" +
                    "-9508 -123.4 000950QHIJ .01 1234123M XYcd 95.42 1234.111 /",
            ),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE198"))
    }

    /** MOVE of letters into a numeric local of a native procedure: the same error. */
    @Test
    fun moveOfLettersIntoLocalOfNativeProcedure() = assertSameError("runtime/NATIVE199")

    /**
     * MOVE and MOVEL inside a native procedure into numbers and strings of the program, of the sources [compileFieldMove]
     * reads: the same values, and the call runs natively.
     */
    @Test
    fun moveIntoProgramVariablesInNativeProcedures() {
        assertSameOutput(
            "runtime/NATIVE200",
            listOf(
                "567 -123.4 0000567HIJ .09 1234123M 5.42 1234.111 /" +
                    "-9508 -123.4 000950QHIJ .01 1234123M 95.42 1234.111 /",
                "-9508 -123.4 000950QHIJ .01 1234123M -5.08 1234.111",
            ),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE200"))
    }

    /** MOVE of `A.`, whose point gives no digit, into a number of the program inside a native procedure: the same error. */
    @Test
    fun moveOfLettersIntoProgramNumberInProcedure() = assertSameError("runtime/NATIVE201")

    /**
     * MOVE and MOVEL in a procedure called by a procedure with locals of the same names: into the variables of the
     * program, as in the old runtime (the locals of the caller unchanged).
     */
    @Test
    fun moveInCalledProcedureIntoProgramVariables() {
        assertSameOutput(
            "runtime/NATIVE202",
            listOf(".07 000015}H | 320.07 0032198H | 5.55 LOCAL", "320.07 0032198H"),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE202"))
    }

    /**
     * EVAL into elements of string arrays (fixed-length and varying) whose index reads numbers the old runtime holds
     * (decimals and negative values included) or has decimals, in the main program and in a procedure: the old runtime
     * reads the integer part. The same output, and only the statement kept on the old runtime delegated.
     */
    @Test
    fun stringElementEvalWithIndexOfOldNumbers() =
        keepingOnTheOldRuntime("runtime/NATIVE203", "%SQRT") {
            assertSameOutput(
                "runtime/NATIVE203",
                listOf(
                    "1:DDDD/,N1  /,P1  /LONGER,    /,I1  /Q1,L7.4/,    /L7.49,    /,",
                    "2:DDDD/,N1  /Q2,N2  /LONGER,P2  /LONGER,I1  /Q1,I2  /,L8.4/L7.49,    /L8.49,",
                ),
            )
            assertEquals(listOf("EvalStmt at line 53"), delegatedStatements("runtime/NATIVE203"))
        }

    /** EVAL into an element of a string array whose index reads a number the old runtime holds, out of the array. */
    @Test
    fun stringElementEvalWithIndexOfOldNumberOutOfTheArray() =
        keepingOnTheOldRuntime("runtime/NATIVE204", "%SQRT") {
            assertSameError("runtime/NATIVE204")
        }

    /**
     * MOVE and MOVEL inside a procedure, called by one with locals of the same names, into and from numbers and strings
     * of the program the old runtime holds (negative with decimals, literals, (P)): the same output, the locals of the
     * caller unchanged, and only the statement kept on the old runtime delegated (the calls run natively).
     */
    @Test
    fun moveInProceduresOfDataTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE205", "%SQRT") {
            assertSameOutput(
                "runtime/NATIVE205",
                listOf(
                    "000123M   ab 10.17 | 5.55 LOCAL",
                    "10.17 -1234 000123MHIJ    ab",
                    "0001017   ab 20.27 | 5.55 LOCAL",
                    "20.27 1017 0001017HIJ    ab",
                ),
            )
            assertEquals(listOf("EvalStmt at line 39"), delegatedStatements("runtime/NATIVE205"))
        }

    /** MOVE inside a procedure of `A.` from a string into a number of the program, both held by the old runtime: the same error. */
    @Test
    fun moveInProcedureOfLettersIntoANumberTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE206", "%SQRT") {
            assertSameError("runtime/NATIVE206")
        }

    /**
     * EVAL, %CHAR, IF and DSPLY inside procedures reading and assigning numbers and strings of the program that the old
     * runtime holds, a procedure with locals of the same names calling the one that names them (issue #923).
     */
    @Test
    fun evalInProceduresOfDataTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE207", "%SQRT") {
            assertSameOutput(
                "runtime/NATIVE207",
                listOf(
                    "8.18-",
                    "-8.18 20 NEG-8.18  |NEG-8.18-20 | 5.55 LOCAL",
                    "-8.18 20 NEG-8.18  |NEG-8.18-20",
                    "3.14",
                    "3.14 23 POS23     |POS23-23 | 5.55 LOCAL",
                    "3.14 23 POS23     |POS23-23",
                ),
            )
            assertEquals(listOf("EvalStmt at line 35"), delegatedStatements("runtime/NATIVE207"))
        }

    /** EVAL inside a procedure into a number of the program the old runtime holds, of a value too large for it. */
    @Test
    fun evalInProcedureOfATooLargeNumberTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE208", "%SQRT") {
            assertSameError("runtime/NATIVE208")
        }

    /**
     * DO with an index, ADD, SUB, Z-ADD, Z-SUB, MULT and DIV inside procedures into numbers of the program that the old
     * runtime holds, a procedure with locals of the same names calling the one that names them (issue #923), in an
     * expression (both native) and by CALLP (native too; with the hook the caller runs on the old runtime, compiled
     * alone with the procedure inside). The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun fixedArithmeticInProceduresOfNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE209", "%SQRT") {
            // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
            keepingCallPInProceduresOnTheOldRuntime {
                assertSameOutput(
                    "runtime/NATIVE209",
                    listOf(
                        "4 5.55 7 1.500 2.25",
                        "2.24 4 -1.968 .32 -.976",
                        "-6.66 -8 -2.500 -1.25 -.500",
                        "2.24 4 -1.968 .32 -.976",
                        "4 5.55 7 1.500 2.25",
                        "9.24 4 -8.117 1.32 -4.025",
                        "-6.66 -8 -2.500 -1.25 -.500",
                        "9.24 4 -8.117 1.32 -4.025",
                    ),
                )
                assertEquals(listOf("CallPStmt at line 45", "EvalStmt at line 48"), delegatedStatements("runtime/NATIVE209"))
            }
            // Natively since a CALLP inside a procedure is native
            assertSameOutput(
                "runtime/NATIVE209",
                listOf(
                    "4 5.55 7 1.500 2.25",
                    "2.24 4 -1.968 .32 -.976",
                    "-6.66 -8 -2.500 -1.25 -.500",
                    "2.24 4 -1.968 .32 -.976",
                    "4 5.55 7 1.500 2.25",
                    "9.24 4 -8.117 1.32 -4.025",
                    "-6.66 -8 -2.500 -1.25 -.500",
                    "9.24 4 -8.117 1.32 -4.025",
                ),
            )
            assertEquals(listOf("EvalStmt at line 48"), delegatedStatements("runtime/NATIVE209"))
        }

    /** ADD inside a procedure into an integer of the program the old runtime holds, of a result too large for it. */
    @Test
    fun addInProcedureTooLargeForAnIntegerTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE210", "%SQRT") {
            assertSameError("runtime/NATIVE210")
        }

    /**
     * DIV and MVR inside procedures, of results not known in advance to fit (a variable divisor, (H), MVR), into
     * numbers of the program the native runtime holds, into one the old runtime holds and into locals; a procedure with
     * locals of the same names calling the one that names them (issue #923), in an expression and by CALLP. The test
     * also runs it keeping CALLP inside procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the
     * hook"), so that the old runtime calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun divAndMvrInProcedures() =
        keepingOnTheOldRuntime("runtime/NATIVE211", "%SQRT") {
            // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
            keepingCallPInProceduresOnTheOldRuntime {
                assertSameOutput(
                    "runtime/NATIVE211",
                    listOf(
                        "-3 -2.34 -4 | 1.11 2.22 3.333 4.4",
                        "-12.34 -3.08 -.02 -3.1 -.340",
                        "-5.55 -6.66 -7.777 -8.8",
                        "-12.34 -3.08 -.02 -3.1 -.340",
                        "-8 .70 10 | 1.11 2.22 3.333 4.4",
                        "25.70 -8.56 .02 -8.6 1.700",
                        "-5.55 -6.66 -7.777 -8.8",
                        "25.70 -8.56 .02 -8.6 1.700",
                    ),
                )
                assertEquals(listOf("CallPStmt at line 43", "EvalStmt at line 46"), delegatedStatements("runtime/NATIVE211"))
            }
            // Natively since a CALLP inside a procedure is native
            assertSameOutput(
                "runtime/NATIVE211",
                listOf(
                    "-3 -2.34 -4 | 1.11 2.22 3.333 4.4",
                    "-12.34 -3.08 -.02 -3.1 -.340",
                    "-5.55 -6.66 -7.777 -8.8",
                    "-12.34 -3.08 -.02 -3.1 -.340",
                    "-8 .70 10 | 1.11 2.22 3.333 4.4",
                    "25.70 -8.56 .02 -8.6 1.700",
                    "-5.55 -6.66 -7.777 -8.8",
                    "25.70 -8.56 .02 -8.6 1.700",
                ),
            )
            assertEquals(listOf("EvalStmt at line 46"), delegatedStatements("runtime/NATIVE211"))
        }

    /** DIV inside a procedure into a local integer, of a quotient that has its digits but not its byte range. */
    @Test
    fun divInProcedureTooLargeForAnInteger() = assertSameError("runtime/NATIVE212")

    /**
     * %CHAR of sums, differences, products, negations and divisions of numbers of the program that the old runtime
     * holds, in the main program and inside procedures, a procedure with locals of the same names calling the one that
     * names them (issue #923), in an expression (both native) and by CALLP (native too). The test also runs it keeping
     * CALLP inside procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old
     * runtime calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun charOfExpressionsOfNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE213", "%SQRT") {
            // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
            keepingCallPInProceduresOnTheOldRuntime {
                assertSameOutput(
                    "runtime/NATIVE213",
                    listOf(
                        "-29.34 -18.51000 12.34 -20 -3.0850000000 290 -12.09 .000",
                        "-29.34 -18.51000 17 .5000000000 .00",
                        "5.55 7 -16",
                        "-29.34 -18.51000 17 .5000000000 .00",
                        "-6.66 -8",
                        "29.59 -6.29500 -12.59 14 3.1475000000 290 12.84 .000",
                        "29.59 -6.29500 -17 -.1666666666666666666666666666666667 .00",
                        "5.55 7 18",
                        "29.59 -6.29500 -17 -.1666666666666666666666666666666667 .00",
                        "-6.66 -8",
                    ),
                )
                assertEquals(listOf("CallPStmt at line 44", "EvalStmt at line 49"), delegatedStatements("runtime/NATIVE213"))
            }
            // Natively since a CALLP inside a procedure is native
            assertSameOutput(
                "runtime/NATIVE213",
                listOf(
                    "-29.34 -18.51000 12.34 -20 -3.0850000000 290 -12.09 .000",
                    "-29.34 -18.51000 17 .5000000000 .00",
                    "5.55 7 -16",
                    "-29.34 -18.51000 17 .5000000000 .00",
                    "-6.66 -8",
                    "29.59 -6.29500 -12.59 14 3.1475000000 290 12.84 .000",
                    "29.59 -6.29500 -17 -.1666666666666666666666666666666667 .00",
                    "5.55 7 18",
                    "29.59 -6.29500 -17 -.1666666666666666666666666666666667 .00",
                    "-6.66 -8",
                ),
            )
            assertEquals(listOf("EvalStmt at line 49"), delegatedStatements("runtime/NATIVE213"))
        }

    /**
     * EVAL into a number the native runtime holds (a variable of the main program, a local of a procedure) of sums,
     * differences, products and negations of numbers of the program the old runtime holds runs natively, with `+=`,
     * `-=`, `*=` and (H); a procedure reads the program's numbers, not the same-named locals of its caller, in an
     * expression or by CALLP from a procedure. The EVAL with %SQRT stays on the old runtime (and the CALLP of P3 with
     * the hook). The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun evalOfNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE214", "%SQRT") {
            // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
            keepingCallPInProceduresOnTheOldRuntime {
                assertSameOutput(
                    "runtime/NATIVE214",
                    listOf(
                        "-16 -1.5 12.3 -12.3 4.7 7.1",
                        "-16 -35.5 -23.1 -11.6",
                        "5.55 7 -16",
                        "-16 -35.5 -23.1 -11.6",
                        "-6.66 -8",
                        "18 -23.3 -12.5 12.6 -4.4 2.2",
                        "18 10.7 -1.8 2.7",
                        "5.55 7 18",
                        "18 10.7 -1.8 2.7",
                        "-6.66 -8",
                    ),
                )
                assertEquals(listOf("CallPStmt at line 51", "EvalStmt at line 56"), delegatedStatements("runtime/NATIVE214"))
            }
            // Natively since a CALLP inside a procedure is native
            assertSameOutput(
                "runtime/NATIVE214",
                listOf(
                    "-16 -1.5 12.3 -12.3 4.7 7.1",
                    "-16 -35.5 -23.1 -11.6",
                    "5.55 7 -16",
                    "-16 -35.5 -23.1 -11.6",
                    "-6.66 -8",
                    "18 -23.3 -12.5 12.6 -4.4 2.2",
                    "18 10.7 -1.8 2.7",
                    "5.55 7 18",
                    "18 10.7 -1.8 2.7",
                    "-6.66 -8",
                ),
            )
            assertEquals(listOf("EvalStmt at line 56"), delegatedStatements("runtime/NATIVE214"))
        }

    /**
     * RETURN in a procedure of numbers of the program the old runtime holds (a variable, a sum, a product, a negation)
     * runs natively; a procedure reads the program's numbers, not the same-named locals of its caller, also when called
     * from P3, which calls by CALLP. The EVAL with %SQRT stays on the old runtime (and the CALLP of P3 with the hook).
     * The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun returnOfNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE215", "%SQRT") {
            // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
            keepingCallPInProceduresOnTheOldRuntime {
                assertSameOutput(
                    "runtime/NATIVE215",
                    listOf(
                        "-16 18.51000 -17",
                        "5.55 7 -16 18.51000 -17",
                        "-6.66 -8 18.51000",
                        "18 -23.29500 17",
                        "5.55 7 18 -23.29500 17",
                        "-6.66 -8 -23.29500",
                    ),
                )
                assertEquals(listOf("CallPStmt at line 48", "EvalStmt at line 53"), delegatedStatements("runtime/NATIVE215"))
            }
            // Natively since a CALLP inside a procedure is native
            assertSameOutput(
                "runtime/NATIVE215",
                listOf(
                    "-16 18.51000 -17",
                    "5.55 7 -16 18.51000 -17",
                    "-6.66 -8 18.51000",
                    "18 -23.29500 17",
                    "5.55 7 18 -23.29500 17",
                    "-6.66 -8 -23.29500",
                ),
            )
            assertEquals(listOf("EvalStmt at line 53"), delegatedStatements("runtime/NATIVE215"))
        }

    /**
     * EVAL into numeric fields of a data structure (zoned and packed, with =, +=, -= and *=) of numbers of the program
     * the old runtime holds runs natively; a procedure reads the program's numbers, not the same-named locals of its
     * caller, also when called from P3, which calls by CALLP. The EVAL with %SQRT stays on the old runtime (and the
     * CALLP of P3 with the hook). The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun fieldEvalOfNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE216", "%SQRT") {
            // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
            keepingCallPInProceduresOnTheOldRuntime {
                assertSameOutput(
                    "runtime/NATIVE216",
                    listOf(
                        "-16 -1.51 18.510 -12 -26.19 35.510 -39.28 -53.265",
                        "-18 -35.51 -40.925 -17.75",
                        "5.55 7 -18",
                        "-18 -35.51 -28.585 -17.75",
                        "-6.66 -8",
                        "18 -23.29 6.295 12 1.89 -10.705 -.94 -5.352",
                        "16 10.70 -17.942 -16.05",
                        "5.55 7 16",
                        "16 10.70 -30.532 -16.05",
                        "-6.66 -8",
                    ),
                )
                assertEquals(listOf("CallPStmt at line 57", "EvalStmt at line 62"), delegatedStatements("runtime/NATIVE216"))
            }
            // Natively since a CALLP inside a procedure is native
            assertSameOutput(
                "runtime/NATIVE216",
                listOf(
                    "-16 -1.51 18.510 -12 -26.19 35.510 -39.28 -53.265",
                    "-18 -35.51 -40.925 -17.75",
                    "5.55 7 -18",
                    "-18 -35.51 -28.585 -17.75",
                    "-6.66 -8",
                    "18 -23.29 6.295 12 1.89 -10.705 -.94 -5.352",
                    "16 10.70 -17.942 -16.05",
                    "5.55 7 16",
                    "16 10.70 -30.532 -16.05",
                    "-6.66 -8",
                ),
            )
            assertEquals(listOf("EvalStmt at line 62"), delegatedStatements("runtime/NATIVE216"))
        }

    /**
     * %CHAR of the value of a call of a native procedure: the value its RETURN computed, with the decimals the old
     * runtime gives it (not those of the procedure). A procedure returning %ABS stays on the old runtime there. The
     * test also runs it keeping CALLP inside procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime:
     * "the hook"), so that the old runtime calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun charOfCalls() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE217",
                listOf(
                    "-24.18 -2 AB! 1.00",
                    "5.55 -24.68",
                    "5.55 -24.68",
                    "-6.66 -24.68",
                    "25.68 5 AB! 1.00",
                    "5.55 25.18",
                    "5.55 25.18",
                    "-6.66 25.18",
                    "12.30",
                ),
            )
            assertEquals(listOf("CallPStmt at line 42", "EvalStmt at line 49"), delegatedStatements("runtime/NATIVE217"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE217",
            listOf(
                "-24.18 -2 AB! 1.00",
                "5.55 -24.68",
                "5.55 -24.68",
                "-6.66 -24.68",
                "25.68 5 AB! 1.00",
                "5.55 25.18",
                "5.55 25.18",
                "-6.66 25.18",
                "12.30",
            ),
        )
        assertEquals(listOf("EvalStmt at line 49"), delegatedStatements("runtime/NATIVE217"))
    }

    /**
     * %CHAR of a sum, difference, product, negation or division with calls of native procedures among its operands:
     * computed on the values their RETURN computed, with the decimals the old runtime gives the result. A procedure
     * returning %ABS stays on the old runtime there. The test also runs it keeping CALLP inside procedures on the old
     * runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as
     * before CALLP inside procedures was native.
     */
    @Test
    fun charOfExpressionsWithCalls() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE228",
                listOf(
                    "-23.18 -4 24.18 -12.090",
                    "-26.18 -6.0450000000 -297.3812",
                    "-19.13 -2.468",
                    "-19.13 -2.468",
                    "-31.34 -2.468",
                    "26.68 10 -25.68 12.840",
                    "30.68 6.4200000000 -322.3112",
                    "30.73 2.518",
                    "30.73 2.518",
                    "18.52 2.518",
                    "13.30",
                ),
            )
            assertEquals(listOf("CallPStmt at line 47", "EvalStmt at line 54"), delegatedStatements("runtime/NATIVE228"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE228",
            listOf(
                "-23.18 -4 24.18 -12.090",
                "-26.18 -6.0450000000 -297.3812",
                "-19.13 -2.468",
                "-19.13 -2.468",
                "-31.34 -2.468",
                "26.68 10 -25.68 12.840",
                "30.68 6.4200000000 -322.3112",
                "30.73 2.518",
                "30.73 2.518",
                "18.52 2.518",
                "13.30",
            ),
        )
        assertEquals(listOf("EvalStmt at line 54"), delegatedStatements("runtime/NATIVE228"))
    }

    /**
     * EVAL X += A / B, -= and *= into a number, a field of a data structure, a qualified field and an integer: the
     * division is computed to 34 digits (issue #946), then added, subtracted or multiplied, the result rounded by (H).
     * The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun evalOperatorOfDivision() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE229",
                listOf(
                    "-1.86 -5.23 -1.86 2.68 -3.87",
                    "-1.442 .001 -.003 4 5",
                    "-1.442 1.925 -6.480 -3 -1",
                    "9.99",
                    "-7.24",
                    "-9.99",
                    "-10.61",
                    "-7.24 -3.87 -7.24 -10.45 -15.09",
                    "1.441 -.003 -.010 8 6",
                    "-5.035 -8.405 -28.324 2 0",
                    "9.99",
                    "-11.72",
                    "-9.99",
                    "-8.35",
                ),
            )
            assertEquals(listOf("CallPStmt at line 79"), delegatedStatements("runtime/NATIVE229"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE229",
            listOf(
                "-1.86 -5.23 -1.86 2.68 -3.87",
                "-1.442 .001 -.003 4 5",
                "-1.442 1.925 -6.480 -3 -1",
                "9.99",
                "-7.24",
                "-9.99",
                "-10.61",
                "-7.24 -3.87 -7.24 -10.45 -15.09",
                "1.441 -.003 -.010 8 6",
                "-5.035 -8.405 -28.324 2 0",
                "9.99",
                "-11.72",
                "-9.99",
                "-8.35",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE229"))
    }

    /** EVAL X += A / B, -= and *= into numbers the old runtime holds: the same output, as for numbers it does not hold. */
    @Test
    fun evalOperatorOfDivisionIntoNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE231", "%SQRT") {
            assertSameOutput("runtime/NATIVE231", listOf("-1.86 -5.23 -1.86 2.68 -3.87 4 5", "-.50 2.87 -.50 -.72 -1.04 8 6"))
            assertEquals(listOf("EvalStmt at line 39"), delegatedStatements("runtime/NATIVE231"))
        }

    /** EVAL X += A / B of a division by zero: the same error. */
    @Test
    fun evalOperatorOfDivisionByZero() = assertSameError("runtime/NATIVE230")

    /**
     * EVAL ARR(I) += x, -= x and *= x into numeric elements (of arrays and of an array field of a data structure) run
     * natively: the sum, difference or product truncated to the element, or rounded by (H); P2, called from P1 (native)
     * and from P3 (by CALLP), adds to the element at the I of the program, not at the local I of its caller. The test
     * also runs it keeping CALLP inside procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the
     * hook"), so that the old runtime calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun evalOperatorsIntoArrayElements() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE233",
                listOf(
                    "-10.15 16.89 3.38 -3.38 -10 0 11.2 0",
                    "18.89 -3.38",
                    "-10.15 87.15 -5.63 .01 -10 10 -22.4 5.6",
                    "89.15 .01",
                ),
            )
            assertEquals(listOf("CallPStmt at line 60"), delegatedStatements("runtime/NATIVE233"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE233",
            listOf(
                "-10.15 16.89 3.38 -3.38 -10 0 11.2 0",
                "18.89 -3.38",
                "-10.15 87.15 -5.63 .01 -10 10 -22.4 5.6",
                "89.15 .01",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE233"))
    }

    /** EVAL ARR(I) += x with I out of the array: the same error, raised by the read of the element. */
    @Test
    fun evalOperatorIntoElementOutOfRange() = assertSameError("runtime/NATIVE234")

    /**
     * EVAL ARR(I) += x into elements of string arrays, fixed and varying, natively (also from P3, by CALLP). The test
     * also runs it keeping CALLP inside procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the
     * hook"), so that the old runtime calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun evalPlusIntoStringElements() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE235",
                listOf(
                    "[AB   ][     ][     ][ABC][X  Z ][ABC][X   ][    ]",
                    "[AB !!]",
                    "[AB   ][     ][     ][ABC][X  Z ][AB !!][X   ][    ]",
                    "[AB !!]",
                    "[ABCD ]",
                ),
            )
            assertEquals(listOf("CallPStmt at line 56"), delegatedStatements("runtime/NATIVE235"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE235",
            listOf(
                "[AB   ][     ][     ][ABC][X  Z ][ABC][X   ][    ]",
                "[AB !!]",
                "[AB   ][     ][     ][ABC][X  Z ][AB !!][X   ][    ]",
                "[AB !!]",
                "[ABCD ]",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE235"))
    }

    /** EVAL ARR(I) += 'x' with I out of the string array: the same error, raised by the read of the element. */
    @Test
    fun evalPlusIntoStringElementOutOfRange() = assertSameError("runtime/NATIVE236")

    /**
     * EVAL ARR(I) += x into string elements where x calls procedures, natively (the element read before the calls),
     * also from a procedure whose caller has a local I; a call that changes I stays on the old runtime. The test also
     * runs it keeping CALLP inside procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"),
     * so that the old runtime calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun evalPlusWithCallsIntoStringElements() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE243",
                listOf(
                    "[     ][     ][     ][A y2z][y4z][y6z]",
                    "6",
                    "[     ][     ][     ][A y2z][A y2z][y6z]",
                    "[     ][     ][     ][A y2z][q7q8q][y6z]",
                ),
            )
            assertEquals(listOf("EvalStmt at line 51", "CallPStmt at line 58"), delegatedStatements("runtime/NATIVE243"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE243",
            listOf(
                "[     ][     ][     ][A y2z][y4z][y6z]",
                "6",
                "[     ][     ][     ][A y2z][A y2z][y6z]",
                "[     ][     ][     ][A y2z][q7q8q][y6z]",
            ),
        )
        assertEquals(listOf("EvalStmt at line 51"), delegatedStatements("runtime/NATIVE243"))
    }

    /** EVAL ARR(I) += x with I out of the string array and a call in x: the read fails before the call, natively too. */
    @Test
    fun evalPlusWithCallIntoStringElementOutOfRange() {
        assertSameOutput("runtime/NATIVE244", listOf("x1", "1"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE244"))
    }

    /**
     * EVAL ARR(I) += x, -= x and *= x into numeric elements where x calls procedures, natively, also from a procedure
     * whose caller has a local of the name of the index (P3 calls by CALLP); `+=` of a division with a call computes
     * the division to 34 digits (issue #946), natively too. The test also runs it keeping CALLP inside procedures on
     * the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the
     * procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun evalOpAssignWithCallsIntoNumberElements() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE245",
                listOf(
                    "6.75-",
                    "16",
                    "10.75-",
                    "57",
                    "14.75-",
                    "98",
                    "12",
                    "6.75-",
                    "16",
                    "10.75-",
                    "17",
                    "14.75-",
                    "98",
                    "6.75-",
                    "16",
                    "43.50",
                    "17",
                    "14.75-",
                    "98",
                ),
            )
            assertEquals(listOf("EvalStmt at line 52", "CallPStmt at line 59"), delegatedStatements("runtime/NATIVE245"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE245",
            listOf(
                "6.75-",
                "16",
                "10.75-",
                "57",
                "14.75-",
                "98",
                "12",
                "6.75-",
                "16",
                "10.75-",
                "17",
                "14.75-",
                "98",
                "6.75-",
                "16",
                "43.50",
                "17",
                "14.75-",
                "98",
            ),
        )
        assertEquals(listOf("EvalStmt at line 52"), delegatedStatements("runtime/NATIVE245"))
    }

    /** EVAL ARR(I) -= x with I out of the numeric array and a call in x: the read fails before the call, natively too. */
    @Test
    fun evalOpAssignWithCallIntoNumberElementOutOfRange() {
        assertSameOutput("runtime/NATIVE246", listOf("2.25-", "1"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE246"))
    }

    /**
     * EVAL X += x, -= x, *= x and /= x with a division and a procedure call in x, into variables, data structure fields
     * and array elements, natively, also from a procedure whose caller has locals of the same names (P3 calls by
     * CALLP); a division before the call stays on the old runtime. The test also runs it keeping CALLP inside
     * procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime
     * calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun evalOpAssignDivisionsWithCalls() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE247",
                listOf(
                    "-2.05 10.458 .28 11.728 -2.85 .76 .30 4.55 10",
                    "20.394 -12.18 14",
                    "8.66 -35.486 .31 -213.727 -15.58 -21.34 -11.08 1.08 24",
                    "-195.726 -34.24 28",
                    "30.64",
                ),
            )
            assertEquals(listOf("CallPStmt at line 79", "EvalStmt at line 87"), delegatedStatements("runtime/NATIVE247"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE247",
            listOf(
                "-2.05 10.458 .28 11.728 -2.85 .76 .30 4.55 10",
                "20.394 -12.18 14",
                "8.66 -35.486 .31 -213.727 -15.58 -21.34 -11.08 1.08 24",
                "-195.726 -34.24 28",
                "30.64",
            ),
        )
        assertEquals(listOf("EvalStmt at line 87"), delegatedStatements("runtime/NATIVE247"))
    }

    /**
     * EVAL X op= x with a division and a procedure call in x, failing: an element out of the array before the call, a
     * division by zero after it, and before it (on the old runtime).
     */
    @Test
    fun evalOpAssignDivisionsWithCallsErrors() {
        assertSameOutput("runtime/NATIVE248", listOf("1.87-", "1", "2", "1.50-", "2"))
        assertEquals(listOf("EvalStmt at line 46"), delegatedStatements("runtime/NATIVE248"))
    }

    /**
     * Values that call procedures and read an element out of the array, or divide by zero, before a call (EVAL into
     * variables and elements, IF, DOW, RETURN): the old runtime fails before the call, so these statements stay on the
     * old runtime; inside the arguments of the call, or after it, they run natively.
     */
    @Test
    fun failuresBeforeCallsInValues() {
        assertSameOutput("runtime/NATIVE249", listOf("0", "0", "0", "0", "0", "0", "0", "0", "1", "5.00", "2"))
        // Line 75 calls DIVR, a procedure with MONITOR, which runs on the old runtime
        assertEquals(
            listOf(
                "EvalStmt at line 35",
                "EvalStmt at line 41",
                "EvalStmt at line 47",
                "EvalStmt at line 53",
                "IfStmt at line 59",
                "DowStmt at line 67",
                "EvalStmt at line 75",
            ),
            delegatedStatements("runtime/NATIVE249"),
        )
    }

    /**
     * %LEN of numeric array elements and expressions: the digits of the result (issue #926), natively, after computing
     * the value, so an index out of the array fails as in the old runtime; also in a procedure reading program data
     * whose callers have locals of the same name (RP calls LENP by CALLP). The test also runs it keeping CALLP inside
     * procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime
     * calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun lenOfNumericExpressions() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE250",
                listOf("7 3 12 8 8 6 4 9", "7 3 12 8 8 6 4 10", "7 3 12 8 8 6 4 11", "ERR", "ERR", "8", "8", "8"),
            )
            // RP has a CALLP, so it runs on the old runtime
            assertEquals(listOf("CallPStmt at line 79"), delegatedStatements("runtime/NATIVE250"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE250",
            listOf("7 3 12 8 8 6 4 9", "7 3 12 8 8 6 4 10", "7 3 12 8 8 6 4 11", "ERR", "ERR", "8", "8", "8"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE250"))
    }

    /**
     * %LEN of %ABS of a variable, an element or an expression (the digits of its operand, issue #926), natively; an
     * element out of the array fails as in the old runtime; from a procedure, also with callers that have a local of
     * the same name as the program index (RP calls by CALLP). The test also runs it keeping CALLP inside procedures on
     * the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the
     * procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun lenOfAbsoluteValues() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE258",
                listOf("5 7 3 12 8 4 6", "5 7 3 12 8 4 7", "5 7 3 12 8 4 8", "ERR", "7", "7", "7"),
            )
            // RP has a CALLP, so it runs on the old runtime
            assertEquals(listOf("CallPStmt at line 72"), delegatedStatements("runtime/NATIVE258"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE258",
            listOf("5 7 3 12 8 4 6", "5 7 3 12 8 4 7", "5 7 3 12 8 4 8", "ERR", "7", "7", "7"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE258"))
    }

    /**
     * %ABS inside larger numeric expressions (%CHAR, %LEN, EVAL with a division, EVAL(H), EVAL op= into a whole array),
     * natively, computed on the decimal value as the old runtime computes it (issue #956), also in a procedure reading
     * variables of the program from callers with locals of the same names. The test also runs it keeping CALLP inside
     * procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime
     * calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun absoluteValuesInExpressions() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE259",
                listOf(
                    "1.25 7 10.09 -8.75 8 1.585 -3.22",
                    "1.25 7 9.09 -8.75 8 1.335 -3.55",
                    "1.25 7 8.09 -8.75 8 1.085 -3.89",
                    "123456789012345679",
                    ".66 .66",
                    "ERR",
                    "1.33 1.335 1.335",
                ),
            )
            // RP has a CALLP, so it runs on the old runtime
            assertEquals(listOf("CallPStmt at line 80"), delegatedStatements("runtime/NATIVE259"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE259",
            listOf(
                "1.25 7 10.09 -8.75 8 1.585 -3.22",
                "1.25 7 9.09 -8.75 8 1.335 -3.55",
                "1.25 7 8.09 -8.75 8 1.085 -3.89",
                "123456789012345679",
                ".66 .66",
                "ERR",
                "1.33 1.335 1.335",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE259"))
    }

    /**
     * A variable of the program passed to a procedure that reads or changes it (EVAL Y = P(X)): native when the native
     * runtime reads X at the same point of the calls as the old one (as an argument, or after the calls: CH(X) + X),
     * also nested, in IF and DOW conditions, recursive, from a procedure with a local of the same name and with
     * callbacks (calls made by the old runtime). X read before a call that changes it (X + CH(X), RD(X + CH(1))), X +=
     * of a call and string parameters stay on the old runtime; a CONST one and one by reference (given back after the
     * call) are native. The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun callsReachingTheirArguments() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE260",
                listOf(
                    "2 2 7 4 10 16 F 12 6",
                    "4 4 10 5 13 20 T 14 7",
                    "6 6 13 6 16 24 T 16 8",
                    "6 10 17",
                    "105",
                    "15 15 15 16 8 ABAB",
                    "58",
                ),
            )
            assertEquals(
                listOf(
                    "EvalStmt at line 118",
                    "EvalStmt at line 120",
                    "EvalStmt at line 126",
                    "EvalStmt at line 127",
                    "CallPStmt at line 133",
                ),
                delegatedStatements("runtime/NATIVE260"),
            )

            // With callbacks the calls go through the old runtime (CallStep.runOnOldRuntime): same output, same calls
            fun withCallbacks(on: Boolean): List<String> {
                val calls = mutableListOf<String>()
                val output =
                    outputWithNativeRuntime("runtime/NATIVE260", on) { configuration ->
                        configuration.jarikoCallback.onEnterFunction = { name, params, _ -> calls += "> $name ${params.map { it.value }}" }
                        configuration.jarikoCallback.onExitFunction = { name, value -> calls += "< $name $value" }
                    }
                return output + calls
            }
            assertEquals(withCallbacks(on = false), withCallbacks(on = true))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE260",
            listOf(
                "2 2 7 4 10 16 F 12 6",
                "4 4 10 5 13 20 T 14 7",
                "6 6 13 6 16 24 T 16 8",
                "6 10 17",
                "105",
                "15 15 15 16 8 ABAB",
                "58",
            ),
        )
        assertEquals(
            listOf("EvalStmt at line 118", "EvalStmt at line 120", "EvalStmt at line 126", "EvalStmt at line 127"),
            delegatedStatements("runtime/NATIVE260"),
        )
    }

    /**
     * CALLP of a procedure that reads or changes the number passed to it (by value, or by reference: the parameter
     * comes back only when it changed, over what the procedure wrote to the variable; the same variable passed twice),
     * natively, as a field by reference over storage the procedure writes. A string the procedure reads stays on the old
     * runtime; a CALLP from a procedure with its own X (RP) is native. The test also runs it keeping CALLP inside
     * procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime
     * calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun callPReachingItsArguments() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput("runtime/NATIVE262", listOf("10 11 111 211 211 212 222", "114", "ABAB         214", "51 322"))
            assertEquals(
                listOf("CallPStmt at line 85", "CallPStmt at line 91"),
                delegatedStatements("runtime/NATIVE262"),
            )
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput("runtime/NATIVE262", listOf("10 11 111 211 211 212 222", "114", "ABAB         214", "51 322"))
        assertEquals(listOf("CallPStmt at line 85"), delegatedStatements("runtime/NATIVE262"))
    }

    /**
     * EVAL of *ALL'x' into fields of data structures (`DS.FIELD` too), elements of a string array and long strings the
     * old runtime keeps (the statement with %TRIM(L) is kept there), natively, in loops and from a procedure called by
     * the main program and by a caller with its own variable of the same name (RP). The test also runs it keeping CALLP
     * inside procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old
     * runtime calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun evalOfAllIntoFieldsAndElements() {
        val expected =
            listOf(
                "[zzzzzz][3][-.-.][    |****|xyz1]",
                "ababa babab 3500 xyxy",
                "yyyyyy #### ++++",
                "loc yyyyyy #### ++++",
            )
        keepingOnTheOldRuntime("runtime/NATIVE263", "%TRIM(L)") {
            // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
            keepingCallPInProceduresOnTheOldRuntime {
                assertSameOutput("runtime/NATIVE263", expected)
                assertEquals(listOf("EvalStmt at line 64", "CallPStmt at line 81"), delegatedStatements("runtime/NATIVE263"))
            }
            // Natively since a CALLP inside a procedure is native
            assertSameOutput("runtime/NATIVE263", expected)
            assertEquals(listOf("EvalStmt at line 64"), delegatedStatements("runtime/NATIVE263"))
        }
    }

    /**
     * ADD, SUB, Z-ADD, Z-SUB, MOVE, MOVEL (and their (P)) into numeric and string fields of QUALIFIED and LIKEDS data
     * structures (`DS.FIELD`), with decimals, negative values and results cut to the integer digits of the field, in
     * the main program and in procedures called by a native caller and by RP (on the old runtime with the hook), both
     * with a local of the name of the structure: run natively as the old runtime runs them. The test also runs it
     * keeping CALLP inside procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that
     * the old runtime calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun fixedOpcodesIntoQualifiedFields() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE264",
                listOf(
                    "-11.09 5 -7 -18.09 23456.78",
                    "cdxxab|00035}|985|23443.21|-250",
                    "    ab|k",
                    "100 k          pa 1.25",
                    "loc 200",
                    "nc  199 199 199 pf  pa",
                ),
            )
            // RP stays on the old runtime (it calls NOP by CALLP)
            assertEquals(listOf("CallPStmt at line 94"), delegatedStatements("runtime/NATIVE264"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE264",
            listOf(
                "-11.09 5 -7 -18.09 23456.78",
                "cdxxab|00035}|985|23443.21|-250",
                "    ab|k",
                "100 k          pa 1.25",
                "loc 200",
                "nc  199 199 199 pf  pa",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE264"))
    }

    /**
     * MULT, DIV and MVR into qualified fields (DS.FIELD) of a QUALIFIED and a LIKEDS structure: truncated or rounded by
     * (H), negative, a product losing its high-order digits, MVR into DS.FIELD after a DIV into a standalone; in the
     * main program and in procedures called by a native caller and by RP (on the old runtime with the hook) with a
     * local named like the structure. The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun fixedMultDivIntoQualifiedFields() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE265",
                listOf(
                    "8.12 8.13 -.998 -.999 965 18",
                    "3.33 .67 -3.333 -.667 482 -12",
                    "4 3 -3.40 1.00 1.500 -1.500 -3",
                    "12 -.85 .125",
                    "loc 12",
                    "nc  2 2 2 .125 1.70",
                ),
            )
            // RP stays on the old runtime (it calls NOP by CALLP)
            assertEquals(listOf("CallPStmt at line 113"), delegatedStatements("runtime/NATIVE265"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE265",
            listOf(
                "8.12 8.13 -.998 -.999 965 18",
                "3.33 .67 -3.333 -.667 482 -12",
                "4 3 -3.40 1.00 1.500 -1.500 -3",
                "12 -.85 .125",
                "loc 12",
                "nc  2 2 2 .125 1.70",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE265"))
    }

    /** DIV by zero into DS.FIELD, without and with MVR into DS.FIELD, natively. */
    @Test
    fun divisionByZeroIntoQualifiedField() {
        assertDivByZero("runtime/NATIVE266")
        assertDivByZero("runtime/NATIVE267")
    }

    /**
     * EVALR, XLATE (with a start) and SUBST (with a start, a length, (P)) into fixed-length string fields of QUALIFIED
     * and LIKEDS data structures (`DS.FIELD`), in the main program and in procedures called by a native caller and by
     * RP (on the old runtime with the hook), both with a local of the name of the structure: run natively as the old
     * runtime runs them. The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun fixedStringOpcodesIntoQualifiedFields() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE268",
                listOf(
                    "|    ab|jkefgh|abz2|xyz2|1.25|",
                    "mn    |",
                    "|    pa|xyyr|zzefgh|",
                    "loc     pa",
                    "nc  7 7 pf  pa|   f",
                ),
            )
            // RP stays on the old runtime (it calls NOP by CALLP)
            assertEquals(listOf("CallPStmt at line 81"), delegatedStatements("runtime/NATIVE268"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE268",
            listOf(
                "|    ab|jkefgh|abz2|xyz2|1.25|",
                "mn    |",
                "|    pa|xyyr|zzefgh|",
                "loc     pa",
                "nc  7 7 pf  pa|   f",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE268"))
    }

    /** SUBST into `DS.FIELD` from position 0, in a procedure: the same error on both runtimes. */
    @Test
    fun substIntoQualifiedFieldFails() = assertSameError("runtime/NATIVE269")

    /**
     * EVAL of *BLANKS, *ZEROS, *HIVAL and *LOVAL into numeric, string and varying fields of QUALIFIED and LIKEDS data
     * structures (`DS.FIELD`), in a loop, and in a procedure called by the main program, by a native caller and by RP
     * (on the old runtime with the hook), both with a local of the name of the structure: run natively as the old
     * runtime runs them (with the hook only the CALLP of RP stays there). The test also runs it keeping CALLP inside
     * procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime
     * calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun figurativeConstantsIntoQualifiedFields() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE270",
                listOf(
                    "[.00][      ][        ][999][99999.99][-999][00000000] hi",
                    "[000000][.00][\u0000\u0000\u0000\u0000\u0000\u0000]",
                    "999 999 000000 .00",
                    "loc 999 000000",
                    "nc  999 999 999 000000",
                ),
            )
            assertEquals(listOf("CallPStmt at line 89"), delegatedStatements("runtime/NATIVE270"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE270",
            listOf(
                "[.00][      ][        ][999][99999.99][-999][00000000] hi",
                "[000000][.00][\u0000\u0000\u0000\u0000\u0000\u0000]",
                "999 999 000000 .00",
                "loc 999 000000",
                "nc  999 999 999 000000",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE270"))
    }

    /**
     * VARYING fields of QUALIFIED and LIKEDS data structures (`DS.FIELD`) read in concatenations, %TRIM, %LEN, an
     * assignment to a fixed string and a comparison, blank and with trailing blanks, in the main program and in a
     * procedure called by the main program, by a native caller and by RP (on the old runtime with the hook), both with
     * a local of the name of the structure: run natively as the old runtime reads them (with the hook only the CALLP of
     * RP stays there). The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun varyingQualifiedFieldsRead() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE271",
                listOf("[ ab  ][        ][ab][ ab     ] 5 8 eq", "x y|abcd|abcd x y", "<x y> 3", "<x y> loc", "<x y> nc  3"),
            )
            assertEquals(listOf("CallPStmt at line 66"), delegatedStatements("runtime/NATIVE271"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE271",
            listOf("[ ab  ][        ][ab][ ab     ] 5 8 eq", "x y|abcd|abcd x y", "<x y> 3", "<x y> loc", "<x y> nc  3"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE271"))
    }

    /**
     * EVALR, MOVE, MOVEL, XLATE and SUBST (with and without (P)) into VARYING fields of QUALIFIED and LIKEDS data
     * structures (`DS.FIELD`), in a loop, and in procedures called by the main program, by a native caller and by RP
     * (on the old runtime with the hook), both with a local of the name of the structure: run natively as the old
     * runtime runs them, over the field with the length it keeps (#971) and with EVALR losing the last 2 characters
     * (with the hook only the CALLP of RP stays there). The test also runs it keeping CALLP inside procedures on the
     * old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures,
     * as before CALLP inside procedures was native.
     * The old runtime follows IBM i for XLATE since issue #1086 (see Ibmi1086Test), the native one does not: its output only.
     */
    @Test
    fun varyingQualifiedFieldsWritten() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertEquals(
                listOf(
                    "[abcdef]6[      ]6[abz]3[xycde]5[q   ]",
                    "[bxnxnx]6[lon   ]6[xb  ]4[pqcde]5[   k]",
                    "[mn]2[along ]6[ng12]4[pqCde]5[   k]",
                    "[      ]6[xqqr]4[ug12]4[zzCde]5[   k]",
                    "loc u1",
                    "nc  7 7 [uf]2[ff    ]6",
                ),
                outputWithNativeRuntime("runtime/NATIVE272", on = true),
            )
            assertEquals(listOf("CallPStmt at line 104"), delegatedStatements("runtime/NATIVE272"))
        }
        // Natively since a CALLP inside a procedure is native
        assertEquals(
            listOf(
                "[abcdef]6[      ]6[abz]3[xycde]5[q   ]",
                "[bxnxnx]6[lon   ]6[xb  ]4[pqcde]5[   k]",
                "[mn]2[along ]6[ng12]4[pqCde]5[   k]",
                "[      ]6[xqqr]4[ug12]4[zzCde]5[   k]",
                "loc u1",
                "nc  7 7 [uf]2[ff    ]6",
            ),
            outputWithNativeRuntime("runtime/NATIVE272", on = true),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE272"))
    }

    /**
     * MOVE and MOVEL (with and without (P)) of *BLANKS, *ZEROS, *HIVAL, *LOVAL and *ALL'x' into string, varying and
     * numeric variables, fields of a data structure and `DS.FIELD`, in a loop, and in procedures: into the program's
     * data from procedures called by the main program, by a native caller and by RP (on the old runtime with the hook),
     * both with locals of the same names, and into a procedure's own locals. Run natively as the old runtime assigns
     * them (a figurative constant moved into a varying string keeps its current length, jariko issue 1001); with the hook only the CALLP of RP stays there. The
     * test also runs it keeping CALLP inside procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime:
     * "the hook"), so that the old runtime calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun figurativeConstantsMoved() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE273",
                listOf(
                    "[      ][ababab][000][]99999[kk] 11111.11 .00 -99999",
                    "[0000][][0000]999.99 -999.99 [xxxx]",
                    "[0000].00[0000][    ]999.99[\u0000\u0000\u0000\u0000][qrqr]",
                    "[      ][00]99999.99[zzzz]-999.99",
                    "rp |rp|1.0/[      ][000]99999.99[zzzz]-999.99",
                    "nc |nc|2.0/7/[nnnnnn][000]-99999.99[zzzz]-999.99",
                    "[   ][0000]99.9[kkk]",
                ),
            )
            assertEquals(listOf("CallPStmt at line 130"), delegatedStatements("runtime/NATIVE273"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE273",
            listOf(
                "[      ][ababab][000][]99999[kk] 11111.11 .00 -99999",
                "[0000][][0000]999.99 -999.99 [xxxx]",
                "[0000].00[0000][    ]999.99[\u0000\u0000\u0000\u0000][qrqr]",
                "[      ][00]99999.99[zzzz]-999.99",
                "rp |rp|1.0/[      ][000]99999.99[zzzz]-999.99",
                "nc |nc|2.0/7/[nnnnnn][000]-99999.99[zzzz]-999.99",
                "[   ][0000]99.9[kkk]",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE273"))
    }

    /** MOVE *ALL'xy' into a number: the digits of the EBCDIC codes of its characters, as on IBM i (issue #1003). */
    @Test
    fun figurativeConstantMovedIntoShortNumber() = assertSameOutput("runtime/NATIVE274", listOf("78787.87"))

    /** *HIVAL into a 20U 0 and *ALL'12' into a 4B 0, which the old runtime refused: as on IBM i (issue #1003). */
    @Test
    fun figurativeConstantsBeyondTheOldLimits() {
        assertSameOutput("runtime/NATIVE322", listOf("18446744073709551615"))
        assertSameOutput("runtime/NATIVE323", listOf("1212"))
    }

    /**
     * MOVE and MOVEL of *BLANKS, *ZEROS, *HIVAL, *LOVAL and *ALL'x' into whole arrays and array elements (string,
     * numeric, varying, array fields of a data structure), from the main program and from procedures (one with
     * same-named locals called by CALLP, natively and from the old runtime, one called natively in an expression).
     */
    @Test
    fun figurativeConstantsMovedIntoArrays() {
        val expected =
            listOf(
                "[a|abc|][    |    |    ] .00 .00 .00/[a|abc|][xyxy|    |xyxy] 999.99 999.99 999.99/" +
                    "[k|000|][xyxy|    |xyxy] 999.99 999.99 -999.99",
                "H -999.99 -999.99",
                "[000|   |000] 77.7 99.9 -99.9",
                "rp 3/[a|000|][    |    |    ] 1.00 999.99 3.00",
                "nc 1/7/[a|000|][abcd|nnnn|ijkl] 1.00 2.00 3.00",
            )
        assertSameOutput("runtime/NATIVE275", expected)
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE275"))
        // RP (its array with INZ) kept on the old runtime by its CALLP of NOP: PA called from there
        keepingOnTheOldRuntime("runtime/NATIVE275", "CALLP     NOP()") {
            assertSameOutput("runtime/NATIVE275", expected)
            assertEquals(listOf("CallPStmt at line 106"), delegatedStatements("runtime/NATIVE275"))
        }
    }

    /** MOVE *ZEROS into a varying element and MOVEL *BLANKS into a numeric element out of the array: the same errors. */
    @Test
    fun figurativeConstantMovedOutOfArray() {
        assertSameError("runtime/NATIVE276")
        assertSameError("runtime/NATIVE277")
    }

    /**
     * EVAL of figurative constants into elements of arrays of the program and of array fields of a data structure
     * (*ZEROS into a varying element coerced as any value, unlike MOVE), also from a native procedure called by a caller
     * with locals of the same names, natively and from the old runtime.
     */
    @Test
    fun figurativeConstantsEvaluatedIntoElements() {
        val expected =
            listOf(
                "[kkkkkk|000000|\u0000\u0000\u0000\u0000\u0000\u0000]6 6 6[    |\u0000\u0000\u0000\u0000|xyxy] .00 999.99 .00",
                "H -999.99 555.55 6",
                "[000|   |aba] 99.9 .0 -99.9",
                "rp 3/[a|000000|]1 6 0[    |efgh|ijkl] 1.00 999.99 3.00",
                "nc 1/7/[a|000000|]1 6 0[abcd|nnnn|ijkl] 1.00 2.00 3.00 -99.9",
            )
        assertSameOutput("runtime/NATIVE280", expected)
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE280"))
        // RP (its array with INZ) kept on the old runtime by its CALLP of NOP: PA called from there
        keepingOnTheOldRuntime("runtime/NATIVE280", "CALLP     NOP()") {
            assertSameOutput("runtime/NATIVE280", expected)
            assertEquals(listOf("CallPStmt at line 97"), delegatedStatements("runtime/NATIVE280"))
        }
    }

    /** EVAL *ZEROS into a varying element and *HIVAL into a numeric element of a data structure out of the array: the same errors. */
    @Test
    fun figurativeConstantEvaluatedOutOfArray() {
        assertSameError("runtime/NATIVE281")
        assertSameError("runtime/NATIVE282")
    }

    /**
     * MOVEA in native procedures between arrays and strings of the program (a string into an array, a literal from an
     * element on, an array into a string, a numeric array into another, *BLANKS from an element on, which the old
     * runtime moves from that element, issue #962), also from a procedure called by a caller with locals of the same
     * names, and from a procedure called by RP (on the old runtime with the hook). The test also runs it keeping CALLP
     * inside procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old
     * runtime calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun moveaInProcedures() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE278",
                listOf(
                    "3/ABCxyFGHIJKL[ABC|   |   |   ] 1.25 2.50 3.75",
                    "nc  1/3/ABCDEFxyIJKL[ABC|DEF|   |   ] 1.25 2.50 3.75",
                    "rp  4/ABCDEFGHIJKL[a  |ABC|DEF|GHI] .00 .00 .00",
                ),
            )
            assertEquals(listOf("CallPStmt at line 57"), delegatedStatements("runtime/NATIVE278"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE278",
            listOf(
                "3/ABCxyFGHIJKL[ABC|   |   |   ] 1.25 2.50 3.75",
                "nc  1/3/ABCDEFxyIJKL[ABC|DEF|   |   ] 1.25 2.50 3.75",
                "rp  4/ABCDEFGHIJKL[a  |ABC|DEF|GHI] .00 .00 .00",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE278"))
    }

    /**
     * MOVEA in native procedures into and from fields of a data structure of the program (a string field, array fields,
     * an element of one, a figurative constant), from a native caller with its own data of the same names and from RP
     * (on the old runtime with the hook) with its own data of the names of the field and of the data structure. The
     * test also runs it keeping CALLP inside procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime:
     * "the hook"), so that the old runtime calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun moveaOfFieldsInProcedures() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE279",
                listOf(
                    "3/ABCDEF[xy|AB|CD][xyA|BCD|   |   ] 1.25 2.50",
                    "nc     1/3/      [xy|b |AB][xyb| AB|   |   ] 1.25 2.50",
                    "rpds rp1/ABCDEF[AB|CD|EF][   |   |   |   ] .00 .00",
                ),
            )
            assertEquals(listOf("CallPStmt at line 52"), delegatedStatements("runtime/NATIVE279"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE279",
            listOf(
                "3/ABCDEF[xy|AB|CD][xyA|BCD|   |   ] 1.25 2.50",
                "nc     1/3/      [xy|b |AB][xyb| AB|   |   ] 1.25 2.50",
                "rpds rp1/ABCDEF[AB|CD|EF][   |   |   |   ] .00 .00",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE279"))
    }

    /**
     * A procedure writing a field of a data structure (or the data structure) while the statement reads another field
     * over the same storage before the call (Y = F1 + W2(1) with W2 writing F2 at the positions of F1, F1 += W2(1),
     * an OVERLAY, a QUALIFIED field, an array field): the old runtime reads it before the call, so the statement stays
     * on the old runtime. Read as an argument or after the call, or with a call reaching another data structure, it is
     * native; also a procedure with its own F1 (native) and one running on the old runtime.
     */
    @Test
    fun callsReachingOverlaidFields() {
        assertSameOutput(
            "runtime/NATIVE261",
            listOf("11 110", "11 110", "11 5", "11 0", "11 21 120 31 130", "41 140", "50 251", "61 252 250 99", "8 170", "81 180"),
        )
        assertEquals(
            listOf(
                "EvalStmt at line 64",
                "EvalStmt at line 68",
                "EvalStmt at line 72",
                "EvalStmt at line 76",
                "EvalStmt at line 84",
                "EvalStmt at line 86",
                "EvalStmt at line 88",
                "EvalStmt at line 94",
                "CallPStmt at line 119",
            ),
            delegatedStatements("runtime/NATIVE261"),
        )
    }

    /**
     * RESET in procedures of variables of the program (a number, a string, a data structure), natively, also from a
     * procedure called by a caller with a local of the same name (RP, which also calls by CALLP). A data structure is
     * reset to its initial values every time (#955), on both runtimes. The test also runs it keeping CALLP inside
     * procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime
     * calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun resetProgramDataInProcedures() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE251",
                listOf("-1.25 -1.25 AB -2.5 DS", "-1.25 -1.25 AB -2.5 DS", "-1.25 -1.25 AB -2.5 DS", "5.75 -1.25", "6.00 -1.25"),
            )
            // RP has a CALLP, so it runs on the old runtime
            assertEquals(listOf("CallPStmt at line 55"), delegatedStatements("runtime/NATIVE251"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE251",
            listOf("-1.25 -1.25 AB -2.5 DS", "-1.25 -1.25 AB -2.5 DS", "-1.25 -1.25 AB -2.5 DS", "5.75 -1.25", "6.00 -1.25"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE251"))
    }

    /**
     * EVAL +=, -=, *= and /= of a number or of an array into whole numeric arrays of the program and %SUBARR of them
     * (issue #928), natively, in a loop and from a procedure whose callers have a local of the same name (RP; with the
     * hook its CALLP is delegated). The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun arrayArithmeticAssign() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE252",
                listOf(
                    "7 -6 0|-5.48 -15.72 -6.00",
                    "4 -7 -2|2.56 -37.29 3.60",
                    "3 -8 -3|1.28 18.64 2.30",
                    "5",
                    "6",
                    "2 -9 -4|.64 -9.32 1.65",
                ),
            )
            assertEquals(listOf("CallPStmt at line 68"), delegatedStatements("runtime/NATIVE252"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE252",
            listOf(
                "7 -6 0|-5.48 -15.72 -6.00",
                "4 -7 -2|2.56 -37.29 3.60",
                "3 -8 -3|1.28 18.64 2.30",
                "5",
                "6",
                "2 -9 -4|.64 -9.32 1.65",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE252"))
    }

    /** EVAL ND /= Z into a whole array with Z = 0: the same error, raised by the division. */
    @Test
    fun arrayDivideAssignByZero() = assertSameError("runtime/NATIVE253")

    /**
     * EVAL of sums, differences, products and divisions with array operands into whole numeric arrays of the program
     * (issue #928), natively, in a loop and from a procedure whose callers have a local of the same name (RP; with the
     * hook its CALLP is delegated). The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun arrayExpressionAssign() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE254",
                listOf(
                    "3 -2 3|1.25 -3.75 10.00",
                    "3 -2 3|.75 -.50 .75",
                    "3 -2 3|.25 -.17 .25",
                    "3 -2 3|-2.12 -2.75 -2.12",
                    "3 -2 3|1.64 -.10 -2.12",
                    "7 12 7|8.64 11.90 4.88",
                    "7 12 7|12.90 5.88 4.88",
                    "5 -5 7|12.90 5.88 4.88",
                    "5 -5 7|1.25 -1.25 1.75",
                    "5 -5 7|.42 -.42 .58",
                    "5 -5 7|-1.87 -3.13 -1.63",
                    "5 -5 7|1.54 .05 -1.63",
                    "5 15 3|6.54 15.05 1.37",
                    "5 15 3|16.05 2.37 1.37",
                    "8 33 3|-3.20 -13.20 -1.20",
                    "5",
                    "6",
                    "14 69 3|-5.60 -27.60 -1.20",
                ),
            )
            assertEquals(listOf("CallPStmt at line 78"), delegatedStatements("runtime/NATIVE254"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE254",
            listOf(
                "3 -2 3|1.25 -3.75 10.00",
                "3 -2 3|.75 -.50 .75",
                "3 -2 3|.25 -.17 .25",
                "3 -2 3|-2.12 -2.75 -2.12",
                "3 -2 3|1.64 -.10 -2.12",
                "7 12 7|8.64 11.90 4.88",
                "7 12 7|12.90 5.88 4.88",
                "5 -5 7|12.90 5.88 4.88",
                "5 -5 7|1.25 -1.25 1.75",
                "5 -5 7|.42 -.42 .58",
                "5 -5 7|-1.87 -3.13 -1.63",
                "5 -5 7|1.54 .05 -1.63",
                "5 15 3|6.54 15.05 1.37",
                "5 15 3|16.05 2.37 1.37",
                "8 33 3|-3.20 -13.20 -1.20",
                "5",
                "6",
                "14 69 3|-5.60 -27.60 -1.20",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE254"))
    }

    /** EVAL ND = NA / Z into a whole array with Z = 0: the same error, raised by the division. */
    @Test
    fun arrayExpressionDivideByZero() = assertSameError("runtime/NATIVE255")

    /**
     * EVAL with -=, *=, /= and += of a value with array operands into whole numeric arrays (ND -= NA * 2, ND /= NA / Z
     * ...), natively, also from a procedure whose caller has a local of the same name (RP, on the old runtime with the
     * hook). The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun arrayExpressionOperatorAssign() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE256",
                listOf(
                    "10 -7 3|-18.75 10.25 4.00",
                    "10 -7 3|-56.25 -20.50 4.00",
                    "10 -7 3|14.06 -7.32 -3.33",
                    "10 -7 3|10.72 -4.98 -4.33",
                    "-45 -3 3|10.72 -4.98 -4.33",
                    "-45 -3 3|-79.28 -10.98 1.67",
                    "-45 -3 3|-84.28 -4.98 1.67",
                    "-45 -3 3|5.72 1.02 -4.33",
                    "-45 -3 3|22.88 -1.02 -4.33",
                    "-45 -3 3|1.27 -.85 3.60",
                    "-45 -3 3|16.27 .15 2.60",
                    "202 -1 3|16.27 .15 2.60",
                    "202 -1 3|420.27 -1.85 8.60",
                    "202 -1 3|417.27 4.15 8.60",
                    "198 5 3|2.08 .55 1.56",
                    "5",
                    "6",
                    "194 11 3|.01 .04 .28",
                ),
            )
            assertEquals(listOf("CallPStmt at line 79"), delegatedStatements("runtime/NATIVE256"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE256",
            listOf(
                "10 -7 3|-18.75 10.25 4.00",
                "10 -7 3|-56.25 -20.50 4.00",
                "10 -7 3|14.06 -7.32 -3.33",
                "10 -7 3|10.72 -4.98 -4.33",
                "-45 -3 3|10.72 -4.98 -4.33",
                "-45 -3 3|-79.28 -10.98 1.67",
                "-45 -3 3|-84.28 -4.98 1.67",
                "-45 -3 3|5.72 1.02 -4.33",
                "-45 -3 3|22.88 -1.02 -4.33",
                "-45 -3 3|1.27 -.85 3.60",
                "-45 -3 3|16.27 .15 2.60",
                "202 -1 3|16.27 .15 2.60",
                "202 -1 3|420.27 -1.85 8.60",
                "202 -1 3|417.27 4.15 8.60",
                "198 5 3|2.08 .55 1.56",
                "5",
                "6",
                "194 11 3|.01 .04 .28",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE256"))
    }

    /** EVAL ND /= NA - NA into a whole array: the same division by zero error. */
    @Test
    fun arrayExpressionDivideAssignByZero() = assertSameError("runtime/NATIVE257")

    /**
     * EVAL into variables, data structure fields and array elements with a division inside a larger expression, and /=,
     * natively, also from a procedure whose caller has locals of the same names (P3, on the old runtime with the hook).
     * The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun evalNestedDivisions() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE237",
                listOf(
                    "-6.81 -33.833 -2.27 -14.81 -.10 -2.25 9.48",
                    "-25.165 -6.13",
                    "13.49 33.867 4.49 5.48 13.44 -13.07 2.25",
                    "42.533 14.14",
                ),
            )
            assertEquals(listOf("CallPStmt at line 66"), delegatedStatements("runtime/NATIVE237"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE237",
            listOf(
                "-6.81 -33.833 -2.27 -14.81 -.10 -2.25 9.48",
                "-25.165 -6.13",
                "13.49 33.867 4.49 5.48 13.44 -13.07 2.25",
                "42.533 14.14",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE237"))
    }

    /** EVAL X = A + B / Z with Z = 0: the same error, raised by the division. */
    @Test
    fun evalNestedDivisionByZero() = assertSameError("runtime/NATIVE238")

    /**
     * EVAL into numeric locals of a procedure with a division inside a larger expression, and /=: P1 runs natively when
     * called from the main program and from a native procedure with locals of the same names, and from P3 by CALLP
     * (with the hook P3 runs on the old runtime, which compiles P1 alone). The test also runs it keeping CALLP inside
     * procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime
     * calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun evalNestedDivisionsIntoLocals() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE239",
                listOf(
                    "-2.27 -5.767 -4 / -2.27 5.000",
                    ".44 -.333 0 / 6.44 5.000",
                    "-.55 -2.333 0 / 5.45 5.000",
                    "4.49 7.773 9 / 4.49 5.000",
                    ".44 -.333 0 / 6.44 5.000",
                    "-.55 -2.333 0 / 5.45 5.000",
                ),
            )
            assertEquals(listOf("CallPStmt at line 54"), delegatedStatements("runtime/NATIVE239"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE239",
            listOf(
                "-2.27 -5.767 -4 / -2.27 5.000",
                ".44 -.333 0 / 6.44 5.000",
                "-.55 -2.333 0 / 5.45 5.000",
                "4.49 7.773 9 / 4.49 5.000",
                ".44 -.333 0 / 6.44 5.000",
                "-.55 -2.333 0 / 5.45 5.000",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE239"))
    }

    /** EVAL M = B * B / C + 1 into a local too short for the result: the same error, raised by the assignment. */
    @Test
    fun evalNestedDivisionIntoShortLocal() = assertSameError("runtime/NATIVE240")

    /**
     * EVAL with divisions inside larger expressions and /= into numeric variables of the program the native runtime
     * holds, from a procedure called by the main program, by a native procedure with same-named locals and by P3
     * through CALLP (on the old runtime with the hook). The test also runs it keeping CALLP inside procedures on the
     * old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures,
     * as before CALLP inside procedures was native.
     */
    @Test
    fun evalNestedDivisionsIntoProgramFromProcedure() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE241",
                listOf(
                    "-12.42 -2.272 -1.77 -4",
                    "4.44 .444 -3.10 0",
                    ".44 -.555 -4.76 0",
                    "14.65 4.497 2.01 9",
                    "4.44 .444 .68 0",
                    ".44 -.555 -.98 0",
                ),
            )
            assertEquals(listOf("CallPStmt at line 57"), delegatedStatements("runtime/NATIVE241"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE241",
            listOf(
                "-12.42 -2.272 -1.77 -4",
                "4.44 .444 -3.10 0",
                ".44 -.555 -4.76 0",
                "14.65 4.497 2.01 9",
                "4.44 .444 .68 0",
                ".44 -.555 -.98 0",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE241"))
    }

    /** EVAL M = B * B / C + 1 from a procedure into a program variable too short for the result: the same error. */
    @Test
    fun evalNestedDivisionIntoShortProgramVariableFromProcedure() = assertSameError("runtime/NATIVE242")

    /**
     * %DEC of numbers with decimals, in expressions, a loop and a procedure: the value gets the digits and decimals
     * asked for (#963), on both runtimes.
     */
    @Test
    fun decOfNumberWithDecimals() {
        assertSameOutput(
            "runtime/NATIVE283",
            listOf("42.00-", "7.50", "3.0800", "12345.00", "83.00-", "2", "GT", "15.00", "25.00"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE283"))
    }

    /** %DEC of a number with decimals too long for the variable it is assigned to: the same error. */
    @Test
    fun decOfNumberTooLong() = assertSameError("runtime/NATIVE284")

    /** %DEC of a number whose integer part does not fit in the digits asked for: status 00103 on both runtimes (#963). */
    @Test
    fun decOfNumberThatDoesNotFit() {
        assertSameError("runtime/NATIVE292")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE292", failing = true))
    }

    /** %DEC of a string whose integer part does not fit in the digits asked for: status 00103 on both runtimes (#963). */
    @Test
    fun decOfStringThatDoesNotFit() {
        assertSameError("runtime/NATIVE293")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE293", failing = true))
    }

    /**
     * Zoned and packed fields of data structures, read and written in place by the native runtime: decimals, negatives,
     * zero, the largest fields, storage written as a string (blanks, signs, not plain digits), overlays, OCCUR,
     * QUALIFIED and LIKEDS structures; the same output on both runtimes.
     */
    @Test
    fun numericFieldsInStorage() {
        assertSameOutput(
            "runtime/NATIVE294",
            listOf(
                "12345.67 -42 -.01 123456 0",
                "12303.66 -5184.91 999999",
                "0 .00 999999999999999999 -9999999999999.9999",
                "999999999999999999.91 -99999.99 -999999",
                "123 0 -129 133 123 0",
                "-1134 41424 .12",
                "2026 12 21 20271221 20270131",
                "1.5 -1.5 2.5 -5.0 3.5 -10.5 | 2.5 -5.0 7.5",
                "10.25 -3.500 7 .00 -.125 -3 6.75 3.375",
                "1000 5000.00 -1001",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE294"))
    }

    /**
     * Numeric fields of the program written by a procedure called from the main program, from a native procedure and
     * from OLD by CALLP (on the old runtime with the hook), both with their own variables named as the fields. The test
     * also runs it keeping CALLP inside procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the
     * hook"), so that the old runtime calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun numericFieldsWrittenByProcedures() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE295",
                listOf("1.25 -1 2.50 -1", "3.75 -2 7.50 5 100.00", ".25 -3 .50 50.00 .50"),
            )
            // OLD runs on the old runtime (it has a CALLP), so the CALLP of it does
            assertEquals(listOf("CallPStmt at line 46"), delegatedStatements("runtime/NATIVE295"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE295",
            listOf("1.25 -1 2.50 -1", "3.75 -2 7.50 5 100.00", ".25 -3 .50 50.00 .50"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE295"))
    }

    /** A zoned field whose characters are not digits: the same error on both runtimes. */
    @Test
    fun zonedFieldWithInvalidDigits() {
        assertSameError("runtime/NATIVE296")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE296", failing = true))
    }

    /** A zoned `DS.FIELD` whose characters end with blanks: the same error on both runtimes. */
    @Test
    fun qualifiedZonedFieldEndingWithBlanks() {
        assertSameError("runtime/NATIVE297")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE297", failing = true))
    }

    /** A packed field whose bytes are not packed digits: the same error on both runtimes. */
    @Test
    fun packedFieldWithInvalidDigits() {
        assertSameError("runtime/NATIVE298")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE298", failing = true))
    }

    /**
     * Elements of array fields of a QUALIFIED structure (QD.COD(J): zoned, packed, strings), of a LIKEDS copy, of a
     * QUALIFIED structure with OCCURS, and of arrays overlaying an array of records, read and written at indexes that
     * are variables and expressions, with op=, figurative constants and %LEN; a native procedure and OLD (on the old
     * runtime with the hook) writing them; calls writing the element the statement reads first stay on the old runtime.
     * The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun qualifiedArrayFields() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE299",
                listOf(
                    "-189 -78 33 144 255 D3         -1.75 .75 1.25 165.00",
                    "-1.2500",
                    "288 1.50 -1.00 .75 D2         255",
                    "ZZZZZZZZZZ 0 99999.99 10",
                    "EQ -378 -189 0",
                    "7 8 0 15",
                    "00005A2  030|00015A3  045|0 1.00",
                    "-154 -77 -154 999",
                    "-565.00 -562",
                ),
            )
            // OLD runs on the old runtime (it has a CALLP), so the CALLP of it does; PQ writes the QD.COD(1) read before it
            assertEquals(
                listOf("CallPStmt at line 141", "EvalStmt at line 150", "EvalStmt at line 151"),
                delegatedStatements("runtime/NATIVE299"),
            )
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE299",
            listOf(
                "-189 -78 33 144 255 D3         -1.75 .75 1.25 165.00",
                "-1.2500",
                "288 1.50 -1.00 .75 D2         255",
                "ZZZZZZZZZZ 0 99999.99 10",
                "EQ -378 -189 0",
                "7 8 0 15",
                "00005A2  030|00015A3  045|0 1.00",
                "-154 -77 -154 999",
                "-565.00 -562",
            ),
        )
        assertEquals(listOf("EvalStmt at line 150", "EvalStmt at line 151"), delegatedStatements("runtime/NATIVE299"))
    }

    /** An element of a qualified array field read beyond the array: the same error on both runtimes. */
    @Test
    fun qualifiedArrayFieldReadOutOfRange() {
        assertSameError("runtime/NATIVE300")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE300", failing = true))
    }

    /** An element of a packed qualified array field written at index 0: the same error on both runtimes. */
    @Test
    fun qualifiedArrayFieldWrittenOutOfRange() {
        assertSameError("runtime/NATIVE301")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE301", failing = true))
    }

    /** Zoned elements of an overlay array whose records are written as strings: blanks after the digits, a sign. */
    @Test
    fun overlayArrayElementsWrittenAsString() {
        assertSameOutput("runtime/NATIVE302", listOf("13", "22-"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE302"))
    }

    /**
     * %DEC of fixed and varying strings, with and without decimals, signs and commas, in expressions, a loop and a
     * procedure: the value gets the digits and decimals asked for (#963), on both runtimes.
     */
    @Test
    fun decOfStringWithDecimals() {
        assertSameOutput(
            "runtime/NATIVE285",
            listOf("12.50", "7.00", "3.14", "1.50-", "2.25", "8.00", "3.1400", "40.75", "40", "82.50", "GT", "3.75", "99.90"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE285"))
    }

    /** %DEC with decimals of a string that is not a number: the same error (status 00105). */
    @Test
    fun decOfInvalidString() = assertSameError("runtime/NATIVE286")

    /** %DEC with decimals of a blank varying string: the same error (status 00105). */
    @Test
    fun decOfBlankString() = assertSameError("runtime/NATIVE287")

    /**
     * %CHAR of %DEC of strings and numbers, with and without decimals, alone, in a sum and in a loop: the value the old
     * runtime computes (the decimals asked for, #963), written as it is.
     */
    @Test
    fun charOfDec() {
        assertSameOutput(
            "runtime/NATIVE288",
            listOf("12.50", "7.00", "-3.14", "-3", ".00", "-1.50", "-1", ".00", "42.00", "13.50", "-3.00", "1.25/2.50/3.75/", "-.50"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE288"))
    }

    /** %CHAR of %DEC of a string that is not a number: the same error (status 00105). */
    @Test
    fun charOfDecOfInvalidString() = assertSameError("runtime/NATIVE289")

    /**
     * XFOOT into numeric fields of a data structure (fewer decimals cut), into `DS.FIELD` of a qualified one, and of an
     * array field of a data structure, in a loop; nothing delegated.
     */
    @Test
    fun xfootIntoDataStructureFields() {
        assertSameOutput("runtime/NATIVE290", listOf("7.53 7 7.5 7.53 60"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE290"))
    }

    /**
     * %SCAN and SCAN of values that end in the blank tail of a fixed-length string, of blanks only, with leading blanks,
     * from a start in the tail, on a concatenation and after MOVEL and a shorter assignment; nothing delegated.
     */
    @Test
    fun scanNearTheBlankTail() {
        assertSameOutput("runtime/NATIVE291", listOf("2 3 1 2 11 5 2 7 6 3 0"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE291"))
    }

    /**
     * EVAL of whole data structures: into another (a copy cut or completed with blanks to the target, issue #978),
     * from and into strings (packed bytes and the stored length of a varying subfield copied as they are).
     */
    @Test
    fun wholeStructureEval() {
        assertSameOutput(
            "runtime/NATIVE303",
            listOf(
                "abc",
                "abc xyz two 123",
                "xyz",
                "xyz 123 -1.50 7.25",
                "xyz00",
                "11 11",
                "lit 42 0 xyz 0",
                " ".repeat(27) + "26",
                " ".repeat(27) + "zz",
                "hi|xyz|2",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE303"))
    }

    /** MOVE and MOVEL into and out of whole data structures: (P), longer and varying sources, a copy kept apart. */
    @Test
    fun wholeStructureMove() {
        assertSameOutput(
            "runtime/NATIVE304",
            listOf(
                "K1         2026 12 -35 K1 K2",
                "K2 ZZ",
                "abcd|5612 xycd|5612 pq  |0     |1234",
                "ABCD|987 ABCD|4321 qrCD|4321",
                "qrCD4 D4321 qrCD 4321 qrCD|4321 qrCD4321",
                "lo abchel",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE304"))
        // The whole-structure moves of the performance program DSPERF05 run natively too
        assertEquals(listOf(), delegatedStatements("DSPERF05"))
    }

    /** Whole data structures of the program moved by native procedures, one with a string of its own. */
    @Test
    fun wholeStructureInProcedures() {
        assertSameOutput("runtime/NATIVE305", listOf("abcd 34 abcd012 zzcd 12", "zzcd012 zzcd 12 abcd"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE305"))
    }

    /**
     * MOVEL(P) into a structure assigned a longer string, of a string longer than the structure: the structure keeps its
     * own length (jariko issue 998), so the string is cut to it, natively too.
     */
    @Test
    fun wholeStructureMoveOfALongerString() {
        assertSameOutput("runtime/NATIVE306", listOf("abcd"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE306"))
    }

    /**
     * A structure assigned another one (EVAL DS1 = DS2: a copy, issue #978) read before a call that writes the other
     * one: the two share no storage, so the statement runs natively, as one on an unrelated structure.
     */
    @Test
    fun sharedStructuresAndCalls() {
        assertSameOutput("runtime/NATIVE307", listOf("21 bbb p 0020bbbq", "51 31 50", "41 40", "61 60"))
        // Nothing: %TRIMR(DA) + PS('q'), a whole structure read with a call, is native since NATIVE397 (PS does not
        // name DA)
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE307"))
    }

    /**
     * A structure assigned what a procedure returns, another structure: a copy, as in NATIVE307 (issue #978); the call
     * returning a structure is native since NATIVE387.
     */
    @Test
    fun sharedByReturn() {
        assertSameOutput("runtime/NATIVE308", listOf("21 20"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE308"))
    }

    /**
     * Data structures local to native procedures: new at every call with their INZ, LIKEDS, a copy of a global
     * structure moved into them or from them (issue #978), moved from and to strings, and kept apart by a procedure
     * that calls itself. A `LIKEDS(X) INZ` one starts with the zeros of its numeric fields (issue #980).
     */
    @Test
    fun localStructures() {
        assertSameOutput(
            "runtime/NATIVE309",
            listOf("8 8", "99 5 gds", "13 13 str .00 00013str       0000000", "6", "00000tx        0000000 0"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE309"))
    }

    /**
     * A data structure passed by reference to a string parameter of a procedure called in an expression (DSPERF07): it
     * gets the parameter back at the end of every call, as new storage, also when the procedure does not name it; a
     * field read before such a call stays on the old runtime.
     */
    @Test
    fun structureByReference() {
        assertSameOutput("runtime/NATIVE310", listOf("24.00 12.00 BIG", "12.00", "15.00 5.00", "9.00 6.00", "9 1", "5 abcde 40 xyz"))
        assertEquals(listOf("EvalStmt at line 62", "EvalStmt at line 70"), delegatedStatements("runtime/NATIVE310"))
    }

    /**
     * Statements on structures local to a procedure, all native: CLEAR and RESET since NATIVE312, a field named
     * without its structure since NATIVE380, MOVEL into one since NATIVE386, a STATIC structure (which the old runtime
     * gives its INZ again at every call): the old results.
     */
    @Test
    fun localStructureStatements() {
        assertSameOutput("runtime/NATIVE311", listOf("42 5", "4 4 1 1"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE311"))
    }

    /**
     * Fields of a structure local to a procedure named without it (not QUALIFIED), read and written by EVAL natively:
     * from its INZ at every call, an overlay, a field with the name of a variable of the program (which stays the
     * program's), *BLANKS, and a procedure calling itself that keeps its own copy.
     */
    @Test
    fun unqualifiedLocalStructureFields() {
        assertSameOutput(
            "runtime/NATIVE380",
            listOf("HELLO|7|LO|WORLD|11|LD|.|PROGRAM", "HELLO|7|LO|WORLD|12|LD|.|PROGRAM", "123"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE380"))
    }

    /**
     * CLEAR of whole data structures through the image of the cleared storage: overlays cleared in the old order,
     * a VARYING field of length 0, new storage at every CLEAR, the current occurrence only, in procedures
     * of a structure of the program and of a local one (with RESET); no CLEAR is handed to the old runtime.
     */
    @Test
    fun structureClear() {
        assertSameOutput(
            "runtime/NATIVE312",
            listOf("[00      ] .00 0 0 [   ]", "len0 off [ ]", "7 5 [    ] 0 7", "0[    ] 11aa", "1 0 63"),
        )
        // %LEN of a VARYING field and an integer field read are native since NATIVE399, an indicator field written
        // (RF = *ON) since NATIVE448
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE312"))
    }

    /**
     * String fields of data structures written in place (FixedFieldStore): cut to the field, completed with blanks
     * (short fields one by one, long ones compared with blanks in blocks), overlays, an `A` field, EVALR, %EDITC,
     * `DS.FIELD`, LIKEDS, the current occurrence, after `EVAL DS = *BLANK`, in a procedure; sentinel fields after them
     * unchanged; a VARYING field keeps its old path. No write is handed to the old runtime.
     */
    @Test
    fun stringFieldsInPlace() {
        assertSameOutput(
            "runtime/NATIVE313",
            listOf(
                "[ABCDEFGH][CDEF] [xy      ][    ] [xyQQ    ]",
                "[LONGVA][ab    ][      ab][  123   ]",
                "1 b 1 d 100 zz 5   123",
                "1 q 1 r 80 X Y",
                "ZZZZZZZZZZZZ 3 abc",
                "[abcdefghij][x         ] 2 lo [qq        ] ZZZ",
                "[one  ] [new     ][   ] 1205",
            ),
        )
        // Nothing: the read of the VARYING field (%LEN of it) is native since NATIVE399
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE313"))
    }

    /**
     * The storage of a structure kept by the native runtime (Frame.structureOf) while the symbol table holding it does
     * not change: read and written again after CLEAR, MOVEL, EVAL DS = string, EVAL DS1 = DS2 (a new copy),
     * EVAL DS = *BLANK, procedures giving structures of the program new storage, recursion, OCCUR.
     */
    @Test
    fun structureStorageKept() {
        assertSameOutput(
            "runtime/NATIVE314",
            listOf("12 0 [w    ]", "77 mmmmm 42 ppppp", "5 5 bbb", "[ ] [  ] 0", "0 0 0 55 66 put", "3 3 3", "1 2 3 0 2"),
        )
        // A read of the structure as a string; the recursive procedure RCS (its call of itself comes before its RETURN)
        // runs natively since NATIVE392: its CLEARs and MOVELs give DS1 and Q new storage that the statements after it
        // must read (%SUBST of the structure DS1 is native since NATIVE397)
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE314"))
    }

    /**
     * Fixed-length string fields (plain, A type, QUALIFIED, LIKEDS, of the current occurrence, of a structure local
     * to a procedure) and string elements of array fields (qualified, overlay) read from the storage of the structure:
     * trailing blanks, %TRIM, %SUBST, comparisons, overlapping fields and elements written from each other.
     */
    @Test
    fun structureStringsRead() {
        assertSameOutput(
            "runtime/NATIVE315",
            listOf(
                "[ab   ][xy   ] ab|b|EQ [ab   ] [ab   ]",
                "[CDEFGH] [CDEFGH] [CDCDEFGH]",
                "[v]q    |ql   |q<>ql",
                "[d1  ][d2  ][d3  ] 1d1   2d2   3d3",
                "[d1  ] d3 d1   |d3 |",
                "o1 /o2 /o1",
                "[lo   ][lo   ]",
            ),
        )
        // Nothing: the read of the whole structure OV joined to strings is native since NATIVE397
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE315"))
    }

    /** A string element of an array field read with an index past the array fails as on the old runtime. */
    @Test
    fun structureStringElementOutOfRange() {
        assertSameError("runtime/NATIVE316")
    }

    /**
     * New storage of a structure after CLEAR created without calling the configuration's default builder callback, with
     * the builder it would choose (ARR: an IndexedStringBuilder of chunks of 1 character); a callback set by the client
     * is called as many times as on the old runtime (which copies a local structure at every call without it); a
     * copy made by EVAL Q2 = Q (#978) keeps its values after CLEAR Q.
     */
    @Test
    fun structureClearBuilder() {
        val expected = listOf("6 [k3  ] 3", "5 [qq  ] 7 [    ]", "[ ]y 0 8", "12 12 12")
        for (on in listOf(false, true)) {
            val configuration = Configuration()
            val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
            configuration.jarikoCallback.featureFlagIsOn = { flag ->
                if (flag == FeatureFlag.NativeRuntimeFlag) on else defaultFlags(flag)
            }
            val si = ExtendedCollectorSystemInterface()
            val interpreter =
                execute(
                    "runtime/NATIVE317",
                    mapOf(),
                    si = si,
                    compiledProgramsDir = getTestCompileDir(),
                    configuration = configuration,
                )
            assertEquals(expected, si.displayed.map(String::trimEnd), "native runtime $on")
            val builder = (interpreter.getGlobalSymbolTable()["ARR"] as DataStructValue).value
            val storage = "${builder::class.simpleName} ${(builder as? IndexedStringBuilder)?.chunksSize}"
            assertEquals("IndexedStringBuilder 1", storage, "native runtime $on")
        }
        val calls =
            listOf(false, true).map { on ->
                var count = 0
                val output =
                    outputWithNativeRuntime("runtime/NATIVE317", on) { configuration ->
                        val default = configuration.jarikoCallback.createDataStructValueBuilder
                        configuration.jarikoCallback.createDataStructValueBuilder = { value, type ->
                            count++
                            default(value, type)
                        }
                    }
                assertEquals(expected, output, "native runtime $on, counting callback")
                count
            }
        assertEquals(calls[0], calls[1], "builder callback calls")
        // Nothing: neither the CLEARs nor the RETURN of the main program (native since NATIVE403)
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE317"))
    }

    /**
     * EVAL of *HIVAL, *LOVAL, *ZEROS, *BLANKS and *ALL'x' into numbers of every type (zoned, packed, binary, integer,
     * unsigned, with decimals, one of 21 digits): the value the old runtime coerces the constant to, computed once by
     * its own functions.
     */
    @Test
    fun figurativeConstantsEvalIntoNumbers() {
        assertSameOutput(
            "runtime/NATIVE318",
            listOf(
                "99999 99999.99 99999 999999.999 9999 9999999.99 99999999999999.9999999",
                "127 32767 2147483647 9223372036854775807 255 65535 4294967295 7",
                "-99999 -99999.99 -99999 -999999.999 -9999 -9999999.99 -99999999999999.9999999",
                "-128 -32768 -2147483648 -9223372036854775808 0 0 0 0",
                "0 .00 0 .000 0 .00 .0000000",
                "0 0 0 0 0 0 0 0",
                "0 .00 0 .000 0 .00 .0000000",
                "0 0 0 0 0 0 0 0",
                "99999 99999.99 99999 999999.999 7 9999999.99 99999999999999.9999999",
                "99 9999 999999999 999999999999999999 99 9999 999999999 9999999999999999999",
                "12121 12121.21 12121 121212.121 7 1212121.21 12121212121212.1212121",
                "121 12121 1212121212 1212121212121212121 121 12121 1212121212 121212121212121212",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE318"))
        // What the numbers hold at the end, written back to the symbol table: the kind of value (an IntValue or a
        // DecimalValue) and the value, as the old runtime stores them
        val names = listOf("Z5", "Z7", "P5", "P9", "B4", "B9", "Z21", "I3", "I5", "I10", "I20", "U3", "U5", "U10", "U20")
        val stored =
            listOf(false, true).map { on ->
                val configuration = Configuration()
                val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
                configuration.jarikoCallback.featureFlagIsOn = { flag ->
                    if (flag == FeatureFlag.NativeRuntimeFlag) on else defaultFlags(flag)
                }
                val symbolTable =
                    execute(
                        "runtime/NATIVE318",
                        mapOf(),
                        si = ExtendedCollectorSystemInterface(),
                        compiledProgramsDir = getTestCompileDir(),
                        configuration = configuration,
                    ).getGlobalSymbolTable()
                names.map { name -> symbolTable[name].let { "$name ${it::class.simpleName} ${it.render()}" } }
            }
        assertEquals(stored[0], stored[1])
    }

    /** Z-ADD, MOVE and MOVEL of the figurative constants into numbers of every type: assigned as EVAL assigns them. */
    @Test
    fun figurativeConstantsZAddMoveIntoNumbers() {
        val eval = outputWithNativeRuntime("runtime/NATIVE318", on = false)
        // MOVE and MOVEL also accept *ALL'X': the digit of the EBCDIC code of 'X' is 7
        val letters =
            listOf(
                "7 7.00 77777 777777.777 7 7.00 7.0000000",
                "77 7777 777777777 7777777777777777777 77 7777 777777777 7777777777777777777",
            )
        assertSameOutput("runtime/NATIVE319", eval + eval + letters + eval + letters)
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE319"))
    }

    /**
     * Figurative constants into numeric fields of data structures, `DS.FIELD`, elements of numeric arrays, numbers of a
     * procedure and numbers of the program cleared and assigned in a loop, as MUTE10_07 does (a big one too).
     */
    @Test
    fun figurativeConstantsIntoFieldsAndElements() {
        val expected =
            listOf(
                "99999 99999.99 2147483647 99999 999999.999 99999 99999.99 2147483647",
                "-99999 -99999.99 -2147483648 -99999 -999999.999 -99999 -99999.99 -2147483648",
                "0 .00 0 0 .000 0 .00 0",
                "99999 99999.99 999999999 99999 999999.999 99999 99999.99 999999999",
                "99999 99999.99 2147483647 99999 999999.999 99999 99999.99 2147483647",
                "-99999 -99999.99 -2147483648 -99999 -999999.999 -99999 -99999.99 -2147483648",
                "0 .00 0 0 .000 0 .00 0",
                "99999 99999.99 999999999 99999 999999.999 99999 99999.99 999999999",
                "99999 99999.99 2147483647 99999 999999.999 99999 99999.99 2147483647",
                "-99999 -99999.99 -2147483648 -99999 -999999.999 -99999 -99999.99 -2147483648",
                "0 .00 0 0 .000 0 .00 0",
                "99999 99999.99 999999999 99999 999999.999 99999 99999.99 999999999",
                "99999 99999.99 2147483647 99999 999999.999 99999 99999.99 2147483647",
                "-99999 -99999.99 -2147483648 -99999 -999999.999 -99999 -99999.99 -2147483648",
                "0 .00 0 0 .000 0 .00 0",
                "99999 99999.99 999999999 99999 999999.999 99999 99999.99 999999999",
                "99999 -9999999998.99999 99999999999999.9999999",
                ".0000000",
                "7.00000 7.0000000 7",
                "9999999999.99999 12121212121212.1212121 -99999",
                "99999.99 -2147483648 0 12121212121212.1212121",
                "-99999",
            )
        assertSameOutput("runtime/NATIVE320", expected)
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE320"))
        // S2, S5 and S9 displayed by the old runtime, which reads them from its symbol table: what the constants give
        // them must be written back there
        keepingOnTheOldRuntime("runtime/NATIVE320", "%CHAR(S") { assertSameOutput("runtime/NATIVE320", expected) }
    }

    /**
     * A figurative constant which the native runtime hands to the old runtime's assignment at every execution: the same
     * value on both runtimes.
     */
    @Test
    fun figurativeConstantDelegated() {
        for (program in listOf("NATIVE321")) {
            // the old runtime has *LOVAL for 19 digits since jariko issue 1065
            assertSameOutput("runtime/$program", listOf("-9999999999999999999"))
            assertEquals(emptyList(), delegatedStatements("runtime/$program"), program)
        }
    }

    /**
     * DIV, DIV(H) and MVR on a grid of operands (signs, zero dividend, divisor 1 and -1, repeating decimals, halves, values
     * near the limit of a long and beyond it) and of targets (0 to 9 decimals, packed, zoned, integer, fields of data
     * structures, numbers of a procedure): the native runtime computes the common cases on longs, the others on
     * BigDecimal, and must give what the old runtime gives, which is the reference.
     */
    @Test
    fun divisionGrid() {
        val old = outputWithNativeRuntime("runtime/NATIVE324", on = false)
        assertTrue(old.size > 600, "${old.size} lines")
        assertEquals(old, outputWithNativeRuntime("runtime/NATIVE324", on = true))
        // The EVALs of literals beyond a long into the operands are native since NATIVE450
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE324"))
    }

    /**
     * DIV, DIV(H) and MVR into numbers of up to 18 digits, computed on longs: DIV without factor 1, a literal divisor,
     * halves rounded away from zero, divisor 1 and -1, the limits of integer and unsigned targets.
     */
    @Test
    fun divisionOnLongs() {
        assertSameOutput(
            "runtime/NATIVE325",
            listOf("5 2 6 3", "-5.50 -.13 -.12 .13", "-3.33 -.010 -3.33 .010", "127 -128 255 0", "999 -999"),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE325"))
    }

    /**
     * A quotient or a remainder that does not fit its target (digits, the byte range of an integer, a negative into
     * an unsigned), in the main program and in a procedure: the error of the old runtime. DIV by zero (NATIVE326,
     * NATIVE331) is checked natively only.
     */
    @Test
    fun divisionErrors() {
        for (program in listOf("NATIVE326", "NATIVE327", "NATIVE328", "NATIVE329", "NATIVE330", "NATIVE331", "NATIVE332")) {
            if (program == "NATIVE326" || program == "NATIVE331") {
                assertDivByZero("runtime/$program")
            } else {
                assertSameError("runtime/$program")
            }
            assertEquals(emptyList(), delegatedStatements("runtime/$program", failing = true), program)
        }
    }

    /**
     * Calls of procedures in expressions: the data of the program each procedure changes, found once for each
     * procedure (a recursive one included), decides whether the statement reads its other data before the calls, as the
     * old runtime does.
     */
    @Test
    fun procedureDataFoundOnce() {
        assertSameOutput("runtime/NATIVE334", listOf("101", "113", "15", "16", "109", "16", "106"))
        // The statements that read G or H, which the procedure they call changes, before the call: the old runtime runs them
        assertEquals(
            listOf("EvalStmt at line 31", "EvalStmt at line 34", "EvalStmt at line 38"),
            delegatedStatements("runtime/NATIVE334"),
        )
    }

    /**
     * Runs of plain copies (EVAL X = Y with the same decimals), run as one statement each, among strings, decimals,
     * ITER, LEAVE, EXSR, GOTO and loops whose limit a copy changes.
     */
    @Test
    fun copyRuns() {
        assertSameOutput("runtime/NATIVE335", EXPECTED_NATIVE335)
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE335"))
    }

    /** Copies left to the old runtime between runs of copies: each reads what the run before it wrote. */
    @Test
    fun copyRunWithADelegatedCopy() =
        keepingOnTheOldRuntime("runtime/NATIVE335", "DLG = ") {
            assertEquals(listOf(157, 158, 161, 164).map { "EvalStmt at line $it" }, delegatedStatements("runtime/NATIVE335"))
            assertSameOutput("runtime/NATIVE335", EXPECTED_NATIVE335)
        }

    /** An error between two runs of copies: the same error, at the same line, on both runtimes. */
    @Test
    fun errorAmongCopyRuns() = assertSameError("runtime/NATIVE336")

    /**
     * The MUTE time limit of a long loop of copies: InterpreterTimeoutException after the main body on both runtimes.
     * Run as MUTE programs are, which reads the MU* TIMEOUT annotation.
     */
    @Test
    fun timeoutOfALoopOfCopyRuns() {
        val program = java.io.File(javaClass.getResource("/runtime/NATIVE337.rpgle")!!.toURI())
        for (on in listOf(false, true)) {
            val configuration = Configuration(options = Options(muteSupport = true))
            val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
            configuration.jarikoCallback.featureFlagIsOn = { flag ->
                if (flag == FeatureFlag.NativeRuntimeFlag) on else defaultFlags(flag)
            }
            val si = ExtendedCollectorSystemInterface()
            val error = assertFails { executeMuteAnnotations(programSrc = program, systemInterface = si, configuration = configuration) }
            assertTrue(causes(error).any { it.startsWith("InterpreterTimeoutException") }, "on = $on: ${causes(error)}")
            assertEquals(listOf("1000000"), si.displayed.map { it.trim() }, "on = $on")
        }
    }

    /**
     * Indicators added to strings (*INxx, *IN(I), *ON, *OFF, an indicator variable): "1" or "0" at the end, in a loop
     * and in a procedure, a varying string keeping its trailing blank; nothing is handed to the old runtime.
     */
    @Test
    fun indicatorsAddedToStrings() {
        assertSameOutput(
            "runtime/NATIVE338",
            listOf("A1", "A0", "-01-10-01", "21:1 22:0", "X10(1)", "(0)", "[AB 1]", "P5-1"),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE338"))
    }

    /** An indicator on the left of a concatenation: the same error on both runtimes. */
    @Test
    fun indicatorOnTheLeftOfAString() = assertSameError("runtime/NATIVE339")

    /**
     * DO *HIVAL: no limit, ended by LEAVE, GOTO or RETURN; without an index, with a zoned, packed, integer index and
     * one declared in the DO, ITER, nested, the index read after the loop, in a subroutine and in a procedure.
     */
    @Test
    fun doHival() {
        assertSameOutput(
            "runtime/NATIVE340",
            listOf("N=5", "I=7", "K: 3 5 7 9", "L1J2 L2J2 L3J2", "L=3 J=2", "M=4", "P=6"),
        )
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE340"))
    }

    /** DO *HIVAL whose 1-digit index cannot hold 10: the same error on both runtimes, natively. */
    @Test
    fun doHivalIndexOverflow() {
        assertSameError("runtime/NATIVE341")
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE341", failing = true))
    }

    /** DO *HIVAL whose 3I 0 index cannot hold the next value: the same error on both runtimes, natively. */
    @Test
    fun doHivalIntegerIndexOverflow() {
        assertSameError("runtime/NATIVE342")
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE342", failing = true))
    }

    /** DO *HIVAL whose index has decimals: the same output on both runtimes. */
    @Test
    fun doHivalDecimalIndex() {
        assertSameOutput(
            "runtime/NATIVE343",
            listOf("D: 1.50 2.50 3.50 4.50", "D=4.50"),
        )
        // The DO with an index with decimals is native since NATIVE451
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE343"))
    }

    /**
     * CONST parameters, passed as VALUE ones: numbers converted to the type of the parameter (zoned, integer, more
     * decimals, into an integer), strings cut or padded (fixed and varying), fields, elements, expressions, literals
     * and calls as arguments, recursion, CALLP of a procedure without a value, mixed with a VALUE parameter, and a call
     * from PNN (on the old runtime with the hook). A CONST parameter read by CAT (PCT) runs natively too. The test also runs it keeping CALLP inside
     * procedures on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime
     * calls the procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun constParameters() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE344",
                listOf(
                    "246.00 24.68 -84.00 14.00 2.46 10.00 154.00 162.00 12.00",
                    "3 -4 124",
                    "|HELLO||ABCDE||AB   ||XYZ  ||AB   ||HELLO|",
                    "|AB|2|HELLO     |10|AB|2|ABCDEFGHIJ|10",
                    "10 126QW  369 123",
                    "|HELLOX||Q    |",
                ),
            )
            // PCT, whose CONST parameter CAT reads, runs natively since NATIVE451: only the call of PNN is left
            assertEquals(listOf("EvalStmt at line 113"), delegatedStatements("runtime/NATIVE344"))
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE344",
            listOf(
                "246.00 24.68 -84.00 14.00 2.46 10.00 154.00 162.00 12.00",
                "3 -4 124",
                "|HELLO||ABCDE||AB   ||XYZ  ||AB   ||HELLO|",
                "|AB|2|HELLO     |10|AB|2|ABCDEFGHIJ|10",
                "10 126QW  369 123",
                "|HELLOX||Q    |",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE344"))
    }

    /** A procedure assigning its CONST parameter: the error of the old runtime, which runs it. */
    @Test
    fun constParameterAssigned() {
        assertSameError("runtime/NATIVE345")
        assertEquals(listOf("EvalStmt at line 12"), delegatedStatements("runtime/NATIVE345", failing = true))
    }

    /** An argument with more digits than its CONST parameter: the same error on both runtimes, natively. */
    @Test
    fun constArgumentTooLong() {
        assertSameError("runtime/NATIVE346")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE346", failing = true))
    }

    /**
     * Arrays passed by reference: the procedure gets a copy converted to its parameter (fewer elements, fewer
     * decimals), given back at the end of the call when it differs from the array passed; numbers and strings, a
     * procedure that never names its array. A procedure that also names the array passed and an array passed in an
     * expression stay on the old runtime; a recursive one and one called by PCALLER are native (old runtime with the
     * hook). The test also runs it keeping CALLP inside procedures on the old runtime
     * (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the procedures, as before
     * CALLP inside procedures was native.
     */
    @Test
    fun arrayParameters() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE347",
                listOf(
                    "6.75 3.00 4.50 6.00",
                    "|XY  ||XYZ |",
                    "2.200 2.300 3.400 .000",
                    "1.00 3.00",
                    "12.00 132.00",
                ),
            )
            assertEquals(
                listOf("CallPStmt at line 83", "CallPStmt at line 90", "CallPStmt at line 91", "EvalStmt at line 92"),
                delegatedStatements("runtime/NATIVE347"),
            )
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE347",
            listOf(
                "6.75 3.00 4.50 6.00",
                "|XY  ||XYZ |",
                "2.200 2.300 3.400 .000",
                "1.00 3.00",
                "12.00 132.00",
            ),
        )
        assertEquals(listOf("CallPStmt at line 83", "EvalStmt at line 92"), delegatedStatements("runtime/NATIVE347"))
    }

    /** An error in a procedure after it wrote its array parameter: the same error on both runtimes, natively. */
    @Test
    fun arrayParameterError() {
        assertSameError("runtime/NATIVE348")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE348", failing = true))
    }

    /** An array whose element does not fit its parameter: the same error on both runtimes. */
    @Test
    fun arrayArgumentTooLong() {
        assertSameError("runtime/NATIVE349")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE349", failing = true))
    }

    /**
     * An array field of a data structure passed by reference: the procedure's copy given back into the data structure
     * when it differs from the field at the call, a direct change kept otherwise (issue #957), natively; the calls a
     * callback on procedure calls hands to the old runtime give it back the same way.
     */
    @Test
    fun arrayFieldParameter() {
        val expected = listOf("ABC2 6 XYZ", "50 4 6", "50 4 9", "60 4 9")
        assertSameOutput("runtime/NATIVE350", expected)
        assertEquals(
            expected,
            outputWithNativeRuntime("runtime/NATIVE350", on = true) { it.jarikoCallback.onEnterFunction = { _, _, _ -> } },
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE350"))
    }

    /** An array given back that does not fit the array passed: the same error on both runtimes, natively. */
    @Test
    fun arrayGivenBackTooLong() {
        assertSameError("runtime/NATIVE351")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE351", failing = true))
    }

    /**
     * RETURN without a value ends a procedure without a value: in a SELECT, in subroutines, in a loop, with parameters
     * given back after it; the end of a call leaves RT and LR as they are (jariko issue 1007).
     */
    @Test
    fun returnWithoutValue() {
        assertSameOutput("runtime/NATIVE352", listOf("1 1004 9 14", "1 2 0 2 0 1"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE352"))
    }

    /**
     * A program exiting in RT mode that calls a procedure runs its *INZSR at the first call only: the end of the
     * procedure does not count it as not run (jariko issue 1009), natively too.
     */
    @Test
    fun procedureCallInRtProgram() = assertSameOutput("runtime/NATIVE353", listOf("INZ"))

    private val expectedProgramActivation =
        listOf(
            "01 RT INZ=1 RUN=1 IN50=1 IN60=0",
            "02 RT INZ=1 RUN=2 IN50=0 IN60=1",
            "03 LR INZ=1 RUN=3 IN50=0 IN60=1",
            "04 RT INZ=1 RUN=1 IN50=1 IN60=0",
            "05 RT INZ=1 RUN=2 IN50=0 IN60=1",
        )

    /**
     * A program called by a program (jariko issue 1009): ended with RT it stays active, so at the next call its
     * *INZSR does not run again and its variables and indicators are as it left them; ended with LR it starts again
     * from scratch. The called program runs natively, its procedure and indicators included.
     */
    @Test
    fun programActivationFromAProgram() {
        assertSameOutput("runtime/NATIVE381", expectedProgramActivation)
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE382"))
    }

    /** The same calls made from Java, each one a request of its own: the state of the program goes through the storage. */
    @Test
    fun programActivationFromJava() {
        for (on in listOf(false, true)) {
            val configuration = Configuration(memorySliceStorage = MemoryStorage())
            val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
            configuration.jarikoCallback.featureFlagIsOn = { flag ->
                if (flag == FeatureFlag.NativeRuntimeFlag) on else defaultFlags(flag)
            }
            val actual =
                expectedProgramActivation.map { line ->
                    val mode = line.substring(3, 5)
                    val result = getProgram(nameOrSource = "runtime/NATIVE382").singleCall(listOf(mode, ""), configuration)!!
                    "${line.substring(0, 6)}${result.parmsList[1].trimEnd()}"
                }
            assertEquals(expectedProgramActivation, actual, if (on) "native runtime" else "old runtime")
        }
    }

    /**
     * Indicators and varying strings passed to procedures: by reference a copy of the argument, given back at the end
     * of the call only to a variable and only when it changed (not to *INxx, literals or expressions); a call in an
     * expression runs natively, *NOPASS passed or left out too. The test also runs it keeping CALLP inside procedures
     * on the old runtime (keepingCallPInProceduresOnTheOldRuntime: "the hook"), so that the old runtime calls the
     * procedures, as before CALLP inside procedures was native.
     */
    @Test
    fun indicatorParameters() {
        // A CALLP inside a procedure kept on the old runtime: the procedure calling the others runs there
        keepingCallPInProceduresOnTheOldRuntime {
            assertSameOutput(
                "runtime/NATIVE355",
                listOf("|010", "|10", "3 11", "|00", "AB 0CD 1EF 1", "GH 11", "|abc||abcdefghij|abx", "21 10", "|0"),
            )
            assertEquals(
                listOf("CallPStmt at line 107"),
                delegatedStatements("runtime/NATIVE355"),
            )
        }
        // Natively since a CALLP inside a procedure is native
        assertSameOutput(
            "runtime/NATIVE355",
            listOf("|010", "|10", "3 11", "|00", "AB 0CD 1EF 1", "GH 11", "|abc||abcdefghij|abx", "21 10", "|0"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE355"))
    }

    /** An error in a procedure after it wrote its indicator parameter: the same error on both runtimes, natively. */
    @Test
    fun indicatorParameterError() {
        assertSameError("runtime/NATIVE356")
        // DSPLY of an indicator variable, never reached, native too (since NATIVE403)
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE356", failing = true))
    }

    /**
     * Strings and numbers passed by reference, by CALLP and in expressions: a copy of the argument, given back right
     * after the call (before the rest of the expression) only to a variable and only when it changed, coerced to it (a
     * varying variable passed to a fixed-length parameter gets it padded back); a variable read before a call that
     * gives it back stays on the old runtime; a procedure (PCALLER) gets values back natively too.
     */
    @Test
    fun referenceParameters() {
        assertSameOutput(
            "runtime/NATIVE357",
            listOf(
                "4 12 4",
                "11 23 E 13",
                "|ab        ab        |cd        |10",
                "2 2 10 10cd        |",
                "|abx|abx abx|abxx| abxx",
                "6 0",
                "16",
            ),
        )
        assertEquals(
            listOf("EvalStmt at line 59", "EvalStmt at line 96"),
            delegatedStatements("runtime/NATIVE357"),
        )
    }

    /**
     * An error in a procedure called in an expression after it wrote its string and numeric parameters passed by
     * reference: the same error on both runtimes, the call running natively.
     */
    @Test
    fun referenceParameterError() {
        assertSameError("runtime/NATIVE358")
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE358", failing = true))
    }

    /**
     * Procedures returning an indicator: the condition of their RETURN, read natively as a condition (EVAL into an
     * indicator, IF, recursion); a concatenation with the value stays on the old runtime.
     */
    @Test
    fun indicatorReturns() {
        assertSameOutput("runtime/NATIVE359", listOf("R01", "E4 O3", "Y A1"))
        assertEquals(listOf("IfStmt at line 45", "EvalStmt at line 48"), delegatedStatements("runtime/NATIVE359"))
    }

    /**
     * Calls leaving out *NOPASS parameters, by CALLP and in expressions: %PARMS of the running call (recursion with
     * different counts included), a parameter left out read as its blank value, nothing given back to it.
     */
    @Test
    fun noPassParameters() {
        assertSameOutput("runtime/NATIVE360", listOf("R 1:0||0 2:5||0 3:6|ab|2 1:0||0 7abz", "121 2"))
        assertEquals(emptyList(), delegatedStatements("runtime/NATIVE360"))
    }

    /**
     * MUDRNRAPU00268: P_Test, with a CONST string and two *NOPASS parameters by reference (an indicator and a string)
     * passed literals, in the condition of an IF: nothing is given back, the call runs natively.
     */
    @Test
    fun noPassLiteralArguments() {
        assertSameOutput("smeup/MUDRNRAPU00268", listOf("ok"))
        assertEquals(listOf(), delegatedStatements("smeup/MUDRNRAPU00268"))
        // The same after a failed call made by the old runtime
        keepingOnTheOldRuntime("smeup/MUDRNRAPU00268", "'ERRORPGM'") {
            assertSameOutput("smeup/MUDRNRAPU00268", listOf("ok"))
            assertEquals(listOf("CallStmt at line 26"), delegatedStatements("smeup/MUDRNRAPU00268"))
        }
    }

    /**
     * A Java program called from a subroutine, NATSPY, which records what it sees of the execution context: the
     * subroutines running and the runs of each subroutine the analytics context counts (subroutine|microseconds|runs,
     * without the time).
     */
    private fun subroutineSpy(seen: MutableList<String>) =
        JvmMockProgram("NATSPY") { _, _ ->
            val running = MainExecutionContext.getSubroutineStack().map { it.name }
            val runs =
                MainExecutionContext
                    .getAnalyticsLoggingContext()!!
                    .generateCompleteReport()
                    .filter { it.entry.action == "EXSR CALL" }
                    .map { it.renderContent("|").split('|').let { (name, _, hits) -> "$name=$hits" } }
                    .sorted()
            seen += "running $running, runs $runs"
            emptyList()
        }

    /** The output of [programName], followed by what [subroutineSpy] saw and by the traces of subroutines, when [traced]. */
    private fun spiedRun(
        programName: String,
        on: Boolean,
        traced: Boolean = false,
    ): List<String> {
        val seen = mutableListOf<String>()
        val configuration = Configuration()
        val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
        configuration.jarikoCallback.featureFlagIsOn = { flag ->
            if (flag == FeatureFlag.NativeRuntimeFlag) on else defaultFlags(flag)
        }
        if (traced) {
            configuration.jarikoCallback.acceptJarikoTrace = { it.kind == JarikoTraceKind.ExecuteSubroutine }
            configuration.jarikoCallback.startJarikoTrace = { seen += "start ${it.description}" }
            configuration.jarikoCallback.finishJarikoTrace = { seen += "finish" }
        }
        val si = ExtendedCollectorSystemInterface(jvmMockPrograms = listOf(subroutineSpy(seen)))
        return outputOf(programName, si = si, configuration = configuration) + seen
    }

    /**
     * Subroutines of the main program and of a procedure run natively, as a Java program called from one sees them: the
     * subroutine stack and the runs the analytics context counts; the traces of the subroutines when the configuration
     * accepts them; and the same again when the program, compiled once, runs a second time (its own counts, not added
     * to those of the first run).
     */
    @Test
    fun subroutinesSeenFromOutside() {
        val expected = listOf("3", "20", "running [SPYSR], runs [ADD1=3, INC=2]")
        assertEquals(expected, spiedRun("runtime/NATIVE333", on = false), "old runtime")
        assertEquals(expected, spiedRun("runtime/NATIVE333", on = true), "native runtime")
        val traced =
            listOf("3", "20") + List(3) { listOf("start ADD1", "finish") }.flatten() + List(2) { listOf("start INC", "finish") }.flatten() +
                listOf("start SPYSR", expected.last(), "finish")
        assertEquals(traced, spiedRun("runtime/NATIVE333", on = false, traced = true), "old runtime, traced")
        assertEquals(traced, spiedRun("runtime/NATIVE333", on = true, traced = true), "native runtime, traced")
        var delegated: List<String>? = null
        NativeRuntime.compiled = { cu, statements ->
            if (cu.procedureName == null) delegated = statements?.map { "${it::class.simpleName} at line ${it.position?.start?.line}" }
        }
        try {
            spiedRun("runtime/NATIVE333", on = true)
        } finally {
            NativeRuntime.compiled = null
        }
        // The CALL of the Java program runs natively too (NATIVE473): nothing is handed to the old runtime
        assertEquals(listOf(), delegated)
        // Twice in the same system interface, which keeps the program: compiled once, each run counts its own runs
        val seen = mutableListOf<String>()
        val spy = subroutineSpy(seen)
        val si =
            object : JavaSystemInterface() {
                override fun findProgram(name: String) = if (name == "NATSPY") spy else super.findProgram(name)
            }
        val configuration = Configuration()
        val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
        configuration.jarikoCallback.featureFlagIsOn = { flag ->
            if (flag == FeatureFlag.NativeRuntimeFlag) true else defaultFlags(flag)
        }
        var compiles = 0
        NativeRuntime.compiled = { cu, _ -> if (cu.procedureName == null) compiles++ }
        try {
            repeat(2) { executePgm("runtime/NATIVE333", configuration = configuration, systemInterface = si) }
        } finally {
            NativeRuntime.compiled = null
        }
        assertEquals(1, compiles, "NATIVE333 compiled once")
        assertEquals(List(2) { expected.last() }, seen)
        assertEquals(List(2) { expected.dropLast(1) }.flatten(), si.consoleOutput.map { it.trim() })
    }

    /**
     * Binary fields with decimals (issue #988) and the initial values of data structures (issue #980), as the old runtime
     * gives them since both were fixed: a standalone `7B 2` assigned, added to, moved to and from strings; binary
     * fields with decimals of a structure with INZ; structures local to a procedure new at every call (a `LIKEDS(X)
     * INZ` one with the defaults of the types, not the INZ of X; a varying array field with its INZ in each element,
     * length 2 before 'ab'), RESET to their INZ. LOC runs natively; LOCA, which reads array fields of its local
     * structures, on the old runtime.
     */
    @Test
    fun binaryDecimalsAndInitialValues() {
        assertSameOutput(
            "runtime/NATIVE361",
            listOf(
                "B1 12345.67",
                "B2 24691.34",
                "B3 [   2469134]",
                "B4 24612.34",
                "D1 10.800 .0 12.3",
                "D2 [ 000010800]",
                "1.25 0 0[   ]2 ab|1.5 2.25 9 zz|1.25 0|\u0000\u0002ab  \u0000\u0002ab",
                "1.25 0 0[   ]2 ab|3.0 3.25 9 zz|1.25 0|\u0000\u0002ab  \u0000\u0002ab",
                ".00 0 2 ab ab|1.50 zz|.00 0 ab",
                ".00 0 2 ab ab|3.00 zz|.00 0 ab",
            ),
        )
        // LOCA too since NATIVE388 (array fields of local structures)
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE361"))
    }

    /**
     * The programs develop checks against the IBM i output for issues #980 and #988 (Ibmi980Test, Ibmi988Test) give
     * the same output on both runtimes. Nothing of IBMI980 stays on the old runtime: elements of array fields of a
     * structure with occurrences read into strings are native since NATIVE442 (elements of varying array fields since
     * NATIVE388, %LEN of varying fields since NATIVE399); %CHAR of %XFOOT (IBMI988B) since NATIVE395; RESET of a field
     * (IBMI980B) since NATIVE426.
     */
    @Test
    fun ibmi980And988Programs() {
        for (program in listOf("IBMI980", "IBMI980B", "IBMI988", "IBMI988B")) {
            assertEquals(outputWithNativeRuntime(program, on = false), outputWithNativeRuntime(program, on = true), program)
        }
        // Elements of array fields of a structure with occurrences read into strings since NATIVE442
        assertEquals(listOf(), delegatedStatements("IBMI980"))
        // RESET of a field is native since NATIVE426
        assertEquals(
            listOf(),
            delegatedStatements("IBMI980B")!!.filter {
                !it.startsWith("EvalStmt")
            },
        )
        assertEquals(emptyList(), delegatedStatements("IBMI988"))
        // SORTA of array fields of a data structure is native (by value for binary elements), and %CHAR of their
        // %XFOOT since NATIVE395
        assertEquals(emptyList(), delegatedStatements("IBMI988B"))
    }

    /**
     * RETURN with a value in the middle of a procedure (IF/ELSEIF/ELSE, SELECT, nested loops, a subroutine, a
     * recursion, conditioned by an indicator): natively when the procedure cannot end without one; PNOELSE, whose last
     * statement is an IF without ELSE, stays on the old runtime.
     */
    @Test
    fun returnNotLast() {
        assertSameOutput("runtime/NATIVE362", listOf("1 -1 0", "10 20 300", "23 -1", "120", "|ONE|MANY|", "PN", "5 7", "30"))
        assertEquals(listOf("EvalStmt at line 88"), delegatedStatements("runtime/NATIVE362"))
    }

    /** A procedure with a value ending without a RETURN: the old runtime gives no value, the same error natively. */
    @Test
    fun procedureEndingWithoutReturn() {
        assertSameError("runtime/NATIVE363")
        assertEquals(listOf("EvalStmt at line 14"), delegatedStatements("runtime/NATIVE363", failing = true))
    }

    /**
     * Arrays passed by reference to procedures called in expressions: a copy, given back right after the call, seen
     * by a call on its right; an expression also reading the array stays on the old runtime.
     */
    @Test
    fun arrayArgumentsInExpressions() {
        assertSameOutput(
            "runtime/NATIVE364",
            listOf(
                "6.75 2.50 5.00 6.00",
                "40.50 10.00 20.00 24.00",
                "74.00 20.00 40.00 48.00",
                "BIG",
                "40.00 40.00",
                "20 1.200 2.500 9.900 .000",
            ),
        )
        assertEquals(listOf("EvalStmt at line 37"), delegatedStatements("runtime/NATIVE364"))
    }

    /** An array given back by a call in an expression that does not fit the array passed: the same error, natively. */
    @Test
    fun arrayGivenBackTooLongInExpression() {
        assertSameError("runtime/NATIVE365")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE365", failing = true))
    }

    /**
     * Programs of the test suite with RETURN not last or arrays passed in expressions: £MUGTP of T02_A70_P01 (its last
     * statement an IF whose blocks all return) and CALL1 of PROCEDURE_G run natively. Compiled (serialized AST) too:
     * there £MUGTP declares its CONST parameter XCA with another instance among its data, found by name (EVAL OSZ =
     * XCA, OSZ a STATIC string).
     */
    @Test
    fun returnNotLastInSuitePrograms() {
        assertEquals(listOf(), delegatedStatements("PROCEDURE_G"))
        assertEquals(listOf(), delegatedStatements("smeup/T02_A70_P01"))
        assertSameOutput("smeup/T02_A70_P01", listOf("1", "3"))
    }

    /**
     * Procedures returning an array (a local array, new at every call, or an array parameter), assigned by EVAL to an
     * array of the program of the same or another type and DIM, or added to one by +=, or to a local array of a
     * procedure (PWRAP): natively.
     */
    @Test
    fun arrayReturns() {
        assertSameOutput(
            "runtime/NATIVE366",
            listOf(
                ".50 1.00 1.50",
                "1.000 2.000 3.000 9.000 9.000",
                "2 4",
                ".00 1.00 1.50",
                "|AB  |CDEF|",
                ".00 .00 .00",
                "5.00 .00 .00",
                "4.00 .00 .00",
                "4.50 1.00 1.50",
                "1.00 2.00 3.00",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE366"))
    }

    /** An array returned whose elements do not fit the array assigned: the same error on both runtimes, natively. */
    @Test
    fun arrayReturnedTooLong() {
        assertSameError("runtime/NATIVE367")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE367", failing = true))
    }

    /** Programs of the test suite returning arrays: CALL1 of PROCEDURE_H and TOTAL_EVAL of PROCEDURE_K run natively. */
    @Test
    fun arrayReturnsInSuitePrograms() {
        assertEquals(listOf(), delegatedStatements("PROCEDURE_H"))
        // DSPLY of an indicator variable, twice, native too (since NATIVE403)
        assertEquals(listOf(), delegatedStatements("PROCEDURE_K"))
    }

    /**
     * Parameters passed by reference given back by calls in expressions inside procedures: to locals, parameters and
     * variables of the program, in recursion, strings and indicators; a local read before the call that gives it back,
     * a numeric local of another type stay on the old runtime. A data structure of the program passed from a procedure
     * to a string parameter by reference gets its value back.
     */
    @Test
    fun referenceParametersInProcedures() {
        assertSameOutput(
            "runtime/NATIVE368",
            listOf("6 11", "30 3", "8 4", "101 102", "|abx|abx 10 cd        |", "0 0", "3", "4", "XYZ UVW", "2 maaz"),
        )
        assertEquals(listOf("EvalStmt at line 82", "EvalStmt at line 89"), delegatedStatements("runtime/NATIVE368"))
    }

    /**
     * Arrays passed and returned in calls inside procedures: arrays of the procedure (locals, parameters, recursion) and
     * of the program, EVAL of an array returned into an array of the procedure; an element read after the call that
     * gives its array back stays on the old runtime.
     */
    @Test
    fun arraysInProcedures() {
        assertSameOutput(
            "runtime/NATIVE369",
            listOf(
                "2.00 4.00 6.00 12.00|5.00 6.00|5.00 6.00 7.00 9.00",
                "12.00 2.00 4.00 6.00",
                "24.00 4.00 8.00 12.00",
                "6.00",
                "2.00 31.00 8.00 12.00",
                "4.00",
            ),
        )
        assertEquals(listOf("EvalStmt at line 63"), delegatedStatements("runtime/NATIVE369"))
    }

    /** An array returned whose elements do not fit the array of a procedure: the same error on both runtimes, natively. */
    @Test
    fun arrayReturnedTooLongInProcedure() {
        assertSameError("runtime/NATIVE370")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE370", failing = true))
    }

    /**
     * %CHAR of calls of procedures whose RETURN adds a call: native when the call gives the scale the old runtime gives
     * it (recursion included); a call of a procedure returning a division, or a product with a call whose value has
     * another scale on the old runtime (a blank element), stays on the old runtime.
     */
    @Test
    fun charOfCallsInReturns() {
        assertSameOutput("runtime/NATIVE371", listOf("7.50 3.75 2", "2.50", "1.3333333333333333333333333333333333", ".00"))
        assertEquals(listOf("EvalStmt at line 43", "EvalStmt at line 49"), delegatedStatements("runtime/NATIVE371"))
    }

    /**
     * CALLP inside procedures: parameters passed by reference given back to locals, parameters and variables of the
     * program (numbers, strings, indicators, arrays), *NOPASS left out and %PARMS, recursion (before any RETURN of the
     * procedure too), calls in the arguments of a CALLP; a local read before a call in the arguments that gives it a
     * value back, and a CALLP of a procedure that does not run natively, keep the procedure on the old runtime.
     */
    @Test
    fun callPInProcedures() {
        val expected = listOf("7 abx|ok!       |0", "50", "8 8 mx", "2 4 6|20 40 60", "10 20 5", "3 24", "6 4", "13", "hi", "1")
        assertSameOutput("runtime/NATIVE372", expected)
        assertEquals(listOf("EvalStmt at line 102"), delegatedStatements("runtime/NATIVE372"))
        // PSAY kept on the old runtime: so is PCALLS, which calls it
        keepingOnTheOldRuntime("runtime/NATIVE372", "T             DSPLY") {
            assertSameOutput("runtime/NATIVE372", expected)
            assertEquals(listOf("EvalStmt at line 102", "EvalStmt at line 106"), delegatedStatements("runtime/NATIVE372"))
        }
    }

    /**
     * Data structure subfields passed by reference (fixed, varying, numeric, qualified, of an OCCURS structure), by CALLP
     * and in expressions, from the main program and from a procedure: the copy goes back into the structure when the
     * procedure changed it, a direct change through the name of the subfield is kept otherwise (issue #957). All
     * natively, POCC too, which makes another occurrence current during the call.
     */
    @Test
    fun subfieldArguments() {
        val expected = listOf("new   |xyz|3|2.50", "new |11", "21 5", "dir   |par", "36 12", "new   |5.00|13")
        assertSameOutput("runtime/NATIVE376", expected)
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE376"))
    }

    /**
     * Fields of data structures passed by reference: every type, parameters of other types and lengths, overlaid fields,
     * a structure given new storage by the procedure, occurrences, arrays, `DS.FIELD`, fields of structures local to a
     * procedure, recursion; all natively, but a field read before a call that changes it and a structure passed with a field of it. The calls a callback on
     * procedure calls hands to the old runtime give the values back the same way, and so do those that find another
     * function than the one compiled, from the main program and from a native procedure.
     */
    @Test
    fun fieldsByReference() {
        val expected =
            listOf(
                "2.50 3.50 5 6",
                "2.00 3.00",
                "xyzdef|zd",
                "xyzdef|v+|26",
                "on",
                "12ZZef|",
                "4.00 second",
                "77.00",
                "1 1xyz 05",
                "9 0",
                "21 5",
                "0 0",
                "22",
                "70",
                "54",
                "6long  |",
                "10",
                "abcdef",
                "123xyz",
                "6long  5",
                "2.00xyz  9 5|00200xyz  000005000 11",
                "60",
                "78.00 xyz  22 10 671 61",
            )
        assertSameOutput("runtime/NATIVE498", expected)
        assertEquals(
            listOf("EvalStmt at line 188", "EvalStmt at line 198", "EvalStmt at line 203", "EvalStmt at line 205"),
            delegatedStatements("runtime/NATIVE498"),
        )
        assertEquals(
            expected,
            outputWithNativeRuntime("runtime/NATIVE498", on = true) { it.jarikoCallback.onEnterFunction = { _, _, _ -> } },
        )
        assertEquals(expected, outputCallingOtherFunctions("runtime/NATIVE498", setOf("LOCALS", "GLOBALS", "REC")))
    }

    /** A field with more digits than the parameter it is passed to by reference: the same error, after a native call. */
    @Test
    fun fieldTooLongForItsParameter() {
        assertSameError("runtime/NATIVE499")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE499", failing = true))
    }

    /** The program that verified issue #957 on IBM i: all its calls run natively. */
    @Test
    fun fieldsByReferenceOfIbmi957() {
        val old = outputWithNativeRuntime("IBMI957", on = false)
        assertEquals("A01 11.75", old.first())
        assertEquals(old, outputWithNativeRuntime("IBMI957", on = true))
        assertEquals(listOf(), delegatedStatements("IBMI957"))
    }

    /**
     * OCCUR in procedures (NATIVE501), natively: the occurrence the whole program then sees, one that does not exist
     * with and without the indicator, a data structure without OCCURS, a number beyond an Int. On the old runtime: a
     * field read before a call that changes the occurrence, a number with decimals, a data structure whose name another
     * procedure declares too (the old runtime finds the data of the caller).
     */
    @Test
    fun occurInProcedures() {
        fun mode(value: Long) = mapOf("MODE" to IntValue(value))
        val expected = listOf("20 20", "60", "40", "none 10", "none 10", "there 30", "60 20", "11")
        for (on in listOf(false, true)) {
            assertEquals(expected, outputWithNativeRuntime("runtime/NATIVE501", on, initialValues = mode(0)), "native runtime $on")
        }
        val errors =
            listOf(
                "ArrayIndexOutOfBoundsException: occurrence value: 4 cannot be greater than occurs: 3",
                "IllegalArgumentException: OCCUR not supported. PLAIN must be a DS defined with OCCURS keyword",
                "NumberFormatException: For input string: \"9999999999\"",
                "IllegalArgumentException: DecimalValue(value=2.00) must be an occurrence or a reference to",
                "IllegalArgumentException: Cannot find searched value for DataDefinition(name=H1,",
            )
        errors.forEachIndexed { i, error ->
            val (old, native) =
                listOf(false, true).map { on ->
                    causes(assertFails { outputWithNativeRuntime("runtime/NATIVE501", on, initialValues = mode(i + 1L)) })
                }
            assertTrue(old.last().startsWith(error), "mode ${i + 1}: ${old.last()}")
            assertEquals(old, native, "mode ${i + 1}")
        }
        assertEquals(
            listOf("EvalStmt at line 52", "CallPStmt at line 76", "CallPStmt at line 92", "CallPStmt at line 94"),
            delegatedStatementsOf("runtime/NATIVE501") {
                outputWithNativeRuntime("runtime/NATIVE501", on = true, initialValues = mode(0))
            },
        )
    }

    /**
     * STATIC data of a procedure passed by reference to another one, which gets its value back when the call changes it,
     * natively too, in a procedure without loops and in one with a loop.
     */
    @Test
    fun staticDataByReference() {
        for ((mode, expected) in listOf(1L to listOf("7", "8"), 2L to listOf("71", "72", "73", "8"))) {
            fun run(on: Boolean) = outputWithNativeRuntime("runtime/NATIVE500", on, initialValues = mapOf("MODE" to IntValue(mode)))
            assertEquals(expected, run(on = false), "mode $mode, old runtime")
            assertEquals(expected, run(on = true), "mode $mode, native runtime")
            assertEquals(listOf(), delegatedStatementsOf("runtime/NATIVE500") { run(on = true) }, "mode $mode")
        }
    }

    /**
     * STATIC data given back in every form (STATICREF, also run by InterpreterTest): numbers, strings and indicators
     * and the fields named DS.FIELD natively; the procedures with STATIC arrays, a whole data structure, its fields named
     * alone or occurrences run on the old runtime. The same when the old runtime makes the calls of the native procedures.
     */
    @Test
    fun staticDataGivenBack() {
        val expected = outputWithNativeRuntime("STATICREF", on = false)
        assertEquals(listOf("num 8", "num 99", "num 11"), expected.take(3))
        assertEquals("main 100", expected.last())
        assertEquals(expected, outputWithNativeRuntime("STATICREF", on = true))
        assertEquals(listOf(83, 84, 87, 88, 90).map { "CallPStmt at line $it" }, delegatedStatements("STATICREF"))
        val callers = setOf("NUM", "OTHER", "CALLER", "CONV", "LOOP5", "REC", "STRS", "IND")
        assertEquals(expected, outputCallingOtherFunctions("STATICREF", callers))
    }

    /**
     * Values passed by reference in calls that native procedures make, when the system interface gives another function
     * than the one compiled, so that the old runtime makes the call: the locals and parameters passed (numbers, strings,
     * indicators, arrays) get their values back all the same.
     */
    @Test
    fun callsOfOtherFunctionsInProcedures() {
        for ((program, compiled) in OTHER_FUNCTIONS) {
            assertEquals(outputWithNativeRuntime(program, on = false), outputCallingOtherFunctions(program, compiled), program)
        }
    }

    /**
     * The output of [programName] on the native runtime with a system interface that gives a new function at every call
     * but for the procedures [compiled]: the native runtime runs only these.
     */
    private fun outputCallingOtherFunctions(
        programName: String,
        compiled: Set<String>,
    ): List<String> {
        val si =
            object : ExtendedCollectorSystemInterface() {
                override fun findFunction(
                    globalSymbolTable: ISymbolTable,
                    name: String,
                ): Function? {
                    val function = super.findFunction(globalSymbolTable, name)
                    return if (name.uppercase() in compiled) function else RpgFunction((function as RpgFunction).compilationUnit)
                }
            }
        return outputWithNativeRuntime(programName, on = true, si = si)
    }

    /** An error in a procedure called by CALLP from a procedure, after it wrote its parameters: the same error, natively. */
    @Test
    fun callPErrorInProcedure() {
        assertSameError("runtime/NATIVE373")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE373", failing = true))
    }

    /**
     * An argument of a CALLP inside a procedure with more digits than its parameter: the old runtime makes the call and
     * reports the error, from a procedure that runs natively.
     */
    @Test
    fun callPArgumentTooLongInProcedure() {
        assertSameError("runtime/NATIVE374")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE374", failing = true))
    }

    /**
     * EVAL ARR += P() into arrays of procedures (locals, a parameter given back), P returning an array longer or shorter
     * than the array; an array passed to the call added to it stays on the old runtime.
     */
    @Test
    fun plusArrayCallInProcedures() {
        assertSameOutput(
            "runtime/NATIVE375",
            listOf("6.00 8.00 10.00|2.00 4.00|3.00 5.00 7.00 9.00", "11.00 13.00 15.00", "3.00 6.00 9.00"),
        )
        assertEquals(listOf("EvalStmt at line 36"), delegatedStatements("runtime/NATIVE375"))
    }

    /**
     * Named constants of the program (numeric, decimal, negative, big, string, hex) in EVAL, DO, IF and RETURN, in the
     * main program and in procedures (one hiding a constant with its own data); arrays of procedures with INZ (number,
     * decimal, string, INZ without a value) new at every call; strings assigned to numbers (%CHAR of a number and of an
     * indicator, a string of digits) in the main program and in a procedure. A STATIC array keeps its procedure on the
     * old runtime.
     */
    @Test
    fun constantsInzArraysAndStringsIntoNumbers() {
        assertSameOutput(
            "runtime/NATIVE377",
            listOf(
                "14.25 922337203670005 ABC1C2 5 1.25 2.50",
                "72.50 ABC1C2ABC1 18",
                "7 7 1.50 [ab ||0]",
                "7 7 1.50 [ab ||0]",
                "5 6",
                "[]",
                "15.25 1 0 42 49",
            ),
        )
        assertEquals(
            listOf("EvalStmt at line 80", "EvalStmt at line 81", "EvalStmt at line 90"),
            delegatedStatements("runtime/NATIVE377"),
        )
    }

    /**
     * A varying array of a procedure with INZ('xy'): the old runtime refuses the elements it makes, the procedure stays
     * there (the same error).
     */
    @Test
    fun varyingArrayWithInzError() {
        assertSameError("runtime/NATIVE379")
        assertEquals(listOf("EvalStmt at line 9"), delegatedStatements("runtime/NATIVE379", failing = true))
    }

    /** A string that is not an integer assigned to an integer in a procedure: the same error, natively. */
    @Test
    fun stringIntoNumberError() {
        assertSameError("runtime/NATIVE378")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE378", failing = true))
    }

    /**
     * EVAL %SUBST(S:start:length) = value natively, into strings of the program and of procedures: fixed and varying
     * variables, fields of structures (of the program, DS.FIELD, of a local structure named alone), array elements, a
     * start and a length computed, a value read from S itself, no length; a value longer than the length is put in
     * whole and S cut. The old runtime follows IBM i since issue #1026 (see Ibmi1026Test), the native one does not: its
     * output only.
     */
    @Test
    fun substTargets() {
        assertEquals(
            listOf(
                "ABxyEFGHIJ|Q  yEFGHIJ|1234 yEFGH|1234 yEZ  |",
                "bcybcyEZ  |XYippO|6",
                "1..456|vwxQ |1bcda2 dab3d",
                "1hello56|abcdef|xyzABz|LLhe|Qqqq|bcybcyEZ !",
                "1ab   56|abcdef|xyzABz|LLab|Qqqq|bcybcyEZ !",
            ),
            outputWithNativeRuntime("runtime/NATIVE383", on = true),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE383"))
    }

    /**
     * EVAL %SUBST(S:start:length) = value with characters outside S: a fixed string in a procedure, a varying string
     * shorter than the range in the main program. An error natively too, without the status 00100 of the old runtime (#1026).
     */
    @Test
    fun substTargetErrors() {
        assertFails { outputWithNativeRuntime("runtime/NATIVE384", on = true) }
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE384", failing = true))
        assertFails { outputWithNativeRuntime("runtime/NATIVE385", on = true) }
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE385", failing = true))
    }

    /**
     * MOVEL and MOVE into structures local to a procedure, natively: literals shorter and longer than the structure,
     * (P), a parameter, another local structure, a string of the program; new storage at every call.
     */
    @Test
    fun moveIntoLocalStructures() {
        val expected = "XYc|123|129|Q     |XYc129|ABCDEF|ABogrm"
        assertSameOutput("runtime/NATIVE386", listOf(expected, expected))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE386"))
    }

    /**
     * Procedures returning a data structure natively, one of their own or one of the program, and EVAL DS = P() into
     * structures of the program (the same, shorter, longer) and of a procedure: the target gets a copy (issue #978).
     */
    @Test
    fun structureReturns() {
        assertSameOutput("runtime/NATIVE387", listOf("local5|5|local6|6|loca|local7007   |", "glob|42|43|8"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE387"))
    }

    /**
     * Array fields of data structures local to a procedure (`LD.ZA(K)`), natively: zoned (also by `+=`), packed, binary,
     * integer (stored as its digits, issue #1008), fixed and varying string elements, of a QUALIFIED INZ structure and a
     * LIKEDS one assigned a structure of the program, %LEN, RESET, new storage at every call; and varying array fields
     * of structures of the program (`VY(2)`, `GD.GV(1)`), cut to their length.
     */
    @Test
    fun localStructureArrayFields() {
        assertSameOutput(
            "runtime/NATIVE388",
            listOf(
                "0 .00 0 4gv|2.75 101 1.50 c1  v12 2L1;4.25 201 2.50 c2  abcd4 3L2;97 3|0.",
                "0 .00 0 4gv|3.75 102 1.50 c1  v12 3L1;5.25 202 2.50 c2  abcd4 4L2;97 3|0.",
                "4 xyz1 0 [] 1 q",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE388"))
    }

    /** An element of an array field of a local structure read and written past the array: the same errors, natively. */
    @Test
    fun localStructureArrayFieldErrors() {
        assertSameError("runtime/NATIVE389")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE389", failing = true))
        assertSameError("runtime/NATIVE390")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE390", failing = true))
    }

    /**
     * MOVEA in a procedure of its own array (a local, a parameter) into a data structure of the program (DTAREAPROC),
     * natively: as long as the structure, longer (cut), shorter (the rest kept).
     */
    @Test
    fun moveaOwnArrays() {
        assertSameOutput("runtime/NATIVE391", listOf("Foo  Bar  |Foo  B|Foo  Bar  zzzz|Foo |", "gg1gg2ar  zzzz|g2ar  zzzz"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE391"))
    }

    /**
     * Procedures calling themselves before any of their RETURN statements: natively when all of them return a numeric
     * variable of the same decimals (FAC); MIX, whose RETURN statements give 2 and 0 decimals, stays on the old runtime.
     */
    @Test
    fun recursionBeforeReturn() {
        assertSameOutput("runtime/NATIVE392", listOf("36.00 1.50", "7.50"))
        assertEquals(listOf("EvalStmt at line 29"), delegatedStatements("runtime/NATIVE392"))
    }

    /**
     * Named constants a procedure declares (a string, a hexadecimal one, numbers, one hiding a constant of the program)
     * read in its statements: natively, the values of their literals.
     */
    @Test
    fun procedureConstants() {
        assertSameOutput("runtime/NATIVE393", listOf("ab 0D|0|9.75 found 2 eq 9.75", "ab 0D|0|9.75 found 2 eq 9.75", "100"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE393"))
    }

    /** CLEAR of arrays a procedure declares (numbers, fixed and varying strings) and of an array parameter, natively. */
    @Test
    fun localArrayClear() {
        assertSameOutput("runtime/NATIVE394", listOf("6.0 7.0|xy|ab 3 .0|.0 [  ] 0 [   ]", "[   |   ]"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE394"))
    }

    /** XFOOT, %XFOOT and SORTA of arrays a procedure declares and of an array parameter, natively. */
    @Test
    fun localArrayXFoot() {
        assertSameOutput("runtime/NATIVE395", listOf("6 4.50 60 6 4.50 70 2 9 | 10.50 | 20 30 99"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE395"))
    }

    /** Z-ADD of *ZEROS, *HIVAL and *LOVAL into numbers a Z-ADD of the main program defines, natively. */
    @Test
    fun figurativeZAddIntoDefined() {
        assertSameOutput("runtime/NATIVE396", listOf("0 .00", "99 -999.99 1"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE396"))
    }

    /** Whole data structures in concatenations, %TRIM, %TRIMR, %TRIML and %SUBST, in the main program and in a procedure. */
    @Test
    fun structuresInStringExpressions() {
        assertSameOutput("runtime/NATIVE397", listOf("[abcde ][abcde]", "[xy][xy ]", "bcd|v abcde |", "<abcde ><12 >[2]"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE397"))
    }

    /** A data structure assigned *ZEROS added to a string: filled with zeros on both runtimes (#1039). */
    @Test
    fun structureHoldingZerosInAConcatenation() {
        assertSameOutput("runtime/NATIVE398", listOf("[000]"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE398"))
    }

    /** %LEN of strings the old runtime holds and %CHAR of indicator values, natively. */
    @Test
    fun lengthsAndIndicatorsAsText() =
        keepingOnTheOldRuntime("runtime/NATIVE399", "KEEPS") {
            assertSameOutput("runtime/NATIVE399", listOf("5 4 3 5", "10100", "01"))
            assertEquals(listOf("EvalStmt at line 34"), delegatedStatements("runtime/NATIVE399"))
        }

    /** Integer literals into strings and indicator values into an indicator the old runtime holds, natively. */
    @Test
    fun integersIntoStringsAndIndicatorsKept() =
        keepingOnTheOldRuntime("runtime/NATIVE400", "KEEP") {
            assertSameOutput("runtime/NATIVE400", listOf("[0][12345][123][7  ][42] 3 2", "on off"))
            assertEquals(listOf("EvalStmt at line 28", "EvalStmt at line 29"), delegatedStatements("runtime/NATIVE400"))
        }

    /**
     * EVAL into `A` fields and fields of structures with occurrences named `DS.FIELD`, integers and %ELEM into string
     * fields and variables, strings into numeric fields (characters decoded as the field's bytes), concatenations into
     * whole structures, whole structures into string elements and *ZEROS into strings, natively.
     */
    @Test
    fun structureTargets() {
        assertSameOutput(
            "runtime/NATIVE401",
            listOf(
                "[BBBBB][D  ]",
                "one       11two       22",
                "tt 0 two",
                "300.000000 12.50 [12    ][3]",
                "[ABCDEFGHIJKL] EF",
                "[N:42        ]",
                "[N:42        ][abcde][abc] 12",
                "[2     ][3] [000000][0000000000]",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE401"))
        assertSameOutput("runtime/NATIVE402", listOf("616.26"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE402"))
    }

    /**
     * DSPLY of indicator variables, and RETURN in the main program of a called program (NATIVE404): RT on, the program
     * ended at once from a subroutine in a loop, its variables kept for the next call. Nothing on the old runtime.
     */
    @Test
    fun returnInTheMainProgram() {
        assertSameOutput("runtime/NATIVE403", listOf("1", "1", "0", "STOP AT 3 CALL 1", "STOP AT 3 CALL 2"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE403"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE404"))
    }

    /**
     * RETURN of a number and of a string variable in procedures the old runtime runs (their calls kept there), which
     * the native runtime compiles alone: natively, the value the symbol table of the procedure holds.
     */
    @Test
    fun returnInProceduresTheOldRuntimeRuns() =
        keepingOnTheOldRuntime("runtime/NATIVE405", "KEPT") {
            assertSameOutput("runtime/NATIVE405", listOf("10 [ababab    ]"))
            assertEquals(mapOf("P" to listOf(), "Q" to listOf<String>()), delegatedInProcedures("runtime/NATIVE405"))
        }

    /** MOVE and MOVEL of numbers, strings and literals into whole arrays, and of arrays into arrays, natively. */
    @Test
    fun movesIntoArrays() {
        assertSameOutput(
            "runtime/NATIVE406",
            listOf(
                "NA -12045 -12045 -12045 NB 4545 4545 4545 NC 0 0",
                "SA [XY   ] [XY   ] [XY   ] SB [wXY ] [wXY ] [wXY ] [wXY ]",
                "PA 1.23 1.23 DS [......]",
                "NA -745 -8945 -12045 NB 54500 54500 4545 NC 545 545",
                "SA [XY   ] [XY   ] [XY   ] SB [w00P] [w089] [wXY ] [wXY ]",
                "PA 1.23 1.23 DS [XYXYXY]",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE406"))
    }

    /** MOVE and MOVEL of variables into *INxx, and the error of a value that is not 0, 1 or blank, natively. */
    @Test
    fun movesIntoIndicators() {
        assertSameOutput("runtime/NATIVE407", listOf("10001100"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE407"))
        assertSameError("runtime/NATIVE408")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE408", failing = true))
    }

    /**
     * Numbers that got *ZEROS (Z-ADD, INZ, EVAL) passed by reference, by CALLP and in expressions, from the main
     * program and from a procedure: they hold the zero of their type (issue #884), natively.
     */
    @Test
    fun zerosPassedByReference() {
        assertSameOutput("runtime/NATIVE409", listOf("33", "X .00 Y 1.00 V 4.00 Y 2.00", "L .00 M 1.00 N 4.00 M 2.00"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE409"))
    }

    /**
     * RETURN of expressions (numbers, a string literal, a condition) in procedures the old runtime runs (their calls kept
     * there), which the native runtime compiles alone: natively, the Value the old eval gives, as it is.
     */
    @Test
    fun returnOfExpressionsInProceduresTheOldRuntimeRuns() =
        keepingOnTheOldRuntime("runtime/NATIVE410", "KEPT") {
            assertSameOutput("runtime/NATIVE410", listOf("9 10.00 7 7.50 1.50 3 [abc       ] 1 .625"))
            val procedures = listOf("PI", "PD", "PL", "PA", "PR", "PC", "PS", "PB", "PV")
            assertEquals(procedures.associateWith { listOf<String>() }, delegatedInProcedures("runtime/NATIVE410"))
        }

    /**
     * MOVE and MOVEL of dates and timestamps, natively: a date into strings and numbers (in the format of factor 1 or
     * of the date), numbers and strings into dates, dates into dates and timestamps, a timestamp into a date; a date
     * into data the statement defines. NATIVE412: the error of a string that is no *ISO date.
     */
    @Test
    fun movesOfDates() {
        assertSameOutput(
            "runtime/NATIVE411",
            listOf(
                "2024-12-31|      24/060|24/366",
                "2024-02-29  |..2024-12-31|2024-12-31",
                "20241231 240600 1234240.60",
                "-24060111 2024022.90",
                "2023-06-15",
                "2005-01-01",
                "2024-02-29",
                "1999-01-31",
                "2024-04-09",
                "202424/366|2024-03-05",
                "202424/366|2024-12-31",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE411"))
        assertSameError("runtime/NATIVE412")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE412", failing = true))
    }

    /** MOVE and MOVEL into numbers and strings a statement defines (by itself or an earlier one), natively. */
    @Test
    fun movesIntoDataAStatementDefines() {
        assertSameOutput("runtime/NATIVE413", listOf("-40078 -78 [xy  ] [ 4007Q]"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE413"))
    }

    /**
     * RETURN of string concatenations in procedures the old runtime runs (the calls kept there with KEPT): natively, the
     * new StringValue the old concatenation gives, handed to the caller as it is.
     */
    @Test
    fun returnOfConcatenationsInProceduresTheOldRuntimeRuns() =
        keepingOnTheOldRuntime("runtime/NATIVE414", "KEPT") {
            assertSameOutput("runtime/NATIVE414", listOf("[a[xy  ]b    ] [<x> T z|] 8"))
            assertEquals(listOf("PF", "PV").associateWith { listOf<String>() }, delegatedInProcedures("runtime/NATIVE414"))
        }

    /**
     * RETURN with calls and with numbers of the program in procedures the old runtime runs (the calls kept there with
     * KEPT): natively, the calls before the value, the numbers of the program read in the table of the program, as the
     * old runtime reads them, and the EVALs into them (NATIVE417). A recursive call of the procedure compiled alone
     * stays on the old runtime, as does a RETURN reading G before a call of PG, which writes it.
     */
    @Test
    fun returnOfCallsAndProgramNumbersInProceduresTheOldRuntimeRuns() =
        keepingOnTheOldRuntime("runtime/NATIVE415", "KEPT") {
            assertSameOutput("runtime/NATIVE415", listOf("120 25 21 [3.75] 33 22 [hello     ]"))
            assertEquals(
                mapOf(
                    "RF" to listOf("ReturnStmt at line 77"),
                    "PA" to listOf(),
                    "PC" to listOf(),
                    "PD" to listOf(),
                    "PO" to listOf("ReturnStmt at line 120"),
                    "PG" to null,
                    "PS" to listOf(),
                ),
                delegatedInProcedures("runtime/NATIVE415"),
            )
        }

    /**
     * MOVE and MOVEL of *ON, *OFF and decimal literals into strings, numbers, a field of a data structure and a string a
     * MOVEL defines: natively, the value the old eval gives moved by its type, as movel.kt moves it.
     * The native output only: the old runtime fills the target with *ON and *OFF as IBM i does since issue #1030
     * (see Ibmi1030Test), the native runtime still writes one character.
     */
    @Test
    fun movesOfIndicatorsAndDecimalLiterals() {
        assertEquals(
            listOf("1    0     11 [0  ]", "78425  65 [78425.11] 425 78425"),
            outputWithNativeRuntime("runtime/NATIVE416", on = true),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE416"))
    }

    /**
     * EVAL into variables of the program, and a string of the program in a concatenation, in procedures the old runtime
     * runs (the calls kept there with KEPT): natively, read and written in the table of the program as the old runtime
     * does it. A call that changes the variable is made in the old order: a statement reading it before the call
     * (`G = G + PG(2)`, `G += PG(1)`) stays on the old runtime, one reading it after (`PG(1) + G`) is native; PW declares no data of its
     * own.
     */
    @Test
    fun evalOfProgramDataInProceduresTheOldRuntimeRuns() =
        keepingOnTheOldRuntime("runtime/NATIVE417", "KEPT") {
            assertSameOutput("runtime/NATIVE417", listOf("25 38 39 54 66 [abhi        ] 70 70"))
            assertEquals(
                mapOf(
                    "PI" to listOf(),
                    "PB" to listOf(),
                    "PE" to listOf("EvalStmt at line 91"),
                    "PF" to listOf(),
                    "PK" to listOf("EvalStmt at line 110"),
                    "PG" to null,
                    "PT" to listOf(),
                    "PW" to listOf(),
                ),
                delegatedInProcedures("runtime/NATIVE417"),
            )
        }

    /**
     * DSPLY of an unlimited string field and of a whole array field (with or without the structure, of a structure
     * with occurrences too), of an indicator and a string a statement defines, and of a concatenation whose type is not
     * known: natively, each read as the old eval reads it.
     */
    @Test
    fun displayOfFieldsAndDefinedData() {
        assertSameOutput(
            "runtime/NATIVE418",
            listOf("unl", "[1, 2, 3]", "und", "r:unl", "[ab, cd]", "[1.50, 1.50]", "1", "0", "xy", "n=20"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE418"))
    }

    /**
     * MOVE and MOVEL into a whole data structure of *BLANKS, *HIVAL and *LOVAL, of zoned numbers and of an unlimited
     * string: natively, the constant assigned as the old runtime assigns it, the characters of the source moved as
     * movel.kt moves them into a structure.
     */
    @Test
    fun movesIntoWholeStructures() {
        assertSameOutput(
            "runtime/NATIVE419",
            listOf("LHB", "0001Kxyz", "-12 xyz", "0001K045", "-12 045", "[unlimit]", "[unlimite]"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE419"))
    }

    /**
     * RETURN of elements of arrays of the program (an array, `DS.FIELD`, a field named without its structure) in
     * procedures the old runtime runs (the calls kept there with KEPT): natively, read in the table of the program and
     * computed as the old runtime computes them. A RETURN reading NUM(3) before a call of PW, which writes it, stays on
     * the old runtime.
     */
    @Test
    fun returnOfProgramElementsInProceduresTheOldRuntimeRuns() =
        keepingOnTheOldRuntime("runtime/NATIVE420", "KEPT") {
            assertSameOutput("runtime/NATIVE420", listOf("50 3.75 -1.25 31 130 100"))
            assertEquals(
                mapOf(
                    "PN" to listOf(),
                    "PQ" to listOf(),
                    "PE" to listOf(),
                    "PC" to listOf(),
                    "PB" to listOf("ReturnStmt at line 100"),
                    "PW" to null,
                ),
                delegatedInProcedures("runtime/NATIVE420"),
            )
        }

    /**
     * CLEAR of array elements (fixed, varying, numeric, an array field) and of variables only the old runtime holds (named
     * by statements kept there in a loop: a string, a varying string, a number; a timestamp), Z-ADD, ADD and SUB into
     * elements, Z-ADD into whole arrays and into a variable a Z-ADD defines: natively, each assigned as the old runtime
     * assigns it. Only the statements with KEPT are left to the old runtime.
     */
    @Test
    fun clearAndZAddOfElementsArraysAndOldData() =
        keepingOnTheOldRuntime("runtime/NATIVE421", "KEPT") {
            assertSameOutput(
                "runtime/NATIVE421",
                listOf(
                    "[aaa   ccc] 2 0 1.50 .00 [3 0 5]",
                    "13.50 456.78 -2 7",
                    "3.00 3.00 9 9",
                    "3",
                    "[          ] 0 0",
                    "41",
                    "0001-01-01-00.00.00.000000",
                ),
            )
            assertEquals(
                listOf("EvalStmt at line 86", "EvalStmt at line 87", "EvalStmt at line 88", "EvalStmt at line 89"),
                delegatedStatements("runtime/NATIVE421"),
            )
        }

    /**
     * Z-ADD with ZAddLegacyFlag (the integer and the decimal digits cut apart, as text) of variables, a literal and
     * UDAY, into numbers of the program and numbers the Z-ADD defines: natively, the value the old zadd assigns.
     */
    @Test
    fun legacyZAdd() {
        val legacy = { configuration: Configuration ->
            configuration.jarikoCallback.featureFlagIsOn = { it == FeatureFlag.ZAddLegacyFlag }
        }
        val expected = listOf("1122", "23.45", "1122", "5.1", "124.45", "122.00", "ok")
        assertEquals(expected, outputWithNativeRuntime("runtime/NATIVE422", on = false, configure = legacy), "old runtime")
        assertEquals(expected, outputWithNativeRuntime("runtime/NATIVE422", on = true, configure = legacy), "native runtime")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE422", legacy))
    }

    /**
     * EVAL (`=` and `+=`), CLEAR, Z-ADD and ADD into elements of arrays of the program (an array, an array field of a
     * structure) in a procedure the old runtime runs (its call kept there with KEPT): natively, written in the table of
     * the program as its FunctionInterpreter writes them.
     */
    @Test
    fun programElementTargetsInProceduresTheOldRuntimeRuns() =
        keepingOnTheOldRuntime("runtime/NATIVE423", "KEPT") {
            assertSameOutput("runtime/NATIVE423", listOf("45 15 0 30 8.50 2.25"))
            assertEquals(mapOf("PL" to listOf()), delegatedInProcedures("runtime/NATIVE423"))
        }

    /**
     * DOWxx, DOUxx and COMP of two indicators, of a string and an indicator ('1' equals *ON), of a string and *BLANKS
     * (blanks of the length of the string, so 'B' is greater, jariko issue 1001) and of two unlimited strings (by their toString, 'abc' differs from 'abc  ', as the old runtime
     * compares them): natively, compared as compareExpressions compares their values.
     */
    @Test
    fun dowxxOfIndicatorsBlanksAndUnlimitedStrings() {
        assertSameOutput("runtime/NATIVE424", listOf("14", "100 001", "102", "001 100 103"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE424"))
    }

    /**
     * ADD into whole arrays of an array (element by element, up to the shorter) or of a number (to each element), with
     * and without factor 1: natively, the sum the old add gives, assigned as it assigns it.
     */
    @Test
    fun addIntoWholeArrays() {
        assertSameOutput("runtime/NATIVE425", listOf("11.00 11.00 4.00", "8.00 8.00 1.50 9.00 9.00"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE425"))
    }

    /**
     * RESET of fields of a data structure (numbers, strings, an array field, without INZ, and an array field the INZ
     * of an overlaying field fills): natively, as the old ResetStmt assigns them.
     */
    @Test
    fun resetOfFields() {
        assertSameOutput("runtime/NATIVE426", listOf("7 abc 0[   ] xy xy", "XXX   XXX"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE426"))
    }

    /**
     * FOR on indexes the old runtime holds: a field of a data structure, a number of 21 digits, numbers a statement kept
     * on the old runtime names (with ITER, LEAVE, DOWNTO and BY), one with decimals the loop changes: natively, each step
     * as ForStmt.execute makes it on the symbol table.
     */
    @Test
    fun forOnIndexesTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE427", "KEPT") {
            assertSameOutput("runtime/NATIVE427", listOf("1234 5", "2 4 6 8", "9 3 0", "3", "1.50 3.00 4.00"))
            assertEquals(listOf("EvalStmt at line 44", "EvalStmt at line 54"), delegatedStatements("runtime/NATIVE427"))
        }

    /** A FOR whose index, held by the old runtime, gets a value too long for it: the same error on both runtimes. */
    @Test
    fun forIndexHeldByTheOldRuntimeTooLong() {
        assertSameError("runtime/NATIVE428")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE428", failing = true))
    }

    /**
     * OCCUR without an occurrence (the current one stays) and OCCUR in a procedure the old runtime runs: natively, as
     * OccurStmt.execute moves the occurrence. The EVAL statements of POC into a field of a structure with occurrences
     * are native too since NATIVE451 (assigned through the procedure's interpreter, in the current occurrence).
     */
    @Test
    fun occurWithoutValueAndInProceduresTheOldRuntimeRuns() =
        keepingOnTheOldRuntime("runtime/NATIVE429", "CALLP") {
            assertSameOutput("runtime/NATIVE429", listOf("22", "33", "22", "1"))
            assertEquals(listOf("CallPStmt at line 30"), delegatedStatements("runtime/NATIVE429"))
            assertEquals(mapOf("POC" to listOf()), delegatedInProcedures("runtime/NATIVE429"))
        }

    /** OCCUR of a data structure without OCCURS: the same error on both runtimes, natively. */
    @Test
    fun occurWithoutOccurs() {
        assertSameError("runtime/NATIVE430")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE430", failing = true))
    }

    /** SUBDUR of date literals and into result fields the statement declares: natively, as durationBetween gives it. */
    @Test
    fun subdurOfLiteralsIntoDefinedFields() {
        assertSameOutput("runtime/NATIVE431", listOf("40208 30 -2 16", "1 37620"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE431"))
    }

    /**
     * MOVE and MOVEL into elements of arrays of strings and numbers, of elements (of a data structure array too, and
     * into an indicator), and MOVEL(P) of an unlimited string into an unlimited field: natively, as movel.kt moves them.
     * `EVAL ARR(1) = A`, a structure into an element of a structure array, is native too since NATIVE455.
     */
    @Test
    fun movesOfAndIntoElements() {
        assertSameOutput("runtime/NATIVE432", listOf("aaa bcokx  34 34 -56", "ok on", "test"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE432"))
    }

    /**
     * Numbers a statement of the program declares and the old runtime holds (named by a statement kept there): the
     * result of XFOOT, DIV and MVR into it, ADD into it and from it, its use as an index of CABNE and EVAL: natively,
     * each read and assigned in the symbol table as the old runtime does it. Only the statement with KEPT is left to
     * the old runtime.
     */
    @Test
    fun definedNumbersTheOldRuntimeHolds() =
        keepingOnTheOldRuntime("runtime/NATIVE433", "KEPT") {
            assertSameOutput("runtime/NATIVE433", listOf("1 2 Y"))
            assertEquals(listOf("EvalStmt at line 30"), delegatedStatements("runtime/NATIVE433"))
        }

    /**
     * ADD, SUB and Z-ADD into elements of 21 digits of an array field of a data structure, and Z-ADD into whole array
     * fields of a data structure with occurrences (its current occurrence): natively, as the old add and zadd assign them.
     */
    @Test
    fun bigElementsAndArraysOfOccurrences() {
        assertSameOutput("runtime/NATIVE434", listOf("123456789023818.400000 -2294.670000", "010101", "020202"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE434"))
    }

    /**
     * EVAL reading unlimited strings in concatenations and %TRIM, into an unlimited string, a fixed-length one, a varying
     * one (one the old runtime holds too) and an unlimited field of a data structure: natively, their characters as the
     * old runtime adds them. An indicator or a data structure added to an unlimited string (the old runtime fails)
     * stays on the old runtime, and so does the statement with KEPT.
     */
    @Test
    fun unlimitedStringsReadInConcatenations() =
        keepingOnTheOldRuntime("runtime/NATIVE438", "KEPT") {
            assertSameOutput("runtime/NATIVE438", listOf("[ab  cd7]", "[  ab  cd]", "[  ab  cd7|x  ab  cd7]", "<x  ab  cd"))
            assertEquals(
                listOf("EvalStmt at line 48", "EvalStmt at line 56", "EvalStmt at line 57"),
                delegatedStatements("runtime/NATIVE438"),
            )
        }

    /**
     * EVAL of a date into a date of another format and of a timestamp into a timestamp, %CHAR of dates, EVAL into a
     * string a MOVE declares: natively, the values the old runtime holds, assigned as it assigns them.
     */
    @Test
    fun datesAndDefinedStrings() {
        assertSameOutput("runtime/NATIVE439", listOf("24/366 2024-12-31", "2024-03-05-10.30.00.000000", "y1"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE439"))
    }

    /**
     * COMP of an indicator with *ZERO: the old runtime cannot compare them (compareTo), and natively the comparison is
     * the same, so the same error. CABLT of an element of characters and CABEQ of a field of a data structure with
     * *ZERO: the zeros have the length of the string (jariko issue 1001), so a blank is smaller and '0000' is equal.
     */
    @Test
    fun comparisonsWithZero() {
        // COMP of an indicator with *ZERO is checked on the old runtime by Ibmi1044Test (jariko issue 1044)
        assertSameOutput("runtime/NATIVE435", listOf("1", "1"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE435"))
        for (program in listOf("runtime/NATIVE436", "runtime/NATIVE437")) {
            assertSameOutput(program, listOf("1"))
            assertEquals(listOf(), delegatedStatements(program), program)
        }
    }

    /**
     * The end of a procedure leaves the indicators of the program as they are, and RETURN in a procedure does not set RT
     * (jariko issue 1007): after procedures returning a number, a string, an indicator and nothing, RT set on before the
     * call stays on, as OF, and LR set on by a procedure stays on. Natively, procedures and callers.
     */
    @Test
    fun indicatorsAfterProcedures() {
        assertSameOutput("runtime/NATIVE460", listOf("7 0 abc 0 1 0", "RT=1 OF=1 LR=0, LR=1"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE460"))
    }

    /**
     * A string (CALLP) and a data structure (a call in an expression) passed by reference to a shorter parameter of a
     * native procedure keep the bytes after it (jariko issue 998); a string as long as the parameter gets it all.
     */
    @Test
    fun shorterParameters() {
        assertSameOutput("runtime/NATIVE461", listOf("[zz  456789][zz  ][zz  5678] 2"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE461"))
    }

    /**
     * COMP of strings with *BLANKS, *ON and *OFF: the constant has the length of the string, *ON and *OFF are *ALL'1'
     * and *ALL'0' (jariko issue 1001), natively compared in the same way.
     */
    @Test
    fun stringsComparedWithFigurativeConstants() {
        assertSameOutput("runtime/NATIVE462", listOf(" 100 010 001 010 100 001 001 001"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE462"))
    }

    /**
     * MULT and DIV into elements of numeric arrays, elements as factors, (H), decimals and the digits a result loses:
     * the product as the old mult computes it, the quotient as the old div, each then assigned as the old assign
     * assigns an element.
     */
    @Test
    fun multAndDivIntoElements() {
        assertSameOutput("runtime/NATIVE440", listOf("4,200,4,63", "5.00,15.75,3.15"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE440"))
    }

    /**
     * SCAN into a whole array (every occurrence, overlapping ones included, completed with zeros or cut to the
     * elements, all zeros when none), CHECK with an indicator and no result field (on when a character is not in the
     * set) and CHECK and CHECKR into elements, as the old runtime assigns the positions.
     */
    @Test
    fun scanAndCheckIntoArraysAndIndicators() {
        assertSameOutput(
            "runtime/NATIVE441",
            listOf("1,4,7,10,0 1", "5,8,0,0,0 1", "0,0,0,0,0 0", "1,4 1,2,3", "01 0,4,1"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE441"))
    }

    /**
     * Elements of array fields of a data structure with occurrences read into strings (%LEN of a varying element, the
     * element joined, %CHAR of packed, zoned and integer elements): the array of the current occurrence, read as the
     * old eval reads it. EVAL into the whole array field, which gives the copies different values, stays on the old
     * runtime.
     */
    @Test
    fun elementsOfArrayFieldsOfOccurrencesReadIntoStrings() {
        assertSameOutput("runtime/NATIVE442", listOf("2[ab]xy 7,8,3", "2[ab]zw 70,80,30"))
        // EVAL into the whole array field of the second copy stays on the old runtime
        assertEquals(listOf("EvalStmt at line 38"), delegatedStatements("runtime/NATIVE442"))
    }

    /**
     * %CHAR of %DEC of dates (in their own format and in *JUL) and of a timestamp, and of %SQRT: the DecimalValue the
     * old runtime computes, represented as it represents it.
     */
    @Test
    fun charOfDecOfDatesAndSqrt() {
        assertSameOutput("runtime/NATIVE443", listOf("20241231 24032 24366", "20240305103000000000", "489.7693334621922 2.0 2.5"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE443"))
    }

    /**
     * Numbers the old runtime holds read by %SUBST (start and length) and %EDITC, %EDITC of a product of literals and of
     * %ABS of a literal, *ALL'x' into a whole array of strings, *LOVAL and *HIVAL into a string and a varying one:
     * natively, as the old runtime reads, edits and assigns them. The statement with KEPT stays on the old runtime.
     */
    @Test
    fun oldNumbersInSubstAndEditcAndFigurativesIntoArraysAndStrings() =
        keepingOnTheOldRuntime("runtime/NATIVE444", "KEPT") {
            assertSameOutput(
                "runtime/NATIVE444",
                listOf("ghijk|ef|lmnopqrst", "[ 1,234.56][ 1,234.56-][ 123456][    3]", "6|2.5|1", "ababa ababa ababa", "L H 5"),
            )
            assertEquals(listOf("EvalStmt at line 31"), delegatedStatements("runtime/NATIVE444"))
        }

    /** TIME into numbers of 6, 12 and 14 digits the statement declares: natively, as the old runtime assigns them. */
    @Test
    fun timeIntoNumbersStatementsDefine() {
        assertSameOutput("runtime/NATIVE445", listOf("ok", "ok", "ok"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE445"))
    }

    /**
     * %TRIML and %TRIMR with characters to trim (removed as a whole string, %TRIMR keeping what is before their first
     * occurrence, as the old runtime does), `**` of a negated number and `**=`, %INTH of a division and %SCAN with a
     * start and a length the old runtime holds: natively, as the old runtime computes them. The statement with KEPT
     * stays on the old runtime.
     */
    @Test
    fun trimsWithCharactersPowersInthOfDivisionsAndScanOfOldNumbers() =
        keepingOnTheOldRuntime("runtime/NATIVE446", "KEPT") {
            assertSameOutput(
                "runtime/NATIVE446",
                listOf("ello|c|yxz", "Hello world|a|Hello worl", "25.00 26.00 5832 198359290368", "219120.00000 219132.00000", "5 3 3"),
            )
            assertEquals(listOf("EvalStmt at line 35"), delegatedStatements("runtime/NATIVE446"))
        }

    /**
     * Unlimited strings read by %INT, %DEC and %LEN, a literal, *BLANKS and *ON assigned to an unlimited `DS.FIELD`,
     * *BLANKS and *OFF to an unlimited string: natively, as the old runtime reads and assigns them. The statements that
     * read the unlimited `DS.FIELD` stay on the old runtime.
     */
    @Test
    fun unlimitedStringsInBuiltInFunctionsAndConstants() {
        assertSameOutput("runtime/NATIVE447", listOf("1234|1.50|4", "[abc][][1]", "[x][0]"))
        // The statements that read the unlimited DS.FIELD
        assertEquals(
            listOf("EvalStmt at line 39", "EvalStmt at line 41", "EvalStmt at line 43"),
            delegatedStatements("runtime/NATIVE447"),
        )
    }

    /**
     * Indicator fields of data structures read and assigned, a structure with occurrences in %TRIM and %ELEM, and an
     * array field of packed numbers into a string, natively.
     */
    @Test
    fun indicatorFieldsOccurrencesAndArrayFields() {
        assertSameOutput("runtime/NATIVE448", listOf("E 110", "E 0", "[ab]44", "01", "-12.503.00"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE448"))
    }

    /** *LOVAL, *HIVAL and *ZEROS into whole data structures, natively. */
    @Test
    fun figurativeConstantsIntoStructures() {
        assertSameOutput("runtime/NATIVE449", listOf("5", "5", "00000"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE449"))
    }

    /** Decimal literals beyond 18 digits into numbers, with (H) and with an integer that does not fit, natively. */
    @Test
    fun literalsBeyondEighteenDigits() {
        assertSameOutput(
            "runtime/NATIVE450",
            listOf("1234567890123456.123456789", "1234567890123456789012345", "1234567890123456789.12 1234567890123456789.13", "err"),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE450"))
    }

    /**
     * CAT with the number of blanks in a variable, *LOVAL and *HIVAL into a field of a data structure, *ON and *OFF into
     * indicator elements, integers into string elements and %LEN into a long varying string, natively.
     */
    @Test
    fun catBlanksAndConstants() {
        assertSameOutput("runtime/NATIVE451", listOf("[RPG  IV     ] [RPG IV      ]", "L H", "I010 [12  ][2   ]", "3", "1"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE451"))
    }

    /** CAT with a negative number of blanks in a variable: the same error on both runtimes (the old one runs it). */
    @Test
    fun catNegativeBlanks() {
        assertSameError("runtime/NATIVE452")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE452", failing = true))
    }

    /** `%LEN(V) = n` of a literal and of a variable, natively (the old runtime holds V). */
    @Test
    fun resizedStrings() {
        assertSameOutput("runtime/NATIVE453", listOf("10 5 15"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE453"))
    }

    /**
     * `S += x` of strings, %DIFF of date literals, %INT of a division, %EDITC Y of a decimal literal and the sum of two
     * arrays of strings, natively.
     */
    @Test
    fun stringPlusDiffIntAndEditcY() {
        assertSameOutput("runtime/NATIVE454", listOf("[x <] [ab    ]", "40208", "3", "[12/34/56] [ 0/00/00]", "[A |B | C|zz]"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE454"))
    }

    /**
     * Whole structures copied from and into one with occurrences (its current occurrence, issue #978), a structure
     * into an element of an array of structures and %LOOKUPGT in an array field named by `DS.FIELD`, natively.
     */
    @Test
    fun occurrenceCopies() {
        assertSameOutput("runtime/NATIVE455", listOf("[o2 |o2 |o1 ]", "[aaa|bbb]", "3"))
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE455"))
    }

    /** %INT of a division by zero: the same error on both runtimes, natively. */
    @Test
    fun intOfDivisionByZero() {
        assertSameError("runtime/NATIVE456")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE456", failing = true))
    }

    /** A data structure added to another (DSCHARS): the same error on both runtimes, natively. */
    @Test
    fun structurePlusStructure() {
        assertSameError("DSCHARS")
        assertEquals(listOf(), delegatedStatements("DSCHARS", failing = true))
    }

    /**
     * Runs [programName] natively and gives, for each procedure the native runtime compiles alone (one the old runtime
     * runs), the statements it hands whole to the old runtime.
     */
    private fun delegatedInProcedures(programName: String): Map<String, List<String>?> {
        val delegated = HashMap<String, List<String>?>()
        NativeRuntime.compiled = { cu, statements ->
            cu.procedureName?.let { name ->
                delegated[name] = statements?.map { "${it::class.simpleName} at line ${it.position?.start?.line}" }
            }
        }
        try {
            outputWithNativeRuntime(programName, on = true)
        } finally {
            NativeRuntime.compiled = null
        }
        return delegated
    }

    /**
     * The output of [programName], which calls the programs NATC473A-D, NATC479A and NATC479B of runtime/ and the Java
     * programs NATJ473 (it adds 100 to its parameter) and NATJ478 (it changes its parameters in place and gives nothing
     * back), followed by the traces of the calls and of the programs called, with the errors reported and the calls
     * failed among them; when it is [failing], the causes of its failure instead of the output.
     */
    private fun callOutput(
        programName: String,
        on: Boolean,
        initialValues: Map<String, Value> = mapOf(),
        failing: Boolean = false,
    ): List<String> {
        val traces = mutableListOf<String>()
        val configuration = Configuration()
        val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
        configuration.jarikoCallback.featureFlagIsOn = { flag ->
            if (flag == FeatureFlag.NativeRuntimeFlag) on else defaultFlags(flag)
        }
        configuration.jarikoCallback.acceptJarikoTrace = { it.kind == JarikoTraceKind.CallStmt || it.kind == JarikoTraceKind.RpgProgram }
        configuration.jarikoCallback.startJarikoTrace = { traces += "start ${it.description}" }
        configuration.jarikoCallback.finishJarikoTrace = { traces += "finish" }
        configuration.jarikoCallback.onError = { traces += "error at line ${it.absoluteLine}: ${it.error.message}" }
        configuration.jarikoCallback.onCallPgmError = { traces += "failed call at line ${it.absoluteLine}: ${it.error.message}" }
        val doped =
            JvmMockProgram("NATJ473", listOf(ProgramParam("X", NumberType(7, 0)))) { _, params ->
                listOf(DecimalValue(params["X"]!!.asDecimal().value + BigDecimal(100)))
            }
        val structure = DataStructureType(listOf(FieldType("DS1", StringType(10, false))), 10)
        val changingInPlace =
            JvmMockProgram("NATJ478", listOf(ProgramParam("DS", structure), ProgramParam("S", StringType(10, false)))) { _, params ->
                (params["DS"] as DataStructValue).setSubstring(0, 10, StringValue("INPLACE   "))
                (params["S"] as StringValue).value = "INPLACE   "
                listOf()
            }
        val failingInPlace =
            JvmMockProgram("NATJ481", listOf(ProgramParam("DS", structure), ProgramParam("S", StringType(10, false)))) { _, params ->
                (params["DS"] as DataStructValue).setSubstring(0, 10, StringValue("FAILED    "))
                error("NATJ481 fails")
            }
        val si =
            ExtendedCollectorSystemInterface(
                jvmMockPrograms = listOf(doped, changingInPlace, failingInPlace),
            ).apply { programFinders += DummyProgramFinder("/runtime/") }
        val run = { outputOf(programName, initialValues = initialValues, si = si, configuration = configuration) }
        return (if (failing) causes(assertFails { run() }) else run()) + traces
    }

    /**
     * CALL by a literal name with PARM lines of plain variables or with no PARM, run natively: the parameters changed by
     * the program called, a program ending in RT called twice (its counter kept) and one ending in LR, more and fewer
     * parameters than its *ENTRY PLIST, a Java program, the traces, a program not found with an error indicator. The
     * same with that last call kept on the old runtime.
     */
    @Test
    fun callsOfLiteralNames() {
        val expected = EXPECTED_NATIVE473
        assertEquals(expected, callOutput("runtime/NATIVE473", on = false), "old runtime")
        assertEquals(expected, callOutput("runtime/NATIVE473", on = true), "native runtime")
        assertEquals(listOf(), delegatedStatementsOf("NATIVE473") { callOutput("runtime/NATIVE473", on = true) })
        keepingOnTheOldRuntime("runtime/NATIVE473", "'NATNOPGM'") {
            assertEquals(expected, callOutput("runtime/NATIVE473", on = true), "native runtime, last call on the old one")
            assertEquals(
                listOf("CallStmt at line 63"),
                delegatedStatementsOf("NATIVE473") { callOutput("runtime/NATIVE473", on = true) },
            )
        }
    }

    /**
     * CALL with the name of the program in a variable, an array element, a field of a data structure or a constant, a
     * name the program called changes, an error indicator and the (E) extender (a program not found, one that ends
     * well, one that fails), a named PLIST, all run natively, also when only the call with an array element in its
     * PLIST, or every call, is left to the old runtime. The same output, traces, errors and failed calls.
     */
    @Test
    fun callsByNameInAVariable() {
        val expected =
            listOf("11 CHANGED 1", "12 CHANGED 1", "13 CHANGED 2") +
                listOf("14 CHANGED 3", "15 CHANGED 1", "C CALLED") +
                listOf("C CALLED", "NATC473C") +
                listOf("ON", "15 IND 1", "OFF", "16 CHANGED 1", "ON", "49 FAILS 1") +
                listOf("ERROR", "49 FAILS 1", "OK", "21 CHANGED 1", "ERROR", "49 FAILS 1") +
                listOf("50 CHANGED 4", "51 CHANGED 1", "6 CHANGED 1", "7 CAUGHT 1", "8 CAUGHT 2 1", "start NATC473A")
        val old = callOutput("runtime/NATIVE479", on = false)
        assertEquals(expected, old.take(expected.size), "old runtime")
        assertEquals(2, old.count { it.startsWith("failed call at line 16: Program NATC479A") }, "failed calls")
        assertEquals(old, callOutput("runtime/NATIVE479", on = true), "native runtime")
        assertEquals(listOf(), delegatedStatementsOf("NATIVE479") { callOutput("runtime/NATIVE479", on = true) })
        keepingOnTheOldRuntime("runtime/NATIVE479", "PGM           PL2") {
            assertEquals(old, callOutput("runtime/NATIVE479", on = true), "one call on the old runtime")
            assertEquals(
                listOf("CallStmt at line 92"),
                delegatedStatementsOf("NATIVE479") { callOutput("runtime/NATIVE479", on = true) },
            )
        }
        // Every call on the old runtime, between native statements
        keepingOnTheOldRuntime("runtime/NATIVE479", " CALL") {
            assertEquals(old, callOutput("runtime/NATIVE479", on = true), "calls on the old runtime")
        }
    }

    /**
     * Calls that end their program (NATIVE480): a program not found by the name in a variable, a name in an array element
     * out of range (evaluated for the trace, before it starts: an error indicator does not catch it), a program that
     * fails, a PLIST that does not exist. The same error, the same traces and error events on both runtimes.
     */
    @Test
    fun failuresOfCallsByNameInAVariable() {
        // The lines of the errors reported: the one of NATC479A, the CALL and the SELECT around it
        val lines = listOf(listOf(21), listOf(24), listOf(16, 27, 18), listOf(31, 18), listOf(33))
        for (mode in 1..5) {
            val run = { on: Boolean ->
                callOutput("runtime/NATIVE480", on, mapOf("MODE" to IntValue(mode.toLong())), failing = true)
            }
            val old = run(false)
            val reported =
                old
                    .filter {
                        it.startsWith(
                            "error at line",
                        )
                    }.map { it.removePrefix("error at line ").substringBefore(':').toInt() }
            assertEquals(lines[mode - 1], reported, "mode $mode")
            assertEquals(old, run(true), "mode $mode")
            assertEquals(listOf(), delegatedStatementsOf("NATIVE480") { run(true) }, "mode $mode")
        }
    }

    /**
     * CALL with every form of PARM (NATIVE481), all run natively: factor 1 and factor 2, results the PARM defines, array
     * elements whose index the program called or another PARM changes, whole arrays, data structures and their fields,
     * in the PARM lines of the CALL or of the PLIST it names; calls that fail once factor 2 is moved, or in moving it.
     * The same output, traces, errors and failed calls, also with every call on the old runtime.
     */
    @Test
    fun callsWithEveryFormOfParm() {
        val expected =
            listOf("1 6 CHANGED FROMT", "2 8.00 CHANGED   !", "3 15 15", "4 0//0", "4 22/CHANGED/38") +
                listOf("J 3 ARR 10 30 30", "J 4 ARR 30 20 30", "J 11 ARR 11 5 30") +
                listOf("7 CHANGED   CHANGED   CHANGED   T3", "8 DSCHANGED 1230000 123 LAST 110") +
                listOf("9 CHANGED 40 000 21 40", "9 16 16 CHANGED", "10 120 OCC2 101 OCC1") +
                listOf("11 DSCHANGED 8 DSCHANGED 8", "11 DSCHANGED 0 DSCHANGED 51", "1") +
                listOf("J 11 ARR 11 20 13", "13 13 CHANGED", "N 14 M 13 S CHANGED") +
                listOf("N 49 M 0 S F2", "N 49 M 0 S F3", "J 3 ARR 10 20 49") +
                listOf("16 INPLACE   F4", "16 FAILED    F5", "N 170 M 17 S CAUGHT", "start NATC479A")
        val old = callOutput("runtime/NATIVE481", on = false)
        assertEquals(expected, old.take(expected.size), "old runtime")
        assertEquals(3, old.count { it.startsWith("failed call at line") }, "failed calls")
        assertEquals(old, callOutput("runtime/NATIVE481", on = true), "native runtime")
        assertEquals(listOf(), delegatedStatementsOf("NATIVE481") { callOutput("runtime/NATIVE481", on = true) })
        // Every call on the old runtime, between native statements
        keepingOnTheOldRuntime("runtime/NATIVE481", " CALL") {
            assertEquals(old, callOutput("runtime/NATIVE481", on = true), "calls on the old runtime")
        }
    }

    /**
     * Calls whose PARM lines end their program (NATIVE482): an element out of the array as the result (with an error
     * indicator too, which does not catch it), factor 2 or factor 1, a value that does not fit or is not a number, a
     * program that fails, a field of a structure with OCCURS. The same error, traces and error events on both runtimes.
     */
    @Test
    fun failuresOfCallsWithEveryFormOfParm() {
        // The lines of the errors reported: the CALL, the one of NATC479A before it, the SELECT around it
        val lines =
            listOf(24, 27, 30).map { listOf(it) } +
                listOf(listOf(33, 22), listOf(36), listOf(39), listOf(16, 42, 22), listOf(46), listOf(49, 22))
        for (mode in 1..9) {
            val run = { on: Boolean ->
                callOutput("runtime/NATIVE482", on, mapOf("MODE" to IntValue(mode.toLong())), failing = true)
            }
            val old = run(false)
            val reported =
                old
                    .filter { it.startsWith("error at line") }
                    .map { it.removePrefix("error at line ").substringBefore(':').toInt() }
            assertEquals(lines[mode - 1], reported, "mode $mode")
            assertEquals(old, run(true), "mode $mode")
            assertEquals(listOf(), delegatedStatementsOf("NATIVE482") { run(true) }, "mode $mode")
        }
    }

    /**
     * A data structure moved by factor 2 of a PARM shares its storage with the result: a call of a procedure that
     * writes one is not run before the other is read (see NativeCompiler.storageGroups).
     */
    @Test
    fun dataStructuresSharedByFactor2() {
        val expected = listOf("21 13 13", "47 26 26", "start NATC481B")
        val old = callOutput("runtime/NATIVE483", on = false)
        assertEquals(expected, old.take(expected.size), "old runtime")
        assertEquals(old, callOutput("runtime/NATIVE483", on = true), "native runtime")
    }

    /**
     * Data structures that share their storage because of a CALL (NATIVE484): one passed to two parameters, received in
     * factor 1 and in the result of an *ENTRY PARM, received and then moved by a factor 2, given back for two of them
     * by the same call or by two calls, with occurrences too (see NativeCompiler.storageGroups).
     */
    @Test
    fun dataStructuresSharedByCalls() {
        val expected =
            listOf("A 19 12 12", "A 45 25 25", "A 50 20 30", "B 65 35 35", "C 75 40 40", "6 7 5 5", "7 11 7 7") +
                listOf("F 17 11 11", "F 27 16 16", "8 35 19 19", "start NATC484A")
        val old = callOutput("runtime/NATIVE484", on = false)
        assertEquals(expected, old.take(expected.size), "old runtime")
        assertEquals(old, callOutput("runtime/NATIVE484", on = true), "native runtime")
        // The three expressions that read a structure before the call of a procedure that writes one sharing its bytes
        assertEquals(
            listOf("EvalStmt at line 74", "EvalStmt at line 87", "EvalStmt at line 101"),
            delegatedStatementsOf("NATIVE484") { callOutput("runtime/NATIVE484", on = true) },
        )
    }

    /**
     * The output of [programName] of runtime/, whose procedures call programs, followed by the errors reported; the
     * causes of its failure instead of the output when it is [failing]. Without traces, which make the native runtime
     * leave the calls of procedures to the old one, unless [traced]. NATJ478 changes its parameters in place, NATJ486
     * the program that calls it (see NATIVE486).
     */
    private fun procedureCallOutput(
        programName: String,
        on: Boolean,
        initialValues: Map<String, Value> = mapOf(),
        failing: Boolean = false,
        traced: Boolean = false,
    ): List<String> {
        val events = mutableListOf<String>()
        val configuration = Configuration()
        val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
        configuration.jarikoCallback.featureFlagIsOn = { flag ->
            if (flag == FeatureFlag.NativeRuntimeFlag) on else defaultFlags(flag)
        }
        if (traced) {
            configuration.jarikoCallback.acceptJarikoTrace =
                { it.kind == JarikoTraceKind.CallStmt || it.kind == JarikoTraceKind.FunctionCall }
            configuration.jarikoCallback.startJarikoTrace = { events += "start ${it.description}" }
            configuration.jarikoCallback.finishJarikoTrace = { events += "finish" }
        }
        configuration.jarikoCallback.onError = { events += "error at line ${it.absoluteLine}: ${it.error.message}" }
        configuration.jarikoCallback.onCallPgmError = { events += "failed call at line ${it.absoluteLine}: ${it.error.message}" }
        val structure = DataStructureType(listOf(FieldType("DS1", StringType(10, false))), 10)
        val changingInPlace =
            JvmMockProgram("NATJ478", listOf(ProgramParam("DS", structure), ProgramParam("S", StringType(10, false)))) { _, params ->
                (params["DS"] as DataStructValue).setSubstring(0, 10, StringValue("INPLACE   "))
                (params["S"] as StringValue).value = "INPLACE   "
                listOf()
            }
        val changingItsCaller =
            JvmMockProgram("NATJ486", listOf(ProgramParam("MODE", NumberType(1, 0)))) { _, params ->
                val table =
                    MainExecutionContext
                        .getProgramStack()
                        .peek()
                        .intepreterCore
                        .getGlobalSymbolTable()
                val g = table.dataDefinitionByName("G")!!
                val s = table.dataDefinitionByName("S")!!
                val added = { n: Long -> table[g] = DecimalValue(table[g].asDecimal().value + BigDecimal(n)) }
                when (params["MODE"]!!.asInt().value) {
                    1L -> added(1000)
                    2L -> (table[s] as StringValue).value = "INPLACE   "
                    3L -> table[table.dataDefinitionByName("T")!!] = StringValue("SETBYJAVA ")
                    4L -> (table[table.dataDefinitionByName("DS")!!] as DataStructValue).setSubstring(10, 17, StringValue("0000044"))
                    5L -> {
                        (table[s] as StringValue).value = "FAILED    "
                        error("NATJ486 fails")
                    }
                    6L -> {
                        table[g] = DecimalValue(BigDecimal(7))
                        error("NATJ486 fails")
                    }
                    8L -> {
                        added(500)
                        throw ProgramStatusCode.ERROR_CALLING_PROGRAM.toThrowable(position = null)
                    }
                }
                listOf(params["MODE"]!!)
            }
        val si =
            ExtendedCollectorSystemInterface(
                jvmMockPrograms = listOf(changingInPlace, changingItsCaller),
            ).apply { programFinders += DummyProgramFinder("/runtime/") }
        val run = { outputOf("runtime/$programName", initialValues = initialValues, si = si, configuration = configuration) }
        return (if (failing) causes(assertFails { run() }) else run()) + events
    }

    /**
     * What the native runtime leaves to the old one when [run] runs, by program or procedure compiled ("" for the
     * program [program], the procedures by name): a procedure is there only when the old runtime runs it (null when
     * all of it), as the native ones run inside their program.
     */
    private fun leftToTheOldRuntime(
        program: String,
        run: () -> Unit,
    ): Map<String, List<String>?> {
        val source = javaClass.getResource("/runtime/$program.rpgle")!!.readText()
        val first = source.lines().indexOfFirst { it.startsWith("     C ") } + 1
        val left = sortedMapOf<String, List<String>?>()
        NativeRuntime.compiled = { cu, statements ->
            val statementsLeft = statements?.map { "${it::class.simpleName} at line ${it.position?.start?.line}" }
            val name = cu.procedureName
            if (name != null) {
                left[name] = statementsLeft
            } else if (cu.main.stmts
                    .firstOrNull()
                    ?.position
                    ?.start
                    ?.line == first
            ) {
                left[""] = statementsLeft
            }
        }
        try {
            run()
        } finally {
            NativeRuntime.compiled = null
        }
        return left
    }

    /**
     * CALL in procedures (NATIVE485): the parameters by value, CONST and by reference, the locals (structures, arrays
     * and elements too) and the variables of the program passed, factor 1 and 2, a result the PARM defines, PLISTs, a
     * recursive procedure, STATIC data, calls that fail with an indicator, %ERROR or a MONITOR. All run natively in
     * the frame of the program, but the statement that reads a variable before a call that may change it; the same
     * output, errors and failed calls also with every CALL on the old runtime, and with the traces.
     */
    @Test
    fun callsInProcedures() {
        val recursive = listOf("NATC473C0 2 20 0", "NATC473C1 102 20 22", "NATC473C2 202 20 144", "NATC473C3 302 20 366", "2 688")
        val structures = listOf("3 DSCHANGED 5 107 E         LAST", "3 8 12 6")
        val errors = listOf("7 E 1", "7 98 ON", "7 97 49 LOCAL", "7 CAUGHT 60", "7 DIVIDED 60", "7 OK 61 CHANGED")
        val expected =
            listOf("1 22 CHANGED   20", "1 LOOP 40") + recursive + structures + structures +
                listOf("4 2 1 1", "5 63 33", "6 34 CHANGED   6 71CHANGED") + errors + errors +
                listOf("7 MAIN 61 AGAIN", "7 NO ERROR", "8 6", "8 8", "9 NATC473C", "10 20 7", "11 ON")
        val old = procedureCallOutput("NATIVE485", on = false)
        assertEquals(expected, old.take(expected.size), "old runtime")
        assertEquals(2, old.count { it.startsWith("failed call at line 16: Program NATC479A") }, "failed calls")
        assertEquals(old, procedureCallOutput("NATIVE485", on = true), "native runtime")
        assertEquals(
            mapOf("" to listOf("EvalStmt at line 57"), "SCALARS" to null),
            leftToTheOldRuntime("NATIVE485") { procedureCallOutput("NATIVE485", on = true) },
        )
        keepingOnTheOldRuntime("runtime/NATIVE485", " CALL ") {
            assertEquals(old, procedureCallOutput("NATIVE485", on = true), "calls on the old runtime")
        }
        assertEquals(
            procedureCallOutput("NATIVE485", on = false, traced = true),
            procedureCallOutput("NATIVE485", on = true, traced = true),
            "with traces",
        )
    }

    /**
     * Procedures that call a program which changes the variables of theirs through the program stack (NATIVE486, called
     * by NATIVE487): the procedure and the main program see the changes, in place too, also after a failure handled; a
     * string passed by reference and changed in place meanwhile gets the parameter back. A procedure with a loop that
     * the old runtime runs (a statement of it is kept there) makes its CALL natively too.
     */
    @Test
    fun callsInProceduresChangingTheProgram() {
        val java = "SETBYJAVA"
        val failed = List(2) { listOf("error at line 146: NATJ486 fails", "failed call at line 146: NATJ486 fails") }.flatten()
        val expected =
            listOf("CHANGE   1001 START     TSTART    3 0", "CHANGE   1001 INPLACE   TSTART    3 1") +
                listOf("CHANGE   1001 INPLACE   $java 3 1", "CHANGE   1001 INPLACE   $java 44 1") +
                listOf("MAIN 1   1001 INPLACE   $java 44 1", "CHANGE   2001 INPLACE   $java 44 1", "2 2002") +
                listOf("CHANGE   3001 INPLACE   $java 44 2002", "2 2002") +
                listOf("2 3002") +
                listOf("A 11 8 8", "2 4") +
                listOf("FAILING  4001 FAILED    $java 44 4", "MAIN 3   4001 FAILED    $java 44 4") +
                listOf("FAILING  7 FAILED    $java 44 4", "MAIN 3   7 FAILED    $java 44 4") +
                listOf("CAUGHT   507 FAILED    $java 44 8", "MAIN 3   507 FAILED    $java 44 8") +
                listOf("BYREF REF", "MAIN 4   507 REF       $java 44 1") +
                listOf("BYREF REF", "MAIN 4   507 REF       $java 44 1") +
                listOf("MAIN 4   507 REF       $java 44 1", "BYREF REF") +
                listOf("MAIN 4   1507 REF       $java 44 1", "MAIN 4   1507 INPLACE   REF       44 1", "5 INPLACE   LOCAL") +
                listOf("MAIN 6   4507 INPLACE   REF       44 14") + failed
        val old = procedureCallOutput("NATIVE487", on = false)
        assertEquals(expected, old, "old runtime")
        assertEquals(old, procedureCallOutput("NATIVE487", on = true), "native runtime")
        val left = { leftToTheOldRuntime("NATIVE486") { procedureCallOutput("NATIVE487", on = true) } }
        // Only the statements that read, before a call, what it changes, and the procedures they call
        val before = listOf("EvalStmt at line 61", "EvalStmt at line 67", "EvalStmt at line 71")
        // ADD: of NATC484A, which has such a statement too
        val procedures = listOf("ADD", "CHANGE", "OUTER", "QUIET", "SHARING", "SHOW")
        val handed = mapOf<String, List<String>?>("" to before) + procedures.associateWith { null }
        assertEquals(handed, left())
        keepingOnTheOldRuntime("runtime/NATIVE486", "KEPT = L") {
            assertEquals(old, procedureCallOutput("NATIVE487", on = true), "a procedure on the old runtime")
            assertEquals(
                handed + mapOf("" to before + "EvalStmt at line 101", "LOOPS" to listOf("EvalStmt at line 216")),
                left(),
            )
        }
        keepingOnTheOldRuntime("runtime/NATIVE486", " CALL ") {
            assertEquals(old, procedureCallOutput("NATIVE487", on = true), "calls on the old runtime")
        }
    }

    /**
     * Calls in procedures that fail, or that stay on the old runtime with their reason (NATIVE488, one procedure for each
     * MODE): the same outcome, causes and errors reported. The last one is native, but the statement reading a field of
     * a local structure that holds the storage of one of the program, which the call after it changes, is not.
     */
    @Test
    fun callsInProceduresLeftToTheOldRuntime() {
        val succeeding =
            mapOf(
                3 to listOf("G 2 6"),
                7 to listOf("G 4 6"),
                9 to listOf("G 6 6"),
                14 to listOf("G 1 6"),
                15 to listOf("A 17 11 11", "G 27 16"),
            )
        val left = ((1..8) + 15).map { "CallPStmt at line ${36 + 2 * it}" }
        for (mode in 1..15) {
            val run = { on: Boolean ->
                val values = mapOf("MODE" to IntValue(mode.toLong()))
                procedureCallOutput("NATIVE488", on, values, failing = mode !in succeeding)
            }
            val old = run(false)
            succeeding[mode]?.let { assertEquals(it, old, "mode $mode, old runtime") }
            var native = listOf<String>()
            val leftNow = leftToTheOldRuntime("NATIVE488") { native = run(true) }
            assertEquals(old, native, "mode $mode, native runtime")
            assertEquals(left, leftNow[""], "mode $mode, statements left")
        }
    }

    /**
     * Programs that call themselves (NATIVE490, which calls NATC490 and NATC491): the inner run shares the variables and,
     * ending with LR, clears them, so the outer one goes on until it reads one not assigned again, in whatever statement,
     * loop, subroutine or GOTO it is. The same output, statement that fails, causes, errors and traces: the program is
     * handed over to the old runtime there (see Frame.handedOver).
     */
    @Test
    fun programsThatCallThemselves() {
        for ((mode, output, failsAt) in SELF_CALLS) {
            val old = selfCallOutput(mode, on = false)
            assertEquals(output, old.takeWhile { "Exception: Program" !in it && !it.startsWith("start ") }.joinToString("; "), "mode $mode")
            assertEquals(failsAt, deepestFailure(old), "mode $mode")
            assertEquals(old, selfCallOutput(mode, on = true), "mode $mode, native runtime")
            // Without traces the calls of procedures are native too
            val untraced = selfCallOutput(mode, on = false, traced = false)
            assertEquals(untraced, selfCallOutput(mode, on = true, traced = false), "mode $mode, native runtime without traces")
            // The calls, or the IF around them, handed to the old runtime
            for (program in listOf("NATC490", "NATC491")) {
                for (text in listOf(" CALL ", "IF        LEV = 1")) {
                    keepingOnTheOldRuntime("runtime/$program", text) {
                        assertEquals(old, selfCallOutput(mode, on = true), "mode $mode, $text of $program on the old runtime")
                    }
                }
            }
        }
        assertEquals(mapOf<String, List<String>?>("" to listOf()), leftToTheOldRuntime("NATC490") { selfCallOutput(1, on = true) })
    }

    /**
     * The one case that still differs: the program called again from a native procedure, whose locals the old runtime
     * cannot go on with. The error is reported at the CALL, where the native runtime reads the variables again.
     */
    @Test
    fun programThatCallsItselfInAProcedure() {
        var old = listOf<String>()
        // On the old runtime also when the system property turns the native one on: the two differ here
        withExcluded("NATC491") { old = selfCallOutput(59, on = false, traced = false) }
        assertEquals(listOf("INNER", "IN PROC", "4", "AFTER PROC"), old.take(4))
        assertEquals("EvalStmt at line 127", deepestFailure(old))
        val native = selfCallOutput(59, on = true, traced = false)
        assertEquals("INNER", native[0])
        assertEquals("CallStmt at line 212", deepestFailure(native))
    }

    /** The innermost statement the causes of a failure in [output] name (see [selfCallOutput]), null without one. */
    private fun deepestFailure(output: List<String>): String? =
        output
            .takeWhile { !it.startsWith("start ") && !it.startsWith("error ") }
            .lastOrNull { "Issue executing" in it }
            ?.let { Regex("Issue executing (\\w+) at absolute line (\\d+)").findAll(it).last() }
            ?.let { "${it.groupValues[1]} at line ${it.groupValues[2]}" }

    /**
     * What NATIVE490 shows when it calls a program that calls itself (case [mode]), the causes of its failure if it fails,
     * and every trace, error and failed call the host sees, in their order.
     */
    private fun selfCallOutput(
        mode: Int,
        on: Boolean,
        traced: Boolean = true,
    ): List<String> {
        val events = mutableListOf<String>()
        val configuration = Configuration()
        val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
        configuration.jarikoCallback.featureFlagIsOn = { flag ->
            if (flag == FeatureFlag.NativeRuntimeFlag) on else defaultFlags(flag)
        }
        if (traced) {
            configuration.jarikoCallback.acceptJarikoTrace = { it.kind != JarikoTraceKind.Parsing }
            configuration.jarikoCallback.startJarikoTrace = { events += "start ${it.kind} ${it.description}" }
            configuration.jarikoCallback.finishJarikoTrace = { events += "finish" }
        }
        configuration.jarikoCallback.onError = { events += "error at line ${it.absoluteLine}: ${it.error.message}" }
        configuration.jarikoCallback.onCallPgmError = { events += "failed call at line ${it.absoluteLine}: ${it.error.message}" }
        // Calls NATC490 again, then fails with an error a MONITOR handles
        val callingBack =
            JvmMockProgram("NATJ490", listOf("MODE", "LEV").map { ProgramParam(it, NumberType(3, 0)) }) { system, params ->
                val program = system.findProgram("NATC490") as RpgProgram
                val stack = MainExecutionContext.getProgramStack()
                stack.push(program)
                try {
                    program.execute(system, LinkedHashMap(params))
                } finally {
                    stack.pop()
                }
                throw ProgramStatusCode.ERROR_CALLING_PROGRAM.toThrowable(position = null)
            }
        val si =
            ExtendedCollectorSystemInterface(
                jvmMockPrograms = listOf(callingBack),
            ).apply { programFinders += DummyProgramFinder("/runtime/") }
        val values = mapOf("MODE" to IntValue(mode.toLong()))
        val failure = runCatching { outputOf("runtime/NATIVE490", initialValues = values, si = si, configuration = configuration) }
        return si.displayed.map { it.trimEnd() } + failure.exceptionOrNull()?.let { causes(it) }.orEmpty() + events
    }

    /**
     * What the host sees of the calls of NATIVE473, step by step (see ProgramCall): the name of the program in
     * execution, its parameters and the program on top of the stack when the call handler is asked, then the name of the
     * caller again after the call. NATJ473 is here a program that gives back null, as one written in Java can: its
     * caller gets nothing back.
     */
    private fun stepsOfCalls(on: Boolean): List<String> {
        val steps = mutableListOf<String>()
        val configuration = Configuration()
        val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
        configuration.jarikoCallback.featureFlagIsOn = { flag ->
            if (flag == FeatureFlag.NativeRuntimeFlag) on else defaultFlags(flag)
        }
        configuration.jarikoCallback.acceptJarikoTrace = { it.kind == JarikoTraceKind.CallStmt }
        configuration.jarikoCallback.finishJarikoTrace = { steps += "after: ${MainExecutionContext.getExecutionProgramName()}" }
        configuration.options.callProgramHandler =
            CallProgramHandler(
                handleCall = { name, _, params ->
                    val top = MainExecutionContext.getProgramStack().peek().name
                    steps += "handler: $name, in execution ${MainExecutionContext.getExecutionProgramName()}, top $top, ${params.keys}"
                    null
                },
            )
        val givesNull =
            java.lang.reflect.Proxy.newProxyInstance(javaClass.classLoader, arrayOf(Program::class.java)) { _, method, _ ->
                if (method.name == "params") listOf(ProgramParam("X", NumberType(7, 0))) else null
            } as Program
        val si =
            object : ExtendedCollectorSystemInterface() {
                override fun findProgram(name: String) = if (name == "NATJ473") givesNull else super.findProgram(name)

                override fun registerProgramExecutionStart(
                    program: Program,
                    params: Map<String, Value>,
                ) {
                    steps += "start: ${params.keys}, in execution ${MainExecutionContext.getExecutionProgramName()}"
                }
            }.apply { programFinders += DummyProgramFinder("/runtime/") }
        return outputOf("runtime/NATIVE473", si = si, configuration = configuration) + steps
    }

    @Test
    fun stepsOfCallsSeenByTheHost() {
        val caller = "runtime/NATIVE473"

        fun steps(
            name: String,
            params: String,
            top: String = name,
        ) = listOf(
            "start: [$params], in execution $name",
            "handler: $name, in execution $name, top $top, [$params]",
            "after: $caller",
        )
        val output =
            listOf("11 CHANGED 1", "12 CHANGED 2", "23 CHANGED 1", "24 CHANGED 1", "C CALLED") +
                listOf("48 CHANGED 1", "96 CHANGED 1", "96 CHANGED 1", "1", "96 CHANGED 1")
        val expected =
            output +
                steps("NATC473A", "X, Y, K") +
                steps("NATC473A", "X, Y, K") +
                steps("NATC473B", "X, Y, K") +
                steps("NATC473B", "X, Y, K") +
                steps("NATC473C", "") +
                steps("NATC473D", "X, Y") +
                steps("NATC473D", "X") +
                steps("NATJ473", "X", top = caller) +
                // The program that does not exist: only the end of its CALL
                "after: $caller"
        assertEquals(expected, stepsOfCalls(on = false), "old runtime")
        assertEquals(expected, stepsOfCalls(on = true), "native runtime")
    }

    /**
     * A data structure is passed as the caller holds it, so a change in place is seen though nothing is given back; a
     * string is passed as a copy.
     */
    @Test
    fun callOfAProgramChangingItsParametersInPlace() {
        val expected = listOf("INPLACE", "START", "start NATJ478", "finish")
        assertEquals(expected, callOutput("runtime/NATIVE478", on = false), "old runtime")
        assertEquals(expected, callOutput("runtime/NATIVE478", on = true), "native runtime")
    }

    /** CALL by a literal name of a program that does not exist, without an error indicator: the same error. */
    @Test
    fun callOfMissingProgram() {
        assertSameError("runtime/NATIVE474")
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE474", failing = true))
    }

    /**
     * Calls that change their caller other than through the values given back (NATIVE475, run by NATIVE476): a Java program that, through
     * the program stack, stores a number and a string of its caller, changes a fixed and a varying string in place,
     * changes nothing, or does so and then fails (the call with an error indicator); a loop of
     * calls of an RPG program in RT; a data structure and an array element passed. The native runtime reads again only
     * what was stored or changed in place during the call (see Sync.loadChanged): the same output as the old runtime.
     */
    @Test
    fun callsChangingTheCaller() {
        val expected =
            listOf(
                "1 START TSTART VAR 0",
                "1001 START TSTART VAR 0",
                "1001 INPLACE TSTART VAR 0",
                "1001 INPLACE SETBYJAVA VAR 0",
                "1001 INPLACE SETBYJAVA VARIN 0",
                "1004 LOOP SETBYJAVA VARIN 3",
                "1",
                "1004 FAILED SETBYJAVA VARIN 3",
                "1",
                "7 FAILED SETBYJAVA VARIN 3",
                "XXX XXX ZZZ",
                "8 FAILED SETBYJAVA VARIN 3",
                "510 CAUGHT SETBYJAVA VARIN 3",
                "error NATJ475 fails at line 64",
                "failed call NATJ475 fails at line 64",
                "error NATJ475 fails at line 70",
                "failed call NATJ475 fails at line 70",
            )
        assertEquals(expected, changingCallOutput(on = false), "old runtime")
        assertEquals(expected, changingCallOutput(on = true), "native runtime")
        // The failing calls handed to the old runtime, which reads the variables back too
        keepingOnTheOldRuntime("runtime/NATIVE475", "'NATJ475'                            99") {
            assertEquals(expected, changingCallOutput(on = true), "native runtime, failing calls on the old one")
        }
        // The calls that pass a data structure and an array element
        for (called in listOf("'NATC475B'", "'NATC475C'")) {
            keepingOnTheOldRuntime("runtime/NATIVE475", called) {
                assertEquals(expected, changingCallOutput(on = true), "native runtime, $called on the old one")
            }
        }
    }

    /**
     * NATIVE475, called by NATIVE476 so that it is on the program stack, with NATJ475, the Java program that changes
     * its caller through the program stack (see above).
     */
    private fun changingCallOutput(on: Boolean): List<String> {
        val configuration = Configuration()
        val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
        configuration.jarikoCallback.featureFlagIsOn = { flag ->
            if (flag == FeatureFlag.NativeRuntimeFlag) on else defaultFlags(flag)
        }
        // The failures of the Java program, reported once as an error, then to the host as a failed call
        val failures = mutableListOf<String>()
        configuration.jarikoCallback.onError = { failures += "error ${it.error.message} at line ${it.absoluteLine}" }
        configuration.jarikoCallback.onCallPgmError = { failures += "failed call ${it.error.message} at line ${it.absoluteLine}" }
        val doped =
            JvmMockProgram("NATJ475", listOf(ProgramParam("MODE", NumberType(1, 0)))) { _, params ->
                val mode = params["MODE"]!!.asInt().value
                // The symbol table of the caller, NATIVE475, reached through the program stack as kokos does (a Java
                // program is not pushed on it)
                val table =
                    MainExecutionContext
                        .getProgramStack()
                        .peek()
                        .intepreterCore
                        .getGlobalSymbolTable()
                val a = table.dataDefinitionByName("A")!!
                val s = table.dataDefinitionByName("S")!!
                when (mode) {
                    1L -> table[a] = DecimalValue(table[a].asDecimal().value + BigDecimal(1000))
                    2L -> (table[s] as StringValue).value = "INPLACE   "
                    3L -> table[table.dataDefinitionByName("T")!!] = StringValue("SETBYJAVA ")
                    5L -> {
                        (table[s] as StringValue).value = "FAILED    "
                        error("NATJ475 fails")
                    }
                    6L -> {
                        table[a] = DecimalValue(BigDecimal(7))
                        error("NATJ475 fails")
                    }
                    7L -> (table[table.dataDefinitionByName("V")!!] as StringValue).value = "VARIN"
                    8L -> {
                        table[a] = DecimalValue(BigDecimal(500))
                        throw ProgramStatusCode.ERROR_CALLING_PROGRAM.toThrowable(position = null)
                    }
                }
                listOf(params["MODE"]!!)
            }
        val si =
            ExtendedCollectorSystemInterface(
                jvmMockPrograms = listOf(doped),
            ).apply { programFinders += DummyProgramFinder("/runtime/") }
        return outputOf("runtime/NATIVE476", si = si, configuration = configuration) + failures
    }

    /**
     * The IBM i programs of issue #1008 (integer, unsigned and binary subfields, mostly arrays, see Ibmi1008Test, which
     * checks the old runtime against the IBM i output): the same output on the native runtime but for one case, and only the statements
     * listed handed to the old runtime (a literal above a long).
     */
    @Test
    fun integerAndUnsignedArrayFieldsOfIbmi1008() {
        val delegated =
            mapOf(
                "IBMI1008" to listOf(),
                "IBMI1008B" to listOf(),
                "IBMI1008D" to listOf(),
                "IBMI1008E" to listOf(151, 152, 157, 158).map { "EvalStmt at line $it" },
                "IBMI1008F" to listOf(),
                "IBMI1008G" to listOf(),
            )
        for ((program, statements) in delegated) {
            // The native output only: the native runtime still writes `I` as the last digit of a zoned -10, which the old
            // one reads as +9 since issue #1115, so that S4 has 19 and not the -10 of IBM i (see Ibmi1008Test)
            val expected =
                if (program == "IBMI1008F") {
                    listOf(
                        "S1 HHH -10 20 30 ZZ",
                        "S2 HHH -10 20 30 ZZ",
                        "S4 H 30 20 19 ZZ",
                        "S3 7 aa bb cc ZZ",
                        "S5 HEAD aa 30 bb 10 cc -5 ZZ",
                        "S6 HEAD cc -5 bb 10 aa 30 ZZ",
                        "S7 HHH aa 300 bb 10 cc -5 ZZ",
                        "S8 HHH cc -5 bb 10 aa 300 ZZ",
                    )
                } else {
                    outputWithNativeRuntime(program, on = false)
                }
            assertEquals(expected, outputWithNativeRuntime(program, on = true), program)
            assertEquals(statements, delegatedStatements(program), program)
        }
    }

    /**
     * SORTA and EVAL of a whole array field `DS.FIELD`, all run natively: of a LIKEDS structure (the other one keeps its
     * values), of the current occurrence, of a part of a group (the other parts move with SORTA, stay with EVAL),
     * DESCEND; from and to arrays, longer and shorter ones, one value in each element, figurative constants, `+=`, `-=`,
     * `*=`, `/=`, products and divisions of arrays (cut, rounded by (H)), strings, %SUBARR as the value and the target.
     */
    @Test
    fun wholeArraysOfQualifiedStructures() {
        assertSameOutput(
            "runtime/NATIVE495",
            listOf(
                "S1 HHH 30 -10 20 ZZ",
                "   HHH -10 20 30 ZZ",
                "S2 1 2 3 YY",
                "S3 H aa001 bb002 cc003",
                "S4 H bb002 aa003 cc003",
                "S5 9 7 5",
                "A1 HHH -10 20 30 ZZ",
                "   HHH -10 20 30 ZZ",
                "A2 HHH -10 20 30 ZZ",
                "   HHH -10 77 30 ZZ",
                "A3 HHH 1 2 0 ZZ",
                "   HHH 4 4 4 ZZ",
                "A4 HHH 5 5 5 ZZ",
                "   HHH 0 0 0 ZZ",
                "A5 HHH 2147483647 2147483647 2147483647 ZZ",
                "   HHH -2147483648 -2147483648 -2147483648 ZZ",
                "A6 8 8 8 YY",
                "A7 HHH 7 5 6 ZZ",
                "   HHH 7 5 6 ZZ",
                "A8 7 5 6 YY",
                "A9 H zz007 zz005 zz006",
                "M1 2.50 -1.25 2.50 ZZ",
                "M2 6.00 -5.25 6.00 ZZ",
                "M3 .85 -.75 .85 ZZ",
                "M4 .66 .66 .66 ZZ",
                "M5 .67 .67 .67 ZZ",
                "M6 HHH 17 15 16 ZZ",
                "   HHH -10 -10 -10 ZZ",
                "M7 HHH -7 -5 -6 ZZ",
                "   HHH 24 20 22 ZZ",
                "M8 HHH -49 -25 -36 ZZ",
                "   HHH 24 20 22 ZZ",
                "M9 HHH -1 15 8 ZZ",
                "   HHH 57 -3 45 ZZ",
                "C1 [abz ab] ZZ",
                "C2 [q abz ] ZZ",
                "C3 [      ] ZZ",
                "C4 [      ] ZZ",
                "C5 [k     ] ZZ",
                "C6 4ab   4lmno ZZ",
                "C7 2xy 2xy ZZ",
                "P1 HHH 3 1 2 ZZ",
                "   HHH 9 9 1 ZZ",
                "P2 HHH 3 9 1 ZZ",
                "   HHH 9 14 1 ZZ",
                "P3 HHH 9 27 1 ZZ",
                "   HHH 9 1 0 ZZ",
                "P4 HHH 1 1 2 ZZ",
                "   HHH 9 1 0 ZZ",
            ),
        )
        assertEquals(listOf(), delegatedStatements("runtime/NATIVE495"))
    }

    /**
     * The failures of SORTA and EVAL of a whole array `DS.FIELD`, all run natively: %SUBARR out of range, a division by
     * zero (also caught by a MONITOR, the array as before) and numbers too long: the same output, or the same causes.
     */
    @Test
    fun failuresOfWholeArraysOfQualifiedStructures() {
        val outcomes = mutableMapOf<Int, String>()
        // mode 7 differs: only the old runtime fills the array with zeros, as IBM i does (jariko issue 1044)
        for (mode in (0..9) - 7) {
            val run = { on: Boolean ->
                val values = mapOf("MODE" to IntValue(mode.toLong()))
                runCatching { outputWithNativeRuntime("runtime/NATIVE496", on, values) }.fold({ "shows" to it }, { "fails" to causes(it) })
            }
            val old = run(false)
            // The output, or the innermost cause, without the bytes some messages show
            outcomes[mode] = if (old.first == "shows") old.second.joinToString("; ") else old.second.last().substringBefore(" StringValue")
            var delegated: List<Statement>? = null
            NativeRuntime.compiled = { _, statements -> delegated = statements }
            try {
                assertEquals(old, run(true), "mode $mode")
            } finally {
                NativeRuntime.compiled = null
            }
            assertEquals(listOf(), delegated, "mode $mode")
        }
        val unchanged = "3 2 1 5 5 [    ] ZZ"
        val zeroDivide = "InterpreterProgramStatusErrorException: Divide by zero - v1: IntValue(value=5), v2: IntValue(value=0)"
        val expected =
            mapOf(
                0 to unchanged,
                1 to "3 1 2 5 5 [    ] ZZ",
                2 to
                    "InterpreterProgramStatusErrorException: Array index not valid - Indexes should be less than array length. " +
                    "Index asked: 4, Array length: 3.",
                3 to zeroDivide,
                4 to zeroDivide,
                5 to "IllegalArgumentException: Setting value",
                6 to "IllegalArgumentException: Setting value",
                8 to "CAUGHT; $unchanged",
                9 to "IllegalArgumentException: Failed requirement.",
            )
        assertEquals(expected, outcomes)
    }

    /**
     * SORTA and EVAL of a whole array `DS.FIELD` in native procedures: of a structure of the program, of one of the
     * procedure (new at every call), of one that hides the program's; `=` of a call that writes the same array. Left to
     * the old runtime: `+=` of such a call (the array is read before it) and, in a procedure the old runtime runs, an
     * array of a structure of the program.
     */
    @Test
    fun wholeArraysOfQualifiedInProcedures() {
        assertSameOutput(
            "runtime/NATIVE497",
            listOf(
                "GLOB 11 31 31 ZZ",
                "LOCS 1636",
                "HIDE 8 11 31 31 ZZ",
                "CALL= 4 4 4 ZZ",
                "CALL+= 105 105 105 ZZ",
                "X 6 105 105 ZZ",
                "LOOPED 5 5 9 ZZ",
            ),
        )
        assertEquals(listOf("EvalStmt at line 44", "CallPStmt at line 53"), delegatedStatements("runtime/NATIVE497"))
        // SETS runs on the old runtime only when the delegated `+=` calls it
        assertEquals(
            mapOf("SETS" to null, "LOOPED" to listOf("EvalStmt at line 118")),
            delegatedInProcedures("runtime/NATIVE497"),
        )
    }

    /**
     * Whole-array operations on integer and unsigned array fields of a data structure not at its start, natively (EVAL
     * from and to an array, of a number, +=, *ZEROS, SORTA, %SUBARR, XFOOT, unsigned above 2**63; issue #1008).
     */
    @Test
    fun integerArrayFieldsNotAtTheStart() {
        assertSameOutput(
            "runtime/NATIVE477",
            listOf(
                "W1 HHH 1 2 -3 ZZ",
                "W2 1 2 -3",
                "W3 5 5 5 ZZ",
                "W4 6 6 6 ZZ",
                "W5 12 12 12 ZZ",
                "W6 0 0 0 ZZ",
                "W7 -10 20 30 ZZ",
                "W8 40",
                "W9 65535 300 7",
                "W10 65535 300 7",
                "W11 307",
                "W12 30 -10 20 ZZ",
                "W13 -10 20 30 ZZ",
                "W14 H 18446744073709551615 9223372036854775808",
            ),
        )
        // the literal above a long is assigned by the old runtime
        assertEquals(listOf("EvalStmt at line 104"), delegatedStatements("runtime/NATIVE477"))
    }

    /**
     * RESET in a program run three times with other parameters (ending with LR, with RT, with LR): the variables that
     * receive the parameters (a string, a number, a data structure, an array) go back to what the last activation that
     * initialized them gave them, reset by the main program and by a native procedure, a parameter to what the caller
     * passed; in a procedure the old runtime runs, the parameters go back to what each call passed.
     */
    @Test
    fun resetOfAProgramRunAgain() {
        fun lines(
            values: String,
            text: String,
            number: String,
        ) = listOf("MAIN $values", "PROC $values", "$text   $number 5", "AGAIN 9.75 5", "PARM $text")
        val second = lines("TWO   -2.50 BBB222 B1B2B3", "TWO", "-2.50")
        val expected = lines("ONE   1.25 AAA111 A1A2A3", "ONE", "1.25") + second + second
        val run = { on: Boolean ->
            val si = ExtendedCollectorSystemInterface().apply { programFinders += DummyProgramFinder("/runtime/") }
            outputWithNativeRuntime("runtime/NATIVE494", on, si = si)
        }
        assertEquals(expected, run(false), "old runtime")
        // The statements handed to the old runtime in each program or procedure compiled: once, not at every run
        val delegated = mutableListOf<String>()
        NativeRuntime.compiled = { cu, statements ->
            delegated += "${cu.procedureName}: ${statements?.map { "${it::class.simpleName} at line ${it.position?.start?.line}" }}"
        }
        try {
            assertEquals(expected, run(true), "native runtime")
        } finally {
            NativeRuntime.compiled = null
        }
        // NATIVE494, NATC494 (but the calls of RESETP) and RESETP, which has no RESET left to the old runtime
        assertEquals(listOf("null: []", "null: [EvalStmt at line 48, EvalStmt at line 50]", "RESETP: []"), delegated)
    }

    /**
     * Runs [programName] natively and gives the statements of its main program handed whole to the old runtime (see
     * NativeRuntime.compiled); null when it does not run natively.
     */
    private fun delegatedStatements(
        programName: String,
        configure: (Configuration) -> Unit = {},
        failing: Boolean = false,
    ): List<String>? =
        delegatedStatementsOf(programName) {
            if (failing) {
                assertFails {
                    outputWithNativeRuntime(programName, on = true, configure = configure)
                }
            } else {
                outputWithNativeRuntime(programName, on = true, configure = configure)
            }
        }

    /** The statements [programName] hands to the old runtime when [run] runs it: not those of the programs it calls. */
    private fun delegatedStatementsOf(
        programName: String,
        run: () -> Unit,
    ): List<String>? {
        var compiled = false
        var delegated: List<String>? = null
        NativeRuntime.compiled = { cu, statements ->
            // The first program compiled is the caller, before it calls the others
            if (cu.procedureName == null && !compiled) {
                compiled = true
                delegated = statements?.map { "${it::class.simpleName} at line ${it.position?.start?.line}" }
            }
        }
        try {
            run()
        } finally {
            NativeRuntime.compiled = null
        }
        assertTrue(compiled, "$programName not compiled by the native runtime")
        return delegated
    }

    private companion object {
        /** Programs whose procedures call others, with the ones that stay native (see callsOfOtherFunctionsInProcedures). */
        val OTHER_FUNCTIONS =
            listOf(
                "runtime/NATIVE368" to setOf("PLOC", "PPAR", "PGLB", "PREC", "PSTR", "PUSEI", "PDS", "PRS"),
                "runtime/NATIVE369" to setOf("PLOC", "PPAR", "PGLB", "PREC", "PSELF"),
                "runtime/NATIVE372" to setOf("PLOC", "PPAR", "PGLB", "PARR", "PNOP", "PREC", "PNEST"),
            )

        /** For each case of NATIVE490, what it shows and the statement it fails at (see programsThatCallThemselves). */
        val SELF_CALLS =
            listOf(
                Triple(1, "2; GOES ON; END; 2", null),
                Triple(2, "2; GOES ON", "EvalStmt at line 100"),
                Triple(3, "2; 7; NEW; 14", "DisplayStmt at line 115"),
                Triple(4, "2; IN IF; AFTER IF", "IfStmt at line 131"),
                Triple(5, "PASS; 2; PASS; PASS; AFTER DO; END; 2", null),
                Triple(6, "2; PASS", "DoStmt at line 149"),
                Triple(7, "1; 2; 3; 4; 5; END; 2", null),
                Triple(8, "9; 2; 4; END OF PASS; 2; END OF PASS; 0; END; 2", null),
                Triple(9, "1; 2", "ForStmt at line 189"),
                Triple(10, "1; 2; 2; 3; 4; 7; END; 7", null),
                Triple(11, "2", "DowStmt at line 218"),
                Triple(12, "1; 2; 2; 3; 4; END; 4", null),
                Triple(13, "2; LEFT; END; 2", null),
                Triple(14, "1; 2; 2; 3; 1; 2; 3", "DOWxxStmt at line 268"),
                Triple(15, "1; 2; 2; 3", "DisplayStmt at line 284"),
                Triple(16, "SUBR; 2; AFTER SUBR; SUBR; SUBR AGAIN; AFTER SUBR", "EvalStmt at line 293"),
                Triple(17, "SUBR; 2; PASS; SUBR; SUBR AGAIN; PASS; SUBR; SUBR AGAIN; PASS; END; 2", null),
                Triple(18, "2; CAUGHT; 2", "EvalStmt at line 315"),
                Triple(19, "2; IN WHEN; AFTER SEL", "DisplayStmt at line 332"),
                Triple(20, "INNER; 2; OUTER; INNER; INNER; OUTER; END; 2", null),
                Triple(21, "PASS; 2; PASS; LEFT; END; 2", null),
                Triple(22, "2; 3", "EvalStmt at line 367"),
                Triple(23, "2; 3; LEVEL 2; LEVEL 1", "EvalStmt at line 376"),
                Triple(24, "2; 3; GOES ON; FAILED", "EvalStmt at line 388"),
                Triple(25, "2; 3", "EvalStmt at line 45"),
                Triple(26, "1.00; 2; 3.25; 4.25; END; 2", null),
                Triple(27, "1.00; 2; 3.25; 4.25; 5.25; END; 2", null),
                Triple(28, "2; AGAIN", "EvalStmt at line 437"),
                Triple(29, "2; 2", null),
                Triple(30, "2; IterException: null", null),
                Triple(31, "LeaveException: null", null),
                Triple(32, "2; CAUGHT", "EvalStmt at line 468"),
                Triple(51, "AGAIN; INNER; AGAIN; AFTER", "EvalStmt at line 39"),
                Triple(52, "INNER; AFTER 52", "EvalStmt at line 46"),
                Triple(53, "SUBR; INNER; SUBR; SUBR ENDS; AFTER 53; END; 2", null),
                Triple(54, "INNER; 2", null),
                Triple(55, "INNER; GOES ON", "EvalStmt at line 63"),
                Triple(56, "INNER; IN LOOP; LeaveException: null", null),
                Triple(57, "INNER; IN LOOP; IterException: null", null),
                Triple(58, "PASS; INNER; PASS; 3; AFTER LOOPP", "EvalStmt at line 121"),
                Triple(60, "ONCE; INNER; SUBR ENDS; AFTER 60; END; 2", null),
                Triple(61, "ONCE; INNER; AFTER IF; END; 2", null),
                Triple(62, "INNER; IN LOOP; LeaveException: null", null),
                Triple(63, "INNER; IN LOOP; IterException: null", null),
            )

        val EXPECTED_NATIVE473 =
            listOf(
                "11 CHANGED 1",
                "12 CHANGED 2",
                "23 CHANGED 1",
                "24 CHANGED 1",
                "C CALLED",
                "48 CHANGED 1",
                "96 CHANGED 1",
                "196 CHANGED 1",
                "1",
                "196 CHANGED 1",
            ) +
                listOf(
                    "start NATC473A",
                    "start Execute NATC473A",
                    "finish",
                    "finish",
                    "start NATC473A",
                    "start Execute NATC473A",
                    "finish",
                    "finish",
                    "start NATC473B",
                    "start Execute NATC473B",
                    "finish",
                    "finish",
                    "start NATC473B",
                    "start Execute NATC473B",
                    "finish",
                    "finish",
                    "start NATC473C",
                    "start Execute NATC473C",
                    "finish",
                    "finish",
                    "start NATC473D",
                    "start Execute NATC473D",
                    "finish",
                    "finish",
                    "start NATC473D",
                    "start Execute NATC473D",
                    "finish",
                    "finish",
                    "start NATJ473",
                    "finish",
                    "start NATNOPGM",
                    "finish",
                )

        val EXPECTED_NATIVE335 =
            listOf(
                "1000 1000 1000 1000 1000 1000",
                "1250.00 1250.00 1250.00",
                "2 1 2 2 2",
                "123 123 123.00",
                "6 6 6 6 5 5",
                "7 7 7 7 7",
                "5 5 5 5 5",
                "3",
                "10 11 10 10",
                "4 4 4",
                "3 3 3 3",
                "0 0 9 9",
            )

        val EXPECTED_NATIVE109 = listOf("5", "13", "BD", "YZ", "3", "PSR", "NL", "JE", "K")

        val EXPECTED_NATIVE03 =
            listOf(
                "10.75",
                "32.25",
                "1.791",
                "1.792",
                "11",
                "10-",
                "13.75",
                "4.4800",
                "1",
                "15.813",
                "9400.500",
                "9400.125",
                "999999999912345.00",
                "1.00",
                "5.00",
            )
    }
}
