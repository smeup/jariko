package com.smeup.rpgparser.interpreter.serialization

import com.smeup.rpgparser.parsing.ast.CompilationUnit
import com.smeup.rpgparser.parsing.ast.SourceProgram
import com.smeup.rpgparser.parsing.ast.Statement
import com.smeup.rpgparser.parsing.ast.encodeToByteArray
import com.smeup.rpgparser.parsing.facade.RpgParserFacade
import com.strumenta.kolasu.model.collectByType
import kotlin.test.Test
import kotlin.test.assertSame
import kotlin.test.assertTrue

/** A program loaded from its compiled form must have the same parent links as the parsed one. */
class CompiledProgramParentsTest {
    private val source =
        """
     D                 DS
     D ARR                           15    DIM(3)
     D  ARR_A                         5    OVERLAY(ARR:1)
     C                   CALLP     TST()
     C                   SETON                                        LR
     PTST              B
     D TST             PI
     D                 DS
     D FLD                            5
     C                   EVAL      FLD = 'A'
     PTST              E
"""

    @Test
    fun parentsAreRestoredWhenTheCompiledProgramIsLoaded() {
        val compiled = RpgParserFacade().parseAndProduceAst(source.byteInputStream()).encodeToByteArray()
        val loaded = RpgParserFacade().parseAndProduceAst(compiled.inputStream(), SourceProgram.BINARY)

        val units = listOf(loaded) + loaded.procedures!!
        units.forEach { unit ->
            assertTrue(unit.dataDefinitions.any { it.fields.isNotEmpty() })
            unit.dataDefinitions.forEach { ds -> ds.fields.forEach { assertSame(ds, it.parent, it.name) } }
            val statements = unit.collectByType(Statement::class.java)
            assertTrue(statements.isNotEmpty())
            statements.forEach { assertSame(unit, it.containingUnit(), it.toString()) }
        }
    }

    private fun Statement.containingUnit() = generateSequence(parent) { it.parent }.filterIsInstance<CompilationUnit>().firstOrNull()
}
