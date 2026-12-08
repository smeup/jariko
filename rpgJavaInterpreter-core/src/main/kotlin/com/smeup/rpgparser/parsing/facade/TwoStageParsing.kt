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

package com.smeup.rpgparser.parsing.facade

import com.smeup.rpgparser.RpgParser
import org.antlr.v4.runtime.BailErrorStrategy
import org.antlr.v4.runtime.atn.PredictionMode
import org.antlr.v4.runtime.misc.ParseCancellationException

/**
 * Parse the whole program in two stages, the usual ANTLR speed-up: first in SLL prediction mode, which avoids the
 * costly full-context predictions, stopping at the first syntax error; only if that fails, again with the parser's
 * own prediction mode and error handling (LL by default), which reports the errors as before. A program that SLL
 * parses without errors gets the parse tree LL would build.
 */
internal fun RpgParser.parseRootInTwoStages(): RpgParser.RContext {
    // Whatever the parser was configured with is put back for the second stage
    val listeners = errorListeners.toList()
    val previousPredictionMode = interpreter.predictionMode
    val previousErrorHandler = errorHandler
    removeErrorListeners()
    interpreter.predictionMode = PredictionMode.SLL
    errorHandler = BailErrorStrategy()
    val sllRoot =
        try {
            r()
        } catch (e: ParseCancellationException) {
            null
        } finally {
            listeners.forEach { addErrorListener(it) }
            interpreter.predictionMode = previousPredictionMode
            errorHandler = previousErrorHandler
        }
    if (sllRoot != null) return sllRoot
    // Back to the first token: the tokens are already buffered, the lexer does not run again
    reset()
    return r()
}
