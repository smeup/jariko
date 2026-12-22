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
import com.smeup.rpgparser.execution.getProgram
import com.smeup.rpgparser.interpreter.DbField
import com.smeup.rpgparser.interpreter.FileMetadata
import com.smeup.rpgparser.interpreter.MemoryStorage
import com.smeup.rpgparser.interpreter.StringType
import com.smeup.rpgparser.jvminterop.JavaSystemInterface
import org.junit.Test
import kotlin.test.assertEquals

/**
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 1009).
 *
 * *INZSR runs only when a program is initialized: not again while it stays active (SETON RT), procedures included,
 * and again after it ended with SETON LR, also together with RT.
 */
open class Ibmi1009Test : AbstractTest() {
    private val expected =
        listOf(
            "01 PR INZ=1 RUN=1",
            "02 RT INZ=1 RUN=2",
            "03 LR INZ=1 RUN=3",
            "04 RT INZ=1 RUN=1",
            "05 RT INZ=1 RUN=2",
            "06 PR INZ=1 RUN=3",
            "07 PR INZ=1 RUN=4",
            "08 RT INZ=1 RUN=5",
            "09 BO INZ=1 RUN=6",
            "10 RT INZ=1 RUN=1",
            "11 PR INZ=1 RUN=2",
            "12 LR INZ=1 RUN=3",
            "13 PR INZ=1 RUN=1",
            "14 RT INZ=1 RUN=2",
        )

    /** The caller calls the program many times in one request. */
    @Test
    fun issue1009InzsrWithinOneRequest() {
        assertEquals(expected, "IBMI1009M".outputOf(configuration = Configuration(memorySliceStorage = MemoryStorage())))
    }

    /** Every call is a request of its own: the program state goes through the storage. */
    @Test
    fun issue1009InzsrAcrossRequests() {
        val configuration = Configuration(memorySliceStorage = MemoryStorage())
        val actual =
            expected.mapIndexed { index, line ->
                val mode = line.substring(3, 5)
                val result = getProgram(nameOrSource = "IBMI1009P").singleCall(listOf(mode, ""), configuration)!!
                "%02d %s %s".format(index + 1, mode, result.parmsList[1].trimEnd())
            }
        assertEquals(expected, actual)
    }

    /** The same sequence of calls, split into requests which make more than one call each. */
    @Test
    fun issue1009InzsrAcrossRequestsOfMoreCalls() {
        val configuration = Configuration(memorySliceStorage = MemoryStorage())
        // calls 3-4: a restored program ends with LR and is called again in the same request
        val requests = listOf(1..2, 3..4, 5..8, 9..10, 11..13, 14..14)
        val actual = requests.flatMap { caller(it).outputOf(configuration = configuration) }
        assertEquals(expected, actual)
    }

    private val expectedOfInzsrSetup =
        listOf(
            "01 RT IN50=1 IN60=0 VV=BBB",
            "02 S6 IN50=1 IN60=1 VV=BBB",
            "03 RT IN50=1 IN60=1 VV=BBB",
            "04 OF IN50=0 IN60=1 VV=BBB",
            "05 RT IN50=0 IN60=1 VV=BBB",
            "06 LR IN50=0 IN60=1 VV=BBB",
            "07 RT IN50=1 IN60=0 VV=BBB",
            "08 RT IN50=1 IN60=0 VV=BBB",
        )

    /**
     * What *INZSR set up is still there when it does not run again: indicators, also as changed later, and a KLIST.
     * IBM i run of IBMI1009N, which calls IBMI1009K; here IBMI1009K displays the line itself.
     */
    @Test
    fun issue1009IndicatorsAndKListAcrossRequests() {
        val configuration = fileConfiguration()
        val actual =
            expectedOfInzsrSetup.mapIndexed { index, line ->
                val mode = line.substring(3, 5)
                val messages = mutableListOf<String>()
                val systemInterface = JavaSystemInterface().apply { onDisplay = { message, _ -> messages.add(message.trimEnd()) } }
                getProgram(nameOrSource = "IBMI1009K", systemInterface = systemInterface).singleCall(listOf(mode, ""), configuration)
                "%02d %s %s".format(index + 1, mode, messages.single())
            }
        assertEquals(expectedOfInzsrSetup, actual)
    }

    /** The same calls in one request, without the lines IBMI1009K displays. */
    @Test
    fun issue1009IndicatorsAndKListWithinOneRequest() {
        val actual = "IBMI1009N".outputOf(configuration = fileConfiguration())
        assertEquals(expectedOfInzsrSetup, actual.filter { it.first().isDigit() })
    }

    /**
     * The state saved by an earlier request is dropped when the program ends with LR, also when a later call of the
     * same request fails. IBM i run of IBMI1009F, which makes these calls of IBMI1009E; here they are three requests.
     */
    @Test
    fun issue1009StateIsDroppedWhenACallAfterLRFails() {
        val configuration = Configuration(memorySliceStorage = MemoryStorage())
        val requests = listOf(listOf("RT", "RT"), listOf("LR", "ER"), listOf("RT", "RT"))
        var call = 0
        val actual =
            requests.flatMap { modes ->
                val statements =
                    modes.joinToString("\n") { mode ->
                        val prefix = "%02d %s".format(++call, mode)
                        listOf(
                            "     C                   EVAL      Msg = 'failed'",
                            "     C                   CALL(E)   'IBMI1009E'",
                            "     C                   PARM      '$mode'          Mode              2",
                            "     C                   PARM                    Msg",
                            "     C                   EVAL      Txt = '$prefix ' + Msg",
                            "     C     Txt           DSPLY",
                        ).joinToString("\n")
                    }
                listOf(
                    "     D Msg             S             30",
                    "     D Txt             S             40",
                    statements,
                    "     C                   SETON                                        LR",
                ).joinToString("\n").outputOf(configuration = configuration)
            }
        assertEquals(listOf("01 RT RUN=1", "02 RT RUN=2", "03 LR RUN=3", "04 ER failed", "05 RT RUN=1", "06 RT RUN=2"), actual)
    }

    private fun fileConfiguration(): Configuration {
        execute(
            listOf(
                "DROP TABLE P5FILE IF EXISTS",
                "CREATE TABLE P5FILE (KK CHAR(3) NOT NULL, VV CHAR(3) NOT NULL)",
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

    /** A program which makes the given calls of [expected], displaying the same lines. */
    private fun caller(calls: IntRange): String {
        val statements =
            calls.joinToString("\n") {
                val prefix = expected[it - 1].substring(0, 5)
                listOf(
                    "     C                   EVAL      Mode = '${prefix.substring(3)}'",
                    "     C                   CALL      'IBMI1009P'",
                    "     C                   PARM                    Mode",
                    "     C                   PARM                    Msg",
                    "     C                   EVAL      Txt = '$prefix ' + Msg",
                    "     C     Txt           DSPLY",
                ).joinToString("\n")
            }
        return listOf(
            "     D Msg             S             30",
            "     D Txt             S             40",
            "     D Mode            S              2",
            statements,
            "     C                   SETON                                        LR",
        ).joinToString("\n")
    }
}
