package com.smeup.rpgparser.db

import com.smeup.rpgparser.db.utilities.executePostgres
import com.smeup.rpgparser.db.utilities.isPostgresAvailable
import com.smeup.rpgparser.db.utilities.outputOfDBPgmPostgres
import com.smeup.rpgparser.interpreter.sql.quoteIdentifiers
import org.junit.Assume.assumeTrue
import org.junit.Before

/**
 * Embedded SQL on a real PostgreSQL. Skipped when no PostgreSQL is reachable, like the other Postgres tests.
 */
class EmbeddedSqlPostgresTest : EmbeddedSqlTestBase() {
    override val tableNotFoundState = "42P01"
    override val syntaxErrorState = "42601"

    @Before
    fun requirePostgres() = assumeTrue(isPostgresAvailable())

    override fun run(
        program: String,
        vararg initialSql: String,
    ): List<String> =
        outputOfDBPgmPostgres(
            programName = program,
            metadata = emptyList(),
            initialSQL = initialSql.map { quotedInitialSql(it) },
            configuration = configuration(),
        )

    override fun dropTables(vararg tables: String) = executePostgres(tables.map { "DROP TABLE IF EXISTS \"$it\"" })

    /**
     * Tables and columns are created quoted and in upper case, as Reload does on PostgreSQL: the embedded SQL quotes in upper
     * case the identifiers of the statements, as DB2 would resolve them.
     */
    private fun quotedInitialSql(sql: String): String {
        val match = Regex("^CREATE TABLE (\\w+) \\((.*)\\)$").find(sql.trim()) ?: return quoteIdentifiers(sql)
        val columns = mutableListOf<String>()
        var depth = 0
        var start = 0
        val body = match.groupValues[2]
        body.forEachIndexed { i, c ->
            when {
                c == '(' -> depth++
                c == ')' -> depth--
                c == ',' && depth == 0 -> {
                    columns.add(body.substring(start, i))
                    start = i + 1
                }
            }
        }
        columns.add(body.substring(start))
        val quoted =
            columns.joinToString(", ") { column ->
                val definition = column.trim()
                if (definition.startsWith("\"")) {
                    definition
                } else {
                    "\"" + definition.substringBefore(' ') + "\"" + definition.substring(definition.indexOf(' '))
                }
            }
        return "CREATE TABLE \"${match.groupValues[1]}\" ($quoted)"
    }
}
