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

import com.smeup.dbnative.model.Field
import com.smeup.rpgparser.parsing.parsetreetoast.RpgType
import com.strumenta.kolasu.model.Position
import kotlinx.serialization.Serializable
import kotlinx.serialization.Transient
import kotlinx.serialization.decodeFromString
import kotlinx.serialization.encodeToString
import kotlinx.serialization.json.Json
import java.io.BufferedReader
import java.io.InputStream

private val json =
    Json {
        prettyPrint = true
        // the metadata may carry attributes of the file jariko does not use (e.g. unique, joinFile, implicitWhere)
        ignoreUnknownKeys = true
    }

/**
 * This class is associated to a db field.
 * It is used by jariko to create instance of DataDefinition
 * @see toDataDefinition
 * */
@Serializable
data class DbField(
    val fieldName: String,
    val type: Type,
) {
    /**
     * Creates a data definition associated to this
     * */
    fun toDataDefinition(
        prefix: Prefix?,
        position: Position?,
        fromFile: Boolean = false,
    ) = DataDefinition(
        name = prefix?.applyReplacementRules(fieldName) ?: fieldName,
        type = type,
        position = position,
        fromFile = fromFile,
    )
}

/**
 * Contains information needed for the native access implementation.
 * @param name Logic file name - Select will be made on tableName and logical name is related to index
 * @param tableName Physical file name - The name of the table
 * @param recordFormat The record format
 * @param fields Fields related this file
 * @param accessFields Primary key: the key fields in key order. A key declared `DESCEND` in the DDS is written as the
 * field name followed by `DESC` (e.g. `"F§D04C DESC"`); `ASC` may be written for an ascending key.
 * NB: In native access, name, tableName and recordFormat can be used as alias
 * */
@Serializable
data class FileMetadata(
    val name: String,
    val tableName: String,
    val recordFormat: String,
    val fields: List<DbField>,
    val accessFields: List<String>,
) {
    @Transient
    private val fieldsByName: Map<String, DbField> = fields.map { it.fieldName to it }.toMap()

    @Transient
    private val parsedAccessFields: List<Pair<String, Boolean>> = accessFields.map { it.parseAccessField(name) }

    /** The key fields of [accessFields], without their direction. */
    @Transient
    val accessFieldNames: List<String> = parsedAccessFields.map { it.first }

    /** The key fields of [accessFields] declared `DESC`. */
    @Transient
    val descendingAccessFields: Set<String> = parsedAccessFields.filter { it.second }.map { it.first }.toSet()

    @Transient
    val accessFieldsType: List<Type> =
        accessFieldNames.map { fieldName ->
            requireNotNull(fieldsByName[fieldName]) { "Key field $fieldName of file $name is not among its fields" }.type
        }

    fun toJson(): String = json.encodeToString(this)

    companion object {
        /**
         * Create FileMetadataInstance from json
         * */
        @JvmStatic
        fun createInstance(jsonString: String) = json.decodeFromString<FileMetadata>(jsonString)

        /**
         * Create FileMetadataInstance from json located in inputStream
         * */
        @JvmStatic
        fun createInstance(inputStream: InputStream) =
            json.decodeFromString<FileMetadata>(inputStream.bufferedReader().use(BufferedReader::readText))

        /**
         * Create a json example including all jariko types
         * */
        @JvmStatic
        fun createJsonExample(): String =
            FileMetadata(
                "MYTABLE",
                "MYTABLE",
                "MYRECORDFORMAT",
                listOf(
                    DbField(fieldName = "ALPHANUM", StringType(10, true)),
                    DbField(fieldName = "BINARY", NumberType(entireDigits = 10, decimalDigits = 2, RpgType.BINARY)),
                    DbField(fieldName = "INTEGER", NumberType(entireDigits = 10, decimalDigits = 0, RpgType.INTEGER)),
                    DbField(fieldName = "PACKED", NumberType(entireDigits = 10, decimalDigits = 2, RpgType.PACKED)),
                    DbField(fieldName = "UNSIGNED", NumberType(entireDigits = 10, decimalDigits = 0, RpgType.UNSIGNED)),
                    DbField(fieldName = "ZONED", NumberType(entireDigits = 10, decimalDigits = 2, RpgType.ZONED)),
                    DbField(fieldName = "STRINGARRAY", ArrayType(element = StringType(10), nElements = 10)),
                    DbField(fieldName = "BOOLEAN", BooleanType),
                ),
                accessFields = listOf("ALPHANUM", "BINARY"),
            ).toJson()

        /**
         * Print json example of metadata including all jariko types
         * */
        @JvmStatic
        fun printJsonExample() {
            println(createJsonExample())
        }
    }
}

/**
 * An entry of [FileMetadata.accessFields]: the field name and whether the key is descending (`"F§D04C DESC"`).
 */
private fun String.parseAccessField(fileName: String): Pair<String, Boolean> {
    val parts = trim().split(Regex("\\s+"))
    require(parts.size <= 2 && parts[0].isNotEmpty()) { "Invalid key field \"$this\" of file $fileName" }
    return when (parts.getOrNull(1)?.uppercase()) {
        null, "ASC" -> parts[0] to false
        "DESC" -> parts[0] to true
        else -> throw IllegalArgumentException("Invalid direction of key field \"$this\" of file $fileName: ASC or DESC expected")
    }
}

fun FileMetadata.toReloadMetadata(): com.smeup.dbnative.model.FileMetadata {
    val fileMetadata =
        com.smeup.dbnative.model.FileMetadata(
            name = this.name,
            tableName = this.tableName,
            fields =
                fields.map {
                    Field(it.fieldName, numeric = it.type.isNumeric())
                },
            fileKeys = accessFieldNames,
            descendingKeys = descendingAccessFields,
        )
    return fileMetadata
}
