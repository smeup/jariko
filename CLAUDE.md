# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this project is

JaRIKo is a JVM-based interpreter for the RPG programming language (IBM AS/400 RPG), written in Kotlin. It is used as a library: RPG source code goes in, gets parsed and executed, results come out. It is part of Sme.UP's Open Architecture platform.

## Build commands

```bash
# Full build (compiles + runs all non-performance tests + MUTE tests)
./gradlew check

# Compile only
./gradlew build

# Regenerate ANTLR grammar parser (needed when .g4 files change)
./gradlew generateGrammarSource

# Auto-format Kotlin code
./gradlew ktlintFormat

# Check formatting
./gradlew ktlintCheck

# Run all tests including performance
./gradlew testAll

# Run performance tests only
./gradlew testPerformance

# Run MUTE annotation tests (default dir: mutes_for_ci/)
./gradlew runMutes

# Run MUTE tests from a custom directory
./gradlew runMutes -PmuteDir="/path/to/mutes"

# Build fat JAR (includes all dependencies)
./gradlew fatJar
# Output: rpgJavaInterpreter-core/build/libs/rpgJavaInterpreter-core-all.jar

# Install to local Maven repo (useful when depending on jariko from another project)
./gradlew publishToMavenLocal
```

### Before committing

Run `./gradlew ktlintCheck` before creating a commit only if the staged changes include `.kt` files (check with `git diff --cached --name-only`). Skip it for commits that touch no Kotlin files.

If the staged changes touch hot-path code (see "Hot-path code" below) or add or change a performance test, run the `perf-check` skill before committing.

### Running a single test

```bash
# Run a single test class
./gradlew :rpgJavaInterpreter-core:test --tests "com.smeup.rpgparser.evaluation.InterpreterTest"

# Run a single test method
./gradlew :rpgJavaInterpreter-core:test --tests "com.smeup.rpgparser.evaluation.InterpreterTest.someTestName"
```

## Architecture

### Submodules

- **`rpgJavaInterpreter-core`** — the main module; contains grammar, parser, AST, interpreter, and all tests
- **`kolasu`** — local copy of the Strumenta Kolasu AST framework (used for AST node modeling and traversal)
- **`dspfparser`** — parser for DSPF (display file) format
- **`examples`** — sample programs showing library usage

### Execution pipeline

```
RPG source (.rpgle)
  → ANTLR Lexer/Parser  (generated-src/antlr/main, grammars in src/main/antlr)
  → ParseTree
  → parsetreetoast/      (converts parse tree → AST nodes)
  → CompilationUnit      (root AST node, in parsing/ast/)
  → resolveAndValidate() (symbol resolution and semantic validation)
  → RpgProgram           (wraps CompilationUnit, entry point for execution)
  → InternalInterpreter  (walks the AST and executes statements)
```

### Key packages in `rpgJavaInterpreter-core/src/main/kotlin/com/smeup/rpgparser/`

| Package | Purpose |
|---|---|
| `parsing/ast/` | AST node definitions (`CompilationUnit`, `Statement`, `Expression`, etc.) |
| `parsing/facade/` | `RpgParserFacade` — main entry to parse RPG source into a parse tree/AST |
| `parsing/parsetreetoast/` | Converts ANTLR parse tree to Kolasu AST nodes |
| `interpreter/` | `InternalInterpreter` — visits AST and executes; `SystemInterface` — I/O abstraction; type system (`typesystem.kt`, `values.kt`); `SymbolTable` |
| `execution/` | `MainExecutionContext` — thread-local context for a program run; `Configuration` — runtime options |
| `rpginterop/` | `RpgProgramFinder` / `DirRpgProgramFinder` — how programs are located at runtime; `RpgFacade` — Java-friendly wrapper |
| `jvminterop/` | `JavaSystemInterface` — concrete `SystemInterface` impl for JVM usage |
| `mute/` | MUTE test runner |
| `logging/` | Configurable log channels (`DATA`, `LOOP`, `STATEMENT`, `PERFORMANCE`, `ERROR`, etc.) |
| `serialization/` | AST and symbol table serialization |
| `experimental/` | `ExperimentalFeaturesFactory` — opt-in experimental features |

### Core interfaces / extension points

- **`SystemInterface`** (`interpreter/system_interface.kt`) — implement this to customize I/O, program lookup, copy file resolution, function resolution, and logging. All external interactions go through here.
- **`Program`** (`interpreter/program.kt`) — interface for anything callable by RPG's CALL opcode. `RpgProgram` is the RPG impl; JVM classes can implement it directly for "doping" (replacing RPG programs with JVM implementations at runtime).
- **`RpgProgramFinder`** (`rpginterop/rpg_system.kt`) — pluggable strategy for locating RPG source files by name.
- **`IFeaturesFactory`** (`interpreter/IFeaturesFactory.kt`) — factory for interpreter subsystems; enables feature flags and experimental features. Select via `-Djariko.featuresFactory=default|experimental|<classname>`.

### Test patterns

All tests extend **`AbstractTest`** which handles setup/teardown of `MainExecutionContext` and logging. The `AbstractTest.outputOf(programName)` method loads an `.rpgle` file from `src/test/resources/`, runs it, and returns the `DSPLY` output as a list of strings — this is the dominant test pattern.

Tests come in pairs: a base class (e.g. `InterpreterTest`) and a `*Compiled` subclass that overrides `useCompiledVersion() = true` to run the same tests against pre-compiled (serialized AST) programs.

RPG test programs live in `rpgJavaInterpreter-core/src/test/resources/`. `QILEGEN/` contains shared copy members (`/COPY` sources).

### RPG examples and test programs

Every `.rpgle` program you write (examples, test resources) must be commented for a Java developer who does not know RPG, because it will be reviewed by one:

- start with a header comment: what the program checks, which Java test runs it, and the RPG notes needed to read it (fixed format, `D` = declarations, `C` = code, `EXSR`/`BEGSR` = subroutine calls, `DSPLY` = the output the test asserts on, `SETON LR` = end of program)
- comment each subroutine or block: what it does, and the result the test expects (for example the `SQLCODE`)
- use the fixed-format comment form: `*` in column 7 (`      * text`), at most 80 columns per line. Do not put comments inside a `C/EXEC SQL` ... `C/END-EXEC` block
- when several programs share the notes, write them once (see `db/SQLEMB01.rpgle`) and point to them from the others

### MUTE annotations

RPG files can contain inline test assertions (lines starting with `MU*`). These are parsed separately and verified after execution. `mutes_for_ci/` contains MUTE files run on every `./gradlew check`. See `docs/mute.md` for syntax.

### Feature flags

Runtime feature flags are toggled via system properties or `Configuration.jarikoCallback.featureFlagIsOn`. Current flags: `jariko.features.UnlimitedStringTypeFlag`, `jariko.features.ChainCacheFlag`, `jariko.features.ZAddLegacyFlag`, `jariko.features.EmbeddedSqlFlag` (embedded SQL, see `docs/embedded_sql.md`).

### Error handling convention

Do not throw errors with Kotlin's built-in `error()`, `require()`, `check()`, or `TODO()` in AST/parsing code. Instead use the equivalently-named functions defined in `parsing/parsetreetoast/errors.kt`: `Node.error`, `Node.todo`, `Node.require`, `ParserRuleContext.error`, `ParserRuleContext.todo`, `ParserRuleContext.require`. These link the error to the AST/parse-tree node's source position, giving more helpful diagnostics than the stdlib equivalents.

Note: unlike `kotlin.require`/`kotlin.check`, these custom `require` functions carry no compiler contract, so passing an `is` check to them (e.g. `node.require(x is Foo) { ... }`) does **not** smart-cast `x` to `Foo` afterward — assign the cast explicitly (`val foo = x as Foo`) after the check instead.

### Hot-path code

Code that runs once per statement, expression or value is hot: `interpreter/internal_interpreter.kt`, `execute` in `parsing/ast/statements.kt`, `interpreter/ExpressionEvaluation.kt`, `coercing.kt`, `values.kt`, `SymbolTable.kt`, `formatting.kt`, `execution/MainExecutionContext.kt`, and the parser in `parsing/facade/`. A small cost there is multiplied by millions of iterations. In this code:

- do not allocate lists, maps or wrappers when there is nothing to put in them: test for the empty case first
- test the cheapest condition first (a flag before a stack or a map lookup)
- build log messages, and read what they need, only after checking that the log channel is on
- look a key up once (`get` then null check, not `containsKey` then `get`)
- create formatters, regexes and other immutable helpers once, not per call
- build strings in bulk (`StringBuilder`, `fill`, `padEnd`), not one character at a time
- do not convert or coerce a value that already has the right type
- avoid `ThreadLocal` reads and stack walks per statement

Never trade correctness for speed: values such as `StringValue` are mutable, so a copy can be skipped only when the value cannot be changed afterwards.

A code review of a change to these files, or to performance tests, also applies the patterns of `.claude/skills/perf-check/SKILL.md` and reports what it finds. Follow the calls of each changed line into the code they reach: passing a different kind of argument can leave a shortcut, for example the `index + literal` increment in `InternalInterpreter.assign`, without touching it.

### PR descriptions

When asked to write or update a pull request description, do not mention any LLM/AI reference (no "generated with", tool names, co-author lines, etc.).
