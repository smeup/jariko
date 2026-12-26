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

package com.smeup.rpgparser.evaluation

import com.smeup.rpgparser.*
import com.smeup.rpgparser.execution.*
import com.smeup.rpgparser.interpreter.*
import com.smeup.rpgparser.jvminterop.JavaSystemInterface
import com.smeup.rpgparser.jvminterop.JvmProgramRaw
import com.smeup.rpgparser.parsing.ast.CompilationUnit
import com.smeup.rpgparser.parsing.facade.SourceReference
import com.smeup.rpgparser.parsing.parsetreetoast.AstResolutionError
import com.smeup.rpgparser.parsing.parsetreetoast.resolveAndValidate
import com.smeup.rpgparser.utils.asInt
import com.smeup.rpgparser.utils.getRootCause
import org.junit.Ignore
import org.junit.Test
import org.junit.experimental.categories.Category
import java.io.File
import java.math.BigDecimal
import java.text.SimpleDateFormat
import java.time.LocalDate
import java.time.format.DateTimeFormatter
import java.util.*
import kotlin.test.*

open class InterpreterTest : AbstractTest() {
    companion object {
        val APIPGM_BLACKLIST = listOf("APIMATH", "APIVARS", "APIPROCS", "APISR", "APIMULTIPLEDEF", "APIERR1")
    }

    @Test
    fun doubleVarDefinitionWithDifferentTypeShouldThrowAnError() {
        val systemInterface = JavaSystemInterface()

        val source =
            """
|     D n               S              1  0 inz(00)
|     D n               S              1  0 inz(00)
|     C                   SETON                                          LR
            """.trimMargin()

        val program = getProgram(source, systemInterface)
        assertFailsWith(AstResolutionError::class) {
            program.singleCall(listOf())
        }
    }

    @Test
    fun executeCALCFIB_initialDeclarations_dec() {
        val cu = assertASTCanBeProduced("CALCFIB_1", true)
        cu.resolveAndValidate()
        val interpreter = execute(cu, mapOf("ppdat" to StringValue("3")))
        assertIsIntValue(interpreter["NBR"], 3)
    }

    @Test
    fun executeCALCFIB_initialDeclarations_inz() {
        val cu = assertASTCanBeProduced("CALCFIB_1", true)
        cu.resolveAndValidate()

        assertTrue(cu.getDataDefinition("ppdat").initializationValue == null)
        assertTrue(cu.getDataDefinition("NBR").initializationValue == null)
        assertTrue(cu.getDataDefinition("RESULT").initializationValue != null)
        assertTrue(cu.getDataDefinition("COUNT").initializationValue == null)
        assertTrue(cu.getDataDefinition("A").initializationValue != null)
        assertTrue(cu.getDataDefinition("B").initializationValue != null)

        val interpreter = execute(cu, mapOf("ppdat" to StringValue("3")))
        assertIsIntValue(interpreter["RESULT"], 0)
        assertIsIntValue(interpreter["A"], 0)
        assertIsIntValue(interpreter["B"], 1)
    }

    @Test
    fun executeCALCFIB_otherClauseOfSelect() {
        val cu = assertASTCanBeProduced("CALCFIB_2", true)
        cu.resolveAndValidate()
        val si = CollectorSystemInterface()
        val logHandler = ListLogHandler()
        val interpreter = execute(cu, mapOf("ppdat" to StringValue("10")), si, listOf(logHandler))
        val assignments = logHandler.getAssignments()
        // The ppdat variable is not varying length 8
        assertEquals(StringValue("10".padEnd(8, ' ')).value, assignments[0].action)
        assertIsIntValue(interpreter["NBR"], 10)
        assertEquals(listOf("10"), si.displayed)
    }

    private fun assertFibonacci(
        input: String,
        output: String,
    ) {
        val cu = assertASTCanBeProduced("CALCFIB", true)
        cu.resolveAndValidate()
        val si = CollectorSystemInterface()
        val logHandler = ListLogHandler()
        execute(cu, mapOf("ppdat" to StringValue(input)), si, listOf(logHandler))
        assertEquals(listOf("FIBONACCI OF: ${input.padEnd(8)} IS: $output"), si.displayed.map { it.trim() })
        assertEquals(logHandler.getExecutedSubroutineNames()[0], "FIB")
    }

    @Test
    fun executeCALCFIB_for_value_0() {
        assertFibonacci("0", "0")
    }

    @Test
    fun executeCALCFIB_for_value_1() {
        assertFibonacci("1", "1")
    }

    @Test
    fun executeCALCFIB_for_value_2() {
        assertFibonacci("2", "1")
    }

    @Test
    fun executeCALCFIB_for_value_3() {
        assertFibonacci("3", "2")
    }

    @Test
    fun executeCALCFIB_for_value_4() {
        assertFibonacci("4", "3")
    }

    @Test
    fun executeCALCFIB_for_value_10() {
        assertFibonacci("10", "55")
    }

    @Test
    fun executeHELLO() {
        val cu = assertASTCanBeProduced("HELLO", true)
        cu.resolveAndValidate()
        val si = CollectorSystemInterface()
        val logHandler = ListLogHandler()
        execute(cu, mapOf(), si, listOf(logHandler))
        assertEquals(listOf("Hello World!"), si.displayed)
        assertEquals(logHandler.getExecutedSubroutines().size, 0)
    }

    @Test
    fun executeCallToFibonacciWrittenInRpg() {
        val cu = assertASTCanBeProduced("CALCFIBCAL", true)
        cu.resolveAndValidate()
        val si = CollectorSystemInterface()
        val logHandler = ListLogHandler()
        si.programs["CALCFIB"] = rpgProgram("CALCFIB")
        execute(cu, mapOf("ppdat" to StringValue("10")), si, listOf(logHandler))
        assertEquals(listOf("FIBONACCI OF: 10       IS: 55"), si.displayed.map { it.trim() })
        assertEquals(1, logHandler.getExecutedSubroutines().size)
    }

    @Test
    fun executeCallToFibonacciWrittenOnTheJvm() {
        val cu = assertASTCanBeProduced("CALCFIBCAL", true)
        cu.resolveAndValidate()
        val si = CollectorSystemInterface()
        val logHandler = ListLogHandler()
        si.programs["CALCFIB"] =
            object : JvmProgramRaw("CALCFIB", listOf(ProgramParam("ppdat", StringType(8, false)))) {
                override fun execute(
                    systemInterface: SystemInterface,
                    params: LinkedHashMap<String, Value>,
                ): List<Value> {
                    val n = params["ppdat"]!!.asString().value.asInt()
                    var t1 = 0
                    var t2 = 1

                    for (i in 1..n) {
                        val sum = t1 + t2
                        t1 = t2
                        t2 = sum
                    }
                    systemInterface.display("FIBONACCI OF: $n IS: $t1")
                    return listOf(params["ppdat"]!!)
                }
            }
        execute(cu, mapOf("ppdat" to StringValue("10")), si, listOf(logHandler))
        assertEquals(listOf("FIBONACCI OF: 10 IS: 55"), si.displayed)
        assertEquals(logHandler.getExecutedSubroutines().size, 0)
    }

    @Test
    fun executeFibonacciWrittenInRpgAsProgram() {
        val cu = assertASTCanBeProduced("CALCFIB", true)
        cu.resolveAndValidate()
        val si = CollectorSystemInterface()
        val rpgProgram = RpgProgram(cu)
        rpgProgram.execute(si, linkedMapOf("ppdat" to StringValue("10")))
        assertEquals(1, rpgProgram.params().size)
        assertEquals(ProgramParam("ppdat", StringType(8, false)), rpgProgram.params()[0])
        assertEquals(listOf("FIBONACCI OF: 10       IS: 55"), si.displayed.map { it.trim() })
    }

    @Test
    fun executeHELLOCASE() {
        assertEquals(listOf("Hello World!"), outputOf("HELLOCASE"))
    }

    @Test
    fun executeHELLOPLIST() {
        val msg = "Hello World!"
        val parms: Map<String, Value> = mapOf("msG" to StringValue(msg))
        assertEquals(listOf(msg), outputOf("HELLOPLIST", parms))
    }

    @Test
    fun executeHELLOTRIM() {
        assertEquals(listOf("Hello World!"), outputOf("HELLOTRIM"))
    }

    @Test
    fun executeHELLO1() {
        assertEquals(listOf("Hello World"), outputOf("HELLO1"))
    }

    @Test
    fun executeHELLOCHARS() {
        assertEquals(listOf("OK"), outputOf("HELLOCHARS"))
    }

    @Test
    fun executeHELLOEQU() {
        assertEquals(listOf("Cb is equal to C and Cb does not differ from C"), outputOf("HELLOEQU"))
    }

    @Test
    fun executeHELLOPAD() {
        assertEquals(listOf("X padded"), outputOf("HELLOPAD"))
    }

    @Test
    fun executeLEN() {
        assertEquals(
            listOf(
                "Hello World! 23",
                "%LEN(B_01) is 1",
                "%LEN(B_02) is 20",
                "%LEN(B_03) is 0",
                "%LEN(B_03) is 1",
                "%LEN(B_03) is 5",
                "%LEN(B_04) is 0",
                "%LEN(B_05) is 5",
                "%LEN(B_06) is 6",
            ),
            outputOf("LEN"),
        )
    }

    @Test
    fun executeSQRT() {
        assertEquals(listOf("489.76933346"), outputOf("SQRT"))
    }

    @Test
    fun executeROUNDING01() {
        assertEquals(listOf("34"), outputOf("ROUNDING01"))
    }

    @Test
    fun executeSETONSETOF() {
        assertEquals(
            listOf(
                "Before",
                "56=off57=off",
                "After set",
                "56=on",
                "After off",
                "56=off57=off",
            ),
            outputOf("SETONOF01"),
        )
    }

    @Test @Ignore
    fun executeSETOFLF() {
        assertEquals(
            listOf(
                "Before",
                "LR Of",
                "After set",
                "LR Off",
            ),
            outputOf("SETOFLR"),
        )
    }

    @Test
    fun executeDCONST() {
        assertEquals(listOf("60"), outputOf("DCONST"))
    }

    // this test tries to assign in different ways a constant and
    // it expects that assignment fails
    @Test
    fun executeDCONST_assignments() {
        val eval = """
     Dy                C                   CONST(30)
     C                   Eval      y = 12            
        """
        val move = """
     Dx                C                   CONST(30)
     Dy                C                   CONST(30)
     C                   move      x             y            
        """
        val add = """
     Dy                C                   CONST(30)
     C                   add       1             y    
        """
        listOf(eval, move, add).forEach { source ->
            kotlin
                .runCatching {
                    println("Executing:$source")
                    getProgram(nameOrSource = source).singleCall(emptyList())
                }.onSuccess {
                    fail(message = "Program:\n$source\ndid not have to be executed properly.")
                }.onFailure {
                    assert(it.message!!.indexOf("is a const and cannot be assigned") != -1) {
                        "Exception message doesn't contain expected message but contains:\n${it.message}"
                    }
                }
        }
    }

    @Test
    fun executeCALLDEFVAR() {
        assertEquals(listOf("", "R"), outputOf("CALLDEFVAR"))
    }

    @Test
    fun executeCALLDEF01_dataDefinitionsInSelect() {
        assertEquals(listOf("OK"), outputOf("CALLDEF01"))
    }

    @Test
    fun executeCALLDEF02_dataDefinitionsInNestedStatements() {
        assertEquals(listOf("OK"), outputOf("CALLDEF02"))
    }

    @Test
    fun executeHELLOVARST() {
        assertEquals(listOf("Eq", "Hello-World", "Hello-World"), outputOf("HELLOVARST"))
    }

    @Test
    fun executeVARST1() {
        assertEquals(listOf("A", "A", "A", "AA", "A"), outputOf("VARST1"))
    }

    @Test
    fun executeCLEARDEC() {
        assertStartsWith(outputOf("CLEARDEC"), "Counter:")
    }

    @Test
    fun executeTIMESTDIFF() {
        assertStartsWith(outputOf("TIMESTDIFF"), "Elapsed time:")
    }

    @Test
    fun executeSUBDURTEST() {
        assertStartsWith(outputOf("SUBDURTEST"), "1100")
    }

    @Test
    fun executeSUBDURTES2() {
        assertEquals(listOf("40208"), outputOf("SUBDURTES2"))
    }

    @Test
    fun executeDIFFTEST2() {
        assertEquals(listOf("40208"), outputOf("DIFFTEST2"))
    }

    @Test @Ignore
    fun executeDAYOFWEEK() {
        val currentDayOfWeek = SimpleDateFormat("u").format(Date())
        assertEquals(listOf(currentDayOfWeek), outputOf("DAYOFWEEK"))
    }

    @Test
    fun executeCALCFIBCA5() {
        assertEquals(listOf("FIBONACCI OF: 10       IS: 55"), outputOf("CALCFIBCA5"))
    }

    @Test
    fun executeCAL01_callingRPGPgm() {
        assertEquals(listOf("1"), outputOf("CAL01"))
    }

    @Test
    fun executeCAL03_recursive() {
        val parms = mapOf("P1" to StringValue(" "))
        assertEquals(listOf("", "HELLO"), outputOf("CAL03", parms))
    }

    @Test
    fun executeZERO() {
        assertEquals(listOf("0", "69", "0"), outputOf("ZERO"))
    }

    @Test
    fun executeZEROS1() {
        assertEquals(listOf("33"), outputOf("ZEROS1"))
    }

    @Test
    fun executeMOVEL01() {
        assertEquals(listOf("1111.1"), outputOf("MOVEL01"))
    }

    @Test
    fun executeMOVEL02() {
        assertEquals(listOf("78425"), outputOf("MOVEL02"))
    }

    @Test
    fun executeMOVEL03_zeros() {
        assertEquals(listOf("0"), outputOf("MOVEL03"))
    }

    @Test
    fun executeMOVEL04_all1() {
        assertEquals(listOf("11111"), outputOf("MOVEL04"))
    }

    @Test
    fun executeMOVEL05_allChar() {
        assertEquals(listOf("aaaaa"), outputOf("MOVEL05"))
    }

    @Test
    fun executeMOVEL06_blanks() {
        assertEquals(listOf(""), outputOf("MOVEL06"))
    }

    @Test
    fun executeMOVEL07() {
        assertEquals(
            listOf("0"),
            outputOf("MOVEL07"),
        )
    }

    /**
     * MOVE/MOVEL from an alphanumeric source with blanks to a numeric target: as in RPG each blank
     * is moved as digit 0 (no exception).
     */
    @Test
    fun executeMOVEL08_blanksInAlphaToNumeric() {
        assertEquals(
            listOf("31231000", "1204", "123", "1230.00"),
            outputOf("MOVEL08"),
        )
    }

    @Test
    fun executeMOVELDEF1_variable_definition_after_first_usage() {
        assertEquals(listOf("02"), outputOf("MOVELDEF1"))
    }

    @Test
    fun executeMOVEAMUT13() {
        assertEquals(
            listOf(
                "ABCDEFGHIL         1",
                "BBBBBBBBBBBBBBBBBBBB",
                "AAAAAAAAAAAAAAAAAAAA",
                "  ABCDEFGHILMNOPQRST",
                "  ABCDEFGHILMNOPQRST",
                "XXXXXXXXXXXXXXXXXXXX",
                "XXXXXXXXXXXXXXXXXXXX",
                "XXXXXXXXXXXXXXXXXXXX",
                "XXXXXXXXXXXXXXXXXXXX",
                "XXXXXXXXXXXXXXXXXXXX",
            ),
            outputOf("MOVEAMUT13"),
        )
    }

    @Test
    fun executeMOVEAP0904_p_with_chars() {
        assertEquals(
            listOf(
                "ABCDEFGHIL",
                "",
                "",
                "",
                "",
                "",
                "",
                "",
                "",
                "",
            ),
            outputOf("MOVEAP0904"),
        )
    }

    @Test
    fun executeMOVEAPNBR_p_with_Numbers() {
        assertEquals(listOf("10", "11", "12", "10", "0"), outputOf("MOVEAPNBR"))
    }

    @Test
    fun executeMOVEA01() {
        assertEquals(listOf("ABCD", "ABCD", "ABCD", "CDCD", "ABCD", "ABCD"), outputOf("MOVEA01"))
    }

    @Test
    fun executeMOVEA01NBR() {
        assertEquals(listOf("1234", "1234", "56", "1234"), outputOf("MOVEA01NBR"))
    }

    @Test
    fun executeMOVEAC1_arrayToArrayOfChars() {
        assertEquals(listOf("123", "456", "789", "0DD"), outputOf("MOVEAC1"))
    }

    @Test
    fun executeMOVEAC2_arrayToSubArrayOfChars() {
        assertEquals(listOf("AAA", "123", "456", "789", "0EE"), outputOf("MOVEAC2"))
    }

    @Test
    fun executeMOVEAC4_subArrayToArrayOfChars() {
        assertEquals(listOf("345", "678", "90C", "DDD", "EEE"), outputOf("MOVEAC4"))
    }

    @Test
    fun executeMOVEAC5_subArrayToSubArrayOfChars() {
        assertEquals(listOf("AAA", "345", "678", "90D", "EEE"), outputOf("MOVEAC5"))
    }

    @Test
    fun executeMOVEAC6_subArrayToCharValue() {
        assertEquals(listOf("34567890ILMNOPQ"), outputOf("MOVEAC6"))
    }

    @Test
    fun executeMOVEAC7_arrayToCharValue() {
        assertEquals(listOf("1234567890MNOPQ"), outputOf("MOVEAC7"))
    }

    @Test
    fun executeMOVEA01B() {
        assertEquals(listOf("ABCD", "ABCD", "1234", "5678"), outputOf("MOVEA01B"))
    }

    @Test
    fun executeMOVEA02() {
        assertEquals(listOf("1234", "5678", "90CD"), outputOf("MOVEA02"))
    }

    @Test
    fun executeMOVEA03() {
        assertEquals(listOf("ABCD", "1234", "5678"), outputOf("MOVEA03"))
    }

    @Test
    fun executeMOVEA04() {
        assertEquals(listOf("ABCD", "1234", "56CD"), outputOf("MOVEA04"))
    }

    @Test
    fun executeMOVELDECLA_declaringVarsWithMOVEL() {
        assertEquals(listOf("XXXXX", "YYYYY"), outputOf("MOVELDECLA"))
    }

    @Test @Ignore
    fun executeRESULTTARG_resultAsExpressionRefenecingArray() {
        assertEquals(listOf("15.3"), outputOf("RESULTTARG"))
    }

    @Test
    fun executeXFOOT1() {
        assertEquals(listOf("15.3"), outputOf("XFOOT1"))
    }

    @Test
    fun executeXFOOT2DEF_creatingVariable() {
        assertEquals(listOf("15.3"), outputOf("XFOOT2DEF"))
    }

    @Test
    fun executeXFOOTBIF() {
        assertEquals(listOf("15.3"), outputOf("XFOOTBIF"))
    }

    @Test
    fun executeDEFINE01() {
        assertEquals(listOf("Hello"), outputOf("DEFINE01"))
    }

    @Test
    fun executeDEFINE02_defineOfVarCreatedByAnotherDefine() {
        assertEquals(listOf("Hello"), outputOf("DEFINE02"))
    }

    @Test
    fun executeMOVEA05() {
        assertEquals(listOf("ABCD", "ABCD", "ABCD", "", "", ""), outputOf("MOVEA05"))
    }

    @Test
    fun executeARRAY10() {
        assertEquals(listOf("AB  CD  EF"), outputOf("ARRAY10"))
    }

    @Test
    fun executeEVALARRAY1() {
        assertEquals(listOf("ABCDEFGHIL", "ABCDEFGHIL", "ABCDEFGHIL", "  XXXXXXXXXXXXXXXXXX"), outputOf("EVALARRAY1"))
    }

    @Test
    fun executeEVALARRAY2() {
        val expected = listOf("1(A) 2(B) 6( )", "1(A) 2(B) 5(E)", "1(A ) 2(B )", "1(A) 2(B)")
        assertEquals(expected, "EVALARRAY2".outputOf())
    }

    /**
     * Test the '+' operator with arrays
     */
    @Test
    fun executeEVALARRAY3() {
        val expected = listOf("1(A ) 2(B ) 3( C) 4(  )", "1(1) 2(4) 3(3) 4(0)")
        assertEquals(expected, "EVALARRAY3".outputOf())
    }

    @Test
    fun executeARRAY12() {
        assertCanBeParsed(exampleName = "ARRAY12", printTree = true)
        assertEquals(listOf("AA", "BB"), outputOf("ARRAY12"))
    }

    @Test
    fun executeSTRNOTVA() {
        assertEquals(listOf("AB  CD  EF"), outputOf("STRNOTVA"))
    }

    @Test
    fun executeARRAY11() {
        assertEquals(listOf("ABCDEF", "ABCDEF"), outputOf("ARRAY11"))
    }

    @Test
    fun executeSORTA() {
        assertEquals(listOf("A", "B", "C", "D", "A", "B", "C", "D", "D", "C", "B", "A", "4", "3", "2", "1"), outputOf("SORTA"))
    }

    @Test @Ignore
    fun executeLOOKUP_OPCODE() {
        assertEquals(
            """
Test 1
68 OFF
69 ON-
10    
Test 2
68 OFF
69 ON-
 3    
Test 3
68 OFF
69 OFF
 1    
Test 4
68 OFF 
69 OFF 
 1     
Test 5 
68 ON- 
69 OFF 
 9     
Test 6 
68 OFF 
69 ON- 
 7               
            """.trimIndent().lines().map(String::trim),
            outputOf("LOOKUP_OP1"),
        )
    }

    @Test
    fun executeLOOKUP_OP2() {
        assertEquals(listOf("68 OFF", "69 OFF"), outputOf("LOOKUP_OP2"))
    }

    @Test
    fun executeLOOKUP_OP3() {
        assertEquals(listOf("68 ON-", "69 OFF"), outputOf("LOOKUP_OP3"))
    }

    @Test @Ignore
    fun executeLOOKUP_OPCODE_GoodArray() {
        assertEquals(
            """
Test 1
68 ON-
69 OFF
10    
Test 2
68 OFF
69 ON-
 4    
Test 3
68 OFF
69 ON-
 4    
Test 4
68 OFF
69 OFF
 1    
Test 5
68 ON-
69 OFF
 9    
Test 6
68 OFF
69 OFF
 1    
            """.trimIndent().lines().map(String::trim),
            outputOf("LOOKUP_OP9"),
        )
    }

    @Test @Ignore
    fun executeSCANARRAY() {
        assertEquals(listOf("4"), outputOf("SCANARRAY"))
    }

    @Test
    fun executePROCEDURE1() {
        assertEquals(listOf("33"), outputOf("PROCEDURE1"))
    }

    @Test
    fun executePROCEDURE1UsingMemoryStorage() {
        val configuration = Configuration(memorySliceStorage = IMemorySliceStorage.createMemoryStorage(mutableMapOf()))
        assertEquals(listOf("33"), outputOf("PROCEDURE1", configuration = configuration))
    }

    @Test
    fun executePROCEDURE2_callAsFunction() {
        assertEquals(listOf("33"), outputOf("PROCEDURE2"))
    }

    @Test
    fun executePROCEDURE3_constExpressionWithTypeCast() {
        assertEquals(listOf("33"), outputOf("PROCEDURE3"))
    }

    @Test
    fun executePROCEDURE4_errorModifyingConstParameter() {
        // TODO Define a better exception
        assertFailsWith(Throwable::class) {
            outputOf("PROCEDURE4")
        }
    }

    @Test
    fun executePROCEDURE5_localVarNames() {
        assertEquals(listOf("33"), outputOf("PROCEDURE5"))
    }

    @Test
    fun executePROCEDURE6_shadowingOfVars() {
        assertEquals(listOf("25"), outputOf("PROCEDURE6"))
    }

    @Test
    fun executeCALLER_CALLED_pgm_with_RT() {
        assertEquals(
            listOf(
                "Executing CALLER",
                "x initialized at: 18",
                "x is now: 6",
                "Calling CALLED",
                "Executing CALLED",
                "x initialized at: 9",
                "x is now: 3",
                "Calling CALLED",
                "Executing CALLED",
                "x initialized at: 3",
                "x is now: 1",
            ),
            outputOf("CALLER"),
        )
    }

    @Test
    fun executeCALLER2_callProgramPassingStringValueDirectlyOnParm() {
        assertEquals(listOf("ABCDEFGHIJ"), outputOf("CALLER2"))
    }

    @Test
    fun executeCAL01_callingJavaPgm() {
        val si = CollectorSystemInterface()
        var javaPgmCalled = false
        si.programs["CAL02"] =
            object : JvmProgramRaw(
                "CAL02",
                listOf(
                    ProgramParam("NBR", NumberType(8, 0)),
                ),
            ) {
                override fun execute(
                    systemInterface: SystemInterface,
                    params: LinkedHashMap<String, Value>,
                ): List<Value> {
                    javaPgmCalled = true
                    val nbr = params["NBR"]
                    if (nbr!!.asInt().value.toInt() == 0) {
                        return listOf(IntValue(1))
                    } else {
                        return listOf(IntValue(2))
                    }
                }
            }
        execute("CAL01", emptyMap(), si)
        assertTrue(javaPgmCalled, "Java pgm CAL02 was not called")
        assertEquals(si.displayed.map { it.trim() }, listOf("1"))
    }

    @Test
    fun executeFORDOWNBY() {
        assertEquals(outputOf("FORDOWNBY"), listOf("12", "9", "6", "3"))
    }

    @Test
    fun executeMOVE() {
        assertEquals(
            listOf("ZYXWA", "ABCDE", "FGHIJ", "     ".trim(), "ZY123", "ZY456", "99123", "99456", "ZYXYY", "DE", "DE", "DE"),
            outputOf("MOVE"),
        )
    }

    @Test
    fun executeMOVE01() {
        assertEquals(
            listOf("0"),
            outputOf("MOVE01"),
        )
    }

    @Test
    fun executeMOVEP() {
        assertEquals(listOf("  ABC", "  123", "  456", "456", "  ABC", "BC", "  ABC", "  ABC"), outputOf("MOVEP"))
    }

    @Test
    fun executeMOVEL() {
        assertEquals(
            listOf(
                "AYXWV",
                "ABCDE",
                "ABCDE",
                "XXXX ".trim(),
                "123WV",
                "456WV",
                "12399",
                "45699",
                "YYXWV",
                "AB",
                "12345",
                "123.45",
                "1234.5",
                "AB",
                "AB",
            ),
            outputOf("MOVEL"),
        )
    }

    @Test
    fun executeMOVELP() {
        assertEquals(
            listOf("ABC  ".trim(), "123  ".trim(), "456  ".trim(), "45600", "ABC  ".trim(), "AB"),
            outputOf("MOVELP"),
        )
    }

    @Test
    fun executeMOVELP2() {
        assertEquals(
            listOf(
                "AAAA      ".trim(),
                "AAAAAAAA            ".trim(),
                "AAAAA".trim(),
                "AAAAA            ".trim(),
                "AAA".trim(),
                "AAAAAAA".trim(),
                "AAA         ".trim(),
                "AAAA".trim(),
                "AAAAA   ".trim(),
            ),
            outputOf("MOVELP2"),
        )
    }

    @Test
    fun executeDOWTEST() {
        assertEquals(outputOf("DOWTEST"), listOf("COUNTER IS NOW 21"))
    }

    @Test
    fun executeDOVAR01_ModifyingEndVarAffectsDO() {
        assertEquals("DOVAR01".outputOf(), listOf("N = 101", "I = 96"))
    }

    @Test
    fun executeDOVAR02_ModifyingStartVarDoesntAffectDO() {
        assertEquals("DOVAR02".outputOf(), listOf("N = 11", "I = 6"))
    }

    @Test
    fun executeMONITORTST1() {
        val expected = listOf("ok")
        assertEquals(expected, "MONITORTST1".outputOf())
    }

    @Test
    fun executeMONITORTST2() {
        val expected = listOf("ok")
        assertEquals(expected, "MONITORTST2".outputOf())
    }

    @Test
    fun executeMONITORTST3() {
        val expected = listOf("ok")
        assertEquals(expected, "MONITORTST3".outputOf())
    }

    @Test
    fun executeMONITORTST4() {
        val expected = listOf("ok")
        assertEquals(expected, "MONITORTST4".outputOf())
    }

    @Test
    fun executeDO_TST01() {
        val si = CollectorSystemInterface().apply { printOutput = true }
        assertStartsWith(outputOf("DO_TST01", si = si), "DO_TST01(91ms) Spent")
    }

    @Test
    fun executeDO_TST02() {
        assertEquals(listOf("Body"), outputOf("DO_TST02"))
    }

    @Test
    @Category(PerformanceTest::class)
    fun executeDOW_PERF() {
        assertEquals(outputOf("DOW_PERF"), listOf("COUNTER IS NOW 100000001"))
    }

    @Test
    @Category(PerformanceTest::class)
    fun executeDOW_LEAVE_PERF() {
        assertEquals(outputOf("DOW_LEAVE_PERF"), listOf("COUNTER IS NOW 100000001"))
    }

    @Test
    fun executePLUSEQUAL() {
        assertEquals(outputOf("PLUSEQUAL"), listOf("COUNTER IS NOW 6"))
    }

    @Test
    fun executeREMTEST() {
        assertEquals(listOf("1", "1", "-1", "-1"), outputOf("REMTEST"))
    }

    @Test
    fun executeASSIGN() {
        assertEquals(listOf("x is now 2", "y is now 162", "z is now 12", "w is now 198359290368"), outputOf("ASSIGN"))
    }

    @Test
    fun executeUNLIMIT_S() {
        val expected =
            listOf(
                "",
                "UnlInited",
                "Assignment by string literal",
                "Assignment by reference of the same type",
                "Assignment from StringType to UnlimitedStringType",
                "Assignment from StringType to UnlimitedStringType",
                "Concat literal A with literal B",
                "ok blank",
                "Concat UnlimitedStringType with StringType",
                "Concat StringType                                 with UnlimitedStringType",
                "0",
            )
        assertEquals(expected, outputOf("UNLIMIT_S"))
    }

    @Test
    fun executeUNLIMIT_DS() {
        val expected =
            listOf(
                "",
                "UnlInited",
                "",
                "UnlInited",
                "DS1.Msg1",
                "DS1.Unlimit",
                "DS2.Msg1",
                "DS2.Unlimit",
                "DS1 <> DS2",
                "DS1.Msg1 content = DS2.Msg content",
                "DS1.Unlimit content = DS2.Unlimit content",
                "DS1 = DS2",
                "Compare unlimited with literal",
                "Compare unlimited with limited",
                "Compare uninitialized unlimited with *BLANKS",
                "Reset an unlimited and compare with *BLANKS",
                "Assignment from a boolean",
                "RxATV: <ELEM ATT1=\"1\" ATT2=\"2\"/>",
            )
        assertEquals(expected, "UNLIMIT_DS".outputOf())
    }

    @Test
    fun executeUNLIMIT_BIF() {
        val expected =
            listOf(
                "%INT",
                "1234",
                "%DEC",
                "1.50",
                "%LEN",
                "4",
            )
        assertEquals(expected, outputOf("UNLIMIT_BIF"))
    }

    @Test
    fun executePOWER() {
        assertEquals(listOf("i is now 8"), outputOf("POWER"))
    }

    @Test
    fun executeMultiplicationAndDivisionWithoutSpaces() {
        assertEquals(listOf("x is now 6", "y is now 2", "z is now 0"), outputOf("CALC"))
    }

    @Test
    fun executeMULTILNE() {
        assertEquals(listOf("V1x.5_"), outputOf("MULTILINE"))
    }

    @Test
    fun executeXLATEBIF() {
        assertEquals(listOf("RPG DEPT", "RPG Dept", "999-9999"), outputOf("XLATEBIF"))
    }

    @Test
    fun executeREPLACEBIF() {
        assertEquals(
            listOf("Pippo world!", "Hello Pippo!", "Hello Pippoorld!", "Hello Pippold!", "Hello Pippoworld!", "%20 ef", "abc%20ef"),
            outputOf("REPLACEBIF"),
        )
    }

    @Test
    fun executeBIFDEC01() {
        assertEquals(listOf("1.30", "1.30"), outputOf("BIFDEC01"))
    }

    @Test
    fun executeBIFEDITC() {
        // I don't know exactly what expected result should be
        // Now the important thing is that it doesn't throw an exception
        "BIFEDITC".outputOf()
    }

    @Test
    fun executeBIFEDITC_1() {
        assertEquals(listOf("x   123,456   123,456  1,234.56  1,234.56       .00X"), outputOf("BIFEDITC_1"))
    }

    @Test
    fun executeXLATEBIF2() {
        assertEquals(listOf("http://xxx.smaup.comuuuuuu"), outputOf("XLATEBIF2"))
    }

    @Test
    fun executeBIFEDITC_2() {
        assertEquals(
            listOf(
                "x   123,456   123,456  1,234.56X",
                "x  1,234.56          X",
                "x  1,234.50X",
            ),
            outputOf("BIFEDITC_2"),
        )
    }

    @Test
    fun executeBIFEDITC_3() {
        assertEquals(
            listOf(
                "x  123456  123456  1234.56X",
                "x  1234.56      .00X",
                "x  1234.50X",
            ),
            outputOf("BIFEDITC_3"),
        )
    }

    @Test
    fun executeBIFEDITC_4() {
        assertEquals(
            listOf(
                "x  123456  123456  1234.56X",
                "x  1234.56         X",
                "x  1234.50X",
            ),
            outputOf("BIFEDITC_4"),
        )
    }

    @Test
    fun executeBIFEDITC_J() {
        assertEquals(
            listOf(
                "x   123,456    123,456-  1,234.56 X",
                "x  1,234.56-       .00 X",
                "x  1,234.50 X",
            ),
            outputOf("BIFEDITC_J"),
        )
    }

    @Test
    @Ignore // we are working on DECEDIT
    fun executeBIFEDITC_Y() {
        assertEquals(
            listOf(
                "x  12/34/56  12/34/56  12/34/56X",
                "x  12/34/56   0/00/00X",
                "x  12/34/50 12/34/5678  0/00/12X",
                "x   1/23/45X",
            ),
            outputOf("BIFEDITC_Y"),
        )
    }

    @Test
    fun executeNEGATIVINI() {
        assertEquals(listOf("< 0"), outputOf("NEGATIVINI"))
    }

    @Test
    fun executeBIFEDITC_Z() {
        assertEquals(listOf("x  123456  123456  123456  123456        X"), outputOf("BIFEDITC_Z"))
    }

    @Test
    fun executeVAR01() {
        assertEquals(listOf("NOT EQ"), outputOf("VAR01"))
    }

    @Test
    fun executeARRAY01() {
        assertEquals(listOf("X-Y"), outputOf("ARRAY01"))
    }

    @Test
    fun executeCTDATA() {
        assertEquals(
            expected =
                (
                    "001\n" +
                        "d01\n" +
                        "A01\n" +
                        "c01\n" +
                        "B01\n" +
                        "b01\n" +
                        "C01\n" +
                        "901\n" +
                        "101\n" +
                        "D01\n" +
                        "H01\n" +
                        "E01\n" +
                        "201\n" +
                        "e01\n" +
                        "a01\n" +
                        "x01\n" +
                        "X01"
                ).lines(),
            actual = outputOf("CTDATA").map(String::trim),
        )
    }

    @Test
    fun executeARRAY02_arrayWithComments() {
        assertEquals(
            expected =
                (
                    "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "xxx"
                ).lines(),
            actual = outputOf("ARRAY02").map(String::trim),
        )
    }

    @Test
    fun executeARRAY03_arrayWithCommentsPERRCD_1() {
        assertEquals(
            expected =
                (
                    "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "xxx"
                ).lines(),
            actual = outputOf("ARRAY02").map(String::trim),
        )
    }

    @Test
    fun executeARRAY04_arrayWithCommentsAndDataReference() {
        assertEquals(
            expected =
                (
                    "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "123\n" +
                        "abc\n" +
                        "xxx"
                ).lines(),
            actual = outputOf("ARRAY04").map(String::trim),
        )
    }

    @Test
    fun executeARRAY05NAM_namedCompileTimeArrays() {
        assertEquals(
            expected =
                (
                    "100\n" +
                        "100\n" +
                        "100\n" +
                        "100\n" +
                        "100"
                ).lines(),
            actual = outputOf("ARRAY05NAM").map(String::trim),
        )
    }

    @Test
    fun executeBIFARRAY() {
        assertEquals(listOf("001001d01d01A01A01c01c01B01B01b01b01C01C019019011011", "10"), outputOf("BIFARRAY"))
    }

    @Test
    fun executeSCANTEST() {
        assertEquals(listOf("0", "4", "1", "5", "0", "0"), "SCANTEST".outputOf())
    }

    @Test
    fun executeCLEARSUBR() {
        assertEquals(listOf("Result = 5"), outputOf("CLEARSUBR"))
    }

    @Test
    fun executeZADD() {
        assertEquals(listOf("5", "11", "88"), outputOf("ZADD"))
    }

    @Test
    fun executeSTARALL_ZADD() {
        assertEquals(listOf("51515"), outputOf("STARALL_ZADD"))
    }

    @Test
    fun executeSTARALL_MOVE() {
        assertEquals(listOf("WWWWWWWWWW"), outputOf("STARALL_MOVE"))
    }

    @Test
    fun executeSTARALL_EVAL() {
        assertEquals(listOf("11111"), outputOf("STARALL_EVAL"))
    }

    @Test
    fun evalWithTypeError() {
        val systemInterface = JavaSystemInterface()

        val source =
            """
|     D n               S              1  0 inz(00)
|     C                   Eval      n = 'Hello World!'
|     C                   SETON                                          LR
            """.trimMargin()

        val program = getProgram(source, systemInterface)
        assertFailsWith(IllegalArgumentException::class) {
            program.singleCall(listOf())
        }
    }

    @Test
    fun executeMOVELOVAL() {
        assertEquals(listOf("99-"), outputOf("MOVELOVAL"))
    }

    @Test
    fun executeCHECK() {
        assertEquals(listOf("Wrong char at 6", "Wrong char at 7", "No wrong chars 0"), outputOf("CHECK"))
    }

    @Test
    fun executeCHECKR() {
        assertEquals(listOf("Wrong char at 1", "No wrong chars 0", "Wrong char at 6"), outputOf("CHECKR"))
    }

    @Test
    fun executeLOGICAL_conditions() {
        assertEquals(listOf("A<=B", "OK"), outputOf("LOGICAL"))
    }

    @Test
    fun executeBOOLSTRING_conversion() {
        assertEquals(listOf("B<>1", "B=0", "0"), outputOf("BOOLSTRING"))
    }

    @Test
    fun executeDSNUMERIC() {
        assertEquals(listOf("Result is: 3"), outputOf("DSNUMERIC"))
    }

    // TODO implement DataStructureType coercion
    @Test @Ignore
    fun executeDSCHARS() {
        assertEquals(listOf("Result is: X 1Y 2"), outputOf("DSCHARS"))
    }

    @Test
    fun executeDSCHARS2() {
        assertEquals(listOf("A123456789"), outputOf("DSCHARS2"))
    }

    @Test
    fun executeDSCHARS3_assign_whole_DS() {
        assertEquals(listOf("20200901", "BERWSD"), outputOf("DSCHARS3"))
    }

    @Test
    fun executeDSCHARS4_assign_ds_subfields() {
        assertEquals(listOf("20200901", "BERWSD"), outputOf("DSCHARS4"))
    }

    @Test
    fun executeDSCHARS5_clear_ds_fields() {
        assertEquals(listOf("TEST", ""), outputOf("DSCHARS5"))
    }

    @Test
    fun executeDSCHAR6_string_to_ds_field() {
        assertEquals(listOf("1"), outputOf("DSCHARS6"))
    }

    @Test
    fun executeDS_CALLED_with_String_parameter() {
        assertEquals(
            listOf("James", "Bond", "007"),
            outputOf("DS_CALLED", initialValues = mapOf("P1" to StringValue("JamesBond   7"))),
        )
    }

    @Test
    fun executeDS_CALLED_with_DS_parameter() {
        assertEquals(
            listOf("James", "Bond", "007"),
            outputOf("DS_CALLED", initialValues = mapOf("P1" to DataStructValue("JamesBond   7"))),
        )
    }

    @Test
    fun executeFRSTCHRCOM_CommentInFirstChars() {
        assertEquals(listOf("Hello!"), outputOf("FRSTCHRCOM"))
    }

    @Test
    fun executeZADDERR() {
        assertFailsWith(IllegalStateException::class) {
            execute("ZADDERR", emptyMap())
        }
    }

    @Test
    fun executeZADDNOERR() {
        assertEquals(listOf("88"), outputOf("ZADDNOERR"))
    }

    @Test
    fun executeZADD_DefiningData() {
        assertEquals(listOf("88"), outputOf("ZADD2"))
    }

    @Test
    fun executeSUBSTTEST() {
        assertEquals(listOf("x)yy"), outputOf("SUBSTTEST"))
    }

    @Test
    fun executeASSIGNSUBS() {
        assertEquals(listOf("-xyz--", "-xyz", "-xyz -"), outputOf("ASSIGNSUBS"), message = "We can't handle %SUBST(X)=Y")
    }

    @Test
    fun executeABSTEST() {
        assertEquals(listOf("X is 1.23"), outputOf("ABSTEST"), message = "We can't handle %ABS(X)")
    }

    // TODO understand why this test does not pass
    @Test @Ignore
    fun executeJCODFISD() {
        val parms =
            mapOf(
                "CFDS" to StringValue("LNZNLN09B63H501J"),
                "FISICA" to BooleanValue(false),
                "OMONIM" to BooleanValue(false),
                "SINTAX" to BooleanValue(false),
                "CHKDIG" to BooleanValue(false),
            )
        assertEquals(outputOf("JCODFISD", parms), emptyList())
    }

    @Test
    fun executeReturn01() {
        assertEquals(listOf("Starting"), outputOf("RETURN01"))
    }

    @Test
    fun executeReturn02() {
        assertEquals(listOf("Starting"), outputOf("RETURN02"))
    }

    @Test
    fun executeGoto01() {
        assertEquals(listOf("1", "2", "3", "4"), outputOf("GOTO01"))
    }

    @Test
    fun executeGoto02() {
        assertEquals(listOf("1", "2", "3", "4"), outputOf("GOTO02"))
    }

    @Test
    fun executeGoto02N() {
        assertEquals(listOf("1", "2", "3", "4"), outputOf("GOTO02N"))
    }

    @Test
    fun executeGOTOTST1() {
        val expected = listOf("2")
        assertEquals(expected, outputOf("GOTOTST1"))
    }

    @Test
    fun executeGOTOTST2() {
        val expected = listOf("3")
        assertEquals(expected, outputOf("GOTOTST2"))
    }

    @Test
    fun executeGOTOTST3() {
        val expected = listOf("1")
        assertEquals(expected, outputOf("GOTOTST3"))
    }

    @Test
    fun executeGOTOTST4() {
        val expected = listOf("1")
        assertEquals(expected, outputOf("GOTOTST4"))
    }

    @Test
    fun executeGOTOTST5() {
        val expected = listOf("1", "3")
        assertEquals(expected, outputOf("GOTOTST5"))
    }

    @Test
    fun executeGOTOTST6() {
        val expected = listOf("1", "4", "3")
        assertEquals(expected, outputOf("GOTOTST6"))
    }

    @Test
    fun executeGOTOTST7() {
        val expected = listOf("1", "4", "2")
        assertEquals(expected, outputOf("GOTOTST7"))
    }

    @Test
    fun executeGOTOTST8() {
        val expected = listOf("2")
        assertEquals(expected, outputOf("GOTOTST8"))
    }

    @Test
    fun executeGOTOTST9() {
        val expected = listOf("2")
        assertEquals(expected, outputOf("GOTOTST9"))
    }

    @Test
    fun executeGOTOTST10() {
        val expected = listOf("ok", "ok")
        assertEquals(expected, outputOf("GOTOTST10"))
    }

    @Test
    fun executeGOTOTST11() {
        val expected = listOf("ok")
        assertEquals(expected, outputOf("GOTOTST11"))
    }

    @Test
    fun executeGOTOTST12() {
        val expected = listOf("ok")
        assertEquals(expected, outputOf("GOTOTST12"))
    }

    @Test
    fun executeGOTOTST13() {
        val expected = listOf("ok")
        assertEquals(expected, outputOf("GOTOTST13"))
    }

    @Test
    fun executeGOTOTST14() {
        val expected = listOf("1", "2")
        assertEquals(expected, outputOf("GOTOTST14"))
    }

    @Test
    fun executeGotoENDSR() {
        assertEquals(listOf("1", "2", "3"), outputOf("GOTOENDSR"))
    }

    @Test
    fun executeLEAVESR() {
        assertEquals(listOf("1", "2", "3"), outputOf("LEAVESR"))
    }

    @Test
    fun executeCABLEOK() {
        assertEquals(listOf("Test OK"), outputOf("CABLEOK"))
    }

    @Test
    fun executeCABLEOK2() {
        assertEquals(listOf("Test OK"), outputOf("CABLEOK2"))
    }

    @Test
    fun executeCABLEKO() {
        assertEquals(listOf("Test KO"), outputOf("CABLEKO"))
    }

    @Test
    fun executeCABGEOK() {
        assertEquals(listOf("Test OK"), outputOf("CABGEOK"))
    }

    @Test
    fun executeCABGEOK2() {
        assertEquals(listOf("Test OK"), outputOf("CABGEOK2"))
    }

    @Test
    fun executeCABGEKO() {
        assertEquals(listOf("Test KO"), outputOf("CABGEKO"))
    }

    @Test
    fun executeCABEQOK() {
        assertEquals(listOf("Test OK"), outputOf("CABEQOK"))
    }

    @Test
    fun executeCABEQKO() {
        assertEquals(listOf("Test KO"), outputOf("CABEQKO"))
    }

    @Test
    fun executeCABNEOK() {
        assertEquals(listOf("Test OK"), outputOf("CABNEOK"))
    }

    @Test
    fun executeCABNEKO() {
        assertEquals(listOf("Test KO"), outputOf("CABNEKO"))
    }

    @Test
    fun executeFCONSTRES() {
        assertEquals(
            listOf("FLAG=ON", "FLAG=OFF", "IN34=OFF", "IN34=ON", "STR=BLANK", "STR=NOBLANK", "IN35=OFF"),
            outputOf(programName = "FCONSTRES"),
        )
    }

    @Test
    fun executeCAB_OK() {
        assertEquals(listOf("Test OK"), outputOf("CAB_OK"))
    }

    @Test
    fun executeCAB_OKINDLower() {
        assertEquals(listOf("Test OK", "42ON"), outputOf("CAB_OKINDL"))
    }

    @Test
    fun executeCAB_OKINDGreater() {
        assertEquals(listOf("Test OK", "41ON"), outputOf("CAB_OKINDG"))
    }

    @Test
    fun executeCAB_OKINDEqual() {
        assertEquals(listOf("Test OK", "43ON"), outputOf("CAB_OKINDE"))
    }

    @Test
    fun executeERRCALLER_errorIndicatorOnCall() {
        assertEquals(listOf("10", "No Error", "Got Error"), outputOf("ERRCALLER"))
    }

    @Test @Ignore
    fun executeRTCALLER_lrIndicatorOnCall() {
        assertEquals(listOf("End LR", "End RT"), outputOf("RTCALLER"))
    }

    @Test
    fun executeProgramWithAVarNamedLen() {
        assertEquals(listOf("10"), outputOf("VARNAMEDLEN"))
    }

    @Test
    fun executeECHO() {
        assertEquals(listOf("Hello"), outputOf("ECHO", mapOf("inTxt" to StringValue("Hello"))))
    }

    @Test
    fun executeFIZZBUZZ() {
        assertEquals(
            listOf("7"),
            outputOf("mute/FIZZBUZZ", mapOf("NBRPAR" to StringValue("7"), "RESULT" to StringValue(""))),
        )

        assertEquals(
            listOf("FIZZ"),
            outputOf("mute/FIZZBUZZ", mapOf("NBRPAR" to StringValue("3"), "RESULT" to StringValue(""))),
        )

        assertEquals(
            listOf("BUZZ"),
            outputOf("mute/FIZZBUZZ", mapOf("NBRPAR" to StringValue("5"), "RESULT" to StringValue(""))),
        )

        assertEquals(
            listOf("FIZZBUZZ"),
            outputOf("mute/FIZZBUZZ", mapOf("NBRPAR" to StringValue("30"), "RESULT" to StringValue(""))),
        )
    }

    @Test
    fun executeECHO2() {
        assertEquals(listOf("Hello"), outputOf("ECHO2", mapOf("inTxt" to StringValue("Hello"))))
    }

    @Test
    fun executeCOLDFILEFN() {
        assertEquals(listOf("0", "0"), outputOf("COLDFILEFN"))
    }

    @Test
    fun executeDOU() {
        assertEquals(listOf("1", "2", "3"), outputOf("DOU", mapOf("inN" to StringValue("3"))))
        assertEquals(listOf("1"), outputOf("DOU", mapOf("inN" to StringValue("0"))))
    }

    @Test
    fun executeNOTisCaseInsensitive() {
        assertEquals(listOf("NotCondition"), outputOf("NOTCASEINS"))
    }

    @Test
    fun executeNOTDoesntNeedBrackets() {
        assertEquals(listOf("NotCondition"), outputOf("NOTBRACKET", printTree = true))
    }

    @Test
    fun executeINTEST() {
        assertEquals(listOf("910", "5602", "1234", "-910", "-5602", "-910", "12326", "-5602"), outputOf("INTTEST"))
    }

    @Test
    fun executeDECTEST() {
        assertEquals(listOf("N1=N2"), outputOf("DECTEST"))
    }

    @Test
    fun executeEDITWTEST() {
        assertEquals(listOf("x 12340", "x 012340", "x 1/12/99", "x 8:23:45"), outputOf("EDITWTEST"))
    }

    @Test
    fun executeEDITWTEST2() {
        assertEquals(listOf("x 08:23:45", "x   2.345", "x   2.345-", "x  21,4-%"), outputOf("EDITWTEST2"))
    }

    @Test
    fun executeWHEN01() {
        assertEquals(listOf("Other", "First"), outputOf("WHEN01"))
    }

    @Test
    fun executeARRAY_PARMS() {
        val parms =
            mapOf(
                "Arr" to StringValue("ABC".padEnd(40)),
            )
        assertEquals(listOf("ABC"), outputOf("ARRAY_PARMS", parms))
    }

    @Test
    fun executeARRAY06() {
        assertEquals(listOf("A-A-A", "AB-AB-AB", "ABC -ABC -ABC -"), outputOf("ARRAY06"))
    }

    @Test
    fun executeTRIML() {
        assertEquals(listOf("Hello world!", "llo world!", "ello world!"), outputOf("TRIML"))
    }

    @Test
    fun executeTRIMR() {
        assertEquals(listOf("Hello world!", "Hello worl", "Hello world"), outputOf("TRIMR"))
    }

    @Test
    fun executeSUMDIVMULT() {
        assertEquals(listOf("20.1", "19.9", "2.0", "200.0"), outputOf("SUMDIVMULT"))
    }

    @Test
    fun executeACTGRP_PARMS() {
        // This test reproduces a bug: ACTGRP_PARMS runs in its own activation group and, when
        // called twice with a different number of parameters, *PARMS on its Program Status Data
        // Structure should reflect the actual number of parameters received on each call, instead
        // of retaining the value from the previous call.
        //
        // Why am I using String.outputOf instead of the outputOf function: because the latter does
        // not handle the CALL statement properly, showing a false positive runtime error.
        val memorySliceStorage = IMemorySliceStorage.createMemoryStorage(mutableMapOf())
        assertEquals(
            listOf("1"),
            "ACTGRP_PARMS".outputOf(
                configuration = Configuration(memorySliceStorage),
                params = CommandLineParms(listOf("A")),
            ),
        )
        assertEquals(
            listOf("2"),
            "ACTGRP_PARMS".outputOf(
                configuration = Configuration(memorySliceStorage),
                params = CommandLineParms(listOf("A", "B")),
            ),
        )
    }

    @Test
    fun executeACTGRP_ENTRY() {
        // This test reproduces a bug: ACTGRP_ENTRY keeps itself activated (SETON RT) and, when
        // called twice with a different argument, the parameter received through the *ENTRY PLIST
        // should reflect the value passed on the current call instead of the one restored from the
        // previous call's memory slice.
        //
        // Why am I using String.outputOf instead of the outputOf function: because the latter does
        // not handle the CALL statement properly, showing a false positive runtime error.
        val memorySliceStorage = IMemorySliceStorage.createMemoryStorage(mutableMapOf())
        assertEquals(
            listOf("FIRST"),
            "ACTGRP_ENTRY".outputOf(
                configuration = Configuration(memorySliceStorage),
                params = CommandLineParms(listOf("FIRST")),
            ),
        )
        assertEquals(
            listOf("SECOND"),
            "ACTGRP_ENTRY".outputOf(
                configuration = Configuration(memorySliceStorage),
                params = CommandLineParms(listOf("SECOND")),
            ),
        )
    }

    @Test @Ignore
    fun executeACTGRP_CAL() {
        assertEquals(listOf("1", "2", "3", "1", "1", "1"), outputOf("ACTGRP_CAL"))
    }

    @Test @Ignore
    fun executeCLEARDS() {
        assertEquals(listOf("0000"), outputOf("CLEARDS"))
    }

    @Test
    @Ignore
    fun executeCLEARARRAY() {
        assertEquals(
            listOf(
                "11111111111AAAAAAAAAAA",
                "                      ",
                "                      ",
                "                      ",
                "11111111111AAAAAAAAAAA",
                "22222222222BBBBBBBBBBB",
                "                      ",
                "                      ",
                "                      ",
                "22222222222BBBBBBBBBBB",
                "                      ",
                "                      ",
                "                      ",
                "22222222222BBBBBBBBBBB",
                "00000000000           ",
                "                      ",
                "                      ",
                "22222222222BBBBBBBBBBB",
                "00000000000           ",
                "44444444444DDDDDDDDDDD",
                "                      ",
                "                      ",
                "                      ",
                "                      ",
            ),
            outputOf("CLEARARRAY"),
        )
    }

    @Test
    @Ignore
    fun executeCLEARARRAY1() {
        assertEquals(
            listOf(
                " ",
                " ",
                "A",
                "B",
                "C",
                " ",
                " ",
                "A",
                " ",
                "C",
                " ",
                " ",
                " ",
                " ",
                " ",
            ),
            outputOf("CLEARARRAY1"),
        )
    }

    @Test
    fun executeProgramWithRuntimeError() {
        // TODO better error assertion
        assertFailsWith(Throwable::class) {
            execute("ERROR01", emptyMap())
        }
    }

    @Test
    open fun executeX1X2110() {
        val dsValue = DataStructValue.blank(30448)
        var dsDataDefinition: DataDefinition? = null
        // TODO: 03/12/2020 Move in inline function of CompilationUnit the logic to set e DS
        val configuration =
            Configuration(
                memorySliceStorage = IMemorySliceStorage.createMemoryStorage(mutableMapOf()),
                jarikoCallback =
                    JarikoCallback(
                        afterAstCreation = { ast: CompilationUnit ->
                            ast.dataDefinitions.forEach { dataDefinition ->
                                when (dataDefinition.type) {
                                    is DataStructureType -> {
                                        dsDataDefinition = dataDefinition
                                        dataDefinition.fields.forEach {
                                            when (it.name) {
                                                "\$UIBPG" -> {
                                                    dsValue.set(it, StringValue("EXP", false))
                                                }
                                                "\$UIBFU" -> {
                                                    dsValue.set(it, StringValue("X1X2110", false))
                                                }
                                                "\$UIBME" -> {
                                                    dsValue.set(it, StringValue("FIB", false))
                                                }
                                                "\$UIBD1" -> {
                                                    dsValue.set(it, StringValue("NUM(10)", false))
                                                }
                                            }
                                        }
                                    }
                                    // no-op
                                    else -> { }
                                }
                            }
                        },
                        onEnterPgm = { _: String, symbolTable: ISymbolTable ->
                            symbolTable[dsDataDefinition!!] = dsValue
                        },
                    ),
            )
        executePgmWithStringArgs(
            "X1X2110",
            listOf(""),
            configuration = configuration,
        )
    }

    @Test
    fun executeFREE_HELLO() {
        assertEquals(
            expected = "Hello world, Hello world in Chinese: 你好世界, number1 * number2 = 15".split(Regex(", ")),
            actual = outputOf("FREE_HELLO"),
        )
    }

    @Test @Ignore
    fun executeLOSER_PR() {
        executePgm("LOSER_PR")
    }

    @Test
    fun executePROCEDURE_B() {
        assertEquals(
            expected =
                listOf(
                    "mainVar set by main",
                    "sameVar set by main",
                    "procVar set by proc",
                    "sameVar just initialized",
                    "sameVar set by proc",
                    "D specs inline init!",
                    "468.95",
                    "mainVar changed by proc",
                    "sameVar set by main",
                ),
            actual = outputOf("PROCEDURE_B"),
        )
    }

    @Test
    fun executePROCEDURE_C() {
        assertEquals(
            expected =
                listOf(
                    "p received must be 11, is:11",
                    "q received must be 22, is:22",
                    "r received must be 0, is:0",
                    "r=p+q must be 33, is:33",
                    "s=q*2 must be 44, is:44",
                    "c was *zeros, now must be 33, is:33",
                    "d was *zeros, now must be 44, is:44",
                ),
            actual = outputOf("PROCEDURE_C"),
        )
    }

    @Test
    fun executePROCEDURE_D() {
        assertEquals(
            expected = "33".split(Regex(",")),
            actual = outputOf("PROCEDURE_D"),
        )
    }

    @Test
    fun executePROCEDURE_F() {
        assertEquals(
            expected = "99".split(Regex(",")),
            actual = outputOf("PROCEDURE_F"),
        )
    }

    @Test
    fun executePROCEDURE_G() {
        assertEquals(
            expected = "99,66".split(Regex(",")),
            actual = outputOf("PROCEDURE_G"),
        )
    }

    @Test
    fun executePROCEDURE_H() {
        assertEquals(
            expected =
                listOf(
                    "11",
                    "22",
                    "33",
                    "0",
                    "33",
                    "22",
                    "121",
                ),
            actual = outputOf("PROCEDURE_H"),
        )
    }

    @Test
    fun executePROCEDURE_I() {
        assertEquals(
            expected =
                listOf(
                    "1",
                    "4",
                ),
            actual = outputOf("PROCEDURE_I"),
        )
    }

    @Test
    fun executePROCEDURE_J() {
        assertEquals(
            expected =
                listOf(
                    "1",
                    "4",
                    "8",
                    "9",
                    "27",
                    "16-",
                    "16-",
                    "16-",
                ),
            actual = outputOf("PROCEDURE_J"),
        )
    }

    @Test
    fun executePROCEDURE_K() {
        assertEquals(
            expected =
                listOf(
                    "69.12",
                    ".59",
                    "12345          54321",
                    "73.00",
                    "1",
                    "69.12",
                    ".59",
                    "12345          54321",
                    "73.00",
                    "1",
                ),
            actual = outputOf("PROCEDURE_K"),
        )
    }

    @Test
    fun executePROCEDURE_L() {
        assertEquals(
            expected =
                listOf(
                    ".99",
                    "1.11",
                    "9.99",
                ),
            actual = outputOf("PROCEDURE_L"),
        )
    }

    @Test
    fun executePROCEDURE_M() {
        assertEquals(
            expected =
                listOf(
                    "2.24",
                    "3.36",
                ),
            actual = outputOf("PROCEDURE_M"),
        )
    }

    // TODO ignored until 'DS as parameter' will be supported (maybe never?)
    @Test
    @Ignore
    fun executePROCEDURE_N() {
        assertEquals(
            expected =
                listOf(
                    "10.2",
                    "ABCDE",
                ),
            actual = outputOf("PROCEDURE_N"),
        )
    }

    @Test
    fun executePROCEDURE_O() {
        assertEquals(
            expected =
                listOf(
                    "1.01",
                    "2.04",
                    "3.09",
                    "1.04",
                    "1.05",
                    "2.22",
                    "2.24",
                    "2.26",
                    "2.28",
                    "2.30",
                    "6.14",
                    "1.01",
                    "2.04",
                    "3.09",
                    "1.04",
                    "1.05",
                    "11.30",
                    "2.22",
                    "2.24",
                    "2.26",
                    "2.28",
                    "2.30",
                ),
            actual = outputOf("PROCEDURE_O"),
        )
    }

    @Test
    fun executePROCEDURE_P() {
        assertEquals(
            expected =
                listOf(
                    "2.04",
                    "1.02",
                    "1.03",
                ),
            actual = outputOf("PROCEDURE_P"),
        )
    }

    @Test
    fun executePROCEDURE_Q() {
        assertFailsWith(RuntimeException::class) {
            execute("PROCEDURE_Q", emptyMap())
        }
    }

    @Test
    fun executePARMS() {
        val rpgProgramName = "PARMS"
        val cu = assertASTCanBeProduced(rpgProgramName, true)
        cu.resolveAndValidate()
        val logHandler = ListLogHandler()

        // PASS NO PARAMETERS
        var si = CollectorSystemInterface()
        si.programs[rpgProgramName] = rpgProgram(rpgProgramName)
        execute(
            cu,
            emptyMap(),
            si,
            listOf(logHandler),
        )
        assertEquals(listOf("0"), si.displayed)

        // PASS ONE PARAMETER
        si = CollectorSystemInterface()
        si.programs[rpgProgramName] = rpgProgram(rpgProgramName)
        execute(
            cu,
            mapOf("P1" to StringValue("5")),
            si,
            listOf(logHandler),
        )
        assertEquals(listOf("1"), si.displayed)

        // PASS TWO PARAMETERS
        si = CollectorSystemInterface()
        si.programs[rpgProgramName] = rpgProgram(rpgProgramName)
        execute(
            cu,
            mapOf(
                "P1" to StringValue("5"),
                "P2" to StringValue("10"),
            ),
            si,
            listOf(logHandler),
        )
        assertEquals(listOf("2"), si.displayed)
    }

    @Test
    fun executePROCEDURE_R() {
        assertEquals(
            expected =
                listOf(
                    "1.01",
                    "2.04",
                    "3.09",
                    "1.04",
                    "1.05",
                    "2.21",
                    "4.44",
                    "6.69",
                    "2.28",
                    "2.30",
                    "1.01",
                    "1.01",
                    "2.04",
                    "3.09",
                    "1.04",
                    "1.05",
                    "2.21",
                    "2.21",
                    "4.44",
                    "6.69",
                    "2.28",
                    "2.30",
                ),
            actual = outputOf("PROCEDURE_R"),
        )
    }

    @Test
    fun executePROCEDURE_S() {
        assertEquals(
            expected = listOf("10"),
            actual = outputOf("PROCEDURE_S"),
        )
    }

    @Test
    fun executePROCEDURE_T() {
        assertEquals(
            expected = listOf("33", "34"),
            actual = "PROCEDURE_T".outputOf(),
        )
    }

    /**
     * When I call a program that call procedure, the static variables not have to be reset
     * */
    @Test
    fun executePROCEDURE_T_More_Times() {
        // Initialize the configuration with a memory storage in order to keep the static variables
        val configuration =
            Configuration(
                memorySliceStorage = IMemorySliceStorage.createMemoryStorage(mutableMapOf()),
            )
        assertEquals(
            expected = listOf("33", "34"),
            actual = "PROCEDURE_T".outputOf(configuration = configuration),
        )
        assertEquals(
            expected = listOf("35", "36"),
            actual = "PROCEDURE_T".outputOf(configuration = configuration),
        )
    }

    @Test
    fun executeAPIPGM1() {
        assertEquals(
            expected = "100".split(Regex(", ")),
            actual = outputOf("APIPGM1"),
        )
    }

    @Test
    fun executeAPIPGM2() {
        assertEquals(
            expected = listOf("Hello world"),
            actual = outputOf("APIPGM2"),
        )
    }

    @Test
    fun executeAPIPGM3() {
        assertEquals(
            expected = listOf("3", "6"),
            actual = outputOf("APIPGM3"),
        )
    }

    @Test
    fun executeAPIPGM4() {
        assertEquals(
            expected = listOf("Hello there!", "General Kenobi"),
            actual = outputOf("APIPGM4"),
        )
    }

    @Test
    fun executeAPIPGM5() {
        assertEquals(
            expected = listOf("Hello there!", "General Kenobi"),
            actual = outputOf("APIPGM5"),
        )
    }

    @Test
    open fun executeDSOVERL() {
        assertEquals(
            expected = "AAAA,BBBB".split(","),
            actual = outputOf("DSOVERL"),
        )
    }

    // TODO ignored until fix of 'Issue executing CallStmt at line 19. Data definition P2 was not found'
    @Test
    @Ignore
    fun executeENTRY_A() {
        assertEquals(listOf("1"), outputOf("ENTRY_A"))
    }

    @Test
    fun executeDOPED_PROC() {
        assertEquals(
            expected =
                listOf(
                    "46",
                    "12",
                    "-22",
                    "56",
                    "56",
                    "7",
                    "5",
                    "30",
                ),
            actual = outputOf("DOPED_PROC"),
        )
    }

    @Test
    fun executeDOPED_PROC2() {
        assertFailsWith(RuntimeException::class) {
            executePgm("DOPED_PROC2")
        }
    }

    @Test
    fun executeDOPED_PROC3() {
        assertEquals(
            expected =
                listOf(
                    "12",
                    "46",
                    "56",
                    "99",
                ),
            actual = outputOf("DOPED_PROC3"),
        )
    }

    @Test
    fun executePERF_PROC_1() {
        val si = CollectorSystemInterface().apply { printOutput = true }
        assertStartsWith(outputOf("PERF_PROC_1", si = si), "RPG_SUM : Cycled=100001")
    }

    @Test
    fun executePERF_PROC_2() {
        val si = CollectorSystemInterface().apply { printOutput = true }
        assertStartsWith(outputOf("PERF_PROC_2", si = si), "JDP_SUM : Cycled=100001")
    }

    @Test
    fun executeJAJAX1C() {
        assertEquals(
            expected =
                listOf(
                    "Ahi quanto a dir qual era è cosa dura,esta selva selvaggia",
                    "Lupa",
                ),
            actual = outputOf("JAJAX1C"),
        )
    }

    @Test
    fun executeJAJAX1C_2() {
        assertEquals(
            expected =
                listOf(
                    "ERB",
                    "Erbusco",
                ),
            actual = outputOf("JAJAX1C_2"),
        )
    }

    @Test
    fun executeINZSR() {
        assertEquals(
            expected = listOf("HELLO IN RT", "HELLO IN LR", "HELLO IN LR"),
            actual = outputOf("INZSR"),
        )
    }

    @Test
    fun executePGM_A() {
        val configuration =
            Configuration(
                memorySliceStorage = IMemorySliceStorage.createMemoryStorage(mutableMapOf()),
            )
        assertEquals(
            listOf(
                "Echo P1: INZ",
                "Echo P2:",
                "Echo P1: INZ",
                "Echo P2:",
            ),
            outputOf("PGM_A", configuration = configuration),
        )

        assertEquals(
            listOf(
                "Echo P1: INZ",
                "Echo P2:",
                "Echo P1: INZ",
                "Echo P2:",
            ),
            outputOf("PGM_A", configuration = configuration),
        )
    }

    // CALL_DIVIDE calls DIVIDE and it expects a regular execution
    @Test
    fun executeCALL_DIVIDE_Ok() {
        val params =
            CommandLineParms(
                mapOf(
                    "A" to DecimalValue(BigDecimal.valueOf(10)),
                    "B" to DecimalValue(BigDecimal.valueOf(10)),
                    "RESULT" to DecimalValue(BigDecimal.valueOf(0)),
                    "CATCHERR" to IntValue(0),
                ),
            )
        val result = executePgm(programName = "CALL_DIVIDE", params = params)
        // 10/10 = 1
        assertEquals(
            expected = BigDecimal.valueOf(1).toDouble(),
            actual =
                result!!
                    .namedParams!!["RESULT"]!!
                    .asDecimal()
                    .value
                    .toDouble(),
        )
    }

    // CALL_DIVIDE calls DIVIDE forcing an error
    // In this case CALL_DIVIDE program doesn't must handle any error
    @Test
    fun executeCALL_DIVIDE_ErrIndicatorNo() {
        val si = JavaSystemInterface()
        val paramsKo =
            CommandLineParms(
                mapOf(
                    "A" to DecimalValue(BigDecimal.valueOf(10)),
                    // Forcing error
                    "B" to DecimalValue(BigDecimal.valueOf(0)),
                    "RESULT" to DecimalValue(BigDecimal.valueOf(0)),
                    "CATCHERR" to IntValue(0),
                ),
            )
        assertFailsWith<java.lang.RuntimeException> {
            executePgm(
                programName = "CALL_DIVIDE",
                params = paramsKo,
                systemInterface = si,
            )
        }
        // DSPLY must be executed just once
        assertEquals(1, si.consoleOutput.size)
    }

    // CALL_DIVIDE calls DIVIDE forcing an error
    // In this case CALL_DIVIDE program should handle the error
    @Test
    fun executeCALL_DIVIDE_ErrIndicatorYes() {
        // I create JavaSystemInterface to access to the console
        // I create Configuration and set muteSupport to true because
        // CALL_DIVIDE.rpgle contains a mute annotation
        val systemInterface = JavaSystemInterface()
        val configuration = Configuration(options = Options(muteSupport = true))
        val paramsKo =
            CommandLineParms(
                mapOf(
                    "A" to DecimalValue(BigDecimal.valueOf(10)),
                    // Forcing error
                    "B" to DecimalValue(BigDecimal.valueOf(0)),
                    "RESULT" to DecimalValue(BigDecimal.valueOf(0)),
                    // Pass to 1 to handle error (view CALL_DIVIDE.rpgle implementation)
                    "CATCHERR" to IntValue(1),
                ),
            )
        executePgm(
            programName = "CALL_DIVIDE",
            params = paramsKo,
            systemInterface = systemInterface,
            configuration = configuration,
        )

        // DSPLY must be executed twice
        assertEquals(2, systemInterface.consoleOutput.size)
    }

    @Test
    fun executeCOPY_INTO_COMMENTS() {
        assertEquals(listOf("Success!"), outputOf("COPY_INTO_COMMENTS"))
    }

    @Test
    fun executeTSTDS01() {
        assertEquals(listOf("Name", "Value"), outputOf("TSTDS01"))
    }

    @Test
    fun executeSUBST_00() {
        assertEquals(listOf("AB"), outputOf("SUBST_00"))
    }

    @Test
    fun executeSUBST_01() {
        assertEquals(listOf("CD"), outputOf("SUBST_01"))
    }

    @Test
    fun executeSUBST_02() {
        assertEquals(listOf("EF"), outputOf("SUBST_02"))
    }

    @Test
    fun executeSUBST_03() {
        assertEquals(listOf("123"), outputOf("SUBST_03"))
    }

    @Test
    fun executeSUBST_04() {
        assertEquals(listOf("123ABC"), outputOf("SUBST_04"))
    }

    @Test
    fun executeSUBST_05() {
        assertEquals(listOf("123XXXXXXX"), outputOf("SUBST_05"))
    }

    @Test
    fun executeSUBST_06() {
        assertEquals(listOf("A"), outputOf("SUBST_06"))
    }

    @Test(expected = RuntimeException::class)
    fun executeASSIGNERR01() {
        executePgm("ASSIGNERR01")
    }

    @Test
    fun executePARMS1() {
        val console = mutableListOf<String>()
        val expected = listOf("HELLO", "2", "0")
        val systemInterface =
            JavaSystemInterface().apply {
                this.onDisplay = { message, _ ->
                    println(message)
                    console.add(message.trim())
                }
            }
        executePgm(
            programName = "PARMS1",
            params = CommandLineParms(listOf("FUNC", "METH")),
            systemInterface = systemInterface,
        )
        assertEquals(expected, console)
    }

    @Test
    fun executeLIKECASESENS01() {
        assertEquals(listOf("hello"), outputOf("LIKECASESENS01"))
    }

    @Test
    fun executeCONST01() {
        assertEquals(listOf("100"), outputOf("CONST01"))
    }

    @Test
    fun executeCONST02() {
        assertEquals(listOf("100"), outputOf("CONST02"))
    }

    @Test
    fun executeCAT() {
        val expected = listOf("(ABCDEF)", "(CDEFGH)", "(CDEF  )", "(AB CDE)", "(AB    )", "(99 XYZ)")
        assertEquals(expected, "CAT".outputOf())
    }

    @Test
    fun executeCATP() {
        val expected = listOf("(ABCDEF)", "(CDEFGH)", "(CDEF  )", "(AB CDE)", "(AB    )", "(99 XYZ)")
        assertEquals(expected, "CATP".outputOf())
    }

    @Test
    fun executeSUBARR() {
        val expected =
            listOf(
                "AR3(1)(13) AR3(2)(3) AR3(3)(0)",
                "AR2(1)(0) AR2(2)(0) AR2(3)(5) AR2(4)(16) AR2(5)(13)",
                "AR1(1)(9) AR1(2)(5) AR1(3)(13) AR1(4)(16) AR1(5)(3)",
            )
        assertEquals(expected, "SUBARR".outputOf())
    }

    @Test
    fun executeMVR() {
        val expected = listOf("3", "3.0", "0", ".8", "2", "2.5", "0", ".2")
        assertEquals(expected, "MVR".outputOf())
    }

    /**
     * Fixed-form MULT drops the high-order digits when the result does not fit the result field
     * (no error, as on IBM i).
     */
    @Test
    fun executeMULTOverflow() {
        val expected = listOf("47029157646336.00000000", "34570", "-34570", "34570", "1234570.00")
        assertEquals(expected, "MULTOVERFLOW".outputOf())
    }

    @Test
    fun executeXLATEOP() {
        assertEquals(
            listOf("999-999-999", "http://xxx.smaup.comuuuuuu", "RPG DEPT", "RPG Dept", "999-9999", "999-9999", "999-9999"),
            outputOf("XLATEOP"),
        )
    }

    @Test
    fun executeTIMEST_CLR() {
        val values = "TIMEST_CLR".outputOf()
        assertEquals("0001-01-01-00.00.00.000000", values[0])
        assertNotEquals("0001-01-01-00.00.00.000000", values[1])
        assertEquals("0001-01-01-00.00.00.000000", values[2])
    }

    @Test
    fun executeBIFCHAR() {
        assertEquals(
            listOf(
                "Parma       ",
                "Parma       ",
                " Parma      ",
                "(ABC       )",
                "(ABC       )",
                "(1)         ",
                "(1.30)      ",
                "(ABC       |ABC       )       ",
                "(1|1.30)                      ",
                "(ABC|ABC       )              ",
                "(.00)       ",
                "N1(0)       ",
                "N2(.00)     ",
                "P1(0)       ",
                "P2(.00)     ",
            ),
            outputOf("BIFCHAR", trimEnd = false),
        )
        assertEquals(
            listOf(
                "Parma",
                "Parma",
                " Parma",
                "(ABC       )",
                "(ABC       )",
                "(1)",
                "(1.30)",
                "(ABC       |ABC       )",
                "(1|1.30)",
                "(ABC|ABC       )",
                "(.00)",
                "N1(0)",
                "N2(.00)",
                "P1(0)",
                "P2(.00)",
            ),
            outputOf("BIFCHAR", trimEnd = true),
        )
    }

    @Test
    fun executeMIXED_CONDITIONS() {
        val expected =
            listOf("IF1 = True", "IF2 = True", "IF3 = True", "IF4 = True", "IF5 = False", "IF6 = False", "IF7 = False", "IF8 = True")
        assertEquals(expected, "MIXED_CONDITIONS".outputOf())
    }

    @Test
    fun executeRESET01() {
        val expected = listOf("A1_OK", "A2_OK", "A3_OK", "N1_OK", "N2_OK", "N3_OK", "DS_OK", "DSA1_OK", "DSA2_OK")
        assertEquals(expected, "RESET01".outputOf())
    }

    @Test
    fun executeARRAYCASE01() {
        assertEquals(listOf("AB DXYGHIJ"), "ARRAYCASE01".outputOf())
    }

    @Test
    fun executeRESET02() {
        val expected = listOf("ARR_OK", "F1_OK", "F2_OK", "F3_OK")
        assertEquals(expected, "RESET02".outputOf())
    }

    @Test
    fun executeINDCONT01() {
        val expected = listOf("1:A_", "2:_B", "3:A_", "4:_B")
        assertEquals(expected, "INDCONT01".outputOf())
    }

    @Test
    fun executeRESET03() {
        // Expected output verified on a real IBM i (see docs/ibmi-proof/RESULTS.md in the smeuperp workspace)
        val expected =
            listOf(
                "T1a CODRIO(1) is *HIVAL at start: YES",
                "T1b CODRIO(3) is *HIVAL at start: YES",
                "T1c SUB1(3) is XXX at start: YES",
                "T2a after RESET LISATT CODRIO(1)=HIVAL: YES",
                "T2b after RESET LISATT CODRIO(3)=HIVAL: YES",
                "T2c after RESET LISATT PNTDAT(1)=blank: YES",
                "T2d after RESET LISATT PNTDAT(3)=blank: YES",
                "T3a after RESET ARR SUB1(1)=XXX: YES",
                "T3b after RESET ARR SUB1(2)=XXX: YES",
                "T3c after RESET ARR SUB2(1)=blank: YES",
                "T3d ARR(1)=[XXX   ]",
            )
        assertEquals(expected, "RESET03".outputOf())
    }

    @Test
    fun executeSUBARR_SCALAR01() {
        // Expected output verified on a real IBM i (see docs/ibmi-proof/RESULTS.md in the smeuperp workspace)
        val expected =
            listOf(
                "T4a elements 1-2 untouched: YES",
                "T4b elements 3-4 blank: YES",
                "T4c LAST element (5) blank: YES",
                "T5a elements 1 and 4 untouched: YES",
                "T5b elements 2-3 blank: YES",
                "T6a element 3 untouched: YES",
                "T6b elements 4-5 zero: YES",
            )
        assertEquals(expected, "SUBARR_SCALAR01".outputOf())
    }

    @Test
    fun executeMOVEAIN() {
        val expected =
            listOf(
                "111000000000000000000000000000000000000000010000000000000000000000000000000000000000000100000000000",
                "001000000000000000000000000000000000000000010000000000000000000000000000000000000000000100000000000",
            )
        assertEquals(expected, "MOVEAIN".outputOf())
    }

    @Test
    fun executeINDIC01() {
        val expected = listOf("0", "1", "0", "1", "0", "1", "0", "1", "0", "1", "0", "1", "0", "1", "0", "1", "0", "1", "0", "1")
        assertEquals(expected, "INDIC01".outputOf())
    }

    @Test
    fun executeINDIC02() {
        val expected = listOf("0", "1", "0", "1", "0", "1", "0", "1", "0", "1", "0", "1")
        assertEquals(expected, "INDIC02".outputOf())
    }

    @Test
    fun executeINDIC03() {
        val expected =
            listOf(
                "*INKA(0) *IN01(1)",
                "*INKA(1) *IN01(0)",
            )
        assertEquals(expected, "INDIC03".outputOf())
    }

    @Test
    fun executeBIFCHECK() {
        assertEquals(listOf("ok"), outputOf("BIFCHECK"))
    }

    @Test
    fun executeDOWEQ() {
        val expected = listOf("1", "0", "1", "0", "1", "0", "1", "0")
        assertEquals(expected, "DOWEQ".outputOf())
    }

    @Test
    fun executeDOWNE() {
        val expected = listOf("0", "1", "0", "1", "0", "1", "0", "1")
        assertEquals(expected, "DOWNE".outputOf())
    }

    @Test
    fun executeDOWGT() {
        val expected = listOf("1", "0", "1", "0", "1", "0", "1", "0")
        assertEquals(expected, "DOWGT".outputOf())
    }

    @Test
    fun executeDOWGE() {
        val expected = listOf("1", "0", "1", "0", "1", "0", "1", "0")
        assertEquals(expected, "DOWGE".outputOf())
    }

    @Test
    fun executeDOWLT() {
        val expected = listOf("0", "1", "0", "1", "0", "1", "0", "1")
        assertEquals(expected, "DOWLT".outputOf())
    }

    @Test
    fun executeDOWLE() {
        val expected = listOf("1", "0", "1", "0", "1", "0", "1", "0")
        assertEquals(expected, "DOWLE".outputOf())
    }

    @Test
    fun executeNEGATION() {
        val expected = listOf("-10", "10", "-10", "-10", "10", "-10", "-1.50", "1.50", "-1.50", "-1.50", "1.50", "-1.50")
        assertEquals(expected, "NEGATION".outputOf())
    }

    @Test(expected = RuntimeException::class)
    fun executeNEGATIONERR() {
        val expected = listOf("")
        assertEquals(expected, "NEGATIONERR".outputOf())
    }

    @Test
    fun executeDEFINE03() {
        val expected = listOf("1,2,3,4")
        assertEquals(expected, "DEFINE03".outputOf())
    }

    @Test
    fun executeEVALVARSNUMS() {
        val expected =
            listOf(
                "246",
                "246",
                "246",
                "246",
                "246",
                "246",
                "246",
                "246",
            )
        assertEquals(expected, "EVALVARSNUMS".outputOf())
    }

    @Test
    fun executeLIKEWITHCOPY1() {
        val expected = listOf("OK")
        assertEquals(expected, "LIKEWITHCOPY1".outputOf())
    }

    @Test
    fun executeLIKEWITHCOPY2() {
        val expected = listOf("OK")
        assertEquals(expected, "LIKEWITHCOPY2".outputOf())
    }

    @Test
    fun executeBITON_INLINEDATA() {
        val expected = listOf("1000")
        assertEquals(expected, "BITON_INLINEDATA".outputOf())
    }

    @Test
    fun executeBITOFF_INLINEDATA() {
        val expected = listOf("1000")
        assertEquals(expected, "BITOFF_INLINEDATA".outputOf())
    }

    @Test
    fun executeMULTIPLE_HSPEC() {
        val expected = listOf("OK")
        assertEquals(expected, "MULTIPLE_HSPEC".outputOf())
    }

    @Test
    fun testSymbolicConstantDateDefinitions() {
        val systemInterface = JavaSystemInterface()

        val now = LocalDate.now()
        val date = now.format(DateTimeFormatter.ofPattern("ddMMyy"))
        val year = now.format(DateTimeFormatter.ofPattern("yy"))
        val month = now.format(DateTimeFormatter.ofPattern("MM"))
        val day = now.format(DateTimeFormatter.ofPattern("dd"))

        val source =
            """
|     C     UDATE         DSPLY
|     C     UYEAR         DSPLY
|     C     UMONTH        DSPLY
|     C     UDAY          DSPLY
            """.trimMargin()

        val program = getProgram(source, systemInterface)
        program.singleCall(emptyList())
        assertEquals(systemInterface.consoleOutput, listOf(date, year, month, day))
    }

    @Test
    fun executeCALL_WITH_VOID_PARMS() {
        val expected = listOf("1")
        assertEquals(expected, "VPARMSCALLER".outputOf())
    }

    @Test
    fun executeEXCPCALL() {
        val expected = listOf("ok")
        assertEquals(expected, "EXCPCALLER".outputOf())
    }

    @Test
    fun executePRSLTCALLER() {
        val expected = listOf("(1,1)", "(0,0)", "(1,1,0,0,0)")
        assertEquals(expected, "PRSLTCALLER".outputOf())
    }

    @Test
    fun executePRSLTCALLERDUPLICATE() {
        val expected = listOf("0", "0", "0", "1")
        assertEquals(expected, "PRSLTCALLERDUPLICATE".outputOf())
    }

    @Test
    fun executeFUNCALLMUTABILITY() {
        val expected = listOf("ok")
        assertEquals(expected, "FUNCALLMUTABILITY".outputOf())
    }

    @Test
    fun missingDefinitionOnPListShouldThrowResolutionError() {
        val systemInterface = JavaSystemInterface()

        val source =
            """
|     C                   CALL      'PGM'
|     C                   PARM                    MISSING
            """.trimMargin()

        val program = getProgram(source, systemInterface)
        assertFailsWith(AstResolutionError::class) {
            program.singleCall(listOf())
        }
    }

    /**
     * Interrupting the thread that runs a program stops it with an InterruptedException.
     * BIG_DO_LOOP loops forever and displays a message when its loop starts: the thread is interrupted as soon as the
     * message arrives, so the test does not depend on how fast the host is. The waits are bounded, so a program that
     * does not start or does not stop fails the test instead of blocking it.
     */
    @Test
    fun executeBIG_DO_LOOP() {
        val loopStarted = java.util.concurrent.CountDownLatch(1)
        val systemInterface = JavaSystemInterface().apply { onDisplay = { _, _ -> loopStarted.countDown() } }
        var error: Throwable? = null
        val jarikoExecutorThread =
            Thread {
                error = assertFails { executePgm(programName = "BIG_DO_LOOP", systemInterface = systemInterface) }
            }
        // A program that is never stopped must not keep the test JVM alive
        jarikoExecutorThread.isDaemon = true
        jarikoExecutorThread.start()

        val minutes = java.util.concurrent.TimeUnit.MINUTES
        assertTrue(loopStarted.await(1, minutes), "BIG_DO_LOOP should start its loop")
        jarikoExecutorThread.interrupt()
        jarikoExecutorThread.join(minutes.toMillis(1))

        assertFalse(jarikoExecutorThread.isAlive, "Jariko should stop when its thread is interrupted")
        assertNotNull(error, "Jariko should throw an error")
        assertIs<InterruptedException>(getRootCause(error!!))
    }

    @Test
    fun executeNULLPTR01() {
        // Test that the program does not throw a NullPointerException
        "NULLPTR01".outputOf()
    }

    @Test
    fun executeEVALR001() {
        val expected = listOf("  ABC", "ABCDE", "BCDEF")
        assertEquals(expected, "EVALR001".outputOf())
    }

    /**
     * Make sure that when Jariko thread is requested an interrupt it will throw a RuntimeException which cause is an
     * InterruptedException.
     */
    @Test
    fun shouldStopWhenInterruptRequestedOnBlockingOperations() {
        val obj = Object()
        val simulateBlockingOperation = { programName: String, blockAt: Int ->
            var i = 0
            val configuration =
                Configuration().apply {
                    jarikoCallback.onEnterStatement = { absoluteLine: Int, ref: SourceReference ->
                        // simulates some instructions before sleeping
                        if (i == blockAt) {
                            // fakes blocking operation (e.g. IO on a DB)
                            synchronized(obj) {
                                obj.wait(3000)
                            }
                        }
                        i++
                    }
                    options = Options().apply { debuggingInformation = true }
                }

            var rootCause: Throwable? = null
            val jariko =
                Thread {
                    try {
                        executePgm(programName = programName, configuration = configuration)
                    } catch (e: RuntimeException) {
                        rootCause = getRootCause(e)
                    }
                }

            val killer =
                Thread {
                    // do not set it too short, Jariko should compile program...
                    Thread.sleep(2000)
                    jariko.interrupt()
                }

            jariko.start()
            killer.start()
            jariko.join()

            rootCause
        }

        // it should pass for a simple "main only" program
        assertTrue(simulateBlockingOperation("BIG_DO_LOOP", 1) is InterruptedException)

        // it should pass also when exception occurs in a called program
        // by setting 2nd param value to 5 we specify that the block should occur in called program
        assertTrue(simulateBlockingOperation("CALLEE_ERROR", 5) is InterruptedException)
    }

    @Test
    fun doStatementPositionTest() {
        val cu = assertASTCanBeProduced("DO_TST02", true)
        cu.resolveAndValidate()

        val doStmt = cu.main.stmts.first()
        assertEquals(4, doStmt.position?.start?.line)
        assertEquals(6, doStmt.position?.end?.line)
    }

    /**
     * Test that we always produce the same CU when calling the same PGM multiple times.
     */
    @Test
    fun testCUCreationIdempotence() {
        val firstRun = mutableListOf<CompilationUnit>()
        val secondRun = mutableListOf<CompilationUnit>()

        val firstRunConfig =
            Configuration().apply {
                jarikoCallback.onEnterPgm = { name, st ->
                    val pgm = MainExecutionContext.getProgramStack().peek()

                    // Manually apply resolution
                    pgm.cu.resolveAndValidate()
                    pgm.cu.procedures?.forEach { it.resolveAndValidate() }
                    firstRun.add(pgm.cu)

                    throw StopExecutionException()
                }
            }

        val secondRunConfig =
            Configuration().apply {
                jarikoCallback.onEnterPgm = { name, st ->
                    val pgm = MainExecutionContext.getProgramStack().peek()
                    secondRun.add(pgm.cu)
                }
            }

        // Execute first time, throw an exception to stop execution
        try {
            executePgm("CALLDEF01", configuration = firstRunConfig)
        } catch (_: StopExecutionException) {
        }

        // Execute second time, ignore programs that emits error during execution
        executePgm("CALLDEF01", configuration = secondRunConfig)

        val (firstRunRoot) = firstRun
        val (secondRunRoot) = secondRun
        assertEquals(firstRunRoot, secondRunRoot)
    }

    /**
     * Test that we always produce the same CU when calling the same PGM multiple times for all the meaningful programs in resources.
     *
     * It works by executing a PGM once with manual resolution and then, after aborting its execution before the program actually starts,
     * it executes the same program a second time with a complete execution cycle.
     *
     * After this process it compares the two CUs.
     */
    @Test
    fun testResourcesCUCreationIdempotence() {
        val resourcesDir = File("src/test/resources")
        val erroringPrograms = mutableListOf<String>()

        var matched = 0
        val candidates =
            resourcesDir.listFiles()!!.filter {
                it.isFile &&
                    !it.nameWithoutExtension.contains("ERR") &&
                    !it.nameWithoutExtension.contains("PERF") &&
                    !APIPGM_BLACKLIST.contains(it.nameWithoutExtension) &&
                    // Loops until its thread is interrupted (see executeBIG_DO_LOOP): here nothing would stop it
                    it.nameWithoutExtension != "BIG_DO_LOOP" &&
                    // Without parameters it returns at once: the two CUs differ only by the values the second run initialized
                    it.nameWithoutExtension != "IBMI1009P" &&
                    it.nameWithoutExtension != "IBMI1007P" &&
                    it.nameWithoutExtension != "IBMI1014P" &&
                    it.nameWithoutExtension != "IBMI1014Q" &&
                    it.nameWithoutExtension != "IBMI1014R" &&
                    it.nameWithoutExtension != "IBMI1014W" &&
                    it.nameWithoutExtension != "IBMI1014X"
            }
        candidates.forEachIndexed { index, file ->
            val oneBasedIndex = index + 1
            val progress = oneBasedIndex.toDouble() / candidates.size.toDouble() * 100
            val percentage = String.format("%.2f", progress) + '%'
            println("Testing CUs idempotence for program ${file.name} - $oneBasedIndex of ${candidates.size} ($percentage) ")

            val name = file.nameWithoutExtension
            val firstRun = mutableListOf<CompilationUnit>()
            val secondRun = mutableListOf<CompilationUnit>()

            val firstRunConfig =
                Configuration().apply {
                    jarikoCallback.onEnterPgm = { name, st ->
                        val pgm = MainExecutionContext.getProgramStack().peek()

                        // Manually apply resolution
                        pgm.cu.resolveAndValidate()
                        pgm.cu.procedures?.forEach { it.resolveAndValidate() }
                        firstRun.add(pgm.cu)

                        throw StopExecutionException()
                    }
                }

            val secondRunConfig =
                Configuration().apply {
                    jarikoCallback.onEnterPgm = { name, st ->
                        val pgm = MainExecutionContext.getProgramStack().peek()
                        secondRun.add(pgm.cu)
                    }
                }

            // Execute first time, throw an exception to stop execution
            try {
                executePgm(name, configuration = firstRunConfig)
            } catch (_: StopExecutionException) {
                // Do nothing
            } catch (_: Exception) {
                erroringPrograms.add(name)
                return@forEachIndexed
            }

            // Execute second time, ignore programs that emits error during execution
            try {
                executePgm(file.nameWithoutExtension, configuration = secondRunConfig)
            } catch (_: Exception) {
                erroringPrograms.add(name)
                return@forEachIndexed
            }

            // The test is meaningful only for the root CU
            val (firstRunRoot) = firstRun
            val (secondRunRoot) = secondRun

            assertEquals(firstRunRoot, secondRunRoot)
            ++matched
        }

        println("Finished with ${erroringPrograms.size} erroring programs: ${erroringPrograms.joinToString()}")
        println("Successfully matched $matched programs")
    }

    /**
     * Test the format of an uncaught error arose by a not found program.
     */
    @Test
    fun testUncaughtMonitorErrorFormat() {
        try {
            executePgm("CALLMISSING")
        } catch (e: RuntimeException) {
            assertIs<InterpreterProgramStatusErrorException>(e.cause)
            val expected =
                buildString {
                    appendLine(
                        "Program CALLMISSING - Issue executing CallStmt at absolute line 7 of SourceReference(sourceReferenceType=Program, sourceId=CALLMISSING, relativeLine=7, position=Position(start=Line 7, end=Line 7)).",
                    )
                    append("Error calling program or procedure - Could not find program MISSING")
                }
            assertEquals(
                normalizeLineEndings(expected),
                normalizeLineEndings(stripColumnPositions(e.message)),
            )
        } catch (e: Exception) {
            fail("got unexpected exception: $e")
        }
    }

    /**
     * Test the format of an uncaught error arose by a not found program in a complete stack.
     */
    @Test
    fun testUncaughtMonitorErrorFormatWithCopy() {
        // Without debuggingInformation relative lines are reported as absolute lines
        val options = Options(debuggingInformation = true)
        try {
            executePgm("CMISSROOT", configuration = Configuration(options = options))
        } catch (e: RuntimeException) {
            val expected =
                buildString {
                    appendLine(
                        "Program CMISSROOT - Issue executing CallStmt at absolute line 7 of SourceReference(sourceReferenceType=Program, sourceId=CMISSROOT, relativeLine=7, position=Position(start=Line 7, end=Line 7)).",
                    )
                    appendLine(
                        "Program CMISSMAIN - Issue executing CallStmt at absolute line 15 of SourceReference(sourceReferenceType=Copy, sourceId=CMISSACT, relativeLine=8, position=Position(start=Line 8, end=Line 8)).",
                    )
                    append("Error calling program or procedure - Could not find program MISSING")
                }
            assertEquals(
                normalizeLineEndings(expected),
                normalizeLineEndings(stripColumnPositions(e.message)),
            )
        } catch (e: Exception) {
            fail("got unexpected exception: $e")
        }
    }

    /**
     * Execute a custom initialization for [RpgProgram].
     */
    @Test
    fun executeCustomRpgProgramInit() {
        val si = CollectorSystemInterface()
        val cu = assertASTCanBeProduced("CALCFIB", true)
        cu.resolveAndValidate()

        var customExecution = false
        val init = { _: CompilationUnit -> customExecution = true }
        val rpgProgram = RpgProgram(cu, "CALCFIB", init)
        val params = linkedMapOf<String, Value>("ppdat" to StringValue("10"))
        rpgProgram.execute(si, params)

        assertTrue(customExecution)
    }

    private fun normalizeLineEndings(text: String?): String? = text?.replace("\r\n", "\n")?.replace("\r", "\n")

    private fun stripColumnPositions(text: String?): String? = text?.replace(Regex(", Column \\d+"), "")

    /**
     * A simple exception to stop execution on-demand
     */
    class StopExecutionException : Exception()

    @Test
    fun executeBIFDIV01() {
        assertEquals(listOf("R1=3", "R2=-3", "R3=6"), "BIFDIV01".outputOf())
    }

    @Test
    fun executeBIFERROR01() {
        assertEquals(listOf("OPEN PRT=OK", "CALL NOPROG=ERR"), "BIFERROR01".outputOf())
    }

    @Test
    fun executeBIFERROR02() {
        assertEquals(listOf("10", "CALL N=1 ERR=N", "CALL N=0 ERR=Y"), "BIFERROR02".outputOf())
    }

    @Test
    fun executeZONEDARR01() {
        assertEquals(listOf("11473.300000", "-2294.670000", "9178.630000"), "ZONEDARR01".outputOf())
    }

    @Test
    fun executePACKEDARR01() {
        assertEquals(listOf("105508.610000", "-2294.670000", "-12.50"), "PACKEDARR01".outputOf())
    }

    @Test
    fun executePACKEDARR02() {
        val expected = "3.250000 -3.250000 12.500000 -12.500000 -100.000000 100.000000 -105508.610000 1.000001 -1.000001"
        assertEquals(expected.split(" "), "PACKEDARR02".outputOf())
    }

    @Test
    fun executePACKEDARR03() {
        assertEquals(listOf("-4889.810000", "4852.830000", "-1.000000"), "PACKEDARR03".outputOf())
    }

    /**
     * STATIC data of a procedure passed by reference gets the value the called procedure gave its parameter: variables of
     * every type, arrays, data structures and their fields; a variable of the same name of the program or of a caller
     * is not touched. The expected output is the one of IBM i 7.5.
     */
    @Test
    fun executeSTATICREF() {
        val expected =
            listOf(
                "num 8",
                "num 99",
                "num 11",
                "num 12",
                "num 143",
                "num 15",
                "other 51",
                "num 16",
                "num 187",
                "num 19",
                "caller 2",
                "num 20",
                "num 231",
                "num 23",
                "conv 4",
                "conv 5",
                "loop 5",
                "rec 4",
                "rec 4",
                "rec 4",
                "rec 7",
                "rec 7",
                "[xyzde][ab#      ][v+]",
                "[xyzde][ab##     ][v++]",
                "on",
                "off",
                "1 0 10",
                "2 0 20",
                "1 *",
                "1 [xyz ] 10",
                "1 10 2",
                "occ 1",
                "occ 0",
                "main 100",
            )
        assertEquals(expected, "STATICREF".outputOf())
    }
}
