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

package com.smeup.rpgparser.contract

import org.junit.Test
import java.lang.reflect.Constructor
import java.lang.reflect.Method
import java.lang.reflect.Modifier
import kotlin.test.fail

/**
 * Contract with the projects that use jariko (jardis, kokos-sdk-java-rpgle): every class, method, constructor and
 * field of jariko their compiled code references must still exist with the same JVM signature, and the jariko
 * interfaces they implement must not get abstract methods they do not implement.
 *
 * `contract/client-api.txt` lists that API. It is extracted from the clients' bytecode by
 * `scripts/extract-client-api.py` (see the header of that file); update it when the clients change, never to make a
 * jariko change pass.
 */
class ClientApiContractTest {
    @Test
    fun clientApiIsAvailable() {
        val problems =
            javaClass
                .getResource("/contract/client-api.txt")!!
                .readText()
                .lines()
                .filter { it.isNotBlank() && !it.startsWith("#") }
                .mapNotNull { line -> check(line.substringBefore("  #").trim())?.let { "$it  <- $line" } }
        if (problems.isNotEmpty()) {
            fail("${problems.size} client API entries are broken:\n" + problems.joinToString("\n"))
        }
    }

    /** Null when [entry] holds, otherwise what is wrong. */
    private fun check(entry: String): String? {
        val parts = entry.split(" ")
        val owner = load(parts[1]) ?: return "class not found"
        return when (parts[0]) {
            "class" -> null
            "field" -> if (fieldIn(owner, parts[2])) null else "field not found"
            "method" -> checkMethod(owner, parts[2], parts[3])
            "implements" ->
                checkImplemented(
                    owner,
                    parts
                        .getOrElse(2) { "" }
                        .split(",")
                        .filter { it.isNotEmpty() }
                        .toSet(),
                )
            else -> "unknown entry kind"
        }
    }

    private fun checkMethod(
        owner: Class<*>,
        name: String,
        descriptor: String,
    ): String? {
        if (name == "<init>") {
            return if (owner.declaredConstructors.any { descriptorOf(it) == descriptor && !Modifier.isPrivate(it.modifiers) }) {
                null
            } else {
                "constructor not found"
            }
        }
        return if (methodsOf(owner).any { it.name == name && descriptorOf(it) == descriptor && !Modifier.isPrivate(it.modifiers) }) {
            null
        } else {
            "method not found"
        }
    }

    /**
     * A client class implements or extends [type], declaring [implemented]: every abstract method of [type] must be
     * one of them, and every method it overrides must still be overridable.
     */
    private fun checkImplemented(
        type: Class<*>,
        implemented: Set<String>,
    ): String? {
        if (Modifier.isFinal(type.modifiers)) return "type is final"
        // An abstract method of an interface may be implemented by a class of the hierarchy
        val concrete =
            methodsOf(type)
                .filter { !Modifier.isAbstract(it.modifiers) }
                .map { it.name + descriptorOf(it) }
                .toSet()
        val missing =
            methodsOf(type)
                .filter { Modifier.isAbstract(it.modifiers) }
                .map { it.name + descriptorOf(it) }
                .filter { it !in implemented && it !in concrete }
                .distinct()
        if (missing.isNotEmpty()) return "abstract methods the client does not implement: $missing"
        val notOverridable =
            methodsOf(type)
                .filter { (it.name + descriptorOf(it)) in implemented && Modifier.isFinal(it.modifiers) }
                .map { it.name }
        return if (notOverridable.isEmpty()) null else "methods the client overrides are final: $notOverridable"
    }

    private fun load(name: String): Class<*>? =
        try {
            Class.forName(name, false, javaClass.classLoader)
        } catch (e: ClassNotFoundException) {
            null
        }

    /** The methods of [type] and of all its supertypes. */
    private fun methodsOf(type: Class<*>): List<Method> =
        generateSequence(listOf(type)) { level -> level.flatMap { listOfNotNull(it.superclass) + it.interfaces }.ifEmpty { null } }
            .flatten()
            .distinct()
            .flatMap { it.declaredMethods.toList() }
            .toList()

    private fun fieldIn(
        type: Class<*>,
        name: String,
    ): Boolean =
        generateSequence(type) { it.superclass }.any { c -> c.declaredFields.any { it.name == name } } ||
            type.interfaces.any { i -> i.fields.any { it.name == name } }

    private fun descriptorOf(method: Method) =
        method.parameterTypes.joinToString("", "(", ")") { descriptorOf(it) } + descriptorOf(method.returnType)

    private fun descriptorOf(constructor: Constructor<*>) = constructor.parameterTypes.joinToString("", "(", ")V") { descriptorOf(it) }

    private fun descriptorOf(type: Class<*>): String =
        when {
            type.isArray -> "[" + descriptorOf(type.componentType)
            type == Void.TYPE -> "V"
            type == java.lang.Boolean.TYPE -> "Z"
            type == java.lang.Byte.TYPE -> "B"
            type == java.lang.Character.TYPE -> "C"
            type == java.lang.Short.TYPE -> "S"
            type == Integer.TYPE -> "I"
            type == java.lang.Long.TYPE -> "J"
            type == java.lang.Float.TYPE -> "F"
            type == java.lang.Double.TYPE -> "D"
            else -> "L" + type.name.replace('.', '/') + ";"
        }
}
