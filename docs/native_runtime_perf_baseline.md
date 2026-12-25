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

## Data-structure programs

Added on 2026-12-21 (item 2 above), measured at commit `9618856af` plus these programs. The suite measured data
structures in three programs only; DSPERF03 to DSPERF07 (`rpgJavaInterpreter-core/src/test/resources`, run by
`DSPerformanceTest`, category `PerformanceTest`) do in loops what business programs do with structures, and each
displays a checksum that the test checks, the same on both runtimes. Times: `testPerformance` on `DSPerformanceTest`,
3 runs with the native runtime on and 3 off, alternated; median JUnit time (parsing included, about 0.1 s). Delegation:
the throwaway counting build described above, native runtime on. Profile: Java Flight Recorder, native runtime on, one
test per JVM; the shares are of the samples outside parsing.

| Program | What it does in its loop | On (s) | Off (s) | Statements handed to the old runtime (line: kind, executions) |
|---|---|---|---|---|
| DSPERF03 | `QUALIFIED` and `LIKEDS` structures: `DS.FIELD` numbers and strings written and read, sums into the fields of a second structure, strings built from fields, 300 000 times | 0.59 | 0.53 | none |
| DSPERF04 | array fields of a `QUALIFIED` structure (`QD.COD(J)`) and arrays overlaying an array of records (`ACOD(J)`, `ADES(J)`, `AQTA(J)`), 300 000 element reads and writes | 0.49 | 0.46 | 42 `EVAL SUM = SUM + QD.COD(J) + ...` 300 000; 46 `EVAL QD.COD(J) = QD.COD(J) + 1` 300 000; 28, 29 `EVAL QD.COD(J)`, `QD.DES(J) =` 1000 each; 31, 32 `EVAL ADES(J)`, `AQTA(J) =` (overlay arrays not at position 1) 1000 each |
| DSPERF05 | a record with fields over a date (`OVERLAY`): `CLEAR REC`, `EVAL SAV = REC` (`LIKEDS`), `EVAL BUF = REC`, `MOVEL BUF REC`, 300 000 times | 0.52 | 0.51 | 36 `EVAL SAV = REC` 300 000; 37 `EVAL BUF = REC` 300 000; 39 `MOVEL BUF REC` 300 000 (`CLEAR REC` and the overlay fields are native) |
| DSPERF06 | a structure with `OCCURS(500)`: `OCCUR`, then fields read, compared and written, 300 000 times | 0.23 | 0.19 | none |
| DSPERF07 | a structure passed to a procedure by reference (as a string of its length; the procedure copies it into a local structure and back), 100 000 calls | 0.39 | 0.38 | 33 `EVAL TOT = TOT + CALC(ORD)` 100 000: the whole procedure runs on the old runtime, because of `EVAL LOC = O` and `EVAL O = LOC` (whole structures in a procedure) |

**The native runtime gives nothing on these programs, and is 5 to 20% slower on DSPERF03 and DSPERF06, where every
statement is native.** In both, about half of the run is reading the fields out of the old runtime's storage:
`DataStructValue.get` cuts the field out of the structure's string, `coerce` decodes it (`decodeFromZoned`, which builds a
`BigDecimal`), and the native expression then turns that into a `long` (DSPERF03: 50% of the samples in
`DataStructValue.get`, 40% in `decodeFromZoned` alone; DSPERF06: 43% and 34%). Writing is cheaper (`DataStructValue.set`
5%). A numeric field is also decoded again by `isDecimal()` (`QualifiedFieldNumber`, `FieldNumber`), which reads the
whole field to learn whether the value is a decimal. In DSPERF04, DSPERF05 and DSPERF07 the delegated statements take
most of the run (counting build: 0.30 s, 0.17 s and 0.38 s of it).

Parser limits found while writing them: a qualified data structure array element (`ART(I).COD`, from `QUALIFIED
DIM(n)`) does not parse in fixed format (`mismatched input '.'`); a `LIKEDS` parameter of a prototype fails with a
`NullPointerException` (the old `InterpreterTest.executePROCEDURE_N` is ignored for it). DSPERF04 and DSPERF07 use the
closest forms that parse.

### Item 1 done: numeric fields read and written in place

Commit after `2a9c84d9d` (2026-12-21): zoned and packed fields (plain and `DS.FIELD`) are decoded from and encoded
into the characters of their structure (see [native_runtime.md](native_runtime.md), "Data the native runtime does not
hold"). `testPerformance` on `DSPerformanceTest` and MUTE10_78/80, native runtime on, 3 runs before and 3 after,
alternated; medians (s):

| Program | Before | After |
|---|---|---|
| DSPERF03 | 0.53 | 0.25 |
| DSPERF06 | 0.22 | 0.08 |
| DSPERF05 | 0.51 | 0.42 |
| DSPERF01 | 1.85 | 1.85 |
| MUTE10_80 | 0.04 | 0.05 |

DSPERF03 and DSPERF06 now run faster with the native runtime than with the old one (0.53 and 0.19 s off). DSPERF01
does not change: its time is in whole-structure and long string fields, not numeric fields. MUTE10_78 and MUTE10_80
take a few tens of milliseconds, mostly JIT warm-up (MUTE10_78 run alone, first in its JVM, exceeds its 10 ms
`TIMEOUT` before and after). The whole `testPerformance` suite, native on, once: 83.8 s, the same 22 failures as the
baseline (the noise band of the sum is 80 to 88 s).

### Item 2 done: elements of qualified array fields

Commit after `e47279649` (2026-12-22): elements of array fields named by a qualified name (`QD.COD(J)`, of
`QUALIFIED`, `LIKEDS` and `OCCURS` structures) are read and written natively as those of a plain structure, and the
zoned and packed elements of any array field of a structure (`QD.COD(J)`, `ACOD(J)`) are decoded from and encoded into
the characters of the structure at the element the index gives (see [native_runtime.md](native_runtime.md)). No
statement of DSPERF04 is handed to the old runtime any more (the overlay array writes at lines 31 and 32 were
delegated only because the delegated `QD.COD(J)` statements of the same loop made `J` a variable the old runtime
holds). `testPerformance` on `DSPerformanceTest`, native runtime on, 3 runs before and 3 after, alternated; medians
(s). The machine ran slower than on 2026-12-21 (DSPERF01 2.56 s against 1.85), so compare within the table:

| Program | Before | After |
|---|---|---|
| DSPERF04 | 0.51 | 0.30 |
| DSPERF03 | 0.29 | 0.30 |
| DSPERF05 | 0.40 | 0.35 |
| DSPERF06 | 0.10 | 0.09 |
| DSPERF07 | 0.39 | 0.40 |
| DSPERF01 | 2.56 | 2.54 |

With the native runtime off, once, same machine: DSPERF04 0.44 s (native now 0.30), DSPERF03 0.54, DSPERF05 0.52,
DSPERF06 0.19, DSPERF07 0.38. The other changes in the table are noise (DSPERF05 has no array). What is left in
DSPERF04 natively is mostly the string elements (`ADES(J) = QD.DES(J)`), still read through the old runtime's
`ProjectedArrayValue.getElement` (a substring and `coerce` per element).

### Item 3 done: whole-structure moves

Commit after `2256d5b79` (2026-12-22): `EVAL DS1 = DS2`, `EVAL STRING = DS`, `EVAL DS = string` and `MOVE`/`MOVEL`
of a string or a structure into a structure (and of a structure into a string, a field or a number) run natively,
with the old runtime's results (see [native_runtime.md](native_runtime.md): `EVAL DS1 = DS2` shared the storage as
the old runtime did then; since issue #978 was fixed on develop and merged, 2026-12-22, it gives the target a new copy,
as the old runtime's `copyDataStructure`; the characters of a structure are copied in bulk). No statement of DSPERF05 is
handed to the old runtime any more. `testPerformance` on `DSPerformanceTest`, native runtime on, 3 runs before and 3
after, alternated; medians (s):

| Program | Before | After |
|---|---|---|
| DSPERF05 | 0.35 | 0.32 |
| DSPERF03 | 0.30 | 0.30 |
| DSPERF04 | 0.31 | 0.31 |
| DSPERF06 | 0.10 | 0.10 |
| DSPERF07 | 0.38 | 0.40 |
| DSPERF01 | 2.62 | 2.63 |

With the native runtime off, once, same machine: DSPERF05 0.51 s (native now 0.32), DSPERF03 0.54, DSPERF04 0.44,
DSPERF06 0.19, DSPERF07 0.37. The gain on DSPERF05 is smaller than the 0.17 s the counting build gave the three
delegated statements: that build overstated them (it counts every statement the old runtime runs). A profile (Java
Flight Recorder, 1 ms) of DSPERF05 alone, outside parsing, has 121 samples before and 86 after; before, the delegated
statements (`InternalInterpreter.execute`, `movel`, `assign`) were about 15% of them, after the moves do not show
among the top frames. What is left is mostly `CLEAR REC` (two a record, 23 to 27% of the samples before and after:
new blank storage built by `DataStructValueBuilder.create`, which counts the fields of the type each time, then each
numeric field encoded as zero by `clearFields`), the symbol table lookups of the structure (12%), and the parsing
(about 0.1 s of the JUnit time). DSPERF07, which runs no new code (its procedure stays on the old runtime), is 0.02
s slower in the suite run: alone in its JVM it takes the same time before and after (1.37 s, cold, 3 runs each), and
its profile is the same. In the suite it runs after DSPERF05, whose delegated statements used to warm up the old
runtime's code it runs.

### Item 4 done: structures local to procedures

Commit after `5e55d337d` (2026-12-22): data structures local to a native procedure (`QUALIFIED`, `LIKEDS`, `INZ`)
live in a slot of the frame, new at every call, with their `DS.FIELD` read and written as those of the program's
structures and whole moves to and from strings and structures of the program; a structure of the program passed by
reference to a fixed-length string parameter of a procedure called in an expression gets the parameter back at the
end of every call, as the old runtime gives it (see [native_runtime.md](native_runtime.md)). DSPERF07 no longer hands
anything to the old runtime: its procedure `CALC` (100 000 calls) runs natively. `testPerformance` on
`DSPerformanceTest`, native runtime on, 3 runs before and 3 after, alternated; medians (s):

| Program | Before | After |
|---|---|---|
| DSPERF07 | 0.41 | 0.11 |
| DSPERF03 | 0.30 | 0.30 |
| DSPERF04 | 0.31 | 0.32 |
| DSPERF05 | 0.33 | 0.32 |
| DSPERF06 | 0.10 | 0.10 |
| DSPERF01 | 2.61 | 2.63 |

With the native runtime off, once, same machine: DSPERF07 0.37 s (native now 0.11), DSPERF03 0.52, DSPERF04 0.43,
DSPERF05 0.49, DSPERF06 0.20. The gain is the cost of an old call: a `FunctionInterpreter`, its symbol table and the
initialization of every variable at each of the 100 000 calls, where the native call sets a few slots and builds
the local structure's storage. The other changes are noise.

### Item 5 done: CLEAR of a whole structure through its cleared image

Commit after `c89e0d561` (2026-12-22): `CLEAR` of a whole data structure copies the image of its cleared storage,
computed once at compile time with the old runtime's own `clearFields` over blank storage (the image depends on the
layout only; the old order of the fields decides which of the fields over each other wins), into new storage for the
structure (as the old runtime, issue #978), or over the current occurrence of a structure with `OCCURS`; in the main
program and in procedures (a structure of the program, or one of their own: `CLEAR` and `RESET` of a local structure
no longer keep the procedure on the old runtime). See [native_runtime.md](native_runtime.md). Before, each `CLEAR`
built blank storage, then encoded each numeric field as zero through `coerce` and a `BigDecimal`.
`testPerformance` on `DSPerformanceTest`, native runtime on, 3 runs before and 3 after, alternated; medians (s):

| Program | Before | After |
|---|---|---|
| DSPERF05 | 0.34 | 0.19 |
| DSPERF03 | 0.30 | 0.31 |
| DSPERF04 | 0.33 | 0.33 |
| DSPERF06 | 0.09 | 0.09 |
| DSPERF07 | 0.10 | 0.11 |
| DSPERF01 | 2.54 | 2.54 |

DSPERF05 has two `CLEAR REC` per iteration (600 000 in all): the gain, 0.15 s, is larger than the 25% of the profile
before (about 0.1 s of its time outside parsing), probably because the old `CLEAR` also allocated (a `BigDecimal`
and two strings per numeric field) and paid for garbage collection outside its own samples (not measured). DSPERF07 runs no `CLEAR`: alone
in its JVM it takes the same time before and after (1.04 and 1.06 s, cold, 3 runs each); the 0.01 s in the suite run
is the order of the tests (it runs after DSPERF05, which used to warm up the old runtime's code that DSPERF07 runs).
The others do not change: they have no `CLEAR`.

### Item 6 done: string fields written in place

Commit after `a3a983887` (2026-12-22): a fixed-length string field of a structure (not `VARYING`; an `A` field too,
which the old runtime coerces the same way), plain or `DS.FIELD`, assigned by `EVAL`, `EVALR`, `XLATE`, `SUBST` or
`%EDITC`, is written straight into the storage of the structure: the characters of the value cut to the field
(`DataStructValueBuilder.setChars`, new), then blanks to its end. See [native_runtime.md](native_runtime.md). Before,
the old runtime's `DataStructValue.set` built the field as a string of its whole length, one character at a time for
an `A` field (`toDataStructureValue` of a `CharacterType`: 76% of DSPERF01), then replaced it in the storage.
`testPerformance` on `DSPerformanceTest`, native runtime on, 6 runs before and 6 after, alternated in two sets of 3;
medians (s); DSALOOP is the loop of DSPERF01 alone, as the program measures it:

| Program | Before | After |
|---|---|---|
| DSPERF01 | 2.55 | 1.11 |
| DSPERF01, DSALOOP | 1.73 | 0.28 |
| DSPERF03 | 0.31 | 0.28 |
| DSPERF04 | 0.32 | 0.32 |
| DSPERF05 | 0.20 | 0.18 |
| DSPERF06 | 0.10 | 0.10 |
| DSPERF07 | 0.11 | 0.12 |

The estimate (0.3 s) holds for the loop: the rest of DSPERF01's 1.1 s is the start of the JVM's first test (parsing
and JIT warm-up of the whole interpreter), and DSBLOOP (5 ms). Native off, DSPERF01 stays at 2.56 s (DSALOOP 1.75 s).
A first version that wrote the blanks with `StringBuilder.replace` took 1.0 s more: `replace` moves all the characters
after the range at every call, even when the length does not change (JDK 21 `AbstractStringBuilder.shift`), so on a
1 MB structure every write moved up to 900 KB. The field is now compared with blanks in blocks of 1024 characters
(`Arrays.mismatch`) and only what is not blank is blanked; after `EVAL DSA = *BLANK` nothing but the value is written.
DSPERF07 (a 10-character `LOC.COD` written 100 000 times, now one character at a time) is 0.11 before and 0.11 to
0.15 after in the suite, 1.045 and 1.06 s alone in its JVM (cold): within the noise; writing short fields through one
`replace` of a string (an allocation) instead gave the same times, so it was not kept. Native off, DSPERF03 0.55,
DSPERF04 0.46, DSPERF05 0.52, DSPERF06 0.19, DSPERF07 0.39: unchanged.

### Item 7 done: the storage of a structure kept by the frame

Commit after `c480753c0` (2026-12-22): the native runtime keeps the storage of each structure it reads from the
symbol table (`Frame.structureOf`, an identity map per frame) and reads the table again only when its new
`SymbolTable.version` changed (any value stored, removed or cleared in it). See [native_runtime.md](native_runtime.md).
The gain is small. `testPerformance` on `DSPerformanceTest`, native on, 3 runs before and 3 after, alternated: the
single test times are within the noise (DSPERF03 0.30 before, 0.32 after; DSPERF05 0.19 and 0.21; parsing and JIT
warm-up dominate). The same programs run 12 times in one JVM, median of the last 8, 4 runs before and 4 after,
alternated, medians (ms):

| Program | Before | After |
|---|---|---|
| DSPERF03 | 130 | 122 |
| DSPERF04 | 158 | 153 |
| DSPERF05 | 120 | 119 |
| DSPERF06 | 59 | 57 |
| DSPERF07 | 51 | 51 |

Why not the 28% expected: in a warm JVM the symbol table lookups were 16% of the native samples (425 of 2679 in a
1 ms JFR profile of the warm loop), not 28% (the cold profile); the identity map and the version check that replace
them still cost about 9% (`IdentityHashMap.get`, the entry); DSPERF05 gives `REC` new storage at every iteration
(`CLEAR`, `EVAL SAV = REC`, `MOVEL`), so it misses every time. What is left of item 7: an index per structure given
at compile time (as the work buffers have) instead of the identity map; string fields read through
`getGlobalSymbolTable()[field]` (`oldValueOf`, 4%) still hash the container (with item 8). Native off: DSPERF03 0.53,
DSPERF05 0.50 s, unchanged.

### Item 8 done: string fields and elements read from the storage

Commit after `7bda18963` (2026-12-22): fixed-length string fields of a structure (plain, `DS.FIELD`, `LIKEDS`, local
to a procedure, current occurrence) and fixed-length string elements of array fields (`QD.DES(J)`, overlay arrays such
as `ADES(J)`) are copied straight from the storage of the structure into the work buffer of the expression
(`DataStructValueBuilder.getChars`), with start, size, step and number of elements computed when compiling, instead of
`DataStructValue.get`/`ProjectedArrayValue.getElement` (a substring, `coerce`, the element size per read) and, for plain
fields, the symbol table lookup of the container (`oldValueOf`). See [native_runtime.md](native_runtime.md). Native
on, 3 runs before and 3 after, alternated; the programs run 12 times in one JVM, median of the last 8, medians (ms):

| Program | Before | After |
|---|---|---|
| DSPERF03 | 131 | 120 |
| DSPERF04 | 146 | 122 |
| DSPERF05 | 119 | 106 |
| DSPERF06 | 57 | 46 |
| DSPERF07 | 47 | 46 |

The single test times (`testPerformance` on `DSPerformanceTest`, same runs, medians, s) are within the noise, being
dominated by parsing and JIT warm-up: DSPERF03 0.31 before, 0.33 after; DSPERF04 0.33 and 0.37; DSPERF05 0.22 and
0.21; DSPERF06 0.10 and 0.10; DSPERF07 0.14 and 0.14 (the after runs varied from 0.27 to 0.37 for DSPERF04). Native
off, once: DSPERF03 0.54, DSPERF04 0.46, DSPERF05 0.52, DSPERF06 0.20, DSPERF07 0.39 s, unchanged.

### Item 9 done: CLEAR without the default builder callback

Commit after `e990125b6` (2026-12-22): the new storage `CLEAR` gives a whole structure is created without calling the
configuration's builder callback when the callback is the default one (now one shared instance,
`defaultCreateDataStructValueBuilder`, recognized by identity): the builder it would choose (a `StringBuilderWrapper`,
or an `IndexedStringBuilder` with its chunk size for 100 fields or more, all arrays) is decided once when compiling,
instead of counting the fields of the type at every `CLEAR`. A callback set by the client is still called at every
`CLEAR`, as the old runtime calls it. A structure local to a native procedure now gets its storage at every call as
the old runtime gives it after the first call (a copy of the template of initial values: a `StringBuilderWrapper`,
without the callback); before, the native runtime called the callback at every call, which a counting callback showed
(16 calls against 13 on the old runtime for NATIVE317). See [native_runtime.md](native_runtime.md). Native on, 6 runs
before and 6 after, alternated (3 before-first, 3 after-first); the programs run 12 times in one JVM, median of the
last 8, medians (ms):

| Program | Before | After |
|---|---|---|
| DSPERF05 | 110 | 104.5 |
| DSPERF07 | 48.5 | 46 |
| DSPERF03 | 125.5 | 119.5 |
| DSPERF04 | 125 | 128.5 |
| DSPERF06 | 49 | 49.5 |

DSPERF05 (600 000 `CLEAR`) is faster in every run after (102 to 105 ms) than in every run before (106 to 118 ms):
about 5%, close to the 7% the profile gave the callback. DSPERF07 (a local structure at each of 100 000 calls) gains
about 2 ms. DSPERF03, DSPERF04 and DSPERF06 run no `CLEAR` and no procedure: their differences are noise (DSPERF03
varied from 113 to 130 ms before). The single test times are within the noise (DSPERF05 0.17 to 0.26 s both ways).

### After item 9: the data-structure phase is done

Measured on 2026-12-22 at the commit of item 9: the programs run 12 times in one JVM (median of the last 8) and the
single test times, 3 runs with the native runtime on and 3 off, alternated; medians.

| Program | Warm on (ms) | Warm off (ms) | Off / on | Test on (s) | Test off (s) |
|---|---|---|---|---|---|
| DSPERF01 | | | | 0.32 | 1.75 |
| DSPERF03 | 122 | 399 | 3.3 | 0.21 | 0.46 |
| DSPERF04 | 127 | 318 | 2.5 | 0.26 | 0.43 |
| DSPERF05 | 113 | 516 | 4.6 | 0.17 | 0.55 |
| DSPERF06 | 49 | 186 | 3.8 | 0.06 | 0.20 |
| DSPERF07 | 47 | 251 | 5.3 | 0.11 | 0.28 |

(DSPERF01 measures its own loops, not run warm; its first-test time depends on the order of the tests in the JVM,
0.24 to 1.07 s with the native runtime on.) No statement on a structure is handed to the old runtime in any loop of
these programs or of the MUTE performance tests, and every one of them is now 2.5 to 5 times faster warm with the
native runtime than with the old one (before the phase, the native runtime was 5 to 20% slower on DSPERF03 and
DSPERF06). **The data-structure phase is done.** What is left on structures is small: an index per structure given at
compile time instead of the identity map of `Frame.structureOf` (about 9% of DSPERF03, item 7), `oldValueOf` of a
varying string field (hashes the container), `EVAL DS = *BLANK` as a fill (the old runtime gives new storage, #978).

After the develop merge of 2026-12-22 (`EVAL DS1 = DS2` now gives the target a new copy, #978; `%ABS` on the decimal
value, #956): `testPerformance` on `DSPerformanceTest`, native runtime on, 3 runs, medians of the test times (s):
DSPERF01 1.12, DSPERF03 0.28, DSPERF04 0.32, DSPERF05 0.19, DSPERF06 0.08, DSPERF07 0.13, as before within the noise
(DSPERF05, 300 000 `EVAL SAV = REC` among its statements, 0.17 to 0.20 s before). The copy (`DataStructValue.copyAs`)
costs about what the shared assignment did there: the structure of DSPERF05 is short.
Item 10 (fields of a structure with `OCCURS`) needs nothing more for the programs measured: the scalar fields of the
current occurrence are read and written in place since items 1, 6 and 8 (DSPERF06 3.8 times faster than the old
runtime); only an array field of such a structure named without the structure (`ARR(I)`, `oldArrayOf`) still goes
through the old runtime, which no performance program uses.

The MUTE performance tests that still time out, same runs (`MUTEExamplesTest`, the time the interpreter measures, as
in its `InterpreterTimeoutException`, 2 runs on and 2 off, ms):

| Test | `TIMEOUT` | On | Off | On / `TIMEOUT` | Structures | Where the time goes |
|---|---|---|---|---|---|---|
| PERFPROC01 | 20 | 69 to 86 | 366 to 377 | 3.5 to 4.3 | none | procedure calls; the first run in the JVM, JIT warm-up (the `*Compiled` twin, run second, is under 2) |
| MUTE10_57 | 260 | 699 to 714 | 13 932 to 15 335 | 2.7 | none | 10 million iterations of 21 integer `EVAL`s, all native (about 3 ns a statement): the cost of the statement loop itself |
| MUTE10_78 | 10 | 21 to 25 | 51 to 52 | 2.1 to 2.5 | `OCCURS(100000)`, all native | cold JIT (warm about 11 ms, see the baseline) |
| MUTE10_05 | 100 | 198 to 205 | 289 to 314 | 2.0 | none | one `CALL` of a program that runs natively: the call and the start of the called program |
| MUTE10_07 | 1000 | 1352 to 1388 | 1851 to 1864 | 1.4 | none (standalone numbers named `S1`...) | `Z-ADD *ALL'9'`, `EVAL N = *LOVAL`/`*HIVAL` into numbers delegated in the loop, which hand the 25 `CLEAR`s of those numbers to the old runtime too; divisions (`NativeDiv`, `DIV`) |

Only MUTE10_78 has a structure, and its loop is native and bound by the cold JIT: none of the remaining time-outs is
a data-structure cost.

### Next phase: candidates, ranked

| # | Item | Tests | Expected gain |
|---|---|---|---|
| 1 (done) | Figurative constants into numbers natively (`Z-ADD *ALL'9'`, `EVAL N = *LOVAL`, `*HIVAL`), so that the numbers they name are no longer held by the old runtime and the 25 `CLEAR`s of MUTE10_07 become native | MUTE10_07 | about a quarter of its 1.37 s (the delegated statements' share of the profile): to about 1.0 s, its `TIMEOUT` |
| 2 (done) | Faster native divisions (`NativeDiv`, `DIV` through the old `OldDivValue`) | MUTE10_07, MUTE10_83 | done: warm MUTE10_07 from about 700 to 143 ms, MUTE10_83 from about 700 to 126 ms |
| 3 (done, small) | The start of a native procedure or program call (frame, slots, initial values, `CALL` of a program) made cheaper, and less code to warm up on the first call | PERFPROC01, MUTE10_05 | done: both are bound by one-time costs (see item 3 below); `EXSR` cheaper: warm MUTE10_07 126 to 113 ms, MUTE10_83 111 to 103 ms |
| 4 (done) | The statement loop itself (dispatch per statement, about 3 ns) | MUTE10_57 | done: runs of plain copies fused into one statement, warm MUTE10_57 from 331 to 169 ms, under its `TIMEOUT` |
| 5 | Remaining structure costs: compile-time index per structure instead of the identity map | DSPERF03, DSPERF05 | about 9% of DSPERF03 warm (about 10 ms) |

### Perf-suite item 1 done: figurative constants into numbers

Commit after `ffcbfc519` (2026-12-22). Handed to the old runtime by MUTE10_07 before (the counting build, native
runtime on, per execution of the test): the 6 `EVAL S5/S6/S8 = *LOVAL`/`*HIVAL` (600 000), `Z-ADD *ALL'9' S2`
(100 000), and 25 `CLEAR`s (2 500 001): 24 of S2, S5, S6 and S8, which those statements named, so that the numbers
stayed with the old runtime, and `CLEAR S9`, a number of 21 digits, which `CLEAR` did not handle natively; plus
`SETON LR`. After: `SETON LR` only.

`EVAL`, `Z-ADD`, `MOVE` and `MOVEL` of `*ZEROS`, `*BLANKS`, `*HIVAL`, `*LOVAL` and `*ALL'x'` into a number the native
runtime holds now store a value computed once when compiling, by the old runtime's own `coerce`, `canBeAssigned`
and `coerceForStore` (its bugs included: `*ALL'9'` into a packed 5 0 is 999); into fields, `DS.FIELD` and elements
the constant goes to the old assignment, as `MOVE` already did. `CLEAR` of a number of more than 18 digits is native.
See [native_runtime.md](native_runtime.md).

Native on, 4 runs before and 4 after, alternated (2 before-first, 2 after-first). Warm: the program run 12 times in
one JVM, the time of its loop as it displays it, median of the last 8. Test: the JUnit time of
`MUTEExamplesTest.executeMUTE10_07` run alone (parsing included), and the time of the loop the interpreter compares
with `TIMEOUT(1000)`.

| | Before | After |
|---|---|---|
| Warm (ms) | 1156.5, 1195.5, 1220, 1213 | 662, 670.5, 658.5, 670.5 |
| Test (s) | 2.19, 2.22, 2.24, 2.25 | 1.69, 1.71, 1.69, 1.74 |
| Loop against `TIMEOUT(1000)` (ms) | timeout (1352 to 1388 at item 9) | 744 to 756 |

MUTE10_07 now meets its `TIMEOUT`, warm 1.8 times faster: more than the quarter of the profile the delegated
statements took, since each of them also synchronized the slots of the numbers it named before and after running.
Once under the `TIMEOUT` the test reached its output check, which expected no output while the program displays the
time of its loop: it now matches that line, as for MUTE10_05A and MUTE10_08A.

Whole `testPerformance`, native on, once after: 221 tests, 201 passed, 20 failed (199 and 22 at the last checkpoint:
MUTE10_07 and its `*Compiled` twin pass now), sum of the test times 79.9 s. MUTE10_50 (`TIMEOUT(150)`, a loop of `CAT`, no number)
timed out in that run; run alone it passes before and after (before 0.89 and 0.90 s, after 0.89 and 0.92 s): the order of the
tests in the JVM. What is left in MUTE10_07 is mostly division (`NativeDiv`, `DIV` through the old `OldDivValue`):
the next item.

### Perf-suite item 2 done: faster native division

Profile before (Java Flight Recorder, 1 ms, native runtime on, MUTE10_07 then MUTE10_83 run 12 times each in one
JVM): 91% of the samples (7690 of 8433) were in `NativeDiv.exec`, the `DIV` statement and its `MVR`: almost all in
`BigDecimal.divide` with `MathContext.DECIMAL128` (Knuth division of `BigInteger`s, then the stripping of the zeros
of an exact quotient), the rest in `setScale`. `EVAL` of a division was already computed on longs (`EvalDivExpr`).

`DIV`, its `MVR` and the quotient of a `DIV` into a field (`OldDivValue`) are now computed on Java longs when the
operands, the dividend and divisor brought to the scale of the quotient, and the remainder fit one; the powers of ten
they need are fixed when compiling. The result is the old one exactly, not only close: the old runtime rounds the
quotient to 34 digits before truncating (or rounding by `(H)`) it to the target, and that rounding can change the
truncation, or a rounding at a half, only for a dividend of more than 33 digits, which a long never is. Anything else
(a big operand that does not fit a long, an overflow, a division by zero) divides on `BigDecimal` as before; the
result is checked against the target on its long (digits, and the byte range of an integer or unsigned target).
See [native_runtime.md](native_runtime.md).

Native on, 4 runs before and 4 after, alternated (2 before-first, 2 after-first). Warm: the program run 12 times in
one JVM, wall time of a run, median of the last 8. Test: the JUnit time of the test run alone, parsing included.

| | Before | After |
|---|---|---|
| MUTE10_07 warm (ms) | 659, 720.5, 719.5, 724 | 143, 145, 142.5, 141 |
| MUTE10_83 warm (ms) | 644.5, 701.5, 701, 703 | 126, 127.5, 126, 125 |
| MUTE10_07 test (s) | 1.95, 1.89, 1.80, 1.69 | 1.26, 1.26, 1.22, 1.21 |
| MUTE10_83 test (s) | 1.81, 1.91, 1.83, 1.64 | 1.27, 1.28, 1.05, 1.20 |

Warm, both programs run about 5 times faster; the test times, which include parsing and the JIT warm-up of the
first run, drop by about a third. In the profile after, the division is 10% of the samples (74 of 708, now
`LongQuotient.quotient`); the rest is the native statements themselves (`Assign`, `FixedAssign`, `CLEAR`) and `EXSR`,
which looks the subroutine up in a `LinkedHashMap` and records it in a `HashMap` at every call (11% of the samples).

Whole `testPerformance`, native on, once after: 221 tests, 201 passed, 20 failed (as after item 1: MUTE10_50 passed
this time, MUTE10_05 failed once of its two runs, both bound by the order of the tests and JIT warm-up), sum of the
test times 74.3 s (79.9 s after item 1). MUTE10_07 and MUTE10_83 were already under their `TIMEOUT`; none of the
remaining failures is a division.

### Perf-suite item 3 done: where the start of a call goes

Profile first (Java Flight Recorder, 1 ms, native runtime on; the program run once in a new JVM, as the test does,
and 12 to 150 times in one JVM; plus clocks around the compile and the run of each program). In the cold run, the
time the `TIMEOUT` measures (the main body, `execute(MainBody)`) is almost all one-time cost:

| | PERFPROC01 (`TIMEOUT` 20 ms) | MUTE10_05 (`TIMEOUT` 100 ms) |
|---|---|---|
| Measured, cold, alone in the JVM | 119 to 125 ms | 365 to 385 ms |
| Measured, warm (the program parsed again at each run) | 14 ms | 26 ms |
| Native compile, cold / warm | 62 to 75 ms / 2.6 to 3.3 ms | MUTE10_05A: 7 ms / 0.4 ms |
| Run, cold / warm | 50 to 55 ms / 11 ms | MUTE10_05A: 48 ms / 7 ms |
| Where the cold time goes | the compile: about 250 classes of the native runtime loaded; the procedures resolved when the compiler first looks them up (they are resolved lazily, so in the measured time on both runtimes), and Kotlin reflection run for the first time on the 23 kinds of nodes only the procedures have (kolasu `containmentProperties`, about 1.3 ms each: 31 ms); the run: code not yet compiled by the JIT | parsing MUTE10_05A, which the `CALL` finds and parses inside the measured time: 77% of the samples (ANTLR), about 310 ms cold and 20 ms warm |

The cost per call is small: in PERFPROC01 warm (38 700 calls in 11 ms) the time goes to the arithmetic of the
procedures (`Power.exact`, `rescale`, `BigDecimal`), not to the calls (`CallStep.run` 9% of the samples, the test
system interface's `findFunction` 6%, which the old runtime also calls at every call); MUTE10_05 makes one `CALL`.
Neither test can meet its `TIMEOUT` by making native calls cheaper: what is left is the JIT warm-up, class loading,
the lazy resolution of procedures and the parser, all outside the native runtime.

Changed (see [native_runtime.md](native_runtime.md)):

- the data each procedure reaches (`procedureData`, a walk of the whole procedure and of those it calls) is found once
  for each procedure name, for all the call sites and all the passes of a compile, instead of once per call site;
  `storageGroups` walks the expressions for calls only when some procedure has a structure parameter, and keys its
  maps by identity (a `CompilationUnit` is a data class, whose hash code walks its tree): warm compile of PERFPROC01
  from 3.2 to 2.6 ms (median of the last 10 of 20 runs, 2 JVMs each), the second to fifth runs from about 8 to 6 ms;
- `EXSR`: the subroutine stack and the analytics context read once per run of the program instead of three
  `ThreadLocal` reads per `EXSR`; the run counted in place in what the analytics context records for the subroutine
  (`SubroutineUsage`, kept by the `EXSR` as long as the context is the same) instead of a lookup, a new
  `UsageMeasurement` and a store in its map; `traceBlock` written out (no lambda allocated per `EXSR`). The old
  runtime's `recordSubroutine` counts in place too.

Native on, 4 runs before and 4 after, alternated (2 before-first, 2 after-first). Test: the JUnit time of the test run
alone in a new JVM, parsing included, and the time against the `TIMEOUT` when it fails. Warm: the time against the
`TIMEOUT` (the main body), the program run 12 times in one JVM (PERFPROC01, MUTE10_05, MUTE10_07, MUTE10_83 in that
order), median of the last 8.

| | Before | After |
|---|---|---|
| PERFPROC01 test (s), measured (ms) | 1.37, 1.42, 1.39, 1.39; 122, 119, 125, 119 | 1.39, 1.39, 1.37, 1.38; 118, 111, 121, 116 |
| MUTE10_05 test (s), measured (ms) | 1.04, 1.06, 1.07, 1.05; 370, 382, 385, 365 | 1.01, 1.03, 1.04, 1.05; 359, 362, 365, 369 |
| MUTE10_07 test (s) | 1.11, 1.08, 1.11, 1.12 | 1.08, 1.10, 1.07, 1.08 |
| MUTE10_83 test (s) | 1.10, 1.12, 1.11, 1.07 | 1.08, 1.08, 1.06, 1.09 |
| PERFPROC01 warm (ms) | 14, 14.5, 14.5, 14.5 | 14, 14, 14, 14 |
| MUTE10_05 warm (ms) | 26.5, 26.5, 26, 26 | 26, 25.5, 26, 26.5 |
| MUTE10_07 warm (ms) | 125, 127, 126.5, 125.5 | 115, 112, 113, 113.5 |
| MUTE10_83 warm (ms) | 109, 111, 111, 111.5 | 105, 100.5, 103, 104 |

`EXSR` is about a tenth faster where the programs run subroutines in their loops (MUTE10_07, MUTE10_83); PERFPROC01
and MUTE10_05 stay where their one-time costs put them, as the profile said. Whole `testPerformance`, native on, once
after: 221 tests, 203 passed, 18 failed (19 at the last checkpoint: MUTE10_78 passed this time, a cold-JIT test),
sum of the test times 72.9 s (78.1 s at the last checkpoint). Next: the statement loop of MUTE10_57.

### Perf-suite item 4 done: runs of plain copies

Profile first (Java Flight Recorder, 1 ms, native runtime on, MUTE10_57 run 8 times in one JVM). At the commit of
item 3 MUTE10_57 measured 345 ms against its `TIMEOUT(260)` (the item 9 figure, about 700 ms, was before the
perf-suite items), warm 331 ms: 1.5 ns per statement for its 220 million statements. 93% of the samples were in
`CopyVar.exec` (`EVAL $VARnn = $X`, inlined into `Wrapped.exec` and the statement loop of `execBlock`), 5% in the
`DOU` condition, 2% in `$X = $X + 1`: no per-statement check (the interrupt is tested once per block, the timeout
once at the end of the main body, as before), no boxing (the slots are `long` arrays already), and the `DOU` limit is
a constant. The cost is the call of each statement through the statement loop and its error wrapper, and the three
reads of the frame's arrays each copy makes.

Changed (see [native_runtime.md](native_runtime.md)): two or more `CopyVar` in a row in a block are one `CopyRun`,
which copies them in their order with the arrays of the frame read once, and reads the source once when all the
copies read the same variable and none writes it; a copy, which cannot fail, is no longer wrapped for its error line.
Tried first: the run without the single-source case gave warm 222 ms; with it, 169 ms.

Native on, 4 runs before and 4 after, alternated (2 before-first, 2 after-first). Test: the JUnit time of the test run
alone in a new JVM, parsing included, and the time against the `TIMEOUT` when it fails. Warm: MUTE10_57, MUTE10_07,
MUTE10_83, PERFPROC01 and DSPERF03 run 12 times each in one JVM, in that order; the loop time the program displays
(MUTE10_57, MUTE10_07) or the wall time of a run (the others, parsing included), median of the last 8.

| | Before | After |
|---|---|---|
| MUTE10_57 test (s), measured (ms) | 1.14, 1.15, 1.17, 1.16; 345 each time | 0.97, 0.98, 0.98, 0.99; under 260 (the first run in a JVM displays 154 to 156) |
| MUTE10_07 test (s) | 1.09, 1.07, 1.10, 1.07 | 1.09, 1.07, 1.08, 1.09 |
| MUTE10_83 test (s) | 1.07, 1.06, 1.05, 1.12 | 1.09, 1.10, 1.07, 1.07 |
| PERFPROC01 test (s) | 1.40, 1.39, 1.43, 1.43 | 1.40, 1.41, 1.37, 1.39 |
| MUTE10_57 warm (ms) | 332, 330, 331, 330 | 170, 169, 169.5, 169 |
| MUTE10_07 warm (ms) | 93, 94, 94, 91 | 104, 104, 109.5, 104.5 |
| MUTE10_83 warm (ms) | 152.5, 154, 152, 153 | 159.5, 164.5, 169, 161 |
| PERFPROC01 warm (ms) | 295, 302.5, 307.5, 299.5 | 289, 303, 307.5, 301 |
| DSPERF03 warm (ms) | 120, 119, 121.5, 120 | 118.5, 120, 116, 118.5 |

MUTE10_57 is twice as fast warm and meets its `TIMEOUT`. MUTE10_07 and MUTE10_83, which have no run of copies, are
slower warm only after MUTE10_57 in the same JVM (the statement loop and the error wrapper, shared by all programs,
are compiled by the JIT for what MUTE10_57 ran through them first): run without MUTE10_57, 2 runs each alternated,
MUTE10_07 warm is 91 and 91 ms before, 92.5 and 91 after, MUTE10_83 (wall) 156.5 and 160 before, 155 and 156.5 after;
their test times, one test per JVM, do not move. Whole `testPerformance`, native on, once after: 221 tests, 204
passed, 17 failed (18 after item 3: MUTE10_57 and its `*Compiled` twin pass now; MUTE10_05's `*Compiled` twin, bound by
the JIT warm-up, passed this time), sum of the test times 74.1 s (72.9 s after item 3). Next: item 5, the remaining
structure costs (DSPERF03, DSPERF05), or the one-time costs of PERFPROC01 and MUTE10_05 outside the native runtime.

### After item 5: where the structures stand

Measured on 2026-12-22 at the commit of item 5: `testPerformance` on `DSPerformanceTest` and on the MUTE performance
tests whose programs declare structures (MUTE10_78 to MUTE10_81, `OCCURS`; MUTE10_58 fails on both runtimes, the
`performance-ast` programs are parsed only), 3 runs with the native runtime on and 3 off, alternated; medians (s).
Delegation: the counting build, native runtime on. Profile: Java Flight Recorder (1 ms), native runtime on, one test
per JVM, samples outside parsing.

| Program | On (s) | Off (s) | Handed to the old runtime | Where the native time goes (profile) |
|---|---|---|---|---|
| DSPERF01 | 2.55 | 2.61 | nothing | 96%: `DataStructValue.set` of a 100 000-character string field (`EVAL FLDA01 = 'FLDA01 CONTENT'`), which builds the field value as a `StringValue` of 100 000 characters (`toDataStructureValue`, `StringValue.<init>` 76%); `EVAL DSA = *BLANK` of the 1 MB structure 3.5% |
| DSPERF02 | 0.07 | 0.06 | the whole program is run by the old runtime (6 `CLEAR` of overlay array fields) | (old runtime) |
| DSPERF03 | 0.30 | 0.54 | nothing | symbol table lookups of the structures (`SymbolTable.getLocal`, `DataDefinition.hashCode`/`equals`) 28%; string fields read through `DataStructValue.get` and `coerce` 18%; numeric fields in place 25% |
| DSPERF04 | 0.32 | 0.45 | nothing | string elements of array fields read through `ProjectedArrayValue.getElement` 26%; `FieldDefinition.elementSize`/`declaredArrayInLine` recomputed per element read 17%; numeric elements in place 29% |
| DSPERF05 | 0.20 | 0.51 | nothing | symbol table lookups of the structures 28%; `CLEAR` 13% (half of it the configuration's builder callback, which counts the fields of the type at every `CLEAR`); string fields written and read through `coerce` 15% to 25% |
| DSPERF06 | 0.09 | 0.19 | nothing | (too short to profile) |
| DSPERF07 | 0.12 | 0.39 | nothing | (too short to profile) |
| MUTE10_78 | 0.06 | 0.08 | the last `EVAL`, out of the loop | timeout on both runtimes (`TIMEOUT` 10 ms, cold JIT) |
| MUTE10_79 | 0.03 | 0.04 | the last `EVAL`, out of the loop | |
| MUTE10_80 | 0.02 | 0.02 | the last `EVAL`, out of the loop | |
| MUTE10_81 | 0.02 | 0.02 | the last `EVAL`, out of the loop | |

No statement on a structure is handed to the old runtime in any loop of these programs: what is left is the cost of
native statements on the old runtime's storage.

### Data-structure items to port, ranked

| # | Item | Programs it should speed up | Expected gain |
|---|---|---|---|
| 1 (done) | Numeric fields of a structure read natively from its storage: decode the zoned (and packed) digits of the field straight into a `long`, without cutting a string, `coerce` and a `BigDecimal`; `isDecimal()` from the field's type instead of a second read; writes encoding the digits in place | DSPERF03, DSPERF06, DSPERF05, and every native statement on a field (MUTE10_78, MUTE10_80, DSPERF01) | the largest and widest: about half of DSPERF03 and DSPERF06 is decoding, so an estimated 0.59 to 0.35 s and 0.23 to 0.13 s; then native beats old on structures |
| 2 (done) | Array fields of a `QUALIFIED` structure (`QD.COD(J)`) read and written natively, as array fields of a plain structure already are; overlay array fields not at position 1 written natively | DSPERF04 | the delegated statements are about 0.3 s of its 0.49 s; with item 1, an estimated 0.2 s |
| 3 (done) | Whole structure moves natively: `EVAL DS1 = DS2`, `EVAL STRING = DS`, `MOVEL`/`MOVE STRING DS` (a copy of characters between storages, as `CLEAR DS` already is) | DSPERF05 | about 0.17 s of its 0.52 s |
| 4 (done) | Whole structures in procedures (`EVAL LOC = O`, a local structure from a parameter and back), which make the whole procedure run on the old runtime | DSPERF07 | the whole loop (0.38 s) becomes native; with items 1 and 3 an estimated 0.15 to 0.2 s |
| 5 (done) | `CLEAR` of a whole structure through the image of its cleared storage, computed once; in procedures too | DSPERF05 | 0.34 to 0.19 s |
| 6 (done) | String fields of a structure written in place: the characters of the value and the blanks after them written into the storage of the structure (a bulk copy and fill on the `DataStructValueBuilder`), instead of building the field as a `StringValue` of its whole length (`toDataStructureValue`) and replacing it (`EVAL DS = *BLANK` as a fill not done: the old runtime gives the structure new storage, #978) | DSPERF01, and DSPERF03, DSPERF05 (string fields) | done: the loop of DSPERF01 from 1.73 to 0.28 s (the test 2.55 to 1.11 s); DSPERF03 and DSPERF05 0.02 s each |
| 7 (done, small) | The storage of a structure found without the symbol table's hash lookup at every statement (`SymbolTable.getLocal` hashes and compares the `DataDefinition`, a data class): for instance a cached hash code, or an identity lookup | DSPERF03, DSPERF05, every statement on a structure | about 28% of the native time of DSPERF03 and DSPERF05: an estimated 0.03 to 0.05 s each |
| 8 (done) | String fields and string elements of array fields read from the storage into the native string view, without `DataStructValue.get`/`ProjectedArrayValue.getElement` and `coerce`; the element size and step of an array field computed once | DSPERF04, DSPERF03 | done: warm DSPERF04 146 to 122 ms, DSPERF03 131 to 120 ms, DSPERF05 119 to 106 ms |
| 9 (done) | `CLEAR` without the configuration's builder callback when it is the default one (it counts the fields of the type at every `CLEAR`) | DSPERF05 | done: warm DSPERF05 110 to 104.5 ms, DSPERF07 48.5 to 46 ms |
| 10 (not needed) | Fields of a structure with `OCCURS` read through the native field access (earlier item 1) | DSPERF06, MUTE10_78, MUTE10_80 | scalar fields already done by items 1, 6 and 8 (the current occurrence in place; array fields named alone still old, unused by the programs); MUTE10_78 stays bound by the cold JIT |

Parser support for `ART(I).COD` and for `LIKEDS` parameters is outside the native runtime: they would have to be added
to the parser (and the old runtime) first.
