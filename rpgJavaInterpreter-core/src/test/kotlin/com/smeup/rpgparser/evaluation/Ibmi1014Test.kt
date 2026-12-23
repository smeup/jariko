/*
 * Copyright 2026 The Jariko Authors
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package com.smeup.rpgparser.evaluation

import com.smeup.dbnative.ConnectionConfig
import com.smeup.dbnative.DBNativeAccessConfig
import com.smeup.rpgparser.AbstractTest
import com.smeup.rpgparser.db.utilities.TEST_DB_URL
import com.smeup.rpgparser.db.utilities.execute
import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.execution.ReloadConfig
import com.smeup.rpgparser.interpreter.DbField
import com.smeup.rpgparser.interpreter.FileMetadata
import com.smeup.rpgparser.interpreter.IMemorySliceStorage
import com.smeup.rpgparser.interpreter.IntValue
import com.smeup.rpgparser.interpreter.MemorySliceId
import com.smeup.rpgparser.interpreter.MemoryStorage
import com.smeup.rpgparser.interpreter.StringType
import com.smeup.rpgparser.interpreter.Value
import org.junit.Test
import kotlin.test.assertEquals
import kotlin.test.assertFails
import kotlin.test.assertFalse

/**
 * Each test runs programs whose output was verified on a real IBM i (jariko issue 1014).
 *
 * A program whose call fails is ended: its variables and indicators are lost, *INZSR runs again and its file is read
 * from the start. The STATIC variables of its procedures stay. A program which catches the failure stays active.
 */
open class Ibmi1014Test : AbstractTest() {
    private val expected =
        listOf(
            "01 RD RUN=1 INZ=1 ST=1 50=0 K=K01",
            "02 RD RUN=2 INZ=1 ST=2 50=1 K=K02",
            "03 F failed",
            "04 RD RUN=1 INZ=1 ST=3 50=0 K=K01",
            "05 RD RUN=2 INZ=1 ST=4 50=1 K=K02",
            "06 PF failed",
            "07 RD RUN=1 INZ=1 ST=5 50=0 K=K01",
            "08 MN RUN=2 INZ=1 ST=6 50=1 K=K02",
            "09 RD RUN=3 INZ=1 ST=7 50=1 K=K03",
            "10 QS RUN=4 INZ=1 ST=8 50=1 K=K04 Q=1",
            "11 QS RUN=5 INZ=1 ST=9 50=1 K=K05 Q=2",
            "12 QF RUN=6 INZ=1 ST=10 50=1 K=K06 Q failed",
            "13 QS RUN=7 INZ=1 ST=11 50=1 K=K07 Q=1",
            "14 QU failed",
            "15 QS RUN=1 INZ=1 ST=12 50=0 K=K01 Q=1",
            "16 RD RUN=2 INZ=1 ST=13 50=1 K=K02",
            "17 LR RUN=3 INZ=1 ST=14 50=1 K=K03",
            "18 RD RUN=1 INZ=1 ST=15 50=0 K=K01",
        )

    /** IBMI1014M makes all the calls in one request. */
    @Test
    fun issue1014FailedCallWithinOneRequest() {
        assertEquals(expected, "IBMI1014M".outputOf(configuration = configuration()))
    }

    /**
     * The same calls, one request each: the state goes through the storage. The key read is not compared, the position
     * of a file is not kept between requests.
     */
    @Test
    fun issue1014FailedCallAcrossRequests() {
        val configuration = configuration()
        caller("WR", "CALL").outputOf(configuration = configuration)
        val actual =
            expected.map { line ->
                val (number, mode) = line.split(" ")
                caller(mode, "CALL(E)").outputOf(configuration = configuration).single().let { "$number $mode $it" }
            }
        assertEquals(expected.map { it.withoutKey() }, actual.map { it.withoutKey() })
    }

    /** The failure is not caught at all: the whole request fails, and the state saved earlier is dropped. */
    @Test
    fun issue1014FailedRequest() {
        val configuration = configuration()
        caller("RD", "CALL").outputOf(configuration = configuration)
        assertFails { caller("F", "CALL").outputOf(configuration = configuration) }
        val actual = caller("RD", "CALL").outputOf(configuration = configuration).single()
        assertEquals("RUN=1 INZ=1", actual.substringBefore(" ST="))
    }

    /**
     * The program failed, was called again successfully in the same request, which then fails: it stayed active, so the
     * next request finds the state of its second call, not the one from before its failure.
     */
    @Test
    fun issue1014FailedRequestAfterFailedAndSuccessfulCall() {
        val configuration = configuration()
        caller("RD", "CALL").outputOf(configuration = configuration)
        val failing =
            listOf(
                "     D Msg             S             50",
                "     D N               S              5  0",
                "     C                   CALL(E)   'IBMI1014P'",
                "     C                   PARM      'F'           Mode              2",
                "     C                   PARM                    Msg",
                "     C                   CALL      'IBMI1014P'",
                "     C                   PARM      'RD'          Mode",
                "     C                   PARM                    Msg",
                "     C                   EVAL      N = N / N",
                "     C                   SETON                                        LR",
            ).joinToString("\n")
        // The caller itself fails, dividing zero by zero: the program it called stays active
        assertFails { failing.outputOf(configuration = configuration) }
        val actual = caller("RD", "CALL").outputOf(configuration = configuration).single()
        assertEquals("RUN=2 INZ=1", actual.substringBefore(" ST="))
    }

    /** A storage which cannot be written while a failed request is closed does not hide the error of the program. */
    @Test
    fun issue1014StorageErrorDoesNotHideTheProgramError() {
        val memory = MemoryStorage()
        var broken = false
        val storage =
            object : IMemorySliceStorage by memory {
                override fun store(
                    memorySliceId: MemorySliceId,
                    values: Map<String, Value>,
                ) {
                    check(!broken) { "storage is broken" }
                    memory.store(memorySliceId, values)
                }
            }
        val configuration = configuration().copy(memorySliceStorage = storage)
        caller("RD", "CALL").outputOf(configuration = configuration)
        broken = true
        val failure = assertFails { caller("F", "CALL").outputOf(configuration = configuration) }
        assertFalse("storage is broken" in failure.message.orEmpty(), failure.message)
    }

    /** Failures while parameters are returned, after a CLOSE, after a call of another program, and a recursive call. */
    @Test
    fun issue1014RelatedFailures() {
        val expected =
            listOf(
                "01 Q OK Q=1",
                "02 W OK failed",
                "03 Q OK Q=3",
                "04 R RD RUN=1",
                "05 R RC RUN=2 inner refused",
                "06 R RD RUN=3 inner refused",
                "07 X RD RUN=1 K=K01",
                "08 X RD RUN=2 K=K02",
                "09 X J0 failed",
                "10 X RD RUN=1 K=K01",
                "11 X RD RUN=2 K=K02",
                "12 X CF failed",
                "13 X RD RUN=1 K=K01",
            )
        assertEquals(expected, "IBMI1014N".outputOf(configuration = configuration()))
    }

    /** IBMI1014Q succeeded and stayed active in a request which then fails: the next request finds it as it was. */
    @Test
    fun issue1014FailedRequestKeepsTheOtherPrograms() {
        val configuration = configuration()
        val q =
            listOf(
                "     D Out             S             10",
                "     C                   CALL      'IBMI1014Q'",
                "     C                   PARM      'OK'          Mode              2",
                "     C                   PARM                    Out",
                "     C     Out           DSPLY",
                "     C                   SETON                                        LR",
            ).joinToString("\n")
        val failing =
            listOf(
                "     D Out             S             10",
                "     C                   CALL      'IBMI1014W'",
                "     C                   PARM      'OK'          Mode              2",
                "     C                   PARM                    Out",
                "     C                   SETON                                        LR",
            ).joinToString("\n")
        assertEquals(listOf("Q=1"), q.outputOf(configuration = configuration))
        assertFails { failing.outputOf(configuration = configuration) }
        assertEquals(listOf("Q=3"), q.outputOf(configuration = configuration))
    }

    /** As lines 04-06 of IBMI1014N, one request each: the refused recursive call does not lose the outer state. */
    @Test
    fun issue1014FailedRecursiveCallAcrossRequests() {
        val configuration = configuration()
        val actual =
            listOf("RD", "RC", "RD").map { mode ->
                callerOf("IBMI1014R", mode).outputOf(configuration = configuration).single()
            }
        assertEquals(listOf("RUN=1", "RUN=2 inner refused", "RUN=3 inner refused"), actual)
    }

    /**
     * The called program fails with a Java Error, which CALL does not handle: the caller fails too and, as when both
     * fail on IBM i, starts again, also if the two are in different activation groups.
     */
    @Test
    fun issue1014ErrorInAProgramOfAnotherActivationGroup() {
        val configuration = configuration()
        configuration.jarikoCallback.onEnterPgm = { name, _ -> if (name == "IBMI1014B") TODO("not implemented") }
        val call = { mode: String -> callerOf("IBMI1014A", mode).outputOf(configuration = configuration).single() }
        assertEquals("RUN=1", call("RD"))
        assertFails { call("CB") }
        assertEquals("RUN=1", call("RD"))
    }

    /** A stored state which cannot be restored makes one call fail, not every following one. */
    @Test
    fun issue1014StateWhichCannotBeRestored() {
        val stored = mutableMapOf<MemorySliceId, Map<String, Value>>()
        val configuration = configuration().copy(memorySliceStorage = IMemorySliceStorage.createMemoryStorage(stored))
        val call = { callerOf("IBMI1014A", "RD").outputOf(configuration = configuration).single() }
        assertEquals("RUN=1", call())
        // As after a change of the program: a stored variable which it does not have
        stored.keys.toList().forEach { stored[it] = stored.getValue(it) + ("NOTTHERE" to IntValue(1)) }
        assertFails { call() }
        assertEquals("RUN=1", call())
    }

    /** A program which calls [program] once with [mode] and displays what it returns. */
    private fun callerOf(
        program: String,
        mode: String,
    ): String =
        listOf(
            "     D Out             S             30",
            "     C                   CALL      '$program'",
            "     C                   PARM      '$mode'".padEnd(49) + "Mode              2",
            "     C                   PARM                    Out",
            "     C     Out           DSPLY",
            "     C                   SETON                                        LR",
        ).joinToString("\n")

    private fun String.withoutKey() = replace(Regex(" K=\\w+"), "")

    /** A program which calls IBMI1014P once with [mode] and displays what it returns. */
    private fun caller(
        mode: String,
        call: String,
    ): String {
        val check =
            if (call == "CALL(E)") {
                listOf(
                    "     C                   IF        %ERROR",
                    "     C                   EVAL      Msg = 'failed'",
                    "     C                   ENDIF",
                )
            } else {
                emptyList()
            }
        return (
            listOf(
                "     D Msg             S             50",
                "     C                   " + call.padEnd(10) + "'IBMI1014P'",
                "     C                   PARM      '$mode'".padEnd(49) + "Mode              2",
                "     C                   PARM                    Msg",
            ) + check +
                listOf(
                    "     C                   IF        '$mode' <> 'WR'",
                    "     C     Msg           DSPLY",
                    "     C                   ENDIF",
                    "     C                   SETON                                        LR",
                )
        ).joinToString("\n")
    }

    private fun configuration(): Configuration {
        execute(
            listOf(
                "DROP TABLE P5FILE IF EXISTS",
                "CREATE TABLE P5FILE (KK CHAR(3) NOT NULL, VV CHAR(3) NOT NULL, PRIMARY KEY (KK))",
            ),
        )
        val fields = listOf(DbField("KK", StringType(3)), DbField("VV", StringType(3)))
        val metadata = FileMetadata("P5FILE", "P5FILE", "P5REC", fields, listOf("KK"))
        return Configuration(memorySliceStorage = MemoryStorage()).apply {
            reloadConfig =
                ReloadConfig(
                    nativeAccessConfig =
                        DBNativeAccessConfig(
                            listOf(ConnectionConfig("*", TEST_DB_URL, "SA", "", "org.hsqldb.jdbc.JDBCDriver")),
                        ),
                    metadataProducer = { metadata },
                )
        }
    }
}
