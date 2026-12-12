---
name: perf-check
description: Checks staged or branch changes to jariko's hot-path code (interpreter, statement execution, expression evaluation, coercion, values, symbol table, formatting, execution context, parser) and to performance tests against the performance practices learned from past slowdowns, and asks for a before/after measurement when a change claims a speed-up. Use before committing changes to those files, or when the user asks for a performance review, a "perf check", or whether a change is fast enough.
metadata:
  author: lanarimarco@gmail.com
  version: "1.0"
---

# Performance check

Reviews a change before it is committed and reports problems. It never blocks
the commit and never edits code by itself: it lists findings, and the user or
the calling agent decides.

## 1. Pick the change and decide whether to check it

- Default target: the staged changes (`git diff --cached`). If nothing is
  staged, use the branch changes (`git diff develop...HEAD`).
- Check only if the change touches hot-path code or performance tests:
  - `rpgJavaInterpreter-core/src/main/kotlin/com/smeup/rpgparser/interpreter/`
    (above all `internal_interpreter.kt`, `ExpressionEvaluation.kt`,
    `coercing.kt`, `values.kt`, `SymbolTable.kt`, `formatting.kt`)
  - `execute` methods in `parsing/ast/statements.kt`
  - `execution/MainExecutionContext.kt`
  - `parsing/facade/` (parser and MUTE lexing)
  - performance tests: `MUTEExamplesTest.kt`, tests in the
    `com.smeup.rpgparser.PerformanceTest` category, `src/test/resources/performance/`,
    and programs whose name contains `PERF`
- Otherwise say "no hot-path changes, nothing to check" and stop.

## 2. Check the code against the known patterns

Read each changed hunk in hot-path files with enough context to know whether it
runs once per program, once per statement, or once per value. Patterns in code
that runs once per program do not matter: do not report them.

Every pattern below caused a measured slowdown in jariko:

| # | Pattern | Past example | Fix |
|---|---|---|---|
| P1 | Allocating a list, map or wrapper when it will be empty | indicator AND/OR lists built for every statement | test the empty case first and skip the allocation |
| P2 | Expensive check before a cheap one | program stack read before the copy-block option flag | order the conditions cheapest first |
| P3 | Log message or its arguments computed before checking the channel | program name read for every statement | check the channel, then build the message |
| P4 | Same key looked up twice | `containsKey` then `get`/`put` in `SymbolTable`; a parameter looked up again per use | one lookup, keep the result |
| P5 | Immutable helper recreated per call | `DecimalFormat` built on every `%EDITC` | create it once (mind thread safety: `DecimalFormat` is not thread-safe) |
| P6 | String built one character at a time | padding fixed-length strings | `StringBuilder`, `fill`, `padEnd`, bulk copies |
| P7 | Work the input does not need | MUTE lexing of sources without `MU*` lines; full LL parsing when SLL is enough | a cheap precheck, or the cheaper strategy first with a fallback |
| P8 | Converting a value that already has the right type | integer coerced twice on assignment | skip the conversion only when it is provably the identity |
| P9 | `ThreadLocal` read or stack walk per statement | logging flag read through a `ThreadLocal` | read once and cache when the context allows it |

Also check correctness of any shortcut, because a fast wrong result is worse
than a slow right one:

- Values such as `StringValue` are mutable (`setSubstring`): skipping a copy
  is only safe when nothing can change the value afterwards.
- Coercion is not always idempotent: coercing a decimal value twice can change
  it (`9` vs `9.00`). Skip a coercion only for a case where it returns its
  input unchanged.
- A cache must be invalidated whenever its source changes, and must be safe if
  the interpreter runs on several threads.

## 3. Check performance tests

For each new or changed performance test or `PERF` program:

- **No result that depends on the host's speed.** No fixed `Thread.sleep`
  before an interrupt (wait for a signal instead, as `executeBIG_DO_LOOP` does
  with a displayed message), no durations rounded to milliseconds and then
  divided (keep microseconds).
- **Every check is reached.** If the test also has a MUTE `TIMEOUT`, the output
  check must still be right when the program is fast enough to pass the
  timeout: check the expected output against what the program really
  displays.
- **Bounded waits.** A program that never starts or never stops must fail the
  test, not hang the build.
- **Endless programs stay out of tests that run every program**, such as
  `testResourcesCUCreationIdempotence`.

## 4. Ask for a measurement when a speed-up is claimed

If the commit message or the change says it is faster (for example a `perf:`
commit), it needs numbers:

1. Pick one or two performance tests that exercise the changed code.
2. Run each on the base and on the change, at least 3 times each, with
   `./gradlew :rpgJavaInterpreter-core:testPerformance --tests "<test>" --rerun`
   and read the time from `rpgJavaInterpreter-core/build/test-results/testPerformance/*.xml`.
   For the base, use a `git clone --local` of it (git worktrees break the
   build's git plugin).
3. Compare medians. A difference within about 5% is noise: report that the
   change gives no measurable gain and should be dropped, however sound it
   looks.

If no measurement is available, say so in the report instead of assuming the
change helps.

## 5. Report

Print a short report:

- **Scope**: the hot-path files and tests checked, or why the check was skipped.
- **Findings**, most important first. Each one gives the file and line, the
  pattern (`P1`…`P9`, correctness, or test design), how often the code runs
  (per statement, per value…), and the suggested fix.
- **Measurement**: the numbers, "not measured", or "no speed-up claimed".
- **Verdict**: "ok to commit", or "ok to commit after fixing" with the list.

Do not report style issues that ktlint already checks, and do not report a
pattern in code that runs once per program.
