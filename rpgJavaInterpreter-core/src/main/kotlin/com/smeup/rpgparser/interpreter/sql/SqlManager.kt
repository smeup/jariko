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

package com.smeup.rpgparser.interpreter.sql

import com.smeup.dbnative.ConnectionConfig
import com.smeup.dbnative.ConnectionProvider
import com.smeup.dbnative.findConnectionConfigFor
import com.smeup.dbnative.sql.SQLDBMManager
import com.smeup.rpgparser.execution.MainExecutionContext
import com.smeup.rpgparser.execution.ReloadConfig
import com.smeup.rpgparser.interpreter.BlanksValue
import com.smeup.rpgparser.interpreter.BooleanValue
import com.smeup.rpgparser.interpreter.DecimalValue
import com.smeup.rpgparser.interpreter.IntValue
import com.smeup.rpgparser.interpreter.NumberType
import com.smeup.rpgparser.interpreter.StringValue
import com.smeup.rpgparser.interpreter.Type
import com.smeup.rpgparser.interpreter.Value
import java.math.BigDecimal
import java.sql.Connection
import java.sql.PreparedStatement
import java.sql.ResultSet
import java.sql.SQLException
import java.sql.SQLFeatureNotSupportedException
import java.sql.Types

/**
 * Access of the program to its host variables, as seen by the SQL layer.
 */
internal interface HostVariables {
    /** @return the value of the variable, or null if it does not exist */
    fun get(name: String): Value?

    /** @return the type of the variable, or null if it does not exist */
    fun typeOf(name: String): Type?

    /** Assigns the variable; ignored if it does not exist */
    fun set(
        name: String,
        value: Value,
    )

    /**
     * The names of the subfields, in declaration order, if [name] is a data structure: the names usable with
     * [get], [set] and [typeOf]. Null if the variable is not a data structure.
     */
    fun fieldsOf(name: String): List<String>? = null
}

/** Columns Reload adds to the tables: they are not part of the record a program sees. */
private val HIDDEN_COLUMNS = setOf("__RNN", "__SID", "__TSTAMP")

private class HostVariableException(
    message: String,
) : RuntimeException(message)

/**
 * Executes the embedded SQL of the programs run in one [MainExecutionContext], through the connections
 * configured in the Reload configuration.
 *
 * The connection of a statement is resolved like Reload does for a file: by the name of the first table the statement
 * names (see [firstTableName]), so the per-file entries of the connection configuration, and its `*` entry, work.
 * Only JDBC connections (`SQLDBMManager`) are supported.
 */
internal class SqlManager(
    private val reloadConfig: ReloadConfig,
) : AutoCloseable {
    /** Managers created here, which are closed here. A manager of an active Reload scope belongs to the embedder. */
    private val ownedManagers = mutableMapOf<ConnectionConfig, SQLDBMManager>()
    private var lastConnection: Connection? = null

    /** What a PREPARE stored: just the text, the database is asked again at each use. */
    private class Prepared(
        val sql: String,
    )

    /** A cursor open on the database. */
    private class OpenCursor(
        val statement: PreparedStatement,
        val resultSet: ResultSet,
        /** Declared `FOR UPDATE`: `DELETE ... WHERE CURRENT OF` is allowed. */
        val updatable: Boolean = false,
    ) : AutoCloseable {
        /** True after a FETCH that returned a row, until the row is deleted. */
        var onRow = false

        override fun close() {
            runCatching { resultSet.close() }
            runCatching { statement.close() }
        }
    }

    // Prepared statements, declared cursors and open cursors live as long as the execution context, and are
    // private to the program which created them: the keys are prefixed with the program name.
    private val prepared = mutableMapOf<String, Prepared>()
    private val declared = mutableMapOf<String, DeclareSpec>()
    private val open = mutableMapOf<String, OpenCursor>()

    // Programs which asked `SET OPTION CLOSQLCSR = *ENDMOD` (or *ENDPGM): their cursors are closed when they end.
    // The others (*ENDACTGRP, the default) keep them until the end of the execution context, which is the activation group.
    private val closeAtProgramEnd = mutableSetOf<String>()

    /**
     * Executes [sql] and returns the outcome. It never throws for a database or host variable error: the outcome
     * carries the SQLCODE/SQLSTATE the program has to see.
     *
     * @param scope name of the program running the statement
     * @param findDeclaration finds the text of the `DECLARE` of a cursor in the program, for the programs which
     * open a cursor before the DECLARE statement has been executed
     */
    fun execute(
        sql: String,
        vars: HostVariables,
        scope: String = "",
        findDeclaration: (cursorName: String) -> String? = { null },
    ): SqlOutcome =
        try {
            val ctx = Ctx(scope.uppercase(), vars, findDeclaration)
            when (classify(sql)) {
                SqlKind.SELECT -> select(sql, vars)
                // VALUES expr INTO :x and WITH ... SELECT ... INTO :x return a row as a SELECT does
                SqlKind.VALUES, SqlKind.WITH -> if (extractIntoClause(sql) != null) select(sql, vars) else update(sql, vars)
                SqlKind.DELETE -> parseDeleteCurrentOf(sql)?.let { deleteCurrentOf(it, ctx) } ?: update(sql, vars)
                SqlKind.INSERT, SqlKind.UPDATE -> update(sql, vars)
                SqlKind.COMMIT -> endTransaction(sql, commit = true)
                SqlKind.ROLLBACK -> endTransaction(sql, commit = false)
                SqlKind.SET ->
                    when {
                        isSetOption(sql) -> setOption(sql, ctx)
                        // SET :host = expression assigns a host variable: not supported
                        Regex("""^\s*SET\s+:""", RegexOption.IGNORE_CASE).containsMatchIn(sql) -> SqlOutcome.NOT_SUPPORTED
                        else -> update(sql, vars)
                    }
                SqlKind.PREPARE -> prepare(sql, ctx)
                SqlKind.EXECUTE -> executePrepared(sql, ctx)
                SqlKind.DECLARE -> declare(sql, ctx)
                SqlKind.OPEN -> openCursor(sql, ctx)
                SqlKind.FETCH -> fetch(sql, ctx)
                SqlKind.CLOSE -> closeCursor(sql, ctx)
                SqlKind.OTHER -> update(sql, vars)
            }
        } catch (e: SQLException) {
            e.toSqlOutcome()
        } catch (e: HostVariableException) {
            SqlOutcome.HOST_VARIABLE_ERROR.copy(message = e.message ?: "")
        } catch (e: RuntimeException) {
            // A driver or Reload failure which is not an SQLException (e.g. while connecting): the program has to see
            // an SQLCODE, not an exception
            SqlOutcome(-911, "58004", e.message ?: e.javaClass.simpleName)
        }

    private class Ctx(
        val scope: String,
        val vars: HostVariables,
        val findDeclaration: (String) -> String?,
    ) {
        fun key(name: String) = "$scope/${name.uppercase()}"
    }

    // The text of a PREPARE / EXECUTE IMMEDIATE source: `:host` variable or the text itself
    private fun sourceText(
        source: String,
        vars: HostVariables,
    ): String =
        if (source.startsWith(":")) {
            val name = source.removePrefix(":").uppercase()
            (hostValue(name, vars).asString().value).trimEnd()
        } else {
            source
        }

    // PREPARE name FROM :var | text
    private fun prepare(
        sql: String,
        ctx: Ctx,
    ): SqlOutcome {
        val spec = parsePrepare(sql) ?: return SqlOutcome.NOT_SUPPORTED
        val text = sourceText(spec.source, ctx.vars)
        val connection = connectionFor(text) ?: return SqlOutcome.NO_CONNECTION
        // The database validates the statement now, as DB2 does. Some drivers (PostgreSQL) prepare lazily, so
        // the parameter metadata is asked, which makes them describe the statement.
        connection.prepareStatement(forConnection(connection, parseHostVariables(text).sql)).use { ps ->
            try {
                ps.parameterMetaData
            } catch (e: SQLFeatureNotSupportedException) {
                // The driver cannot describe the statement: it is validated at its first use
            }
        }
        prepared[ctx.key(spec.name)] = Prepared(text)
        return SqlOutcome.OK
    }

    // EXECUTE name [USING :a, :b] / EXECUTE IMMEDIATE :var | text
    private fun executePrepared(
        sql: String,
        ctx: Ctx,
    ): SqlOutcome {
        val withUsing = extractUsingClause(sql)
        val immediate = parseExecuteImmediate(withUsing.sql)
        val text =
            if (immediate != null) {
                sourceText(immediate, ctx.vars)
            } else {
                val name = parseExecuteName(withUsing.sql) ?: return SqlOutcome.NOT_SUPPORTED
                (prepared[ctx.key(name)] ?: return SqlOutcome.UNKNOWN_STATEMENT).sql
            }
        val connection = connectionFor(text) ?: return SqlOutcome.NO_CONNECTION
        val kind = classify(text)
        if (kind == SqlKind.SELECT) return SqlOutcome.NOT_SUPPORTED
        return prepare(connection, text, ctx.vars, withUsing).use { ps ->
            val count = ps.executeUpdate()
            if (count == 0 && (kind == SqlKind.UPDATE || kind == SqlKind.DELETE)) SqlOutcome.NO_DATA else SqlOutcome.OK
        }
    }

    // DECLARE c [SCROLL] CURSOR FOR name | select: nothing is asked to the database before OPEN
    private fun declare(
        sql: String,
        ctx: Ctx,
    ): SqlOutcome {
        val spec = parseDeclare(sql) ?: return SqlOutcome.NOT_SUPPORTED
        declared[ctx.key(spec.name)] = spec
        return SqlOutcome.OK
    }

    // OPEN c [USING :a, :b]
    private fun openCursor(
        sql: String,
        ctx: Ctx,
    ): SqlOutcome {
        val withUsing = extractUsingClause(sql)
        val name = parseCursorName(withUsing.sql) ?: return SqlOutcome.NOT_SUPPORTED
        val key = ctx.key(name)
        if (open.containsKey(key)) return SqlOutcome.CURSOR_ALREADY_OPEN
        val spec = declared[key] ?: ctx.findDeclaration(name)?.let { parseDeclare(it) } ?: return SqlOutcome.UNKNOWN_CURSOR
        val text =
            if (isStatementName(spec.body)) {
                (prepared[ctx.key(spec.body.trim())] ?: return SqlOutcome.UNKNOWN_STATEMENT).sql
            } else {
                spec.body
            }
        val connection = connectionFor(text) ?: return SqlOutcome.NO_CONNECTION
        val ps =
            prepare(
                connection,
                text,
                ctx.vars,
                withUsing,
                scrollable = true,
                updatable = spec.forUpdate,
            )
        try {
            open[key] = OpenCursor(ps, ps.executeQuery(), spec.forUpdate)
        } catch (e: Throwable) {
            ps.close()
            throw e
        }
        return SqlOutcome.OK
    }

    // FETCH [orientation] [FROM] c [INTO :a, :b]
    private fun fetch(
        sql: String,
        ctx: Ctx,
    ): SqlOutcome {
        val withInto = extractIntoClause(sql)
        val spec = parseFetch(withInto?.sql ?: sql) ?: return SqlOutcome.NOT_SUPPORTED
        val cursor = open[ctx.key(spec.cursor)] ?: return SqlOutcome.UNKNOWN_CURSOR
        val rs = cursor.resultSet
        val moved =
            when (spec.orientation) {
                "NEXT" -> rs.next()
                "PRIOR" -> rs.previous()
                "FIRST" -> rs.first()
                "LAST" -> rs.last()
                "BEFORE" -> rs.beforeFirst().let { false }
                "AFTER" -> rs.afterLast().let { false }
                "CURRENT" -> !rs.isBeforeFirst && !rs.isAfterLast
                "ABSOLUTE" -> rs.absolute(fetchOffset(spec.argument, ctx.vars))
                "RELATIVE" -> rs.relative(fetchOffset(spec.argument, ctx.vars))
                else -> return SqlOutcome.NOT_SUPPORTED
            }
        cursor.onRow = moved
        if (!moved) return SqlOutcome.NO_DATA
        if (withInto != null) assign(readRow(rs, withInto, ctx.vars), ctx.vars)
        return SqlOutcome.OK
    }

    // DELETE FROM t WHERE CURRENT OF c: deletes the row the cursor is on; the cursor goes before the next row
    private fun deleteCurrentOf(
        cursorName: String,
        ctx: Ctx,
    ): SqlOutcome {
        val cursor = open[ctx.key(cursorName)] ?: return SqlOutcome.CURSOR_NOT_OPEN_FOR_UPDATE
        if (!cursor.updatable) return SqlOutcome.CURSOR_NOT_UPDATABLE
        if (!cursor.onRow) return SqlOutcome.CURSOR_NOT_POSITIONED
        cursor.resultSet.deleteRow()
        cursor.onRow = false
        return SqlOutcome.OK
    }

    private fun fetchOffset(
        argument: String?,
        vars: HostVariables,
    ): Int {
        val text = argument ?: throw HostVariableException("Missing FETCH offset")
        return if (text.startsWith(":")) {
            hostValue(text.removePrefix(":").uppercase(), vars).asInt().value.toInt()
        } else {
            text.toIntOrNull() ?: throw HostVariableException("Wrong FETCH offset $text")
        }
    }

    // CLOSE c
    private fun closeCursor(
        sql: String,
        ctx: Ctx,
    ): SqlOutcome {
        val name = parseCursorName(sql) ?: return SqlOutcome.NOT_SUPPORTED
        val cursor = open.remove(ctx.key(name)) ?: return SqlOutcome.UNKNOWN_CURSOR
        cursor.close()
        return SqlOutcome.OK
    }

    // SET OPTION CLOSQLCSR = *ENDMOD: the other options do not matter here
    private fun setOption(
        sql: String,
        ctx: Ctx,
    ): SqlOutcome {
        when (parseCloseCursorOption(sql)) {
            "ENDMOD", "ENDPGM" -> closeAtProgramEnd.add(ctx.scope)
            null -> {}
            else -> closeAtProgramEnd.remove(ctx.scope)
        }
        return SqlOutcome.OK
    }

    /**
     * The program [scope] has ended: if it asked to close the cursors at the end of the module/program
     * (`CLOSQLCSR(*ENDMOD)`), its cursors and statements go away.
     */
    fun programEnded(scope: String) {
        val name = scope.uppercase()
        if (name !in closeAtProgramEnd) return
        val prefix = "$name/"
        open.keys.filter { it.startsWith(prefix) }.forEach { open.remove(it)?.close() }
        prepared.keys.removeAll { it.startsWith(prefix) }
        declared.keys.removeAll { it.startsWith(prefix) }
    }

    private fun isSetOption(sql: String) = Regex("""^\s*SET\s+OPTION\b""", RegexOption.IGNORE_CASE).containsMatchIn(sql)

    // SELECT ... INTO :a, :b ...
    private fun select(
        sql: String,
        vars: HostVariables,
    ): SqlOutcome {
        val withInto = extractIntoClause(sql) ?: return SqlOutcome.NOT_SUPPORTED
        val connection = connectionFor(withInto.sql) ?: return SqlOutcome.NO_CONNECTION
        return prepare(connection, withInto.sql, vars).use { ps ->
            ps.executeQuery().use { rs ->
                if (!rs.next()) {
                    SqlOutcome.NO_DATA
                } else {
                    // Read the row before checking for a second one: the cursor of the result set moves
                    val row = readRow(rs, withInto, vars)
                    // As DB2 does, the first row is assigned even if there are more rows
                    assign(row, vars)
                    if (rs.next()) SqlOutcome.TOO_MANY_ROWS else SqlOutcome.OK
                }
            }
        }
    }

    // INSERT, UPDATE, DELETE and every other statement without a result set
    private fun update(
        sql: String,
        vars: HostVariables,
    ): SqlOutcome {
        val connection = connectionFor(sql) ?: return SqlOutcome.NO_CONNECTION
        val kind = classify(sql)
        return prepare(connection, sql, vars).use { ps ->
            val count = ps.executeUpdate()
            if (count == 0 && (kind == SqlKind.UPDATE || kind == SqlKind.DELETE)) SqlOutcome.NO_DATA else SqlOutcome.OK
        }
    }

    private fun endTransaction(
        sql: String,
        commit: Boolean,
    ): SqlOutcome {
        // With no connection used yet there is nothing to commit or roll back
        val connection = connectionFor(sql) ?: return SqlOutcome.OK
        if (!connection.autoCommit) {
            if (commit) connection.commit() else connection.rollback()
        }
        return SqlOutcome.OK
    }

    private fun prepare(
        connection: Connection,
        sql: String,
        vars: HostVariables,
        using: SqlWithUsing = SqlWithUsing("", emptyList()),
        scrollable: Boolean = false,
        updatable: Boolean = false,
    ): PreparedStatement {
        val parsed = expandStructures(connection, parseHostVariables(sql), vars)
        val statement = forConnection(connection, parsed.sql)
        // `?` markers of a prepared statement are filled by the USING clause, `:host` markers by their own names
        val names = parsed.hostVariables.ifEmpty { using.usingVariables }
        val indicators = if (parsed.hostVariables.isEmpty()) using.usingIndicators else parsed.indicators
        val ps =
            if (scrollable) {
                connection.prepareStatement(
                    statement,
                    ResultSet.TYPE_SCROLL_INSENSITIVE,
                    if (updatable) ResultSet.CONCUR_UPDATABLE else ResultSet.CONCUR_READ_ONLY,
                )
            } else {
                connection.prepareStatement(statement)
            }
        try {
            names.forEachIndexed { index, name ->
                if (isNullByIndicator(indicators[index], vars)) {
                    ps.setNull(index + 1, Types.NULL)
                } else {
                    bind(ps, index + 1, hostValue(name, vars))
                }
            }
        } catch (e: Throwable) {
            ps.close()
            throw e
        }
        return ps
    }

    /**
     * A data structure used as the only host variable of `INSERT INTO t VALUES(:ds)` (or as the row of
     * `UPDATE t SET ROW = :ds`) stands for its subfields, one per
     * column, in order (verified on IBM i, RPGPROOF12). The statement gets an explicit column list: the columns of the
     * table, without the hidden ones Reload adds.
     */
    private fun expandStructures(
        connection: Connection,
        parsed: ParsedSql,
        vars: HostVariables,
    ): ParsedSql {
        val structures = parsed.hostVariables.map { visibleFields(vars, it) }
        if (structures.all { it == null }) return parsed
        val setRow = parseUpdateSetRow(parsed.sql)
        if (setRow != null && structures.first() != null && structures.drop(1).all { it == null }) {
            return expandSetRow(connection, parsed, setRow, structures.first()!!)
        }
        val table = parseInsertValuesMarker(parsed.sql)
        val fields = structures.singleOrNull()
        if (table == null || fields == null) {
            throw HostVariableException("A data structure is only supported as INSERT INTO table VALUES(:structure)")
        }
        val columns = tableColumns(connection, table)
        if (columns.size != fields.size) {
            throw HostVariableException(
                "The structure has ${fields.size} subfields, $table ${columns.size} columns",
            )
        }
        val columnList = columns.joinToString(", ") { "\"" + it.replace("\"", "\"\"") + "\"" }
        val markers = fields.joinToString(", ") { "?" }
        return ParsedSql("INSERT INTO $table ($columnList) VALUES ($markers)", fields, fields.map { null })
    }

    /**
     * `UPDATE t SET ROW = :ds WHERE ...` sets every column from the subfields, in order (verified on IBM i,
     * RPGPROOF13): the statement gets an explicit `SET "c1" = ?, "c2" = ?, ...`; the markers of the WHERE follow.
     */
    private fun expandSetRow(
        connection: Connection,
        parsed: ParsedSql,
        setRow: UpdateSetRow,
        fields: List<String>,
    ): ParsedSql {
        val columns = tableColumns(connection, setRow.table)
        if (columns.size != fields.size) {
            throw HostVariableException(
                "The structure has ${fields.size} subfields, ${setRow.table} ${columns.size} columns",
            )
        }
        val assignments = columns.joinToString(", ") { "\"" + it.replace("\"", "\"\"") + "\" = ?" }
        val alias = setRow.alias?.let { " $it" } ?: ""
        return ParsedSql(
            "UPDATE ${setRow.table}$alias SET $assignments${setRow.rest}",
            fields + parsed.hostVariables.drop(1),
            fields.map { null } + parsed.indicators.drop(1),
        )
    }

    // The structure of a Reload file also has the hidden fields (__RNN): they are not columns of the table
    private fun visibleFields(
        vars: HostVariables,
        name: String,
    ): List<String>? = vars.fieldsOf(name)?.filterNot { it.substringAfterLast('.').uppercase() in HIDDEN_COLUMNS }

    private val columnsOfTable = mutableMapOf<String, List<String>>()

    /** The columns of [table] in order, without the hidden ones; read once per database and table. */
    private fun tableColumns(
        connection: Connection,
        table: String,
    ): List<String> =
        columnsOfTable.getOrPut("${connection.metaData.url}|${table.uppercase()}") {
            connection.prepareStatement("SELECT * FROM ${forConnection(connection, table)} WHERE 1 = 0").use { ps ->
                val meta = ps.metaData ?: ps.executeQuery().use { it.metaData }
                (1..meta.columnCount).map { meta.getColumnName(it) }.filterNot { it.uppercase() in HIDDEN_COLUMNS }
            }
        }

    // An indicator variable below zero means NULL
    private fun isNullByIndicator(
        indicator: String?,
        vars: HostVariables,
    ): Boolean = indicator != null && hostValue(indicator, vars).asInt().value < 0

    private fun hostValue(
        name: String,
        vars: HostVariables,
    ): Value = vars.get(name) ?: throw HostVariableException("Host variable $name not found")

    private fun bind(
        ps: PreparedStatement,
        index: Int,
        value: Value,
    ) {
        when (value) {
            is IntValue -> ps.setLong(index, value.value)
            is DecimalValue -> ps.setBigDecimal(index, value.value)
            is BlanksValue -> ps.setString(index, "")
            is BooleanValue -> ps.setString(index, if (value.value) "1" else "0")
            // Trailing blanks are the padding of the RPG field, not part of the data
            is StringValue -> ps.setString(index, value.value.trimEnd())
            else -> ps.setString(index, value.asString().value.trimEnd())
        }
    }

    private class RowValues(
        val names: List<String>,
        val indicators: List<String?>,
        // null: the column is NULL
        val values: List<Value?>,
    )

    private fun readRow(
        rs: ResultSet,
        into: SqlWithInto,
        vars: HostVariables,
    ): RowValues {
        val targets = into.intoVariables
        val structure = if (targets.size == 1) visibleFields(vars, targets[0]) else null
        if (structure != null) return readStructure(rs, structure, vars)
        if (rs.metaData.columnCount < targets.size) {
            throw HostVariableException("The result has ${rs.metaData.columnCount} columns, ${targets.size} host variables given")
        }
        val values =
            targets.mapIndexed { i, name ->
                val type = vars.typeOf(name) ?: throw HostVariableException("Host variable $name not found")
                val value = columnValue(rs, i + 1, type)
                // A NULL column is a null value only for the variables which have an indicator: the others get blanks / zero
                if (rs.wasNull() && into.intoIndicators[i] != null) null else value
            }
        return RowValues(targets, into.intoIndicators, values)
    }

    // A data structure as the only INTO target stands for its subfields, filled by the columns in order
    private fun readStructure(
        rs: ResultSet,
        fields: List<String>,
        vars: HostVariables,
    ): RowValues {
        val meta = rs.metaData
        val columns = (1..meta.columnCount).filterNot { meta.getColumnName(it).uppercase() in HIDDEN_COLUMNS }
        if (columns.size < fields.size) {
            throw HostVariableException("The data structure has ${fields.size} subfields, the result ${columns.size} columns")
        }
        val values =
            fields.mapIndexed { i, name ->
                val type = vars.typeOf(name) ?: throw HostVariableException("Host variable $name not found")
                columnValue(rs, columns[i], type)
            }
        return RowValues(fields, fields.map { null }, values)
    }

    private fun columnValue(
        rs: ResultSet,
        column: Int,
        type: Type,
    ): Value =
        if (type is NumberType) {
            DecimalValue(rs.getBigDecimal(column) ?: BigDecimal.ZERO)
        } else {
            StringValue(rs.getString(column) ?: "")
        }

    // A NULL leaves the host variable as it is and sets its indicator to -1; any other value sets the indicator to 0
    private fun assign(
        row: RowValues,
        vars: HostVariables,
    ) {
        row.names.forEachIndexed { i, name ->
            val value = row.values[i]
            if (value != null) vars.set(name, value)
            row.indicators[i]?.let { vars.set(it, IntValue(if (value == null) -1L else 0L)) }
        }
    }

    /**
     * The connection to run [sql] on, or null if the configuration does not provide a usable one.
     * A statement that names no table (COMMIT...) runs on the connection of the previous statement.
     */
    private fun connectionFor(sql: String): Connection? {
        val name = firstTableName(sql)
        val last = lastConnection?.takeUnless { runCatching { it.isClosed }.getOrDefault(true) }
        if (name == "*" && last != null) return last
        val manager = managerFor(name) ?: return null
        return manager.connection.also { lastConnection = it }
    }

    private fun managerFor(name: String): SQLDBMManager? {
        val scoped = ConnectionProvider.currentManagerOrNull(name)
        if (scoped != null) return scoped as? SQLDBMManager
        val config =
            runCatching { findConnectionConfigFor(name, reloadConfig.nativeAccessConfig.connectionsConfig) }.getOrNull()
                ?: return null
        if (!config.isJdbc()) return null
        return ownedManagers.getOrPut(config) { SQLDBMManager(config) }
    }

    private fun ConnectionConfig.isJdbc() = url.startsWith("jdbc:") || impl?.trim() == SQLDBMManager::class.java.name

    override fun close() {
        open.values.forEach { it.close() }
        open.clear()
        prepared.clear()
        declared.clear()
        ownedManagers.values.forEach { runCatching { it.close() } }
        ownedManagers.clear()
        lastConnection = null
    }

    companion object {
        private const val ATTRIBUTE_KEY = "com.smeup.rpgparser.interpreter.sql.SqlManager"

        /**
         * The manager of the current execution context, created on first use. Null if the context has no Reload configuration.
         */
        fun current(): SqlManager? {
            val reloadConfig = MainExecutionContext.getConfiguration().reloadConfig ?: return null
            return MainExecutionContext.getAttributes().computeIfAbsent(ATTRIBUTE_KEY) { SqlManager(reloadConfig) } as SqlManager
        }

        /** Tells the manager of the current execution context, if any, that the program [scope] has ended. */
        fun programEnded(scope: String) {
            (MainExecutionContext.getAttributes()[ATTRIBUTE_KEY] as? SqlManager)?.programEnded(scope)
        }

        /** Closes the manager of the current execution context, if any. */
        fun closeCurrent() {
            (MainExecutionContext.getAttributes().remove(ATTRIBUTE_KEY) as? SqlManager)?.close()
        }
    }
}
