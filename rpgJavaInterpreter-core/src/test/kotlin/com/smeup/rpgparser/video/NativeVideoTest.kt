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

package com.smeup.rpgparser.video

import com.smeup.dspfparser.linesclassifier.DSPFRecord
import com.smeup.rpgparser.AbstractTest
import com.smeup.rpgparser.execution.Configuration
import com.smeup.rpgparser.execution.DspfConfig
import com.smeup.rpgparser.execution.SimpleDspfConfig
import com.smeup.rpgparser.interpreter.DecimalValue
import com.smeup.rpgparser.interpreter.FeatureFlag
import com.smeup.rpgparser.interpreter.IntValue
import com.smeup.rpgparser.interpreter.OnExfmtResponse
import com.smeup.rpgparser.interpreter.StringValue
import com.smeup.rpgparser.interpreter.Value
import com.smeup.rpgparser.runtime.NativeRuntime
import java.math.BigDecimal
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertFails
import kotlin.test.assertTrue

/**
 * EXFMT run natively must give what the old runtime gives (see docs/native_runtime.md, Files): the same fields, of
 * the same values, to the onExfmt callback, and the same assignments of what it gives back. Each program runs twice,
 * with the native runtime off and on (the configuration of the run decides: a -Djariko.features.NativeRuntimeFlag
 * system property would make both runs native).
 */
class NativeVideoTest : AbstractTest() {
    /**
     * The output of [programName] and the fields the callback saw at each call ("name=class:value"); the callback
     * gives back what [respond] makes of the number of the call and the record.
     */
    private fun run(
        programName: String,
        native: Boolean,
        respond: (Int, DSPFRecord) -> Map<String, Value> = ::changeAll,
    ): Pair<List<String>, List<String>> {
        val configuration = Configuration()
        val path = javaClass.getResource("/video/metadata")!!.path
        val dspfConfig = SimpleDspfConfig(displayFilePath = path)
        configuration.dspfConfig =
            DspfConfig(
                metadataProducer = { displayFile: String -> dspfConfig.getMetadata(displayFile = displayFile) },
                dspfProducer = { displayFile: String -> dspfConfig.dspfProducer(displayFile = displayFile) },
            )
        val defaultFlags = configuration.jarikoCallback.featureFlagIsOn
        configuration.jarikoCallback.featureFlagIsOn = { flag ->
            if (flag == FeatureFlag.NativeRuntimeFlag) native else defaultFlags(flag)
        }
        val seen = mutableListOf<String>()
        var calls = 0
        configuration.jarikoCallback.onExfmt = { record, snapshot ->
            calls++
            record.mutables.forEach {
                val value = it.value as Value?
                seen += "${it.name}=${value?.let { v -> v::class.simpleName }}:${value?.asString()?.value}"
            }
            OnExfmtResponse(snapshot, respond(calls, record))
        }
        return programName.outputOf(configuration = configuration) to seen
    }

    /** STR lowercased with the number of the call appended, INT and DEC plus 1, SUBF and EXTRA set. */
    private fun changeAll(
        call: Int,
        record: DSPFRecord,
    ): Map<String, Value> {
        val value = { name: String -> record.mutables.first { it.name == name }.value as Value }
        return mapOf(
            "STR" to
                StringValue(
                    value("STR")
                        .asString()
                        .value
                        .trim()
                        .lowercase() + call,
                ),
            "INT" to IntValue(value("INT").asInt().value + 1),
            "DEC" to DecimalValue(value("DEC").asDecimal().value + BigDecimal.ONE),
            "SUBF" to StringValue("SF$call"),
            "EXTRA" to IntValue(call.toLong()),
        )
    }

    /** The statements of the main program handed whole to the old runtime, when it runs natively. */
    private fun delegatedStatements(programName: String): List<String>? {
        var compiled = false
        var delegated: List<String>? = null
        NativeRuntime.compiled = { cu, statements ->
            if (cu.procedureName == null) {
                compiled = true
                delegated = statements?.map { "${it::class.simpleName} at line ${it.position?.start?.line}" }
            }
        }
        try {
            run(programName, native = true)
        } finally {
            NativeRuntime.compiled = null
        }
        assertTrue(compiled, "$programName not compiled by the native runtime")
        return delegated
    }

    /**
     * EXFMT in a loop and conditioned by an indicator: the callback sees the values set natively before it, and what
     * it gives back goes into the fields of the record, into a subfield of a data structure and into a variable that
     * is not in the record.
     */
    @Test
    fun exfmtGivesAndTakesTheFields() {
        val old = run("video/NATIVE472", native = false)
        assertEquals(listOf("1 abc123 43 4.25 SF3  TAIL  3", "2 abc1234 44 5.25 SF4  TAIL  4"), old.first, "old runtime")
        assertEquals(old, run("video/NATIVE472", native = true), "native runtime")
        assertEquals(listOf(), delegatedStatements("video/NATIVE472"))
    }

    /** Fields set by EXFMT natively read by statements the old runtime runs (kept there by the test). */
    @Test
    fun exfmtFieldsMeetTheOldRuntime() {
        val oldLines = setOf(32, 35)
        val outer = NativeRuntime.keptOnOldRuntime
        NativeRuntime.keptOnOldRuntime = { it.position?.start?.line in oldLines || outer?.invoke(it) == true }
        try {
            assertEquals(run("video/NATIVE472", native = false), run("video/NATIVE472", native = true))
            assertEquals(listOf("EvalStmt at line 32", "EvalStmt at line 35"), delegatedStatements("video/NATIVE472"))
        } finally {
            NativeRuntime.keptOnOldRuntime = outer
        }
    }

    /**
     * The callback gives back values the variables cannot hold as they are (a string longer than STR, more decimals
     * than DEC: cut as the old runtime's assign cuts them), and the whole data structure DS1 after its subfield SUBF.
     */
    @Test
    fun exfmtGivesBackValuesToConvert() {
        val respond = { call: Int, record: DSPFRecord ->
            val dec = (record.mutables.first { it.name == "DEC" }.value as Value).asDecimal().value
            changeAll(call, record) +
                mapOf(
                    "STR" to StringValue("LONGER-THAN-10-$call"),
                    "DEC" to DecimalValue(dec + BigDecimal("1.009")),
                    "DS1" to StringValue("D$call-WHOLE"),
                )
        }
        val old = run("video/NATIVE472", native = false, respond)
        assertEquals(listOf("1 LONGER-THA 43 4.25 D3-WHOLE   3", "2 LONGER-THA 44 5.25 D4-WHOLE   4"), old.first, "old runtime")
        assertEquals(old, run("video/NATIVE472", native = true, respond), "native runtime")
    }

    /** A field given back that names no variable: the same error on both runtimes. */
    @Test
    fun exfmtGivesBackAnUnknownField() {
        val respond = { _: Int, _: DSPFRecord -> mapOf<String, Value>("INT" to IntValue(7), "NOPE" to IntValue(1)) }
        val old = assertFails { run("video/NATIVE472", native = false, respond) }
        val native = assertFails { run("video/NATIVE472", native = true, respond) }
        assertEquals(causes(old), causes(native))
    }

    /** EXFMT2: a program with only an EXFMT runs natively too. */
    @Test
    fun programWithOnlyExfmt() {
        val respond = { _: Int, _: DSPFRecord -> mapOf<String, Value>() }
        assertEquals(run("video/EXFMT2", native = false, respond), run("video/EXFMT2", native = true, respond))
        var compiled = false
        NativeRuntime.compiled = { cu, statements ->
            if (cu.procedureName == null) {
                compiled = true
                assertEquals(listOf(), statements)
            }
        }
        try {
            run("video/EXFMT2", native = true, respond)
        } finally {
            NativeRuntime.compiled = null
        }
        assertTrue(compiled, "EXFMT2 not compiled by the native runtime")
    }

    /** A number given back with more digits than INT holds: the same error on both runtimes. */
    @Test
    fun exfmtGivesBackATooBigNumber() {
        val respond = { _: Int, _: DSPFRecord -> mapOf<String, Value>("INT" to IntValue(99_999_999_999)) }
        val old = assertFails { run("video/NATIVE472", native = false, respond) }
        val native = assertFails { run("video/NATIVE472", native = true, respond) }
        assertEquals(causes(old), causes(native))
    }

    private fun causes(error: Throwable): List<String> =
        generateSequence(error) { it.cause.takeIf { cause -> cause !== it } }.map { "${it::class.simpleName}: ${it.message}" }.toList()
}
