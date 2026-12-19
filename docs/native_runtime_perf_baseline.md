# Native runtime: performance baseline for the data-structure phase

Measured on 2026-12-19 at commit `dd6928dfe` (branch `refactor/native-runtime`), on one developer machine (macOS).
It opens phase 2 of the [order of the work](native_runtime.md#order-of-the-work), data structures, and is the
reference to compare against while that phase goes on.

## How it was measured

- **Times**: `./gradlew :rpgJavaInterpreter-core:testPerformance`, 3 runs with the native runtime on
  (`-Djariko.features.NativeRuntimeFlag=true`) and 3 with it off, alternated (on, off, on, off, on, off). A time is
  the median of the 3 JUnit test times (`build/test-results/testPerformance/*.xml`), so it includes parsing the
  program. A single test varies by about 5 to 10% between runs.
- **MUTE goal**: a MUTE performance program declares `MU* TIMEOUT(n)`, in milliseconds. The interpreter measures the
  main body of the program (not the parsing) and fails the test with `InterpreterTimeoutException` when it takes more
  than `n`; the message gives the time it took. The goal of the refactor is every MUTE performance test under 5 times
  its `TIMEOUT`. For a test that passes, the ratio is at most 1 (the table shows the test time divided by `TIMEOUT`,
  an upper bound).
- **Delegation**: a throwaway build (not committed) counted, with the native runtime on, every statement the old
  runtime executed, and every statement the native runtime handed to it (`DelegatedStmt`: those compiled as
  delegated, and the run-time fallbacks of native statements), with the data the statement names: a field of a data
  structure, a qualified name, a structure with `OCCURS`, an overlay, a data structure array.
- **Where the time goes**: one run with Java Flight Recorder (sampling profiler), with the native runtime on; samples
  grouped by test and by the jariko classes on the stack.

The `*Compiled` twin of each test (same program, loaded from its serialized AST) gives the same numbers within the
noise and is not listed. The tests that do not run a program through the runtime are left out of the analysis:
`Kute10_*` (their own evaluator), `SymbolTableStoragingTest` and `MutePerformanceAstTest` (parsing and symbol table
setup), `SerializationTest`, `AstOverheadTest`, `RpgDataEncoderTest`, `DataStructValueBuilderTest`.

## Whole suite

| | Native on | Native off |
|---|---|---|
| Sum of the 211 test times (3 runs) | 80.7 s, 79.6 s, 81.7 s | 239.6 s, 226.9 s, 229.1 s |
| Failed tests | 22 | 41 to 42 |

With the native runtime on, **every MUTE performance test is under 5 times its `TIMEOUT`**: the goal of the refactor
is reached on this suite. The slowest is PERFPROC01 at 3.35 times.

## Tests that fail with the native runtime on

| Test | `TIMEOUT` (ms) | On: run (ms) | On: ratio | Off: run (ms) | Off: ratio | Why it fails |
|---|---|---|---|---|---|---|
| PERFPROC01 | 20 | 67 | 3.35 | 379 | 19.0 | timeout; the `*Compiled` twin, which runs second, takes 36 ms (1.8): mostly JIT warm-up |
| MUTE10_57 | 260 | 651 | 2.50 | 11877 | 45.7 | timeout; all native: 10 million iterations of 21 integer `EVAL`s (3 ns a statement) |
| MUTE10_78 | 10 | 22 | 2.20 | 121 | 12.1 | timeout; all native: `OCCUR` and `EVAL` into the fields of a structure with `OCCURS`; warm (10th run) 11 ms |
| MUTE10_05 | 100 | 183 | 1.83 | 287 | 2.9 | timeout; one `CALL`, the called program runs natively |
| MUTE10_07 | 1000 | 1489 | 1.49 | 1955 | 1.96 | timeout; delegated statements and divisions, see below |
| MUTE10_04 | 9000 | | | | | assertion, both runtimes: the test expects `Loop 1..6`, the program displays its timings |
| MUTE10_58 | 100 | | | | | error, both runtimes: `Void value for $UIBME` (SELECT at line 604) |

The other failures are the same with both runtimes and do not run RPG through the runtime: `Kute10_50`, `_54`,
`_55`, `_56` (assertion on the speed of their own evaluator) and `DataDefinitionPerformanceTest.decodeFromDS`
(`NumberFormatException`). `SerializationTest.testLargeBinPerformance` fails only with the native runtime off.

## Tests that pass with the native runtime on and failed with it off

| Test | `TIMEOUT` (ms) | On: test (s) | Off: run (ms) |
|---|---|---|---|
| MUTE10_85 | 7100 | 0.86 | 8424 |
| MUTE10_83 | 1000 | 0.79 | 1838 |
| MUTE10_52 | 1300 | 0.73 | 1449 |
| MUTE10_50 | 150 | 0.15 | 849 |
| MUTE10_56 | 100 | 0.07 | 647 |
| MUTE10_55 | 100 | 0.07 | 583 |
| MUTE10_54 | 310 | 0.04 | 472 |
| MUTE10_48 | 115 | 0.09 | 134 |
| MUTE10_79 | 10 | 0.02 | 17 |
| MUTE10_84, MUTE10_08, MUTE10_80, MUTE10_45 | | | timed out in 1 of 3 runs |

## Other tests that run programs (median test time)

| Test | On (s) | Off (s) | Note |
|---|---|---|---|
| InterpreterTest.DOW_LEAVE_PERF | 1.11 | 27.43 | |
| InterpreterTest.DOW_PERF | 0.47 | 4.35 | |
| ProcedureCallBenchmark | 0.33 | 2.07 | |
| DSPerformanceTest.DSPERF01 | 2.07 | 2.00 | asserts a ratio only; 98% of its samples are in the data structure storage (`DataStructValue`) |
| DSPerformanceTest.DSPERF02 (and the `IndexedStringBuilder` comparison) | 0.06 (0.90) | 0.06 (0.90) | runs entirely on the old runtime (nothing in it is native) |
| MUTE10_06, MUTE10_82 | 1.93, 1.68 | 2.46, 2.42 | `CALL` with a 5 MB array parameter |
| MUTE10_87 | 0.73 | 3.75 | |
| MUTE10_38, MUTE10_36 | 0.02, 0.01 | 5.92, 3.52 | |
| MUTE10_43 | 0.92 | 0.15 | was 6 times slower with the native runtime, all in the native `%SCAN` (`indexOf` read the whole 30000-character variable, the old `String.indexOf` is vectorized). **Fixed**: the native search now stops at the blank tail of the string when the searched value is not all blanks; 0.02 s with the native runtime in a whole-suite run (alone: 0.76 s against 0.89 s off, parsing included) |
| MUTE10_01 | 0.63 | 0.53 | 1000 `CALL`s to programs that run on the old runtime |

## Statements handed to the old runtime

Per execution of the test (the twin doubles them). Only the programs where the old runtime executes more than a few
statements are listed; in every other performance program it executes at most a `SETON LR` or the last `EVAL` out of
the loop.

| Program | Statements delegated (kind: executions) | Statements the old runtime executes | Of them on data structures |
|---|---|---|---|
| MUTE10_07 | `CLEAR` 2 500 001, `EVAL` 600 000, `Z-ADD` 100 000 | 3 200 002 | 0 |
| MUTE10_02 | `DO` 1 (the whole loop) | 2 558 821 | 0 |
| MUTE10_01 | `CALL` 1000 | 2 404 001 (the called programs) | 0 |
| MUTE10_03 | `DO` 1 (the whole loop) | 7 675 | 0 |
| MUTE10_06, MUTE10_82 | `CALL` 500 each | 501 | 0 |
| DSPERF02 | none: the whole program is on the old runtime | 6 `CLEAR` | 6 (overlay array fields) |

Why:

- **MUTE10_07** (data are standalone zoned numbers, not structures, though named `S1`, `S2`...): `Z-ADD *ALL'9'` into
  a number (line 281) and `EVAL S5=*LOVAL`, `*HIVAL` into numbers (lines 143-148) are not native. They run in the
  loop, so the numbers they name stay with the old runtime, and the 25 `CLEAR`s of those numbers are handed over too.
  In the profile, the delegated statements take about a quarter of the run, the divisions about half (`NativeDiv`,
  and `DIV` through the old division `OldDivValue`).
- **MUTE10_02, MUTE10_03**: `DO *HIVAL`, a loop whose limit is a figurative constant, is not native: its whole body
  runs on the old runtime.
- **MUTE10_01, MUTE10_06, MUTE10_82**: `CALL` is never native.

**No statement on a data structure is handed to the old runtime in a loop of the performance suite.** The data
structure time the suite measures is inside native statements, which read and write the fields in the old runtime's
storage: DSPERF01 (a 1 MB structure blanked and written 1000 times) and MUTE10_78 and MUTE10_80 (fields of a structure
with `OCCURS`, which the native field access excludes: those statements reach the fields through the old runtime).

## Ranking

Slowest relative to the goal (native on): PERFPROC01 3.35, MUTE10_57 2.50, MUTE10_78 2.20, MUTE10_05 1.83,
MUTE10_07 1.49. All under 5. Of these, only MUTE10_78 involves data structures, and only MUTE10_07 has delegated
statements in its loop.

## Recommended data-structure items

The suite measures data structures in three programs only, so the data-structure phase will not move its total much.
The items, first to last:

| # | Item | Tests it should speed up | Expected gain |
|---|---|---|---|
| 1 | Fields of a data structure with `OCCURS` read and written natively (after `OCCUR`, `EVAL` of a number and of a string such as `%EDITC`), instead of through the old runtime | MUTE10_78, MUTE10_80 | MUTE10_78 from about 11 ms warm to an estimated 5 ms (`OCCUR` alone, MUTE10_79, takes under 1 ms warm); the first (cold) run, which the test measures, stays above its 10 ms `TIMEOUT` because of JIT warm-up |
| 2 | A performance program for data structures in loops, the way client programs use them: plain fields, `DS.FIELD` of `QUALIFIED` and `LIKEDS` structures, data structure arrays `DS(I).FIELD`, overlays | (new) | none by itself: today no performance test covers them (qualified arrays and arrays of structures are still on the old runtime), so the gain of items 3 and 4 cannot be measured without it |
| 3 | Data structure arrays and qualified arrays (`DS(I).FIELD`), still on the old runtime | the program of item 2 | the largest expected gain in client programs; to be measured with item 2 |
| 4 | A whole structure assigned natively (`EVAL DS = *BLANK`) and long string fields written without rebuilding the field value | DSPERF01 | DSPERF01 is bound by copying 2 MB per iteration: at most about 2 times on its 1.85 s loop; the test asserts a ratio only |
| 5 | `CLEAR` of overlay array fields of a structure | DSPERF02 | under 50 ms; coverage rather than speed |

Larger gains on the suite are outside the data-structure phase (phase 1 items): figurative constants into numbers
(`Z-ADD *ALL'9'`, `EVAL N = *LOVAL`, `*HIVAL`), which would make the 25 `CLEAR`s of MUTE10_07 native too (about a
quarter of its 1489 ms, bringing it close to its 1000 ms `TIMEOUT`); the speed of native divisions (about half of
MUTE10_07 and almost all of MUTE10_83); the native `%SCAN`, 6 times slower than the old one on MUTE10_43 (fixed since, see the table); and
`DO *HIVAL` (MUTE10_02, MUTE10_03, which pass).
