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
 *
 */

package com.smeup.rpgparser.interpreter

import com.smeup.rpgparser.parsing.parsetreetoast.RpgType
import com.smeup.rpgparser.utils.EBCDICComparator

private val STORED_IN_BINARY = listOf(RpgType.INTEGER.rpgType, RpgType.UNSIGNED.rpgType, RpgType.BINARY.rpgType)

/**
 * The charset should be sort of system setting
 * Cp037    EBCDIC US
 * Cp0280   EBCDIC ITALIAN
 * See: https://www.ibm.com/support/knowledgecenter/SSLTBW_2.1.0/com.ibm.zos.v2r1.idad400/ccsids.htm
 */
fun sortA(
    value: Value,
    arrayType: ArrayType,
) {
    val ascend: Boolean = arrayType.ascend == null || arrayType.ascend == true

    when (value) {
        is ConcreteArrayValue -> {
            if (ascend) {
                value.elements.sort()
            } else {
                value.elements.sortByDescending { it }
            }
        }

        is ProjectedArrayValue -> {
            require(value.field.type is ArrayType)

            // SORTA of a subfield overlaid on a group array moves the whole element of the group: find the
            // outermost array the subfield is overlaid on
            val group =
                generateSequence(value.field.overlayingOn as? FieldDefinition) { it.overlayingOn as? FieldDefinition }
                    .lastOrNull { it.type is ArrayType }
            // the position of the subfield in the group element; the value may start after the first element (%SUBARR)
            val keyStart = group?.let { (value.field.startOffset - it.startOffset) % value.step } ?: 0
            val base = value.startOffset - keyStart
            val keyEnd = keyStart + value.field.elementSize()
            val elements: List<String> =
                value.container.value
                    .substring(base, base + value.arrayLength * value.step)
                    .chunked(value.step)

            val descend: Boolean =
                if (value.field.overlayingOn == null) {
                    value.field.descend
                } else {
                    (value.field.overlayingOn as FieldDefinition).descend
                }
            // sort using EBCDICComparator
            val elementType = (value.field.type as ArrayType).element
            val comparator: Comparator<String> =
                if (elementType is NumberType && elementType.rpgType in STORED_IN_BINARY) {
                    // the bytes of an integer, unsigned or binary element do not sort as its value
                    val byValue = compareBy<String> { coerce(StringValue(it), elementType).asDecimal().value }
                    if (descend) byValue.reversed() else byValue
                } else {
                    EBCDICComparator(descend)
                }

            val sorted = elements.sortedWith(compareBy(comparator) { it.substring(keyStart, keyEnd) })
            value.container.value.replace(base, base + value.arrayLength * value.step, sorted.joinToString(""))
        }
    }
}
