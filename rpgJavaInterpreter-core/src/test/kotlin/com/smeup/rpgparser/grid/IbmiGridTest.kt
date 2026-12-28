package com.smeup.rpgparser.grid

import com.smeup.rpgparser.execution.getProgram
import com.smeup.rpgparser.interpreter.FeatureFlag
import com.smeup.rpgparser.interpreter.RpgProgram
import com.smeup.rpgparser.jvminterop.JavaSystemInterface
import com.smeup.rpgparser.parsing.ast.Api
import com.smeup.rpgparser.parsing.ast.ApiDescriptor
import com.smeup.rpgparser.parsing.ast.ApiId
import com.smeup.rpgparser.parsing.facade.Copy
import com.smeup.rpgparser.parsing.facade.CopyId
import com.smeup.rpgparser.rpginterop.RpgProgramFinder
import org.junit.Test
import java.io.OutputStream
import java.io.PrintStream
import kotlin.test.assertEquals
import kotlin.test.assertTrue
import kotlin.test.fail

/**
 * Runs the cases of `src/test/resources/grid` and compares them with the result they gave on a real IBM i.
 * What to do when it fails is in the README.md of that folder.
 */
class IbmiGridTest {
    @Test(timeout = TIMEOUT)
    fun movel() = check("movel")

    @Test(timeout = TIMEOUT)
    fun move() = check("move")

    @Test(timeout = TIMEOUT)
    fun assignments() = check("assignments")

    @Test(timeout = TIMEOUT)
    fun comparisons() = check("comparisons")

    @Test(timeout = TIMEOUT)
    fun lookup() = check("lookup")

    @Test(timeout = TIMEOUT)
    fun arithmetic() = check("arithmetic")

    @Test(timeout = TIMEOUT)
    fun builtIns() = check("built-ins")

    @Test(timeout = TIMEOUT)
    fun editCodes() = check("edit-codes")

    @Test(timeout = TIMEOUT)
    fun strings() = check("strings")

    @Test(timeout = TIMEOUT)
    fun dataStructures() = check("data-structures")

    @Test(timeout = TIMEOUT)
    fun mixed() = check("mixed")

    @Test
    fun knownDifferencesAreCasesOfTheGrid() {
        val names = AREAS.flatMap { readCases(it) }.map { it.name }
        assertEquals(names.distinct(), names, "Duplicated cases")
        assertEquals(emptySet(), knownDifferences.keys - names.toSet(), "Known differences without a case")
    }

    private fun check(area: String) {
        val compareWrongValue = !FeatureFlag.NativeRuntimeFlag.isOn()
        val problems =
            readCases(area).mapNotNull { case ->
                val actual = run(case)
                val known = knownDifferences[case.name]
                val problem =
                    when {
                        actual == case.ibmi && known == null -> null
                        actual == case.ibmi -> "FIXED: remove it from known-differences.tsv (issue: ${known!!.issue})"
                        known == null -> "REGRESSION: it was equal to IBM i"
                        compareWrongValue && actual != known.jariko ->
                            "CHANGED: known-differences.tsv says ${known.jariko} (issue: ${known.issue})"
                        else -> null
                    }
                problem?.let { "${case.name} ${case.description}\n    $it\n    IBM i:  ${case.ibmi}\n    jariko: $actual" }
            }
        if (problems.isNotEmpty()) {
            fail("${problems.size} cases to look at in grid/cases/$area.txt, see grid/README.md\n" + problems.joinToString("\n"))
        }
    }

    /** The value displayed by the case, or `CRASH <exception>` with the type of the root cause. */
    private fun run(case: GridCase): String {
        val displayed = mutableListOf<String>()
        val systemInterface = JavaSystemInterface(PrintStream(OutputStream.nullOutputStream()))
        systemInterface.onDisplay = { message, _ -> displayed.add(message.trim()) }
        val error =
            try {
                getProgram(case.name, systemInterface, listOf(GridProgramFinder(case))).singleCall(emptyList<String>())
                null
            } catch (e: Throwable) {
                generateSequence(e) { it.cause }.last()
            }
        val value = displayed.lastOrNull { it.startsWith("${case.name} [") }?.removePrefix(case.name)?.trim()
        return value ?: error?.let { "CRASH ${it.javaClass.simpleName}" } ?: "NO OUTPUT"
    }

    private class GridCase(
        val name: String,
        val description: String,
        val ibmi: String,
        code: List<String>,
    ) {
        private val declarations = code.takeWhile { it.getOrNull(5) == 'D' }
        private val calculations = code.drop(declarations.size)

        val source =
            (
                listOf(sharedDeclarations) + declarations + "     C                   MONITOR" + calculations +
                    "     C                   ON-ERROR" +
                    "     C                   EVAL      M = '$name [*ERROR]'" +
                    "     C                   ENDMON" +
                    "     C     M             DSPLY" +
                    "     C                   SETON                                        LR"
            ).joinToString("\n", postfix = "\n")
    }

    private class KnownDifference(
        val issue: String,
        val jariko: String,
    )

    private class GridProgramFinder(
        private val case: GridCase,
    ) : RpgProgramFinder {
        override fun findRpgProgram(nameOrSource: String): RpgProgram? {
            val source =
                when (nameOrSource) {
                    case.name -> case.source
                    CALLED_PROGRAM -> resource("$CALLED_PROGRAM.rpgle")
                    else -> return null
                }
            return RpgProgram.fromInputStream(source.byteInputStream(), nameOrSource)
        }

        override fun findCopy(copyId: CopyId): Copy? = null

        override fun findApiDescriptor(apiId: ApiId): ApiDescriptor? = null

        override fun findApi(apiId: ApiId): Api? = null
    }

    private companion object {
        const val TIMEOUT = 300_000L
        const val CALLED_PROGRAM = "GRIGLIAPRM"
        const val IBMI = "ibmi: "

        val AREAS =
            listOf(
                "movel",
                "move",
                "assignments",
                "comparisons",
                "lookup",
                "arithmetic",
                "built-ins",
                "edit-codes",
                "strings",
                "data-structures",
                "mixed",
            )

        val sharedDeclarations by lazy { resource("declarations.rpgle").trimEnd() }

        val knownDifferences by lazy {
            resource("known-differences.tsv").lines().drop(1).filter { it.isNotBlank() }.associate { line ->
                val (name, issue, jariko) = line.split('\t')
                name to KnownDifference(issue, jariko)
            }
        }

        fun resource(name: String): String =
            IbmiGridTest::class.java
                .getResourceAsStream("/grid/$name")!!
                .use { it.readBytes().toString(Charsets.UTF_8) }
                .replace("\r\n", "\n")

        fun readCases(area: String): List<GridCase> =
            "\n${resource("cases/$area.txt")}".split("\n== ").drop(1).map { block ->
                val lines = block.trimEnd().lines()
                val name = lines[0].substringBefore(' ')
                val ibmi = lines.getOrElse(1) { "" }
                assertTrue(ibmi.startsWith("$IBMI["), "$name has no IBM i result")
                GridCase(name, lines[0].substringAfter(' '), ibmi.removePrefix(IBMI).trimEnd(), lines.drop(2))
            }
    }
}
