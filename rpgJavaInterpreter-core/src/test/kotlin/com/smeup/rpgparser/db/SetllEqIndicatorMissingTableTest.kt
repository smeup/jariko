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

package com.smeup.rpgparser.db

import com.smeup.rpgparser.AbstractTest
import com.smeup.rpgparser.db.utilities.createEmployeeMetadata
import com.smeup.rpgparser.interpreter.StringValue
import org.junit.Test
import kotlin.test.assertEquals

/**
 * The EQ indicator of SETLL runs a probe query. When the table does not exist (e.g. a work file the program
 * redirects with OVRDBF, which is not supported) the indicator must be off and the program must go on, as it did
 * before the indicator was handled, instead of failing with the database error.
 */
open class SetllEqIndicatorMissingTableTest : AbstractTest() {
    @Test
    fun eqIndicatorIsOffWhenTheTableDoesNotExist() {
        // the EMPLOYEE table is never created in this class
        val output =
            outputOfDBPgm(
                "db/SETLLEQIND",
                listOf(createEmployeeMetadata()),
                emptyList(),
                mapOf("toFind" to StringValue("000030")),
            )
        assertEquals(listOf("EQ=0"), output)
    }
}
