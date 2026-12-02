package com.smeup.rpgparser.db

import com.smeup.rpgparser.db.utilities.executePostgres
import com.smeup.rpgparser.db.utilities.isPostgresAvailable
import com.smeup.rpgparser.db.utilities.outputOfDBPgmPostgres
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
            initialSQL = initialSql.toList(),
            configuration = configuration(),
        )

    override fun dropTables(vararg tables: String) = executePostgres(tables.map { "DROP TABLE IF EXISTS $it" })
}
