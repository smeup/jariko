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
import kotlin.random.Random
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertTrue

/** [IndicatorMap] behaves as the HashMap that getIndicators returned before it, whatever is done to it. */
class IndicatorMapTest {
    /** Keys in the array of the map, and keys outside it (negative or above the highest indicator). */
    private fun randomKey(random: Random): IndicatorKey =
        when (random.nextInt(10)) {
            0 -> -random.nextInt(1, 5)
            1 -> 200 + random.nextInt(5)
            else -> random.nextInt(0, 129)
        }

    private fun randomValue(random: Random) = BooleanValue(random.nextBoolean())

    /** Each step applies the same random operation to both maps and checks that they answer the same. */
    @Test
    fun sameAsHashMap() {
        val random = Random(42)
        repeat(50) {
            val expected = HashMap<IndicatorKey, BooleanValue>()
            val actual = IndicatorMap()
            repeat(400) { step ->
                val key = randomKey(random)
                val value = randomValue(random)
                val result: (MutableMap<IndicatorKey, BooleanValue>) -> Any? =
                    when (random.nextInt(18)) {
                        0, 1, 2 -> { m -> m.put(key, value) }
                        3 -> { m -> m.remove(key) }
                        4 -> { m -> m.remove(key, value) }
                        5 -> { m -> m.putIfAbsent(key, value) }
                        6 -> { m -> m.replace(key, value) }
                        7 -> { m -> m.replace(key, BooleanValue.TRUE, value) }
                        8 -> { m -> m.computeIfAbsent(key) { value } }
                        9 -> { m -> m.computeIfPresent(key) { _, v -> if (v.value) null else value } }
                        10 -> { m -> m.compute(key) { _, v -> if (v == null) value else null } }
                        11 -> { m -> m.merge(key, value) { a, b -> if (a == b) null else b } }
                        12 -> { m -> m.getOrDefault(key, BooleanValue.TRUE) }
                        13 -> { m -> m.entries.removeIf { it.key == key } }
                        14 -> { m -> m.keys.remove(key) }
                        15 -> { m -> m.values.removeIf { it == value } }
                        16 -> { m -> m.entries.firstOrNull { it.key == key }?.setValue(value) }
                        else -> { m -> if (step % 97 == 0) m.clear() else m.putAll(mapOf(key to value)) }
                    }
                assertEquals(result(expected), result(actual), "step $step on key $key")
                assertSame(expected, actual)
            }
        }
    }

    private fun assertSame(
        expected: Map<IndicatorKey, BooleanValue>,
        actual: IndicatorMap,
    ) {
        assertEquals(expected, actual)
        assertEquals(actual, expected)
        assertEquals(expected.hashCode(), actual.hashCode())
        assertEquals(expected.size, actual.size)
        assertEquals(expected.keys, actual.keys)
        assertEquals(expected.values.sortedBy { it.value }, actual.values.sortedBy { it.value })
        for (key in -5..205) {
            assertEquals(expected[key], actual[key])
            assertEquals(expected[key] ?: BooleanValue.FALSE, actual.valueOf(key))
            assertEquals(expected.containsKey(key), actual.containsKey(key))
        }
        val visited = HashMap<IndicatorKey, BooleanValue>()
        actual.forEach { (k, v) -> visited[k] = v }
        assertEquals(expected, visited)
    }

    /** A clone is an independent map with the same content. */
    @Test
    fun cloneIsIndependent() {
        val map =
            IndicatorMap().apply {
                put(1, BooleanValue.TRUE)
                put(128, BooleanValue.FALSE)
                put(500, BooleanValue.TRUE)
            }

        @Suppress("UNCHECKED_CAST")
        val clone = map.clone() as HashMap<IndicatorKey, BooleanValue>
        assertEquals(map, clone)
        map.remove(1)
        map.remove(500)
        assertTrue(clone.containsKey(1) && clone.containsKey(500))
    }
}
