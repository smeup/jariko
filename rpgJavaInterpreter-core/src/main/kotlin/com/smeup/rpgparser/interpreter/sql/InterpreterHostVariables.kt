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

import com.smeup.rpgparser.interpreter.AbstractDataDefinition
import com.smeup.rpgparser.interpreter.DataDefinition
import com.smeup.rpgparser.interpreter.DataStructureType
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
    // `ds.field` of a qualified data structure is not in the symbol table by that name: the field of the structure is used
    private fun resolve(name: String): AbstractDataDefinition? =
        interpreter.dataDefinitionByName(name)
            ?: name.substringBefore('.', "").takeIf { it.isNotEmpty() }?.let { structure ->
                (interpreter.dataDefinitionByName(structure) as? DataDefinition)
                    ?.fields
                    ?.firstOrNull { it.name.equals(name.substringAfter('.'), ignoreCase = true) }
            }

    override fun get(name: String): Value? = resolve(name)?.let { interpreter[it] }

    override fun typeOf(name: String): Type? = resolve(name)?.type

    override fun set(
        name: String,
        value: Value,
    ) {
        resolve(name)?.let { interpreter.assign(it, value) }
    }

    override fun fieldsOf(name: String): List<String>? {
        val definition = interpreter.dataDefinitionByName(name) as? DataDefinition ?: return null
        val type = definition.type as? DataStructureType ?: return null
        // A structure made from a file (EXTNAME) also has a field with the name of the structure itself: not a subfield
        return definition.fields
            .filterNot { it.name.equals(definition.name, ignoreCase = true) }
            .map { if (type.isQualified) "${definition.name}.${it.name}" else it.name }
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
