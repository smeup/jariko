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

import com.smeup.rpgparser.parsing.ast.IndicatorKey
import com.smeup.rpgparser.parsing.ast.IndicatorType
import java.util.function.BiConsumer
import java.util.function.BiFunction
import java.util.function.Function

/**
 * [value] as declared by HashMap.computeIfAbsent, which returns null (and stores nothing) when the function gives
 * null: an unchecked cast lets the null through.
 */
@Suppress("UNCHECKED_CAST")
private fun <T> nullable(value: Any?): T = value as T

/** One more than the highest key of [IndicatorType]: the keys below it are kept in an array. */
private val ARRAY_SIZE = IndicatorType.entries.maxOf { it.range.last } + 1

/**
 * The indicators of a program. It is the HashMap that [InterpreterCore.getIndicators] has always returned, but the
 * indicators are kept in an array indexed by their key, so that reading one, as every statement with conditioning
 * indicators does, is an array read instead of a hash lookup. Keys outside the range of [IndicatorType] are kept in
 * an ordinary map.
 *
 * Every method of HashMap is overridden: the storage inherited from HashMap is never used. Iteration follows the
 * order of the keys (a HashMap promises no order).
 */
class IndicatorMap() : HashMap<IndicatorKey, BooleanValue>() {
    constructor(from: Map<out IndicatorKey, BooleanValue>) : this() {
        putAll(from)
    }

    /** The value of each key below [ARRAY_SIZE], null when the key is absent. */
    private val slots = arrayOfNulls<BooleanValue>(ARRAY_SIZE)

    /** How many keys [slots] holds. */
    private var count = 0

    /** The keys outside the range of [slots], created when the first one comes. */
    private var others: HashMap<IndicatorKey, BooleanValue>? = null

    private fun inRange(key: IndicatorKey) = key >= 0 && key < slots.size

    /** The value of the indicator [key], off when it was never set: what the interpreter reads for each indicator. */
    fun valueOf(key: IndicatorKey): BooleanValue =
        if (inRange(key)) slots[key] ?: BooleanValue.FALSE else others?.get(key) ?: BooleanValue.FALSE

    override val size: Int
        get() = count + (others?.size ?: 0)

    override fun isEmpty(): Boolean = size == 0

    override fun get(key: IndicatorKey): BooleanValue? = if (inRange(key)) slots[key] else others?.get(key)

    override fun getOrDefault(
        key: IndicatorKey,
        defaultValue: BooleanValue,
    ): BooleanValue = get(key) ?: defaultValue

    override fun containsKey(key: IndicatorKey): Boolean = get(key) != null

    override fun containsValue(value: BooleanValue): Boolean = slots.any { it == value } || others?.containsValue(value) == true

    override fun put(
        key: IndicatorKey,
        value: BooleanValue,
    ): BooleanValue? {
        if (!inRange(key)) return (others ?: HashMap<IndicatorKey, BooleanValue>().also { others = it }).put(key, value)
        val old = slots[key]
        if (old == null) count++
        slots[key] = value
        return old
    }

    override fun putAll(from: Map<out IndicatorKey, BooleanValue>) {
        for ((key, value) in from) put(key, value)
    }

    override fun remove(key: IndicatorKey): BooleanValue? {
        if (!inRange(key)) return others?.remove(key)
        val old = slots[key]
        if (old != null) {
            count--
            slots[key] = null
        }
        return old
    }

    override fun remove(
        key: IndicatorKey,
        value: BooleanValue,
    ): Boolean {
        if (get(key) != value) return false
        remove(key)
        return true
    }

    override fun clear() {
        slots.fill(null)
        count = 0
        others = null
    }

    override fun putIfAbsent(
        key: IndicatorKey,
        value: BooleanValue,
    ): BooleanValue? =
        get(key) ?: run {
            put(key, value)
            null
        }

    override fun replace(
        key: IndicatorKey,
        value: BooleanValue,
    ): BooleanValue? = if (containsKey(key)) put(key, value) else null

    override fun replace(
        key: IndicatorKey,
        oldValue: BooleanValue,
        newValue: BooleanValue,
    ): Boolean {
        if (get(key) != oldValue) return false
        put(key, newValue)
        return true
    }

    override fun computeIfAbsent(
        key: IndicatorKey,
        mappingFunction: Function<in IndicatorKey, out BooleanValue>,
    ): BooleanValue = nullable(get(key) ?: mappingFunction.apply(key)?.also { put(key, it) })

    override fun computeIfPresent(
        key: IndicatorKey,
        remappingFunction: BiFunction<in IndicatorKey, in BooleanValue, out BooleanValue?>,
    ): BooleanValue? {
        val old = get(key) ?: return null
        return store(key, remappingFunction.apply(key, old))
    }

    override fun compute(
        key: IndicatorKey,
        remappingFunction: BiFunction<in IndicatorKey, in BooleanValue?, out BooleanValue?>,
    ): BooleanValue? = store(key, remappingFunction.apply(key, get(key)))

    override fun merge(
        key: IndicatorKey,
        value: BooleanValue,
        remappingFunction: BiFunction<in BooleanValue, in BooleanValue, out BooleanValue?>,
    ): BooleanValue? {
        val old = get(key) ?: return value.also { put(key, it) }
        return store(key, remappingFunction.apply(old, value))
    }

    /** Puts [value], or removes [key] when it is null, as the compute and merge methods of a map do. */
    private fun store(
        key: IndicatorKey,
        value: BooleanValue?,
    ): BooleanValue? {
        if (value == null) remove(key) else put(key, value)
        return value
    }

    override fun forEach(action: BiConsumer<in IndicatorKey, in BooleanValue>) {
        for (key in slots.indices) slots[key]?.let { action.accept(key, it) }
        others?.forEach(action)
    }

    override fun replaceAll(function: BiFunction<in IndicatorKey, in BooleanValue, out BooleanValue>) {
        for (key in slots.indices) slots[key]?.let { slots[key] = function.apply(key, it) }
        others?.replaceAll(function)
    }

    override fun clone(): Any = IndicatorMap(this)

    /** The keys in order: the array first, then the other keys. */
    private fun keyIterator(): MutableIterator<IndicatorKey> =
        object : MutableIterator<IndicatorKey> {
            private var next = advance(0)
            private var last: IndicatorKey? = null
            private val rest = others?.keys?.toList()?.iterator()

            private fun advance(from: Int): Int {
                var i = from
                while (i < slots.size && slots[i] == null) i++
                return i
            }

            override fun hasNext(): Boolean = next < slots.size || rest?.hasNext() == true

            override fun next(): IndicatorKey {
                val key =
                    if (next < slots.size) {
                        next.also { next = advance(it + 1) }
                    } else {
                        rest?.takeIf { it.hasNext() }?.next() ?: throw NoSuchElementException()
                    }
                last = key
                return key
            }

            override fun remove() {
                this@IndicatorMap.remove(last ?: throw IllegalStateException())
                last = null
            }
        }

    /** An entry that reads and writes the map, as the entries of a HashMap do. */
    private inner class Entry(
        override val key: IndicatorKey,
    ) : MutableMap.MutableEntry<IndicatorKey, BooleanValue> {
        override val value: BooleanValue
            get() = get(key) ?: throw IllegalStateException("Indicator $key was removed")

        override fun setValue(newValue: BooleanValue): BooleanValue = put(key, newValue)!!

        override fun equals(other: Any?): Boolean = other is Map.Entry<*, *> && other.key == key && other.value == get(key)

        override fun hashCode(): Int = key.hashCode() xor (get(key)?.hashCode() ?: 0)

        override fun toString(): String = "$key=${get(key)}"
    }

    override val keys: MutableSet<IndicatorKey>
        get() =
            object : AbstractMutableSet<IndicatorKey>() {
                override val size: Int get() = this@IndicatorMap.size

                override fun iterator() = keyIterator()

                override fun contains(element: IndicatorKey) = containsKey(element)

                override fun remove(element: IndicatorKey) = this@IndicatorMap.remove(element) != null

                override fun clear() = this@IndicatorMap.clear()

                override fun add(element: IndicatorKey): Boolean = throw UnsupportedOperationException()
            }

    override val entries: MutableSet<MutableMap.MutableEntry<IndicatorKey, BooleanValue>>
        get() =
            object : AbstractMutableSet<MutableMap.MutableEntry<IndicatorKey, BooleanValue>>() {
                override val size: Int get() = this@IndicatorMap.size

                override fun iterator(): MutableIterator<MutableMap.MutableEntry<IndicatorKey, BooleanValue>> {
                    val keys = keyIterator()
                    return object : MutableIterator<MutableMap.MutableEntry<IndicatorKey, BooleanValue>> {
                        override fun hasNext() = keys.hasNext()

                        override fun next(): MutableMap.MutableEntry<IndicatorKey, BooleanValue> = Entry(keys.next())

                        override fun remove() = keys.remove()
                    }
                }

                override fun clear() = this@IndicatorMap.clear()

                override fun add(element: MutableMap.MutableEntry<IndicatorKey, BooleanValue>): Boolean =
                    throw UnsupportedOperationException()
            }

    override val values: MutableCollection<BooleanValue>
        get() =
            object : AbstractMutableCollection<BooleanValue>() {
                override val size: Int get() = this@IndicatorMap.size

                override fun iterator(): MutableIterator<BooleanValue> {
                    val keys = keyIterator()
                    return object : MutableIterator<BooleanValue> {
                        override fun hasNext() = keys.hasNext()

                        override fun next(): BooleanValue = get(keys.next())!!

                        override fun remove() = keys.remove()
                    }
                }

                override fun clear() = this@IndicatorMap.clear()

                override fun add(element: BooleanValue): Boolean = throw UnsupportedOperationException()
            }
}
