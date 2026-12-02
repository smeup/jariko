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

package com.smeup.rpgparser.interpreter.sql

import com.smeup.rpgparser.interpreter.IntValue
import com.smeup.rpgparser.interpreter.InterpreterCore
import com.smeup.rpgparser.interpreter.RpgProgram
import com.smeup.rpgparser.interpreter.StringValue
import com.smeup.rpgparser.interpreter.Type
import com.smeup.rpgparser.interpreter.Value
import com.smeup.rpgparser.parsing.ast.ExecSqlStmt
import com.smeup.rpgparser.parsing.parsetreetoast.allStatements

private const val SQLERM_LENGTH = 70

/**
 * [HostVariables] backed by the interpreter symbol table.
 */
internal class InterpreterHostVariables(
    private val interpreter: InterpreterCore,
) : HostVariables {
    override fun get(name: String): Value? = interpreter.dataDefinitionByName(name)?.let { interpreter[it] }

    override fun typeOf(name: String): Type? = interpreter.dataDefinitionByName(name)?.type

    override fun set(
        name: String,
        value: Value,
    ) {
        interpreter.dataDefinitionByName(name)?.let { interpreter.assign(it, value) }
    }

    /** Tells the program the outcome of the statement: SQLCODE, SQLSTATE and their legacy RPG III names. */
    fun publish(outcome: SqlOutcome) {
        set("SQLCODE", IntValue(outcome.code.toLong()))
        set("SQLCOD", IntValue(outcome.code.toLong()))
        set("SQLSTATE", StringValue(outcome.state))
        set("SQLERM", StringValue(outcome.message.take(SQLERM_LENGTH)))
    }
}

/**
 * The text of the `DECLARE` of the cursor [cursorName] in [program], for a cursor opened before its DECLARE has been
 * executed: DECLARE is a declaration, its position in the source does not matter.
 */
internal fun findCursorDeclaration(
    program: RpgProgram?,
    cursorName: String,
): String? =
    program
        ?.cu
        ?.allStatements()
        ?.filterIsInstance<ExecSqlStmt>()
        ?.firstOrNull { parseDeclareName(it.sql) == cursorName.uppercase() }
        ?.sql
