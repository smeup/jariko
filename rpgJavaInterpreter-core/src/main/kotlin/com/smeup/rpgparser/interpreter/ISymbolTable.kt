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

package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.execution.MainExecutionContext
import java.math.BigDecimal

/** The attribute key of the static symbol table of each procedure: built once, it is needed at every call. */
private val staticSymbolTableKeys = java.util.concurrent.ConcurrentHashMap<String, String>()

/** [staticStorageName] by program and procedure: it is read at every access to a static variable, so nothing is built. */
private val staticStorageNames =
    java.util.concurrent.ConcurrentHashMap<String, java.util.concurrent.ConcurrentHashMap<String, String>>()

/**
 * The name of the static storage of [procedureName]: it belongs to the program that declares the procedure, which is
 * the one on top of the program stack (a procedure call does not push on it).
 */
internal fun staticStorageName(procedureName: String): String {
    val stack = MainExecutionContext.getProgramStack()
    if (stack.isEmpty()) return procedureName
    val program = stack.peek().name
    val names = staticStorageNames[program] ?: staticStorageNames.computeIfAbsent(program) { java.util.concurrent.ConcurrentHashMap() }
    return names[procedureName] ?: names.computeIfAbsent(procedureName) { "$program.$it" }
}

interface ISymbolTable {
    var parentSymbolTable: ISymbolTable?

    /**
     * Get the program symbol table, which is the one without parentSymbolTable
     * */
    val programSymbolTable: ISymbolTable
        get() {
            return if (parentSymbolTable == null) {
                this
            } else {
                var currentParent = parentSymbolTable
                var rootSymbolTable = this
                while (currentParent != null) {
                    rootSymbolTable = currentParent
                    currentParent = currentParent.parentSymbolTable
                }
                rootSymbolTable
            }
        }

    /**
     * Get the static symbol table for a procedure
     * @param procedureName the name of the procedure
     * @return the static symbol table for a procedure
     */
    fun getStaticSymbolTable(procedureName: String): ISymbolTable =
        MainExecutionContext.getAttributes().computeIfAbsent(
            staticSymbolTableKeys.computeIfAbsent(staticStorageName(procedureName)) { "ISymbolTable.staticSymbolTable.${it.uppercase()}" },
        ) {
            SymbolTable()
        } as SymbolTable

    /**
     * @return true if SymbolTable contains a variable named dataName
     * */
    operator fun contains(dataName: String): Boolean

    /**
     * @return true if SymbolTable contains the datadefinition
     * */
    operator fun contains(data: AbstractDataDefinition): Boolean

    /**
     * @return value associated to data
     * */
    operator fun get(data: AbstractDataDefinition): Value

    /**
     * @return value associated to variable named dataName
     * */
    operator fun get(dataName: String): Value

    /**
     * @return if exists a datadefinition by variable name
     * */
    fun dataDefinitionByName(dataName: String): AbstractDataDefinition?

    /**
     * Set a value for data.
     * @return old value if presents
     * */
    operator fun set(
        data: AbstractDataDefinition,
        value: Value,
    ): Value?

    /**
     * @return All symbol table values
     * */
    fun getValues(): Map<AbstractDataDefinition, Value>

    /**
     * Clear symbol table.
     * */
    fun clear()

    /**
     * @return if is empty
     * */
    fun isEmpty(): Boolean
}

fun Value.forType(type: Type): Value {
    if (type is StringType && this is StringValue) {
        if (type.varying) {
            // this.trimEnd()
        } else {
            if (this.value.length < type.length) this.pad(type.length)
        }
    }

    if (type is NumberType && this is IntValue) {
        return if (type.decimalDigits == 0) {
            this
        } else {
            val dec = BigDecimal(this.value)
            DecimalValue(dec.setScale(type.decimalDigits))
        }
    }

    return this
}
