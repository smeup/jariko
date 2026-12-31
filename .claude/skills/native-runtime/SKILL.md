---
name: native-runtime
description: How to work on jariko's native runtime (runtime/NativeRuntime.kt, behind jariko.features.NativeRuntimeFlag) - porting a statement, built-in function or data form to native, fixing an issue that touches both runtimes, aligning native after a change to the old runtime, measuring speed, and running the work as a series of verified iterations. Use whenever a change touches NativeRuntime.kt, NativeRuntimeTest, NativeFileDBTest, NativeVideoTest or docs/native_runtime.md, when an issue fix changes the behaviour of the old runtime (InternalInterpreter, statements, coercion, values), or when the user asks to continue the native runtime work.
metadata:
  version: "1.0"
---

# Native runtime work

The native runtime runs RPG programs on plain JVM values (a number is a scaled `long`,
a string a `char[]`) instead of the old runtime's `Value` objects. It lives in
`rpgJavaInterpreter-core/src/main/kotlin/com/smeup/rpgparser/runtime/NativeRuntime.kt`
and is switched on by `jariko.features.NativeRuntimeFlag` (off by default). What it
cannot run yet it hands to the old runtime (`InternalInterpreter`), statement by
statement.

Read first, every time:

- `docs/native_runtime.md`: why, architecture, fidelity rules, verification, and
  "Status and next work" (the queue of what to do next). It is the single source of
  truth: keep it current with each change.
- `CLAUDE.md`: hot-path rules, `Node.error` conventions, how to comment `.rpgle`
  programs, ktlint before commits.

## The rules

1. **Both runtimes give the same result.** For every program the output, the errors
   and what is left in the symbol table and memory slices are the same with the flag
   on and off. A test proves it (see Tests).
2. **The old runtime is the reference for behaviour.** A native piece reproduces what
   the old code does, and its comment names the old function it follows ("as
   `lookUp` does it"), so a later change to that function can be found.
3. **An issue is fixed in both runtimes, in the same branch.** When a bug of the old
   runtime is fixed (usually checked against IBM i), the same branch makes the native
   runtime behave the same way, updates the native test expectations that recorded
   the old behaviour, and keeps both suites green. Never leave one runtime behind for
   a later PR. If the native side shares the old helper (for example `sortA`,
   `coerce`, `assign`), the fix reaches it by itself: then only expectations and
   tests change, and the commit says so.
4. **A possible bug of the old runtime found while porting is fixed, once IBM i proves
   it.** The migration does not only copy the old runtime: it also corrects it. An
   expected value from the documentation, from an issue or from reasoning is a
   hypothesis; only the output of the real IBM i is a proof.
   1. Reproduce it in jariko with a small fixed-format program, and search the issues
      (`gh issue list --state all --search ...`): if someone is assigned to it, leave
      it to them.
   2. Run the same program on IBM i with the `ibmi-run-rpg` skill, with every case the
      fix would touch (types, varying, overlays, OCCURS, negative values), not only the
      one found. The skill is not in this repository: it is available when the session
      works in a workspace that has jariko as a subproject (`.claude/skills` of the
      workspace). If its connection is closed, ask the user to open it.
   3. **IBM i proves the bug**: fix it in both runtimes, in the migration branch (rule
      3): a commit with the failing test, whose expected values are the IBM i output
      as it is (`IbmiNNNTest` and its `IBMINNN.rpgle`, run on both runtimes), then a
      commit with the fix. If there is an issue, the fix commit names it.
   4. **IBM i does what jariko does**: change nothing, and say so on the issue if there
      is one. If IBM i gives a third result, that one is the expected value.
   5. **The skill or the connection is not available, or the case cannot run there**:
      ask the user what to do, showing the repro program, the jariko output and the
      expected one, marked "not verified on IBM i". Do not fix it, copy it or open an
      issue by your own choice. A worker that cannot ask puts it in its report, and the
      main session asks. Until the answer, leave the statement on the old runtime.

   Never fix it in native alone. Opening or commenting an issue and pushing still need
   the approval of the user.

   **Every issue opened during native runtime work has the label `native-runtime`**,
   whoever opens it (main session or worker) and whatever the difference is: add it
   when the issue is created (`gh issue create ... --label native-runtime`). It is used
   for statistics and priority. A worker that gets the task of opening issues must be
   told this rule in its prompt.
5. **The client API does not change.** jardis and kokos-sdk-java-rpgle use jariko as a
   library: the contract tests (`contract/ClientApiContractTest`,
   `MemorySliceContractTest`) and `scripts/check-clients.sh` must pass.
6. **Never weaken a test.** No `@Ignore`, no loosened assertion to make a change pass.
7. **Correctness before speed.** `StringValue` is mutable: a copy can be skipped only
   when nothing can change the value afterwards.

## Tests

- Differential tests: `runtime/NativeRuntimeTest` runs `src/test/resources/runtime/NATIVEnnn.rpgle`
  programs on both runtimes. Database programs are in `db/` with `db/NativeFileDBTest`,
  display files in `video/NativeVideoTest`. Find the next free number with
  `ls rpgJavaInterpreter-core/src/test/resources/{runtime,db} | grep -o 'NATIVE[0-9]*' | sort -V | tail -1`.
- Helpers in `NativeRuntimeTest`: `assertSameOutput(program, expected)`,
  `assertSameError(program)`, `delegatedStatements(program)` (the statements handed to
  the old runtime: assert it, so a test proves the code really runs natively), and the
  hook `NativeRuntime.keptOnOldRuntime` to keep chosen statements on the old runtime
  when a test needs both runtimes on the same data.
- **Pitfall:** `-Djariko.features.NativeRuntimeFlag=true` wins over the per-run switch
  of the differential tests, so with it both legs run natively and compare native with
  itself. Take expected values and run mutation checks **without** that property.
- Programs reproducing an IBM i result (an `IbmiNNNTest` with its `IBMINNN.rpgle`) are
  also run on native (`assertSameOutput` on the same sources), so both runtimes stay on
  the verified output.
- **Mutation check** for each new native path: break it on purpose (skip a store,
  drop a flag), check that a test fails, restore. A path no mutation can break is not
  tested, or runs through a fallback.
- Comment every `.rpgle` for a Java developer, as `CLAUDE.md` says.

## Checks before a commit

Run them after the last code change, in full:

```bash
./gradlew ktlintFormat
./gradlew ktlintCheck --rerun-tasks 2>&1 | grep -E 'BUILD|FAILED'     # must say BUILD SUCCESSFUL
./gradlew :rpgJavaInterpreter-core:test -Djariko.features.NativeRuntimeFlag=true
./gradlew check                                                        # flag at its default, plus MUTE
```

- Never pass `NativeRuntimeFlag=false` to make a run green.
- Read ktlint's result from `BUILD SUCCESSFUL` with `--rerun-tasks`: quiet output and
  cached tasks have hidden failures before.
- Hot-path files (`internal_interpreter.kt`, `execute` in `statements.kt`,
  `ExpressionEvaluation.kt`, `coercing.kt`, `values.kt`, `SymbolTable.kt`,
  `formatting.kt`, `MainExecutionContext.kt`, the parser): run the `perf-check` skill.
  `NativeRuntime.kt` is not on that list, but its compiled code runs per statement.
- On pull requests the CI runs the suite with the flag off only (`unit-test`). The
  one with the flag on (`unit-test-native-runtime` in
  `.github/workflows/unit-test.yml`) is started by hand:
  `gh workflow run unit-test.yml --ref <branch>`.

## Measuring speed

Every number in the docs was measured on one machine (Apple M4 Pro, 12 cores, 24 GB,
macOS, Corretto 21, on AC power). Do not compare your times with them: compare runs
made on your machine.

**First, a baseline on your machine** (once, before the first change, and again after
a JDK, OS or hardware change). Write it in "Status and next work" of
`docs/native_runtime.md` with the machine, the commit and the numbers:

1. On the current `develop`, run the suite 3 times with the flag on and 3 with it
   off, alternated (on, off, on, off, on, off):
   `./gradlew :rpgJavaInterpreter-core:testPerformance -Djariko.features.NativeRuntimeFlag=true`
   (and `=false` for the off runs; this is the only place where `false` is passed).
2. Sum the times in `rpgJavaInterpreter-core/build/test-results/testPerformance/*.xml`,
   `DSPerformanceTest` apart from the rest; take the median of the 3 runs for each
   setting, and keep the per-test times.
3. List the tests that fail. Most performance tests fail when a program takes longer
   than its `MU* TIMEOUT`, fixed milliseconds measured on the clock: a slower machine
   fails more of them, on both runtimes. That list, not the one below, is your
   "known failures". A test is a regression only if it passed in your baseline.
4. Check the ratio off/on: it is more stable across machines than the times (about
   2.5-3 times on the reference machine for the whole suite), though not guaranteed.

Reference values (Apple M4 Pro, December 2026, flag on): 221 tests, 204 passed,
about 68-74 s without the DS tests, about 3.5-4.5 s for them. The 17 failures there:
MUTE10_04, MUTE10_05, MUTE10_58, MUTE10_78, PERFPROC01, Kute10_50/54/55/56,
decodeFromDS, and their `Compiled` twins. Order-dependent or ratio tests flicker:
MUTE10_50, MUTE10_05/78 Compiled, `SerializationTest.testLargeBinPerformance`,
`DataStructValueBuilderTest.overlayingDSMuchBetterIndexedStringBuilder`.

Then, for each change:
- Differences of about 5% are noise, and the total drifts with the machine. To judge a
  change, run the base and the change alternately (at least twice each) and compare
  per test. Build the base in a `git clone --local` of the repository: git worktrees
  and detached HEADs break the build's git plugin.
- `Kute10_*`, `SymbolTableStoragingTest` and `MutePerformanceAstTest` never reach the
  native runtime: judge native changes on the tests that run programs.
- A computer that sleeps during a timed run ruins it (a 750 s "regression" was a
  750 s sleep). Keep the machine awake for long runs (on macOS
  `caffeinate -dimsu ./gradlew ...`) and, if in doubt, check the system log for a
  sleep inside the run window before reporting a slowdown.
- A speed claim needs before/after numbers; a gain within noise is no gain.

## One iteration

1. Pick the next item from "Status and next work" in `docs/native_runtime.md`
   (or the issue to fix).
2. Read how the old runtime does it, including its error cases; reuse its helpers
   instead of rewriting conversions.
3. Write the test program first and take the expected output from the old runtime
   (no `-D` property).
4. Port, then mutation-check. A possible bug of the old runtime met on the way
   follows rule 4: proved on IBM i, it is fixed in the same branch, in its own commits.
5. Run the checks above; update `docs/native_runtime.md` (the section of the feature,
   the coverage tables if counts changed, "Status and next work").
6. One commit per item, conventional message (`feat(native): ...`,
   `fix(native): ...`, `perf(native): ...`), with a short body: what runs natively now,
   what stays on the old runtime and why, numbers if speed is claimed.

When an agent runs many iterations unattended, one main session can act as
orchestrator: it hands one item at a time to a fresh worker, and before the next one
it re-runs ktlint and the differential tests itself (without the `-D` property),
checks the worker's claims, and runs the full suites before any push. Run a speed
checkpoint every few iterations, never while another Gradle run is going.

## Keeping up with develop

Branches for native work start from `develop` and stay short. Before starting and
before opening the PR, merge the latest `origin/develop` and run both suites: a test
that comes with a fix to the old runtime fails on native when native still behaves
the old way, and says what to align (rule 3). After a merge, review the `develop`
commits that touched the old functions the native comments name.

## Counting what is left

`scripts/native-coverage.sh` lists, from the code, which statements and built-in
functions compile natively and which are handed to the old runtime. The per-program
counts in `docs/native_runtime.md` ("Coverage gap") came from a counting build that
was not committed: re-count the same way (run every test program with the flag on
and record each delegated statement once per source place) when updating them.
