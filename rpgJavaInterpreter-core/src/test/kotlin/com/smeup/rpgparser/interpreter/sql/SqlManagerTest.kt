package com.smeup.rpgparser.interpreter.sql

import com.smeup.dbnative.DBNativeAccessConfig
import com.smeup.rpgparser.execution.ReloadConfig
import com.smeup.rpgparser.interpreter.Type
import com.smeup.rpgparser.interpreter.Value
import kotlin.test.Test
import kotlin.test.assertEquals

class SqlManagerTest {
    @Test
    fun aRuntimeFailureBecomesAnSqlcodeInsteadOfAnException() {
        val vars =
            object : HostVariables {
                override fun get(name: String): Value? = throw IllegalStateException("boom")

                override fun typeOf(name: String): Type? = null

                override fun set(
                    name: String,
                    value: Value,
                ) {}
            }
        val manager =
            SqlManager(
                ReloadConfig(
                    nativeAccessConfig = DBNativeAccessConfig(emptyList()),
                    metadataProducer = { error("no metadata expected") },
                ),
            )
        val outcome = manager.execute("PREPARE S1 FROM :V", vars, "PGM")
        assertEquals(-911, outcome.code)
        assertEquals("boom", outcome.message)
    }
}
