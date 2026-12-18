/*
 * Copyright 2026 The Jariko Authors
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package com.smeup.rpgparser.evaluation

import com.smeup.rpgparser.AbstractTest
import org.junit.Test
import kotlin.test.assertEquals

/**
 * Each test runs a program whose output was verified on a real IBM i (jariko issue 937).
 */
open class Ibmi937Test : AbstractTest() {
    /**
     * LOOKUP with the HI or LO indicator, alone or with EQ, on ASCEND, DESCEND and ASCEND-with-duplicates arrays,
     * from index 1 and 3. Each line is name-I<index>-<HI><LO><EQ>.
     */
    @Test
    fun issue937LookupHiLoOnSequencedArrays() {
        assertEquals(
            listOf(
                "AHI5S1-I1-100",
                "AHI5S3-I3-100",
                "AHI20S1-I3-100",
                "AHI20S3-I3-100",
                "AHI25S1-I3-100",
                "AHI25S3-I3-100",
                "AHI55S1-I1-000",
                "AHI55S3-I1-000",
                "ALO5S1-I1-000",
                "ALO5S3-I1-000",
                "ALO20S1-I1-010",
                "ALO20S3-I1-000",
                "ALO25S1-I2-010",
                "ALO25S3-I1-000",
                "ALO55S1-I5-010",
                "ALO55S3-I5-010",
                "AHE5S1-I1-100",
                "AHE5S3-I3-100",
                "AHE20S1-I2-001",
                "AHE20S3-I3-100",
                "AHE25S1-I3-100",
                "AHE25S3-I3-100",
                "AHE55S1-I1-000",
                "AHE55S3-I1-000",
                "ALE5S1-I1-000",
                "ALE5S3-I1-000",
                "ALE20S1-I2-001",
                "ALE20S3-I1-000",
                "ALE25S1-I2-010",
                "ALE25S3-I1-000",
                "ALE55S1-I5-010",
                "ALE55S3-I5-010",
                "DHI5S1-I5-100",
                "DHI5S3-I5-100",
                "DHI20S1-I3-100",
                "DHI20S3-I3-100",
                "DHI25S1-I3-100",
                "DHI25S3-I3-100",
                "DHI55S1-I1-000",
                "DHI55S3-I1-000",
                "DLO5S1-I1-000",
                "DLO5S3-I1-000",
                "DLO20S1-I5-010",
                "DLO20S3-I5-010",
                "DLO25S1-I4-010",
                "DLO25S3-I4-010",
                "DLO55S1-I1-010",
                "DLO55S3-I3-010",
                "DHE5S1-I5-100",
                "DHE5S3-I5-100",
                "DHE20S1-I4-001",
                "DHE20S3-I4-001",
                "DHE25S1-I3-100",
                "DHE25S3-I3-100",
                "DHE55S1-I1-000",
                "DHE55S3-I1-000",
                "DLE5S1-I1-000",
                "DLE5S3-I1-000",
                "DLE20S1-I4-001",
                "DLE20S3-I4-001",
                "DLE25S1-I4-010",
                "DLE25S3-I4-010",
                "DLE55S1-I1-010",
                "DLE55S3-I3-010",
                "UHI20S1-I4-100",
                "UHI20S3-I4-100",
                "UHI25S1-I4-100",
                "UHI25S3-I4-100",
                "UHI30S1-I1-000",
                "UHI30S3-I1-000",
                "ULO20S1-I1-010",
                "ULO20S3-I1-000",
                "ULO25S1-I3-010",
                "ULO25S3-I3-010",
                "ULO30S1-I3-010",
                "ULO30S3-I3-010",
                "UHE20S1-I2-001",
                "UHE20S3-I3-001",
                "UHE25S1-I4-100",
                "UHE25S3-I4-100",
                "UHE30S1-I4-001",
                "UHE30S3-I4-001",
                "ULE20S1-I2-001",
                "ULE20S3-I3-001",
                "ULE25S1-I3-010",
                "ULE25S3-I3-010",
                "ULE30S1-I4-001",
                "ULE30S3-I4-001",
            ),
            "IBMI937".outputOf(),
        )
    }
}
