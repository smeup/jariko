# Native runtime

The native runtime is a new way of running RPG programs in jariko. It is part of `develop`, behind the feature flag
`jariko.features.NativeRuntimeFlag` (off by default). It was built on the branch `refactor/native-runtime`
(December 2026); the work goes on in short branches from `develop`, in the same branches that fix the issues of the
old runtime (see [Fixing issues in both runtimes](#fixing-issues-in-both-runtimes)). This document explains why it
exists, how it works, how it is kept faithful to the existing interpreter, and what is left before it can replace it.
The workflow for changing it is also packaged as the Claude Code skill `.claude/skills/native-runtime`.

In this document, **old runtime** means the existing interpreter (`InternalInterpreter`), as it is on `develop`.

## Migration stopped (2026-12-27)

The migration to the native runtime is stopped. The flag stays off by default and nothing more is ported. The rest of
this document describes the work as it was when it stopped.

We compared the two runtimes on 26 calls taken from a real ERP application, on a real database:

- **Behaviour is not the same, although the test suite passes on both runtimes.** With the flag off 19 calls
  completed and 7 failed; with the flag on 2 completed and 24 failed. All 24 stopped on one error, caused by a defect
  in the loading of compiled programs (their parent links were lost) that only the native runtime tripped over. With
  that error gone, 5 calls still did not behave as on the old runtime.
- **The gain on these calls is small.** On the 18 calls that completed on both runtimes the total time was about 7%
  lower (one run each, a rough figure), while the performance suite goes from 224 s to 76 s
  (see [Results so far](#results-so-far)). Memory is not better either: on seven of these
  calls the old runtime allocated 87.6 GB and the native one 90.7 GB (second run of each), although on the benchmark
  program the native runtime allocates far less (7.3 MB against 319 MB per run).
- **Two runtimes cost twice.** Every change of behaviour has to be made and tested in both.
- **No clear end.** The old runtime can be deleted only when real workloads show no differences and no handovers (see
  [Beyond the test suite](#beyond-the-test-suite)), and there is no estimate of when that would be.

Not decided: whether the native code is kept or removed. While it is here, the rule in
[Fixing issues in both runtimes](#fixing-issues-in-both-runtimes) and the CI run with the flag on are unchanged.

## Why

The old runtime walks the AST and keeps every variable in the symbol table as a `Value` object (`IntValue`,
`DecimalValue`, `StringValue`, ...), shaped after RPG storage. Every read is a lookup, and every computation creates
new values. Small optimizations of this model (smeup/jariko#872) and compiling statements to closures that still
used `Value` objects did not make the MUTE performance tests fast enough: the cost is in the data model itself.

The native runtime keeps the values of a program as plain JVM values instead: a number is a `long` scaled by its
decimal digits, a string is a `char[]`. What matters is the result of the RPG program, not how jariko stores it
internally.

## Constraints

- **Every test stays green**, with the flag on and off.
- **The API used by the clients does not change.** jardis and kokos-sdk-java-rpgle use jariko as a library; every
  class, method and field their compiled code references must keep its JVM signature (for example
  `interpreterCore.getIndicators()`, `JarikoCallback.onEnterFunction`/`onExitFunction`,
  `RpgFunction.compilationUnit`, `SystemInterface.findFunction`).
- **The language semantics are kept**: data structure overlays, parameters by reference, fixed-length strings, and
  the errors the old runtime raises.
- **The symbol table and memory slices stay compatible**: clients build `DataStructValue` from raw strings and save
  program state through `ValueMapSerializer`.

## Plan

1. **Contract tests** (done). `contract/ClientApiContractTest` checks that the API the clients use still exists
   (the list in `contract/client-api.txt` is extracted from their bytecode by `scripts/extract-client-api.py`);
   `contract/MemorySliceContractTest` checks what is saved in memory slices; `scripts/check-clients.sh` builds and
   tests jardis and kokos-sdk-java-rpgle against the local jariko.
2. **Prototype** (done): numbers, arithmetic, `EVAL`, `IF` and loops on native values, measured against `develop`.
3. **Migration behind the flag** (stopped, see [Migration stopped](#migration-stopped-2026-12-27)): more statements, built-in functions and data run natively; every
   test program runs on both runtimes.
4. **Switch-over**: the native runtime becomes the default, with the old runtime kept as the way back; the old
   runtime is deleted only after the native one has proved itself in production. See
   [Switch-over and rollback](#switch-over-and-rollback).

## Switch-over and rollback

The switch-over changes a default; it does not remove the way back. Going back to the old runtime must take one
setting, without a rebuild, a new release or a code change in the client.

### Phases

1. **Default on, old runtime kept.** One commit changes `NativeRuntimeFlag(on = false)` to `on = true` in
   `interpreter/IFeaturesFactory.kt` and nothing else, so that reverting it is trivial. It goes out in a release of
   its own, whose notes say how to go back (below).
2. **Observation.** kokos-sdk-java-rpgle and jardis run with the native runtime on, in test and then in
   production. The old runtime stays whole and tested: the CI runs the full test suite with the flag on and off,
   so that the way back works as well as on the day of the switch.
3. **Deletion of the old runtime**, only when all of these hold:
   - several releases have gone by without anyone needing to go back;
   - no statement is delegated any more (see [Fallback](#fallback)): until then the native runtime needs the old one
     anyway;
   - the clients' own test suites pass (`scripts/check-clients.sh`).

   The deletion is a release of its own. From then on the way back is the previous jariko version.

### How to go back to the old runtime

From the quickest to the broadest:

| Scope | How | Takes effect |
|---|---|---|
| A JVM | `-Djariko.features.NativeRuntimeFlag=false` | at the next program start: the property is read every time a program starts and wins over the callback |
| A JVM, while it runs | `System.setProperty("jariko.features.NativeRuntimeFlag", "false")` | at the next program call, no restart |
| Chosen by the client (an environment, a user, a request) | `JarikoCallback.featureFlagIsOn` returning false for `NativeRuntimeFlag` | at the next program call; applies only when the system property is not set |
| One program | the programs that always run on the old runtime, with their procedures: `-Djariko.nativeRuntime.exclude=PGM1,PGM2` (names compared without folders, extension or case) | at the next call of those programs, the others stay native |
| Everyone | revert the default commit and release, or go back to the previous jariko version | at the next release |

Some runs already use the old runtime by themselves: with logging on, with statement callbacks (jardis' debugger)
or with copy blocks and profiling (see `nativeRuntimeAllowed` in `internal_interpreter.kt`).

Going back is safe between two calls: the native runtime writes its variables back to the symbol table when a
program ends (see [Synchronization](#synchronization-with-the-symbol-table)), so what a program leaves behind,
including memory slices, is the same on both runtimes. `MemorySliceContractTest` checks the memory slices.

### When a program behaves differently

1. Run it again with `NativeRuntimeFlag=false`: if the old runtime gives the expected result, the difference is in
   the native runtime.
2. Switch that program back (per-program list, or the flag for the whole JVM) so that work goes on.
3. Reproduce the difference in a test program under `src/test/resources/runtime/` and add it to
   `NativeRuntimeTest` (`assertSameOutput` or `assertSameError`): it must fail before the fix.
4. Fix it, make sure the full suite passes with the flag on and off, release, and remove the program from the list.

## Architecture

The code is in `rpgJavaInterpreter-core/src/main/kotlin/com/smeup/rpgparser/runtime/NativeRuntime.kt`. The old
runtime calls `NativeRuntime.executeMain` before running the main body of a program; it returns false when the old
runtime has to run the program itself.

### Compilation

The first time a program runs, `NativeCompiler` turns its statements into a tree of small objects: `NativeStmt` for
statements, `LongExpr` for numeric expressions, `StrExpr` for string expressions, `BoolExpr` for conditions. Each
one already knows where its data is, so running it involves no lookup and no `Value` object. The compiled program is
kept with its `CompilationUnit` (compiled again if `ZAddLegacyFlag` changes, since `Z-ADD` depends on it).

What the compiler finds out about a procedure, the data of the program it and the procedures it calls reach, is
found once for each procedure name and kept for every call of it and for every pass of the compile (a program is
compiled again, up to three times, when the variables that statements left to the old runtime in a loop name have to
stay on the old runtime); the walk of the statements of the program for the structures
passed to structure parameters is made only when some procedure has one.

An `EXSR` that runs natively does what `ExecuteSubroutine.execute` does around the subroutine: the trace callbacks
(`acceptJarikoTrace`, `startJarikoTrace`, `finishJarikoTrace`, called as `traceBlock` calls them), the subroutine
pushed on the subroutine stack of the execution context, and its run and its time added to the analytics context
(`AnalyticsLoggingContext.recordSubroutine`). The stack and the analytics context are read once per run of the
program, and each `EXSR` keeps what the analytics context records for its subroutine, as long as the context is the
same (a program compiled once can run in several contexts, and threads, one after the other or at once).

Two or more plain copies in a row in a block (`EVAL X = Y` between numbers of up to 18 digits with the same
decimals, where X holds every value Y can hold: `CopyVar`) are compiled as one statement, `CopyRun`. It copies them in
their order, so a copy reads what an earlier one wrote, reading the arrays of the frame once instead of a call and
three array reads per copy; when all the copies read the same variable and none of them writes it, its value is read
once. A copy cannot fail, so it is not wrapped to give its errors the line of its statement. The jump tables of `GOTO`
keep the copies one by one: once a `GOTO` has jumped, the rest of the main body or subroutine runs one statement at a
time, as before.

### Slots and frame

Every variable the native runtime holds gets a **slot**, an index in the arrays of a `Frame`:

| Data | Held as |
|---|---|
| Number of up to 18 digits | `long`, scaled by its decimal digits (`12.34` with 2 decimals is `1234`), plus whether the old runtime would hold an `IntValue` or a `DecimalValue` |
| Number of more than 18 digits | the same `long` while it fits, a `BigDecimal` when it does not |
| Fixed-length string | `char[]` of its length, plus where its trailing blanks start |
| Varying string | `char[]` of its maximum length, plus its current length |
| Indicator variable (type N) | `1` or `0` in the `long` array |

A string expression does not allocate its result: it publishes a view (array, start, end) on the frame, which the
next expression or statement reads. Each frame is one activation of a program, so recursive and nested calls do not
share their values.

Data structures, arrays and files stay in the old runtime's storage: the native statements read and write them there
(for example an element of an array, or a field of a data structure written in place in its storage).

### Synchronization with the symbol table

The symbol table stays the source of truth whenever something outside the native code can look at the data. At the
start of a program the frame loads its slots from the symbol table; at the end it writes back the slots that changed.
In between, a statement the native runtime does not support runs on the old runtime (`DelegatedStmt`): the slots it
can reach are written to the symbol table before it, and read again after it. When the statement names its data
(`EVAL`, `MOVE`, `LOOKUP`, ...), only those slots are synchronized; when it can reach any data (a `CALL`, SQL), all
of them are. A statement on a database file (`CHAIN`, `READ`, `READE`, `READP`, `READPE`, `SETLL`, `SETGT`, `WRITE`,
`UPDATE`, `DELETE`, `OPEN`, `CLOSE`) synchronizes the data it names, the fields of its record (by their names in the
program and in the database), the fields of its `KLIST` and its `INFDS`; when its file has no fields related to its
data, or its `KLIST` is not found, all of them. A name matching no file of the program (the format name of a renamed
file) counts the fields of all its database files. Callbacks, parameters and memory slices therefore see the same values as before.

After a statement or a call that can reach all the data (a native `CALL`, or a delegated statement that synchronizes
all of them), the frame reads again only what may have changed (`Sync.loadChanged`, since NATIVE475):

- the variables **stored** in the symbol table of the program since the frame last read it all: while a frame runs,
  the table records the data it stores (`SymbolTable.writes`, a `WriteLog`: `set`, `putInitial`; `clear` counts as
  everything), the frame's own write-out excepted. The values the old runtime gives back after a call (`PARM`), what a
  program called stores through the program stack, what a delegated statement assigns all go through there;
- the strings **changed in place**: a `StringValue` is mutable and shared (the instance a `PARM` passes, `copy()` gives
  the same instance), so for each string variable the frame keeps the instance the table held and the text and
  varying flag it had when the frame last read or wrote it; any change in place replaces the text (a `String`), which
  the frame sees by identity, without a lookup. Numbers and indicators are immutable values: they change only by a
  store.

Everything is read again (the old behavior) when the record is lost (more than 32 data stored, or the table cleared:
then the program may be handed over to the old runtime, see "A program that calls itself" in [Calls](#calls)),
after an error or a `LEAVESR` out of the statement, and in a frame that cannot know: one holding a variable that is
not a variable of the program (a `STATIC` or a local of a procedure the old runtime runs), or a data structure or an
array as a value (they change in their storage, which the table does not see), or when another frame already records
the same table (a program running again inside itself). Fields of data structures, arrays and files have no slot: the
native statements read them in the old storage. `EXPORT`/`IMPORT` data is not supported by jariko (only lexed), data
areas are read and written by the `IN`/`OUT` statements of the program that names them, through the table. The one
channel the record cannot see is a Java program that changes the table's map without `set` (`getValues()` is a
read-only `Map`). The old runtime pays one test per store (the record is null when no frame watches).

### Procedures

A procedure of the program runs natively when all of its statements do, with no fallback: there is no symbol table
for it. It runs in the frame of its caller: its parameters, locals and result are slots of that frame, initialized at
every call and saved while the procedure calls itself (a data structure of its own too: its slot holds its storage).
STATIC data stays in the static symbol table of the procedure.

A call is run before the statement that contains it, in the order of the old runtime (arguments first, from left to
right), and the statement reads its result. That is allowed only where the order cannot be seen: the procedure must
not reach data that the statement reads, unless the statement reads it at the same point of the calls in both runtimes,
and the call must not be under `AND` or `OR`, where the old runtime may skip it. A number the procedure reaches may be
read as an argument (`Y = P(X)`, `Y = Q(P(X))`, `Y = P(X) + Q(X)`: read just before the call in both runtimes) or after
all the calls (`Y = P(X) + X` sees the `X` that P wrote in both runtimes); read before a call that reaches it
(`Y = X + P(X)`, `Y = Q(X + P(1))`, the `X` of `X += P(1)`), the statement stays on the old runtime. Reach is decided
by storage: the fields of a data structure overlay each other and the data structure itself, so a call writing any of
them (or the whole data structure, `CLEAR`) reaches all of them (`Y = F1 + P(1)` with P writing `F2` over the positions
of `F1`, an `OVERLAY`, an array field over them: on the old runtime), and so are the data structures that may share
their storage (a structure passed to a parameter that is a structure: see Data structures below). A string the
procedure reaches stays there too: the old runtime passes a variable as the value it holds, the same instance, which
the procedure could change in place. Nor may anything that can fail come before a call in the old runtime, which evaluates from left to right, an
operation when its operands are done: a division by a variable, an element at a variable index, most built-in
functions (`X = ARR(I) + P(1)`, `IF ARR(I) > P(1)`, `X += 1 / C + P(1)`: with `I` out of the array or `C` zero the
old runtime fails before the call, so the statement stays on the old runtime). Data, literals, `+`, `-`, `*`, `%CHAR`,
`%TRIM`, a division by a constant other than zero and an element at a constant index in its array cannot fail; what
is in the arguments of a call is computed with them, just before it, in both runtimes; the element of `ARR(I) op= x`
is read before the calls (an index out of the array fails before any call, as in the old runtime).

A call takes the old path (`FunctionWrapper`, as the old runtime makes it) when:

- the configuration has callbacks that must see the call (`onEnterFunction`, `onExitFunction`, traces);
- `SystemInterface.findFunction` gives another function than the procedure compiled;
- an argument does not fit its parameter (the old runtime reports the error).

### Fallback

The native runtime never guesses. When it cannot reproduce exactly what the old runtime does, the work goes to the
old runtime:

- **A statement it does not support** runs there, as described above.
- **A statement whose rare case it does not model** checks for that case at run time and hands itself over before
  changing anything (`ReportsOwnErrors`): for example an `EVAL` of an array element whose index is out of range runs
  on the old runtime, which raises its own error.
- **A variable** stays in the old runtime when holding it natively would cost more than it saves, or would be wrong:
  a variable that a delegated statement inside a loop names (it would be synchronized at every iteration), and a
  string whose length `%LEN(X) = n` changes while the program runs. A local of a procedure with the name of a
  variable of the program kept there for the first reason is another variable: it is held natively.
- **A whole program** runs on the old runtime when:
  - nothing in it runs natively (it holds no data: a procedure compiled alone that loops natively over data of the
    program only, NATIVE417 PW, runs natively all the same, and so does a program with a file statement run
    natively, NATIVE466-467);
  - a variable it holds has no value, such as a parameter that was not passed (the old runtime reports
    "Void value for ..." where the program reads it);
  - it is a procedure without a native loop: the cost of setting up the frame would exceed what it saves.
- **A procedure called by one the old runtime runs** (which the native runtime compiles alone, as a program) runs on
  the old runtime too when it names data of the program with the name of data of that caller: there data is found by
  name, so the native procedure would reach the caller's own data, where the old runtime reaches the program's.

### Files

**How the old runtime runs them.** Every file statement is an AST node whose `execute` (in `parsing/ast/statements.kt`)
calls the file layer: `interpreter.dbFile(name, stmt)` finds the `EnrichedDBFile` of the file or format name in the
`DBFileMap` of the program (and records it as the last file used), a wrapper of the reload `DBFile` that adds the
open/closed state, `%FOUND(file)`, the `CHAIN` cache and the record format names. The statements share four bases:

- `AbstractReadEqualStmt` (`CHAIN`, `READE`, `READPE`): the key is built by `createKList` (a `KLIST`: the value of
  each of its fields read from the symbol table by name and written as the database wants it, `asString` with the
  type of the key field; a single value: the expression evaluated by the old runtime), the read is made, its HI, LO
  and EQ indicators are set from the result, then `fillDataFrom` moves the record into the program: when it has a
  record, `%FOUND` goes on and each field is assigned (`assign(data, StringValue(text))`, the data found by the name
  the file gives the database field, a prefix or a rename applied), when it has none, `%FOUND` goes off and no field
  changes. The INFDS gets the relative record number. `CHAIN` then copies `%FOUND` into `%FOUND(file)`.
- `AbstractReadStmt` (`READ`, `READP`): the same without a key, and `%FOUND` is put back as it was (with a `SETLL` or
  `SETGT` probe still pending: issue #918, #859). `%EOF` is the EQ indicator of the result.
- `AbstractSetStmt` (`SETLL`, `SETGT`): the key, the positioning, the not-found and EQ indicators; `%FOUND` and
  `%FOUND(file)` get a probe that queries the file only when one of them is read.
- `AbstractStoreStmt` (`WRITE`, `UPDATE`, `DELETE`): every field of the file read by name into a record, then stored;
  the `CHAIN` cache is cleared.
- `OPEN` and `CLOSE` change the state of the file (with `(E)`, the error goes to `%ERROR`); `EXFMT` gives the fields of
  a display record to the `onExfmt` callback with a snapshot of the interpreter and assigns what comes back; `READC`,
  `UNLOCK` and `FEOD` do nothing, `EXCEPT` fails.

The `CHAIN` cache (`ChainCacheFlag`, on by default) is in `EnrichedDBFile`: a key already read is answered from memory
(even on a closed file, see the old runtime bugs) and replayed on reload when a sequential read follows.

**When delegated**, a file statement writes to the symbol table every native variable it names (the fields of its
record, of its `KLIST`, its key, its INFDS: see [Synchronization](#synchronization-with-the-symbol-table)), runs in the
statement loop of the old runtime (`executeWithMute`: log line, conditioning indicators, MUTE annotations, error
wrapping) and reads all of them back afterwards, a record read or not.

**Natively** (`FileStmt`, since NATIVE457-459), the statement calls the same file layer, the very code of its execute
(`executeRead` of the read statements returns the result it already had), without the statement loop: before it, the
native variables it names are written to the symbol table (only those changed natively since the last copy); after
it, only what it may have changed is read again: the fields of the record when it read one (nothing when the key was
not found or at the end of the file), and its INFDS. Its errors get the position of the statement as before
(`Wrapped`), its conditioning indicators are checked as before (`Conditioned`). What stays identical by
construction: the order of the field moves (`fillDataFrom` itself), which fields are filled on not found (none), the
indicators and the times `%FOUND`, `%FOUND(file)`, `%EOF`, `%EQUAL` change, the lazy probe of `SETLL`/`SETGT`, the
cache and its replay, and the messages of the errors. Runs on the old runtime still: file statements of procedures
that may find a local with the name of their data (see the next paragraph), of a procedure the old runtime runs
(compiled alone), statements with calls in their key, with MUTE annotations, whose data is not known (a file whose
fields are not related to its data, a `KLIST` not found: all the variables are synchronized), and `EXCEPT` (`CLEAR`
of a record format and `EXFMT` are native since NATIVE471-472, see below). `READC`, `UNLOCK` and `FEOD`, which do nothing in the old runtime but tell the mock
statement callback, are native (`MockCall`, NATIVE465).

**Keys and records in the native variables** (since NATIVE468-470). In the main program the variables a file
statement reaches go straight between the file and the frame (`FileFields`, given to `executeRead`, `executeSet` and
`executeStore` of the statement, which otherwise run the old runtime's own code): the key is built from the slots of
the fields of its `KLIST` (the names the old runtime keeps for it, each field read from its slot,
`kListSearchValues`) or of the variable that is its key (`searchValuesOf`, the conversion of `createKList`), each
field of a record read is decoded into its slot with the value the old runtime's `assign` would store
(`InternalInterpreter.assignedValue`: `coerce` of the text, the check of `set`, `coerceForStore`) and the slot is
marked as changed natively, and `WRITE`/`UPDATE`/`DELETE` read the fields they store from their slots. Only
standalone variables that are numbers, strings or indicators go straight (`movesDirectly`): a field of a data
structure (`EXTNAME`, a subfield over the record field), a date or timestamp (no slot), STATIC data and constants
go through the old runtime as before (`fillField`, the very loop of `fillDataFrom`), in the order of the record. So
only the rest is synchronized at each run (a key expression, the INFDS), and the variables that go straight stay
native in loops too: a `READ` until end of file or a `CHAIN` in a `DO` copies nothing per record. In native
procedures the statement still synchronizes all it names (they stay on the old runtime). Covered: fixed and varying
strings, zoned, packed, binary, integer and unsigned numbers with decimals and negative values, indicators, a field
over a data structure, a timestamp, a field two files share, prefixed fields of a renamed format, `READ`, `READE`,
`CHAIN` with a `KLIST`, `SETLL` with a variable, `WRITE`, `UPDATE` (NATIVE468-469), and the meeting with
statements the old runtime runs before and after (NATIVE470). The old runtime decodes the database text of a `B`,
`I` or `U` field as its storage bytes ("12" becomes 12849) and cannot read a date field from a file ("Converting
String to DateType"): the native runtime copies the first, the second has no native path (see the old runtime bugs).

**`CLEAR` of a record format and `EXFMT`** (since NATIVE471-472, main program only). `CLEAR` of a record format
(`ClearStmt`, then the old runtime's assign of a record format) assigns `*BLANKS` to each field of the format, in its
order, to the variable the symbol table of the program finds by the name of the field (prefixed or renamed: the format
keeps the names of the program): natively (`RecordFormatClear`) a field that goes straight (a standalone number,
string or indicator) gets in its slot the value that assign would store (`assignedValue` of `*BLANKS`), the others (a
subfield of a data structure, a timestamp or a date) go through the old runtime's assign, as before. A varying field
gets its full length of blanks (8 for a `VARCHAR(8)`), where `CLEAR` of the variable alone gives it length 0: the
native runtime copies it (see the old runtime bugs). `EXFMT` (`NativeExfmt`) runs the old runtime's own exchange
(`ExfmtStmt.exchange`: the fields of the display record, the mutables of the last display file of the program, given
to `onExfmt` with the values the symbol table holds, the native variables of the record written there first), then
assigns each field of the response to the variable of its name as `copyRecordFieldsIntoDataDefinitions` finds it: one
that goes straight into its slot (with the check of the old assign: a number with too many digits fails the same),
any other through the old runtime's assign. The response may name any variable (not only the fields of the record):
the slot is found by the variable at each run. The fields of the record stay native in loops (a `DOW` around `EXFMT`
copies only what changed natively). `EXFMT` has no indicators of its own (only the conditioning ones, checked as
before). Left to the old runtime: both in procedures (the old runtime finds the names in the procedure's table), a
record not found in a display file or a field without a variable (the old runtime fails), a program without display
files (`displayFiles` null, the reload metadata fallback: it fails too). A program with only an `EXFMT` (EXFMT2) runs
natively, as a program with only file statements. Tests: NATIVE471 (`NativeFileDBTest.clearOfRecordFormats`,
`clearedFieldsMeetTheOldRuntime`), NATIVE472 with `video/metadata/NATV472.dspf` (`NativeVideoTest`: fields seen by the
callback compared with their classes, values converted, a data structure and a variable not in the record given back,
errors).

**In native procedures** (since NATIVE463-464) the statement runs the same way, on the interpreter of the program:
the procedure interpreter of the old runtime shares the files, the `KLIST`s, the indicators, `%FOUND` and the last
file with its caller (`RpgFunction.execute`), so `%FOUND`, `%EOF`, `%EQUAL` and `%OPEN` read in the procedure are
native too. What differs is how data is found by name: the old runtime looks in the procedure first, then in its
caller, then in the program (`SymbolTable.dataDefinitionByName`). So the statement is native only when no procedure
of the program declares data with the name of anything it reaches (its key, the fields of its `KLIST` and of its
record, its INFDS): otherwise the procedure stays on the old runtime (NATIVE464: a local `DESTST` gets the record
field there). A `KLIST` is found wherever the program declares it (the old runtime keeps them by name for the program
and its procedures). A call of such a procedure reaches, besides the data the procedure names, the fields its file
statements reach; a statement that reads an indicator or a file status before the call stays on the old runtime,
which reads it first (NATIVE463 case 6: no status expression is among those that "cannot fail" before a call). The
variables the file statements of procedures name stay on the old runtime, as in loops.

What native gains: no statement loop and no full read-back (a not-found `CHAIN` reads nothing back); since
NATIVE468, no copy of the key and record fields through the symbol table. Measured on a scratch benchmark (hsqldb in
memory, `CHAIN` cache off, medians of 7, two alternated rounds, no sleep in the window): 40 `READ` passes over 5000
records summing two fields, native 311-312 ms at da8c26d54 and 298-299 ms with the keys and records in the slots
(old runtime 330 and 314-317 ms); 200 000 `CHAIN` with a two-field `KLIST` in a `FOR`, 427-429 ms and 396-399 ms
(old runtime 444-454 and 437-439 ms). About 4% on `READ` (the old runtime moved as much between the runs: noise) and
7% on `CHAIN` (about 4% against the old runtime): small, the time stays in the database. At fe9f19e5e: the time of a
file statement goes to the database: on a READ loop of 5000 records plus 20 000 `CHAIN` (hsqldb in memory, a scratch
benchmark), native with `FileStmt` 2234 ms, native delegating them 2215 ms, old runtime 2209 ms (medians of 5,
`CHAIN` cache off); with the cache on (the `CHAIN`s answered from memory) 23, 24 and 25 ms. No difference beyond the
noise: the phase is needed for the deletion of the old runtime, not for speed.

Risks: a field filled by the read that shares storage with another native variable (only the field is read back: as
for a delegated statement); data placement in loops (the record fields are now native there: a statement left to the
old runtime in the loop that names them synchronizes them, or keeps them on the old runtime as any delegated
statement does); reload rules the tests reflect (a `READ` right after `READE` is refused by reload, an `UPDATE` after
`READE` fails on hsqldb with "attempt to assign to non-updatable column": NATIVE468 updates after `CHAIN`).

**File statements left to the old runtime** in the unit tests (static places, a counting build not committed: every
file statement of each program compiled by the native runtime while `./gradlew :rpgJavaInterpreter-core:test
-Djariko.features.NativeRuntimeFlag=true` runs, 3838 tests, the programs that never reach the native runtime, through
hooks or callbacks, not counted). Before: at ac8dfb527, with `FileStmt` in the main program only; after: this
iteration, without the programs it adds (NATIVE463-467). "Procedures": in procedures that did not run natively
because of the file statement (the procedure compiled alone by the old runtime counted with its program); "whole":
in programs that ran all on the old runtime.

| Statement | Places | Left before (main / procedures / whole) | Left after | What is left |
|---|---|---|---|---|
| `READ` | 85 | 6 (0 / 4 / 2) | 0 | |
| `SETLL` | 82 | 6 (0 / 2 / 4) | 0 | |
| `SETGT` | 50 | 3 (0 / 1 / 2) | 0 | |
| `CHAIN` | 48 | 3 (0 / 0 / 3) | 0 | |
| `READP` | 21 | 1 (0 / 0 / 1) | 0 | |
| `READE` | 18 | 3 (2 / 0 / 1) | 2 | MUTE annotations (db/WRITE01, WRITE02: by design) |
| `OPEN` | 11 | 2 (0 / 0 / 2) | 0 | |
| `CLOSE` | 11 | 0 | 0 | |
| `WRITE` | 7 | 0 | 0 | |
| `READPE` | 7 | 1 (0 / 0 / 1) | 0 | |
| `CLEAR` of record formats | 4 | 4 (4 / 0 / 0) | 0 (iteration 4) | |
| `EXFMT` | 4 | 4 (3 / 0 / 1) | 1 (iteration 4) | T60_A10_P01-02: the program declares no display file (never reached: the old runtime would fail) |
| `READC` | 2 | 2 (2 / 0 / 0) | 0 | |
| `UNLOCK` | 1 | 1 (1 / 0 / 0) | 0 | |
| `FEOD` | 1 | 1 (0 / 0 / 1) | 0 | |
| `UPDATE` | 1 | 0 | 0 | |
| `EXCEPT` | 1 | 1 (1 / 0 / 0) | 1 | not implemented by the old runtime |
| total | 354 | 38 in 25 programs (13 / 7 / 18) | 11 in 10 programs; 4 in 4 programs after iteration 4 | |

The 7 places in procedures were the procedures of MUDRNRAPU001132-001138 (`SETLL`/`SETGT` with a `KLIST` of the main
program, then `READ`): native since NATIVE463-464 (a `KLIST` found wherever the program declares it). The 10 programs
that ran all on the old runtime (db/SETLLEQIND, db/INFDSRRNRENAME, MUDRNRAPU001102, 001139, 00189_P1, 00272, 00286,
MOCK02, T52_A07_P02, EXFMT2) held no variable natively: their native statements named only fields of data
structures, indicators or literals, and a program holding nothing ran on the old runtime, to spare the frame and the
synchronizations. With no slot there is nothing to synchronize: a program with a file statement run natively now
runs natively all the same (NATIVE466-467; the rule stays for the other programs, a decision of its own, see the
coverage gap). EXFMT2 has only `EXFMT`. Measured on the experiment in the counting build first: the whole suite
green with native runtime on, the 9 programs native, no other change.

**Order of the iterations of the files phase**: (1) done: `FileStmt` for the read, set, store, `OPEN` and `CLOSE`
statements of the main program; (2) done: re-count with the counting build (above), file statements of native
procedures (NATIVE463-464), `READC`, `UNLOCK` and `FEOD` (NATIVE465), programs holding nothing natively with file
statements (NATIVE466-467); (3) done: keys built from the slots and records decoded into them (no symbol table
between), NATIVE468-470; (4) done: `CLEAR` of record formats and `EXFMT` (NATIVE471-472; the snapshot given to
`onExfmt` is an empty object, nothing to port); (5) the cache, INFDS and error indicators re-checked on the real
sources (see [Beyond the test suite](#beyond-the-test-suite)); `EXCEPT` (not implemented by the old runtime: it fails)
waits for an implementation.

**Closing status of the files phase** (re-count after iteration 4, the same counting build, 3849 tests: 409 file
statement places, the 55 more are the programs NATIVE463-472; of the 354 of the table, 4 are left in 4 programs).
Left by design: the 2 `READE` with MUTE annotations (db/WRITE01, WRITE02: every statement with a MUTE annotation runs
in the old statement loop, which evaluates the annotation after it: a property of the MUTE runner, not of the files,
and real sources carry no `MU*` lines), the `EXFMT` of T60_A10_P01-02 (no display file declared: the old runtime
would fail, never reached). Left on purpose: the procedures of NATIVE464 (a local with the name of a record field:
the old runtime finds it there). Remaining: `EXCEPT` (MUDRNRAPU00216: not implemented by the old runtime, it fails;
ported when implemented). What still needs the old runtime to delete its file handling: the file layer itself is
the old runtime's code, called natively (`executeRead`, `executeSet`, `executeStore`, `fillField`, `createKList`,
`EnrichedDBFile` and the `DBFileMap`): it stays, detached from `InternalInterpreter` and its symbol table, which it
still uses for the fields that do not go straight (subfields of data structures, dates, timestamps, STATIC data: the
old `assign`), for key expressions that are not a variable or a `KLIST` (evaluated by the old evaluator), for the
INFDS (`writeInfdsRrn`), for the file statements of native procedures (all their data synchronized) and of procedures
the old runtime runs, for `CLEAR` of a record format and `EXFMT` in procedures, for statements with calls in their
key or data not known, and for the `%FOUND`/`%EOF`/`%EQUAL` status the interpreter keeps. Outside the files: the
embedded SQL statements (`ExecSqlStmt`, `CsqlTextStmt`, `CsqlEndStmt`: their host variables are read and written by
name through `InterpreterHostVariables` on the old interpreter) are all delegated, the SQL phase, and the MUTE
annotations and the hooks (see [Hooks](#hooks)).

### Calls

`CALL` was the last statement every program reaches that the native runtime left to the old one: it is native in the
main program and, since NATIVE485-488, in procedures, but for the few forms below. This section measures what a
native `CALL` gains, then sets out how the call machinery leaves the old interpreter.

**What a call costs** (before NATIVE475; 2026-12-23, at 184380d89, scratch benchmark not committed: 100,000 calls in a `FOR` loop of a
program that adds 1 to its one parameter and ends in RT, median of 5 warm runs, the programs found once):

| Caller | Program called | Native off | Native on |
|---|---|---|---|
| 3 variables | RPG, RT | 1.05 µs per call | 1.03 µs |
| 3 + 150 variables (100 numbers, 50 strings) | RPG, RT | 1.77 µs | 3.41 µs |
| 3 variables | Java (doped) | 0.19 µs | 0.20 µs |
| 3 + 150 variables | Java (doped) | 0.91 µs | 2.33 µs |

`CallStmt.execute` itself, the lookup and the parameters, is about 0.2 µs; the RPG program called adds about
0.85 µs (its activation: the parameters into its symbol table, its native frame loaded and written back). What the
native runtime adds is the write-out and the read-back of all its variables around the call: nothing with a few,
about 1.4 µs per call with 150 (every variable read again from the symbol table). So a native `CALL` statement gains
nothing by itself: what it can gain is not to read back what the call cannot have changed, which needs to know that
nothing assigned the caller's variables during the call (a write counter of the symbol table, see the plan). With a
real program finder the lookup, and in real programs the work of the program called, weigh more than all of this.
The reason to move `CALL` is the deletion of the old runtime, not speed.

**After NATIVE475** (iteration 6, 2026-12-24, same benchmark, median of 5 warm runs, base and change alternated twice):
the read-back reads only what was stored or changed in place (see [Synchronization](#synchronization-with-the-symbol-table)).

| Caller | Program called | Native off (base / change) | Native on (base / change) |
|---|---|---|---|
| 3 variables | RPG, RT | 1.05 / 1.05 µs | 1.03 / 1.05 µs |
| 3 + 150 variables | RPG, RT | 1.72 / 1.73 µs | 3.20 / 1.98 µs |
| 3 + 150 variables | Java (doped) | 0.88 / 0.89 µs | 2.12 / 1.06 µs |
| 3 + 150 variables, `CALL` with an error indicator (delegated) | RPG, RT | 1.70 / 1.72 µs | 3.24 / 2.00 µs |

What is left over the old runtime with 150 variables, about 0.25 µs per call, is the write-out loop over every slot
(only the changed ones are stored) and the identity test of each string. (A first run of the benchmark took 85 µs per
call: the test system interface looks every call up in `SingletonRpgSystem` first, which fails and prints a stack
trace; a test artifact, not jariko.)

**With `ProgramCall`** (iteration 2, 2026-12-26, base 753b93178, same benchmark, base and change alternated, median of
3 runs each): no measurable change, on either runtime (all within the 5% of noise).

| Caller | Program called | Native off (base / change) | Native on (base / change) |
|---|---|---|---|
| 3 variables | RPG, RT | 1.03 / 1.00 µs | 1.03 / 1.02 µs |
| 3 + 150 variables | RPG, RT | 1.72 / 1.67 µs | 2.00 / 1.97 µs |
| 3 variables | Java (doped) | 0.19 / 0.18 µs | 0.19 / 0.17 µs |
| 3 + 150 variables | Java (doped) | 0.90 / 0.83 µs | 1.05 / 0.98 µs |
| 3 + 150 variables, `CALL` with an error indicator (delegated) | RPG, RT | 1.73 / 1.70 µs | 2.02 / 1.95 µs |

**With the other forms of the name and the errors** (iteration 3, 2026-12-26, base af2b98d01, same benchmark, base and
change alternated twice): no measurable change, as expected, since a native `CALL` does the same work as a delegated
one; a name in a variable costs what a literal does, within the noise, although it is evaluated twice.

| Caller with 3 + 150 variables | Native off (base / change) | Native on (base / change) |
|---|---|---|
| `CALL` with a literal name | 1.73 / 1.76 µs | 2.01 / 2.03 µs |
| with an error indicator (delegated / native) | 1.74 / 1.76 µs | 2.05 / 2.05 µs |
| with the name in a variable (delegated / native) | 1.78 / 1.81 µs | 2.06 / 2.09 µs |

**With every form of `PARM`** (iteration 4, 2026-12-26, base df136e2f0, same benchmark, base and change alternated
twice): no measurable change, for the same reason (the change was 2-4% slower in one pair of runs and equal in the
other, with the native runtime off as well, where nothing changed).

| Caller with 3 + 150 variables | Native off (base / change) | Native on (base / change) |
|---|---|---|
| `CALL` with a plain `PARM` | 1.75 / 1.78 µs | 2.01 / 2.07 µs |
| factor 1 and factor 2 (delegated / native) | 1.78 / 1.83 µs | 2.09 / 2.12 µs |
| an array element (delegated / native) | 1.78 / 1.83 µs | 2.08 / 2.10 µs |

**In procedures** (iteration 5, 2026-12-26, base 5ed2306d2, 100,000 passes of a loop with `N = ADDP(N)`, ADDP calling
the RPG program above with a local; base and change alternated twice, median of 7 warm runs, first / second pair).
Before, a procedure with a `CALL` ran whole on the old runtime, or, with a loop of its own, compiled alone with its
`CALL` delegated, and every statement calling it was handed over too, with a full synchronization. Now both are native:

| Procedure and main program | Native off | Native on, base | Native on, change |
|---|---|---|---|
| no loop, 2 variables | 2.0 µs | 2.04 / 2.13 µs | 1.25 / 1.25 µs |
| no loop, 2 + 150 variables | 3.4 µs | 3.52 / 3.58 µs | 2.87 / 2.79 µs |
| a loop of 20 passes, 2 variables | 3.9 µs | 2.58 / 2.54 µs | 1.50 / 1.46 µs |
| a loop of 20 passes, 2 + 150 variables | 5.3 µs | 4.07 / 3.99 µs | 3.10 / 3.02 µs |

**What moves out of the old interpreter.** The call machinery is already mostly outside the statement loop: the `CALL`
reaches the caller only through `CallerData` (below), and the program called runs through `Program.execute`, where an
`RpgProgram` sets up its activation (activation group, `*ENTRY` parameters coerced into its symbol table, `*INZSR`,
RT/LR, memory slices) and asks the native runtime to run it. The call itself is the runtime-neutral module
`ProgramCall` (`interpreter/ProgramCall.kt`, internal), which holds what `CallStmt.execute` did, step by step and in
the same order:

1. the name (`eval` of factor 2, trimmed), `MainExecutionContext.setExecutionProgramName`;
2. the lookup, `SystemInterface.findProgram` (doped JVM programs, `RpgProgramFinder`s), the error indicator set off,
   or, when the lookup fails, the error indicator / `%ERROR` on, or `ERROR_CALLING_PROGRAM`;
3. the parameters: the ones beyond `program.params()` ignored; every factor 2 moved to its result first, in order
   (#1016); the elements of arrays chosen once; each value coerced to the parameter;
4. the program stack (pushed only for an `RpgProgram`, right before it runs), `registerProgramExecutionStart`, the
   `callProgramHandler` or `Program.execute`;
5. after a failure: the memory slice removed (not for a recursive call), the error indicator / `%ERROR`, the error
   event and `onCallPgmError`, nothing given back (#1014);
6. after the call: each value given back by the old rules (`keepBytesAfterParameter`, #998 and #1006: a copy, coerced
   to the variable), then factor 1; the stack popped, `SqlManager.programEnded`, the program name restored, the time
   recorded in the analytics context.

The steps that read and write the caller go through one interface, `CallerData`: the name in factor 2, the error
indicator and `%ERROR`, the factor 2 move, the choice of an array element, the value to pass, the current value and the
assignment of a returned one, the factor 1 move, the error event. Its one implementation is
`SymbolTableCaller`, on the symbol table through `InterpreterCore`, and both runtimes use it: `CallStmt.execute` is
`programCall.execute(SymbolTableCaller(interpreter))`, and `NativeCall` runs the same `stmt.programCall`. Each `CallStmt`
makes its `ProgramCall` once, at the first call (it keeps the parameters of the named `PLIST`, never the state of a
run); it is not serialized with the AST.

There is no `CallerData` on the native frame yet, on purpose. A program called may look at its caller in the symbol
table, through the program stack, so the variables have to be written there before the call and the returned values
assigned there in any case: reading the parameters from the slots would save nothing, and for a data structure it
could pass another instance (see the risks). It can come when nothing else reads the symbol table of the caller.
`PLIST`/`PARM` stay data: `*ENTRY` is read by `RpgProgram.params()` and the activation; a named `PLIST` by
`ProgramCall.calledParams`. The activation itself is the same for both runtimes, and since iteration 7 a module of its
own (see below).

**The activation** (iteration 7). `RpgProgram.execute` checks the parameters, gives the program its activation group and
calls the host (`onEnterPgm`, `onExitPgm`); between those, everything around the main body is done by
`ProgramActivation` (`interpreter/ProgramActivation.kt`, internal), which was in `InternalInterpreter`, in the same
order:

1. `execute`: the log handlers, the status (data areas, display files, number of parameters), the numbered indicators
   put off when the run before ended without keeping its state; the files opened, the variables given their initial
   values and the parameters (trace `INIT`); the memory slice associated and, when the variables are new, loaded (trace
   `LOAD`), with `*INZSR` as run, the indicators and the KLISTs; `*PARMS` and the parameters again, over what was
   loaded; `*INZSR`; the main body, with the `MU* TIMEOUT` check; a status error of the main body no `MONITOR` caught
   made a `RuntimeException` and reported to the host;
2. `end`, after the parameters to give back are read: RT or LR, or what the host says (`exitInRT`); the slice marked
   to be stored or its state dropped; without RT the variables, the files, the indicators and `*INZSR` start again;
   `endAfterFailure` does the same whatever the indicators say.

It works on the symbol table, the status, the configuration and the logs, which stay after the deletion, and reaches
the runtime of the program through one interface, `ActivationRuntime`. Its one implementation is in
`InternalInterpreter` (`RuntimeOfInterpreter`), because both runtimes still run a program on an interpreter; the public
methods of `InternalInterpreter` (`execute(cu, ...)`, `simplyInitialize`, `doSomethingAfterExecution` and the ones
`FunctionInterpreter` overrides) are kept and call the activation. What the interface holds is the remainder: see
[The activation of a program](#the-activation-of-a-program) in the checklist. What the host sees, step by step, is
pinned by `interpreter/ProgramActivationTest` on both runtimes (NATIVE491, NATC493A-D, the steps in
`runtime/NATIVE491-steps.txt`, written on the code before the change): ends with RT and LR, failures in `*INZSR`, in the
body and in the parameters, recursion, a restored slice, the kinds of activation group, a program run by the host.

**What an activation sets again must be read when a statement runs, never when it is compiled**: a program is compiled
once and kept on its `CompilationUnit`, whatever the number of runs. `RESET` broke this rule until NATIVE494: it read the
default value of the variable (`DataDefinition.defaultValue`) at compile time, while the activation sets it again at
every run, and the interpreter of a procedure at every call. In a program run again, a parameter or the variable that
receives it (factor 1 of the `*ENTRY PLIST`: a string, a number, a data structure, an array) went back to the value of
the first run, reset in the main program or in a native procedure; in a procedure the old runtime runs, compiled alone
because it has a loop, a parameter went back to what the first call passed, also within one run. Now `DefaultValue` reads
it at each `RESET` (one field read more; NATIVE494, NATC493E). The other places were checked: `RESET` of a field uses only
its `INZ`, a literal; that of a local of a native procedure, scalar or structure, the literal it gets at every call; the
initial values of locals and STATIC data are literals too (another `INZ` keeps the procedure on the old runtime); the
function a call finds and the display files of an `EXFMT` are compared with those of the run, and `ZAddLegacyFlag` is part
of the key of the cache.

What ends the main body is given back by `runMain`, not thrown: with the old statement loop a `RETURN` is an exception,
and one more throw through the new methods cost 8% of a `CALL` (about 0.08 µs) in the benchmark. As it is, no
measurable slowdown (2026-12-26, base f3ff30e95, same benchmark, base and change alternated twice, medians of 20 warm
runs, first / second pair):

| Caller; program called | Native off, base | change | Native on, base | change |
|---|---|---|---|---|
| 3 variables; RPG, RT | 1.01 / 1.01 µs | 1.02 / 1.03 µs | 1.05 / 1.06 µs | 1.05 / 1.05 µs |
| 3 + 150 variables; RPG, RT | 1.93 / 2.03 µs | 2.00 / 2.00 µs | 1.59 / 1.62 µs | 1.60 / 1.64 µs |
| 3 variables; Java | 0.16 / 0.16 µs | 0.16 / 0.16 µs | 0.15 / 0.16 µs | 0.16 / 0.16 µs |
| 3 + 150 variables; Java | 1.02 / 1.13 µs | 1.11 / 1.10 µs | 0.81 / 0.73 µs | 0.70 / 0.71 µs |
| 3 variables; RPG, LR | 1.15 / 1.16 µs | 1.07 / 1.08 µs | 1.18 / 1.18 µs | 1.09 / 1.10 µs |
| 3 + 150 variables; RPG, LR | 2.06 / 2.19 µs | 2.11 / 2.06 µs | 1.85 / 1.77 µs | 1.63 / 1.65 µs |
| 3 variables; RPG with 150 variables, RT | 1.41 / 1.45 µs | 1.37 / 1.36 µs | 1.45 / 1.47 µs | 1.35 / 1.36 µs |
| in a procedure; RPG, RT | 1.97 / 2.02 µs | 1.84 / 1.83 µs | 1.25 / 1.28 µs | 1.17 / 1.08 µs |

**What the native `CALL` does**: resolves the program as above; builds the parameter list (values read where the old
runtime reads them); calls `Program.execute`; gives the values back by the old rules; sets the error indicator and the
status; around it, the trace of the call (`JarikoTraceKind.CallStmt`) and the errors given the line of the statement,
as the old statement loop does. The name, unless it is a literal, is evaluated by the old runtime on the symbol table,
just written, twice as the old statement loop does: for the trace, before it starts (so an index out of range fails
with no trace, and an error indicator or `(E)` does not catch it), then for the call. The error indicator and `%ERROR`
need nothing on the frame: indicators and the status live in the old runtime, where native code reads them. The `PARM`
lines are the ones of the `CALL` or of the `PLIST` it names, of any form; a `PLIST` that does not exist fails as on the
old runtime, after the lookup. Every native variable is written to the symbol table before the call and read back
after it, as for a delegated statement, because a program called can read and assign the variables of its caller
through the program stack (kokos does): since NATIVE475 only the stored and the changed in place are read back.

**A program that calls itself**, directly or not, runs again on the same interpreter and symbol table. When the inner
run ends with LR it clears the table: for the old runtime the variables of the outer run then have no value until
they are assigned again, and only the statement that reads one without a value fails, so a program that reads none
ends well. A slot cannot say "no value", so when the read-back after the `CALL` (or after a delegated statement that can
reach all the data) does not find a variable (`Sync.loadOrHandOver`), the frame is **handed over** (`Frame.handedOver`):
the values were all written to the table before the call, and the old runtime runs the rest of the program from there.
The statement gives back the signal `HANDED_OVER`; the block it is in runs its next statements with
`InternalInterpreter.execute` (`BlockSources` keeps the statements of each block), the loop around it goes on
as the `execute` of its statement does (`goOnWithLoop`: the counter of a `DO` or the step of a `FOR` is passed on), and so
on up to the main body; a GOTO resumes with `executeUnwrappedAt`, a `MONITOR` runs its `ON-ERROR` there. Same output,
errors, traces and events (NATIVE490, 44 cases). It costs a `CALL` nothing: the variables are looked for only after
the read-back has failed, and the signals are tested only where a block or a pass did not end normally (100,000 calls,
before and after: 105 and 105 ms, with 150 variables 163 and 161 ms; loops 99 and 99 ms). Not so in a
native procedure, whose locals are in the frame only: there the error is still reported at the `CALL` (see
[Known differences](#known-differences-without-an-issue)).

**In a native procedure** (`ProcedureCaller`). On the old runtime the caller is the interpreter of the procedure, whose
symbol table holds its locals and has the program's as its parent; the program called cannot see it, because the
program stack has only programs: it sees the variables of the main program, never the locals. The native `CALL` makes
the same caller: an interpreter of the procedure (`procedureInterpreter` in `function.kt`, the one `RpgFunction.execute`
uses), made at the first `CALL` of the procedure in a frame, which gets only the locals and parameters the `CALL`
names. Around the call:

- the variables of the program are written out and read back as in the main program, so the procedure and the main
  program, which share the frame, see what the call changed, also after a failure that is handled;
- the locals named are put in that table before the call and read again after it (a data structure and an array are the
  instance the slot holds, so a change in place is seen; a string is a copy, as `coerce` makes one anyway);
- `%ERROR` of a procedure is its own on the old runtime, off at every call: a slot of the procedure,
  which its `CALL(E)`, `OPEN(E)` and `CLOSE(E)` set, the only operations that do. The file statements run on the
  interpreter of the program, whose `%ERROR` is put back after them (`ErrorOfProcedure`, NATIVE489).

A procedure the old runtime runs, compiled alone because it has a loop, has its own interpreter and table already: its
`CALL` is the one of the main program.

The program called can change any variable of the main program, so a procedure that calls a program, itself or through
another one, counts as reaching all the data the statement calling it reads (see [Procedures](#procedures)):
`X = P(1) + G` is native, `X = G + P(1)` stays on the old runtime. And a string passed by reference to such a
procedure is compared at the end with the value the symbol table holds, not with the copy passed: the old runtime
passes that very instance, so when the program called changes it in place, the parameter, not changed, is given back
over the change (NATIVE486).

The procedure stays on the old runtime when its `CALL` or `PLIST` has (NATIVE488):

- a result `DS.F`, a field of a data structure of the program, or a variable of the program that has the name of data
  some procedure declares: the old runtime looks the result up by its name, in the procedure and then in its caller,
  and finds another variable or fails, where IBM i passes the variable the name means where the `PARM` is (#1047, not
  fixed);
- a STATIC result, which the old runtime does not find (#1047, not fixed), or a `CONST` parameter as the result,
  which it refuses to assign;
- a local that has no slot: a data structure with occurrences (#1048) and the types a native procedure does not hold;
- a `PLIST` of the main program naming a variable a local hides (see
  [Known differences](#known-differences-without-an-issue)), or a `PLIST` that does not exist.

**What stays identical**: the client API (`Program`, `SystemInterface.findProgram`, `JvmMockProgram`/doping,
`callProgramHandler`, `onCallPgmError`, `registerProgramExecutionStart`, the program stack and the memory slices that
kokos-sdk-java-rpgle and jardis use), the activation rules, the copy-in/copy-out rules and their known differences
from IBM i (#1006, #1014, #1016), the error events.

**Risks**: a data structure is passed as the instance the symbol table holds (`coerce` gives it back as it is when it
is not longer than the parameter; a string is always copied): the program called may change it in place, which the
caller sees even when nothing is given back (NATIVE478), so reading the parameters from the slots instead of the
symbol table needs a copy rule of its own, checked against the old runtime; skipping the read-back is safe only when
nothing could assign the caller during the call; the order of the steps is observable through the callbacks (program
stack, execution program name, traces: NATIVE473 checks it); a name in a variable is evaluated twice (the trace, then
the call), on both runtimes.

**Iterations**:

1. (done, NATIVE473-474) a literal name with no `PARM` or `PARM` lines of plain variables (standalone numbers,
   strings, indicators), in the main program: `NativeCall` runs the call without the old statement loop;
2. (done) `ProgramCall` and `CallerData` extracted from `CallStmt.execute` (the old statement calls it, unchanged
   behavior), and used by `NativeCall`; the caller is read through the symbol table on both runtimes;
3. (done, NATIVE479-480) a name in a variable or in any other factor 2 (an array element, a field of a data
   structure, a constant), the error indicator and `(E)`, a named `PLIST` whose `PARM` lines are of the forms of
   iteration 1 (with another form in it, the whole `CALL` stays on the old runtime);
4. (done, NATIVE481-483) every form of `PARM`, in the lines of the `CALL` or of the `PLIST` it names: factor 1 and
   factor 2, a result the `PARM` defines, array elements, whole arrays, data structures (with occurrences too) and
   their fields. No form is left out: see below why each is read back;
5. (done, NATIVE485-488) calls in native procedures and in procedures the old runtime runs: see above;
6. (done, NATIVE475-476) the read-back only when needed: the stores recorded by the symbol table during the call and the
   strings changed in place (see [Synchronization](#synchronization-with-the-symbol-table)), measured above;
7. (done, NATIVE491) the activation out of `InternalInterpreter`: `ProgramActivation`, on both runtimes, see above. What
   it still asks to the interpreter is in the [checklist](#the-activation-of-a-program).

**Why every form of `PARM` is safe** (iteration 4). `ProgramCall` reads and writes the operands in the symbol table,
between a full write-out of the frame and `Sync.loadChanged`, exactly as when the `CALL` is delegated:

- a data structure, its fields and overlays, an array and its elements have no slot: native code reads them in the
  storage of the old runtime, so a change in place is seen whoever makes it, also when the call fails. When a call
  gives a data structure a new value the table's version changes, and `Frame.structureOf` reads it again;
- a standalone number, string or indicator that receives factor 2, a value given back or factor 1 is stored through
  `SymbolTable.set`, which the log records (a string changed in place is seen by identity). When the call fails with an
  error indicator or `(E)`, the moves of factor 2 done before are in the log too; when a move raises a status error,
  the whole frame is read again before a `MONITOR` goes on;
- a variable the `PARM` defines is in the symbol table, blank or zero, since the program starts
  (`InternalInterpreter.initialize`), so it has a slot as any other;
- the element is chosen once, after all the moves of factor 2, and given back as that element: its index is read in the
  symbol table, not in the frame.

**Data structures that share their bytes because of a `CALL`** (NATIVE483, NATIVE484). A data structure is passed, moved
by factor 2 (#1049) and given back as the value itself, never as a copy, so two structures of a program can end up with
the same bytes: factor 2 of a `PARM` and its result; the two structures of an `*ENTRY PLIST` that its caller passed the
same one for; factor 1 and the result of a `PARM` of the `*ENTRY PLIST`; two structures for which the program called gave
back the same value, in one call or in two (it kept the one of the first call). The same holds for structures with
occurrences. The checks of the order of procedure calls therefore count as one storage all the structures the `PARM`
lines of the program name, its procedures and its `*ENTRY PLIST` included (`NativeCompiler.storageGroups`); before,
`N = B2 + P(1)`, with P writing the other structure, gave another result than the old runtime, with a delegated `CALL`
too. The rule is wider than needed (structures passed to calls that never share them count too), at no cost seen: on
every program of the test suite the statements handed to the old runtime are the same as before.

**Differences from IBM i of the `PARM` operands**, the same on both runtimes since they share `SymbolTableCaller`:
`PARM DS.F` passes what is found by the name `F` alone (#1047); a field of a structure with `OCCURS` (NATIVE482, mode 9),
or the structure to a parameter without `OCCURS`, cannot be passed (#1048); a structure in factor 2 is shared with the
result, and not padded when shorter (#1049, NATIVE481, NATIVE483).

## Fidelity rules

The native runtime reproduces what the old runtime does, including behaviours that may look odd. Each one has a test
(see Verification). When one of them is fixed, it is fixed in both runtimes at once (see
[Fixing issues in both runtimes](#fixing-issues-in-both-runtimes)). The main ones:

**Numbers**

- Integer arithmetic beyond a `long` gives a decimal value, as `IntValue` computes it (issue #878); decimal arithmetic
  is exact. When a `long` overflows, the expression is computed again with `BigDecimal`, which fails only where the
  old runtime fails.
- An assignment does not cut a value to the digits of its target (`coerce` gives an integer back as it is): a value
  with more digits, or beyond the byte range of an integer (`I`) or unsigned (`U`) field (an unsigned one refuses
  negative values), raises status 00103 in `InternalInterpreter.set`, before anything is stored (issue #913). Native
  assignments, increments and `DO` and `FOR` indexes raise that same status, through the old runtime's `assign`.
- `ADD`, `SUB`, `Z-ADD` and `Z-SUB` instead drop the high-order digits of a result too large for the target, which then
  holds a decimal value, except in an integer or unsigned field, which refuses it as `EVAL` does (issue #883).
  Since issue #1085 the old runtime first rounds the result with `(H)`, as IBM i does: not ported here, `(H)` is ignored.
- `EVAL`, `Z-ADD`, `MOVE` and `MOVEL` of `*ZEROS`, `*BLANKS`, `*HIVAL`, `*LOVAL` and `*ALL'x'` into a number assign
  the constant as `EVAL` does (`InternalInterpreter.assign`: `coerce` to the type, `canBeAssigned`, `coerceForStore`;
  `Z-ADD` first cuts it to the integer digits of the target, which leaves a figurative constant as it is). Into a
  number the native runtime holds (of the program or of a procedure, more than 18 digits too, one that a statement of
  the main program defines, `Z-ADD *ZEROS C 2 0`, as well: NATIVE396) the value is computed
  once when compiling, by those same functions of the old runtime, and the statement only stores it in the slot:
  `*HIVAL` and `*LOVAL` the largest and smallest value of the declared digits (of the size of an integer or unsigned
  field; 0 for `*LOVAL` of an unsigned one), `*ZEROS` and `*BLANKS` the zero of the type (issue #884, fixed in the old
  runtime), `*ALL'x'` the characters repeated to the size of the type in bytes, then decoded as the bytes of the type
  (packed 5 0: 999; integer 3: 57, the code of `'9'`; see old-runtime differences). When the old code fails or
  refuses the value (`*ALL'X'` into a zoned number, `*HIVAL` of a 20-digit unsigned one, `*ALL'x'` into a 4-digit
  binary one), the constant goes to the old assignment at every execution, which raises its error. Into a field of a
  data structure, `DS.FIELD` or an element of an array, through the old runtime's assignment; compared or computed
  with, `*ZEROS` is `0`.
- `MOVE` and `MOVEL` of `*BLANKS`, `*ZEROS`, `*HIVAL`, `*LOVAL` and `*ALL'x'` assign the constant as `EVAL` does,
  whatever the extender (`(P)` changes nothing), through the old runtime's assignment (into a local of a native
  procedure: coerced, checked and stored in its slot as that assignment does it); a constant (`*ON` and `*OFF`
  included) into a varying string fills its current length, which it keeps (the old runtime's `fillCurrentLength`,
  over the value as it reads it, jariko issue 1001, fixed in the old runtime: before only `*ZEROS` did; a varying field
  of a data structure keeps its length there, issue #971, fixed in the old runtime).
  Native into string and numeric variables of the program, fields of data structures, `DS.FIELD` and string and
  numeric locals of a procedure, in the main program and in procedures (of data of the program they do not hide);
  into a number the native runtime holds, the value computed once (see above).
  Into an element of an array of the program or an array field of a data structure, the constant (into a varying
  element, `fillCurrentLength` of the element, read with its index first) is assigned as the old runtime assigns
  an element; into a whole array, `*BLANKS`, `*HIVAL` and `*LOVAL` are given to every element by the old assignment of
  the constant itself, not element by element (into a whole array of varying strings each element keeps its own
  length since issue 1001: that `MOVE` stays on the old runtime).
- `EVAL` of `*BLANKS`, `*ZEROS`, `*HIVAL`, `*LOVAL` and `*ALL'x'` into an element of an array of the program or an
  array field of a data structure is native, in the main program and in procedures: the constant is coerced to the
  element and assigned as the old runtime assigns an element; `*ZEROS` into a varying element fills its whole length
  (`EVAL` has no `fillCurrentLength`), and `*BLANKS`, `*LOVAL` (x'00', issue #959, fixed in the old runtime) and
  `*ALL'x'` too.
- `MOVE` and `MOVEL` of `*ZEROS` or `*ALL'x'` into a whole array replace the array with a value that is not one (the
  old `coerce` has no array case for `*ZEROS`, and makes a string of `*ALL'x'`), so a later element read fails; IBM i
  sets every element. They stay on the old runtime.
- `%LEN` of a number is its number of digits (issue #876).
- An integer variable holds an `IntValue` or a `DecimalValue` depending on what was assigned; a decimal variable
  always holds a `DecimalValue` with the scale of its type.
- `%DEC` of a string reads it, without leading and trailing blanks and with `,` read as `.`, as a `BigDecimal`; of a
  number, its plain string. The value then gets the digits and decimals asked for: the extra decimals truncated, and
  status 00103 when the integer part does not fit (issue #963, fixed in the old runtime: `%DEC('3.14159':9:2)` is
  3.14, `%DEC(12345:3:2)` fails).
- `%TRIML` and `%TRIMR` with characters to trim remove them as a whole string, not as a set of characters as on IBM
  i: `%TRIML` while the value starts with them, `%TRIMR` while it ends with them, keeping what is before their first
  occurrence (`%TRIMR('a!b!':'!')` is `'a'`; IBM i `'a!b'`); `%TRIM` ignores them. The native runtime does the same
  (NATIVE446), with a literal that is not empty (an empty one makes the old runtime loop for ever).
- Whole data structures as values (NATIVE448-449): `EVAL DS = *ZEROS`, `*HIVAL` or `*LOVAL` gives the constant to
  the old assignment, whose `coerce` keeps `*ZEROS` itself as the value of the structure (`%TRIM(DS)` is then `0`, a
  sum with it fails; IBM i: zeros in the storage) and `*ALL'x'` fails there (not implemented); `DS + x` with a
  structure on the left fails, as `plusValues` has no case for it (DSCHARS); a structure with occurrences reads as its
  current occurrence in `%TRIM`, and `%ELEM` of it is its number of occurrences; a whole array field copied into a
  string gives the characters of its storage (packed elements included). Indicator fields of data structures (named
  alone or as `DS.FIELD`) are read as the old runtime decodes them from the storage, in conditions, into indicators
  and on the right of `+`, and assigned by its assignment. All of these run natively on the values the old runtime
  holds, by its own functions.
- `**` is computed on doubles; `DIV` divides with `DECIMAL128` and then assigns; `MULT` cuts the high-order digits.
  The native `DIV` (and its `MVR`, and the quotient of a `DIV` into a field) gives the same quotient and remainder on
  Java longs when the operands, the scaled dividend and divisor and the results fit one: a quotient rounded to 34
  digits is truncated (or rounded by `(H)`) as the exact one, since a long has fewer than 34 digits; otherwise it
  divides on `BigDecimal` as the old runtime does (NATIVE324 compares a grid of operands and targets).
- `%ABS` is computed on the decimal value, as the old runtime computes it since issue #956 (fixed there; before, through
  a `double`): exact, with the scale of the old value of its operand (a negative scale, of a quotient such as `2E+2`,
  set to 0). `DSPLY` of it stays on the old runtime, whose value of the operand may have another scale. Inside an
  expression computed on the old values (`%CHAR(%ABS(X))`, `%CHAR(%ABS(A(K)) + X)`, `%LEN(%ABS(A) + B)`,
  `EVAL N = %ABS(A) / 4 + X`, `EVAL ARR -= %ABS(A)`) the native runtime computes it the same way.
- `%LOOKUP` (other than the string search of a fixed-length array) and `%LOOKUPxx` call the old runtime's own search
  (`lookupIndex`): on an `ASCEND` or `DESCEND` array it follows their order and gives the first equal element
  (issue #894, fixed in the old runtime), also on array fields of data structures (issue #925).
- All comparisons of an integer and a decimal number are by value: `2 = 2.50` is false (issue #895, fixed in the old
  runtime's `areEquals`).
- A `VARYING` left operand of `+` keeps its trailing blanks (issue #896, fixed in the old runtime).
- `%SQRT` is computed through a `double`, as `BigDecimal.valueOf(sqrt(x))`; of a negative value it is status 00101
  (issue #893, fixed in the old runtime).
- A binary field with decimals (`9B 2`) keeps them: its value, `MOVE` from and into it, its bytes in a data structure,
  `*HIVAL`/`*LOVAL` of its digits, the zeros of an `INZ` binary array and `SORTA` of a binary array by value come from
  the old runtime's own type, `coerce`, `movel` and `sortA` (issue #988, fixed there). The native runtime reads and
  writes binary fields of data structures through the old runtime (only zoned and packed ones in place).
- The initial values of data structures are the old runtime's (`createBlankFor`, `initialFieldValue`): `INZ` of an
  array field, a structure with occurrences (every occurrence) and a `LIKEDS(X) INZ` structure (the defaults of the
  types) as on IBM i, and `RESET` of a varying array field restores its `INZ` in each element (issue #980, fixed in the
  old runtime). The native runtime uses them as computed there (the defaults kept for `RESET` of a structure, the
  initial value of a structure local to a procedure; `RESET` of a field of a data structure stays on the old runtime).
- `%XFOOT`, `%EDITW` and `%DIFF` call the old runtime's own `xfoot`, `formatAsWord` and `durationBetween`, so a fix
  there applies to both runtimes (issues #886, #887, #888 and #891).
- `CLEAR` and `EVAL` of `*BLANKS` assign as the old runtime does (`InterpreterCore.assign` of a `BlanksRefExpr`):
  `EVAL` gives a varying string its whole length of blanks, `CLEAR` gives it (or an array of them, a field of a data
  structure too) length 0 (issue #892, fixed in the old runtime). `CLEAR` of a data structure then zeroes its numeric
  subfields and empties its varying ones (`clearFields`, issues #879 and #971). The characters this leaves depend on
  the layout of the structure only: the native runtime computes them once, at compile time, with the old runtime's
  own `clearFields` over blank storage (so the field cleared last wins where fields overlay each other, as in the old
  runtime), and at every `CLEAR` gives the structure new storage holding them (the builder the configuration creates,
  as `DataStructValue.blank`: a builder callback set by the client is called at every `CLEAR` as
  in the old runtime, the default one is not, its choice of builder being made once at compile time; a copy made by
  `EVAL DS2 = DS`, issue #978, keeps its values), or copies them over
  the current occurrence of a structure with occurrences. A structure with an unlimited string field (held outside the
  storage) is cleared as the old runtime clears it. An indicator subfield (`N`) is left blank, as in the old runtime
  (on IBM i `CLEAR` sets it to `'0'`).
- `CLEAR` and `EVAL` of `*BLANKS` give a number the zero of its type, a `DecimalValue` (`coerceBlanks`): natively in
  its slot, for a number of more than 18 digits too (its `BigDecimal` dropped).
- `EVAL` into a whole array or into `%SUBARR`, and `SORTA` of `%SUBARR`, compute the start and the number of elements
  natively, then use the old runtime's own `take`, `assign`, `assignEachElement` and `sortA` on the arrays it keeps:
  an array assigned to a longer one keeps the elements it does not cover, and a slice past the end fails with the old
  errors.
- `SORTA` and `EVAL` of a whole array field named `DS.FIELD` (of a `QUALIFIED` or `LIKEDS` structure, of one with
  occurrences in its current occurrence, of one local to a native procedure), `%SUBARR` of it included, sort and assign
  the array in the storage of the structure named, with the same functions. Two things follow the old runtime. An array
  with fewer elements leaves the other elements zero or blank, where a plain array keeps them (the value is coerced to
  the field before it is set; IBM i, per the reference, keeps them). A product or a division of such arrays or of
  `%SUBARR` has the type of a number for the old runtime (`Expression.type()`), which assigns the array it gives all the
  same, so the native one looks at the operands instead (`givesArray`). NATIVE495, the failures in NATIVE496, in
  procedures NATIVE497.
- `%DEC` of a string that is not a number raises status 00105 (issue #875).
- `%PARMS` in a procedure that runs natively is the number of arguments of the running call, held in a slot of the
  procedure that each call sets (and a recursive call puts back), as the old runtime gives the number of arguments
  the procedure received. A `*NOPASS` parameter a call leaves out has its blank value (zero, blanks, an empty varying
  string, `*OFF`), read without an error as in the old runtime (on IBM i reading it is an error), and gives nothing
  back.
- `%DEC` of a date or timestamp calls the old runtime's own `toDecimal` and `toDecimalIn`; a timestamp gives 20
  digits, computed on `BigDecimal`.
- `MOVE` and `MOVEL` of dates call the old runtime's own `dateCharsToMove`, `dateMovedInto` and
  `timeStampWithDateOf` (movel.kt): the characters of a date in the format of factor 1 or of the date, the date the
  digits of a number or a string give (`*ISO` 8 digits, `*JUL` 5, years 1940-2039), the time of a timestamp kept.
- Numeric `MOVE` and `MOVEL` work on zero-padded digit strings without sign, through the old runtime's `moveString`:
  the result takes the sign of the source when its rightmost digit is moved (`MOVE` always, `MOVEL` when the source
  is as long as the target), the target's otherwise, and a negative number moved into characters has its sign in its
  last character (issue #880).
- `EVAL(R)` and `EVAL(M)` of a division without `H` stay on the old runtime.
- `MOVEA` calls the old runtime's own `movea` on the values it keeps (arrays, data structures and indicators live
  there): the native variables it names are written there first, its target read back after. Into `*IN(nn)` a
  character value sets one indicator per character (issue #919, fixed in the old runtime); a figurative constant into an
  element (`MOVEA *BLANKS AR(3)`) fills from that element on, into an array field of a data structure in place, and a
  start past the end is an error (issue #962, fixed in the old runtime). In a procedure it runs the same
  way on the program's data: into a whole array, string or data structure of the program, a field of a data structure
  of the program or an element of an array of the program.
  A figurative constant moved into an element fills the whole array, as in the old runtime (IBM i fills it from
  that element on).
- `EVAL(H)` with `=`, `+=`, `-=` or `*=` rounds any decimal result half up to the decimals of a numeric target, as
  the old runtime's `assign` does (issue #934); `/=` is not rounded. After `+=`, `-=` and `*=` a division is computed
  with 34 digits before the operation, the result being cut only once assigned (issue #946).
- `%EDITC` and `%EDITW` call the old runtime's own `formatAs` and `formatAsWord`: `X` of a negative value and `Y` by
  the digits of the field follow IBM i (issue #931). `%FOUND(file)` is evaluated by the old runtime (issue #918).

**Jumps**

- `GOTO`, `TAG` and `CABxx` jump as in the old runtime (`InternalInterpreter.execute(MainBody)` and
  `ExecuteSubroutine.execute`): the main body and each subroutine are flattened as `unwrap()` flattens them, and a
  jump resumes at the first `TAG` of that name (case ignored) in the flat list. From there each statement runs whole,
  then the next one of the flat list, as `executeUnwrappedAt` runs them: a `GOTO` into an `IF` or a loop runs the rest
  of that block once and goes on after it, without testing a condition or looping again.
- In a subroutine, a jump to the label of its `ENDSR` ends it; one to a `TAG` of the main body (looked up first)
  leaves it, and the subroutines that called it, for the main body; one to a `TAG` of neither raises the old
  runtime's error (`Offset -1 is not valid.`). In the main body, a jump to a `TAG` it does not have is left to the old
  runtime, which reports it.
- A jump thrown by a statement left to the old runtime is resumed natively in the same way.
- `CABxx` compares as `COMP` does and sets the same indicators; without an operator it always jumps.
- A procedure that runs natively in the frame of its caller jumps in its body and its subroutines in the same way, as
  `FunctionInterpreter` does; a jump to a `TAG` it does not have raises the old runtime's error ("Cannot find TAG").

**Strings**

- `=` and `<>` compare strings without their trailing blanks.
- `<`, `<=` and `>` compare them as they are, in the byte order of the program's charset (EBCDIC by default:
  lowercase letters, then uppercase letters, then digits). So `'AB   ' = 'AB'` is true but `'AB   ' <= 'AB'` is
  false.
- `>=` is true when the left value is greater, or equal without trailing blanks.
- `+` keeps the trailing blanks of a varying value on its left (issue #896).
- A string parameter passed by value is cut to the parameter, and a fixed-length one is padded with blanks.
- A procedure returns its string value as computed, length included, without converting it to its declared type.

**Data**

- `AbstractDataDefinition.equals` compares names only, so same-named data of different procedures are told apart
  by identity (`SlotMap`).
- STATIC data is prepared and saved as `FunctionInterpreter` does.
- The `RT` indicator is set by `RETURN`, and indicators always live in the old runtime.

## Verification

- **Differential tests.** `runtime/NativeRuntimeTest` runs each `runtime/NATIVExx.rpgle` program on both runtimes
  and checks that the output is the same (or that the error is the same). Each program is commented for a reader who
  does not know RPG. A test of how native statements work with statements left to the old runtime names those
  statements (`keepingOnTheOldRuntime`, through the hook `NativeRuntime.keptOnOldRuntime`), instead of relying on a
  feature the native runtime does not run yet.
- **Mutation checks.** For each new native feature, its code is broken on purpose (for example the varying flag of a
  returned string forced off): the tests must then fail. This shows that the program really runs natively and does
  not pass through a fallback.
- **The whole suite on both runtimes**:
  `./gradlew :rpgJavaInterpreter-core:test -Djariko.features.NativeRuntimeFlag=true`, and without the property. The
  property wins over the switch the differential tests use, so with it set they run the native runtime twice: they
  compare the two runtimes in the run without the property.
- **Clients**: `scripts/check-clients.sh` and the contract tests.
- **Performance**: `./gradlew :rpgJavaInterpreter-core:testPerformance -Djariko.features.NativeRuntimeFlag=true`,
  and `performance/ProcedureCallBenchmark`, which reports the CPU time and the memory of PERFPROC01 in
  `build/reports/benchmark/procedure-calls.txt`.

### Results so far

Measured on 2026-12-13 on this machine:

| | |
|---|---|
| Computer | Apple M4 Pro, 12 cores, 24 GB of memory, on AC power |
| Operating system | macOS 26.7.1 |
| Java | Amazon Corretto 21.0.8 (OpenJDK 21) |
| Build | Gradle 9.7.1, Kotlin 2.4.0; the test JVM has a 2 GB heap (`maxHeapSize` of `testPerformance`) |

| | `develop` | Old runtime on the branch | Native runtime |
|---|---|---|---|
| Performance suite (211 tests), total duration | 224 s | 198 s | 76 s |
| Performance tests passed | 167 | 171 | 186 |
| PERFPROC01, CPU per run (benchmark) | — | 89.5 ms | 10.7 ms (limit 20 ms) |
| PERFPROC01, memory allocated per run | — | 319 MB | 7.3 MB |

No performance test that passes on `develop` fails with the native runtime. The old runtime on the branch is faster
than `develop` because the branch also optimizes it.

How to read these numbers:

- **They depend on the machine.** The M4 Pro is a fast processor. On a slower machine, a CI runner or a laptop on
  battery, every duration is longer, for both runtimes.
- **Compare the runtimes on the same machine.** The ratio between the old and the native runtime is more stable
  across machines than the durations themselves, but it is not guaranteed to be the same either.
- **Passed and failed depend on the machine.** Many performance tests fail when a program takes longer than its
  `MU* TIMEOUT`, a fixed number of milliseconds measured on the clock. On a slower machine fewer tests pass, on both
  runtimes, and a test close to its limit can pass or fail from one run to the next (MUTE10_52 did: 1.17 s on the
  old runtime and 1.34 s on the native one in the full suite, but 1.94 s and 1.97 s, both passing, when run alone
  three times each).
- **The suite results are single runs.** Each of the 211 tests ran once per column, with a cold JVM: the first
  executions include JIT compilation. A difference of about 5% or less between two runs is noise.
- **The benchmark is more precise.** `ProcedureCallBenchmark` runs PERFPROC01 5 times to warm up the JVM, then
  measures 10 executions and reports the median CPU time of its thread, which does not count the time the
  thread waits. Three benchmark runs each gave a median of 10.7 ms.

To know what to expect on another machine, run the same commands there (see Verification) on `develop` and on the
branch, with the flag on and off.

## Fixing issues in both runtimes

Both runtimes are in `develop`, and until the old one is deleted every change of behaviour is made in both, in the
same branch and the same pull request. The native runtime is never left behind for a later change.

- **An issue of the old runtime** (a difference from IBM i, usually reproduced by an `IbmiNNNTest` checked against
  the IBM i output) is fixed in the old runtime, and in the same branch:
  1. the IBM i test programs of the fix are also run on the native runtime (`assertSameOutput` in
     `NativeRuntimeTest` on the same sources), with the statements handed to the old runtime asserted;
  2. the native test expectations that recorded the old behaviour are updated, with the comments of their programs;
  3. the native code that reproduces the old behaviour is changed. Where native calls the old helper itself
     (`sortA`, `coerce`, `assign`, `movel`, ...), the fix reaches it with no native change: the commit says so (as
     for #1008: only expectations and tests changed).
- **A statement the native runtime hands over needs nothing**: it runs the old code, fix included.
- **A possible bug of the old runtime found while porting is fixed, once IBM i proves it.** The documentation, an issue
  or reasoning give only a hypothesis of the right result; the output of the real IBM i is the proof:
  1. it is reproduced in jariko, and the same program is run on IBM i with the `ibmi-run-rpg` skill, with every case
     the fix would touch. The skill is not in this repository: a workspace that has jariko as a subproject may have it;
  2. IBM i proves the bug: it is fixed in both runtimes, in the migration branch, with the steps above: a commit with
     the failing test, whose expected values are the IBM i output, then one with the fix. IBM i does what jariko does:
     nothing changes;
  3. the skill or the connection is not available, or the case cannot run there: the user decides what to do (fix it,
     copy it and open an issue, leave it). Until then the statement stays on the old runtime.

  It is never fixed in the native runtime alone, and an issue someone is assigned to is left to them. The rule in full
  is rule 4 of the `native-runtime` skill. It applies from 2026-12-26: the differences found before, which native
  copies, are in the sections of the features and in
  [Known differences without an issue](#known-differences-without-an-issue).
- **Every native piece names, in its comment, the old function it reproduces** (for example "as `lookUp` does
  it"): a change to that function shows which native code to check.
- **On pull requests the CI runs the suite with the flag off only** (`unit-test`). The job with the flag on
  (`unit-test-native-runtime`) is started by hand, `gh workflow run unit-test.yml --ref <branch>`: a fix that makes the
  two runtimes differ fails there, not on the pull request.
- **Branches start from `develop` and stay short**: merge the latest `develop` before opening the pull request and
  run both suites.
- **After the switch-over the rule turns round**: a change of behaviour goes into the native runtime first, and into
  the old one too only while it is kept as the way back.

The sooner the old runtime is deleted, the shorter this double maintenance lasts.

## Checklist to delete the old runtime

The old runtime can go when nothing is left in this list. `scripts/native-coverage.sh` prints, from the code, the
statements and built-in functions compiled natively and those handed to the old runtime; the groups below are its
output of December 2026, sorted for the work, updated as the batches land.

### Beyond the test suite

The coverage gap above is measured on the programs the tests run, not on the programs in production. While the old
runtime is there, a statement native does not support costs nothing: it is handed to the old runtime and the result
is the same. Once the old runtime is deleted there is nothing to hand it to, and a program using a form no test
exercises fails, or behaves differently if the fallback was hiding a difference. So an empty gap on the test suite is
not enough to delete the old runtime. Before the deletion:

1. **Static scan of real sources.** Most refusals happen when native compiles a program, before anything runs. Parse
   and natively compile a corpus of real programs (Sme.UP and client sources) without executing them, and list each
   statement native refuses, with its reason and how many programs and places have it. This reaches code paths no
   test runs, and it should set the order of the work in place of the test-suite ranking.
2. **Production telemetry.** Some delegations are decided only at run time (a value of an unexpected type, a call
   whose order cannot be kept). A log channel records each one (program, statement, reason) while the old runtime is
   still the safety net. Run with the native runtime on, collect for a period, port what shows up.
3. **Differential runs on real workloads**, in test environments: the same calls with and without the native runtime,
   outputs and errors compared. This catches native being wrong, not only native missing.
4. **Delete on evidence:** no compile-time refusal on the real corpus and no run-time delegation in the telemetry over
   an agreed period. Until then the old runtime stays as the fallback (see
   [Switch-over and rollback](#switch-over-and-rollback)).

### Coverage gap

Measured on 2026-12-22 at 219eb1567, with a counting build (not committed): every RPG program the tests run
(`./gradlew :rpgJavaInterpreter-core:test testPerformance -Djariko.features.NativeRuntimeFlag=true`, programs they call
included), counting the statements left to the old runtime once per place in the source (static) and at each run.

- **Programs**: 1705 programs ran; 862 ran with no statement on the old runtime. 342 ran all on the old runtime:
  226 because nothing in them is held natively (103 of them hand nothing to the old runtime: they would run natively
  without that rule), 75 because of logging, statement callbacks or copy blocks (the hooks), 43 because a parameter
  was not passed.
- **Statements**: 3474 places in 633 programs run on the old runtime: 2268 have no native form (512 programs),
  1028 carry MUTE annotations (107 programs), 113 are mock statements (`EXEC SQL` in tests), 65 are kept there by
  tests. At run time 210 180 of their executions; inside them (subroutines, loops, called programs) 10.2 million
  statements run on the old runtime, 5.1 million of them in the `DO *HIVAL` loop of MUTE10_02.
- **Procedures**: 103 procedures of 82 programs do not run natively: 40 name data of their caller with the name of
  one of its locals (mostly NATIVE tests), 29 have a statement without a native form, 13 have an array parameter, 12
  `CONST` parameters, 3 a `RETURN` without a value, 6 a varying string or an indicator passed by reference. Their
  calls (`CALLP`, `EVAL X = P(...)`) and `RETURN` statements are counted below.

The kinds without a native form, by number of programs (static):

| # | Statement | Programs | Places | Runs | Main cases |
|---|---|---|---|---|---|
| 1 | `EVAL` | 209 | 1008 | 2284 | calls of procedures that do not run natively (54 programs), whole structures and `DS.FIELD` (30), fields of structures (28), arrays (24), indicators in strings (17), unlimited strings (15), dates |
| 2 | `CALL` | 131 | 215 | 4283 | all (see Calls below) |
| 3 | `RETURN` | 97 | 161 | 71 | in procedures that do not run natively (86 programs) |
| 4 | `CALLP` | 79 | 142 | 200552 | procedures that do not run natively (PERF_PROC_2: 200 000 runs) |
| 5 | `MOVEL` | 36 | 68 | 166 | arrays (14), whole structures (6) |
| 6 | `Z-ADD` | 27 | 45 | 86 | `*ZEROS` into fields, elements and arrays (12) |
| 7 | `DSPLY` | 26 | 41 | 66 | in procedures (12) |
| 8 | `READ` | 24 | 79 | 155 | files |
| 9 | `CHAIN` | 24 | 38 | 59 | files |
| 10 | `DO` | 23 | 39 | 55 | a `*HIVAL` limit (20; native since NATIVE340), an index declared in the `DO` that the old runtime holds (2: JCODFISD, MUDRNRAPU00172) |
| 11 | `SETLL` | 19 | 78 | 100 | files |
| 12 | `MOVE` | 17 | 53 | 90 | arrays (8), indicators |
| 13 | `CLEAR` | 14 | 48 | 52 | elements, arrays |
| 14 | `SETGT` | 13 | 48 | 70 | files |
| 15 | `ADD` | 13 | 18 | 16 | arrays (8) |

Since then: indicators as the right operand of a string concatenation are native (NATIVE338).
`DO *HIVAL` is native (NATIVE340-343): re-counted on the programs that had it (MUTE10_02/03, MUTE10_58, MUTE15_xx,
JAJAX0-2, JD_001-003, SQLEMB10, MUDRNRAPU00104), no `DO` is left with a `*HIVAL` limit; 3 places of `DO` remain
(an index declared in the `DO` that the old runtime holds, in JCODFISD and MUDRNRAPU00172, and one NATIVE209 keeps
there). MUTE10_02 and MUTE10_03 now run their 5.1 million loop statements natively (1 statement left there).
`CONST` parameters are native (NATIVE344-346): re-counted on the programs with the 13 procedures that had one
(NATIVE260 included), 4 now run natively (NATIVE260 CO, PROCEDURE3, T18_A10_P02, MUTE15_14 P_RxLATE); 2 assign their
`CONST` parameter and fail on the old runtime (PROCEDURE_Q, PROCEDURE4); APIPGM5 shows it with `DSPLY`; the other 6
are held by something else (an indicator passed by reference in MUDRNRAPU00268/269, `CLEAR` of an array in MUTE15_01,
an `EVAL` in MUTE15_07/09, a `RETURN` not last in T02_A70_P01).
Arrays passed by reference and `RETURN` without a value are native (NATIVE347-354): re-counted on the programs with
the 13 procedures that had an array parameter, 10 now run natively (SHOW_RES, SHOW_RES2 and SHOW_RES3 of
MUDRNRAPU001140-1145, CALL1 of PROCEDURE_F, TOTAL_CALLP of PROCEDURE_K; MUDRNRAPU001143-1145 were all on the old
runtime, with nothing held natively); the other 3 return an array (PROCEDURE_H, TOTAL_EVAL of PROCEDURE_K) or have a
`RETURN` with a value that is not last (PROCEDURE_G). The 3 procedures with a `RETURN` without a value run natively
(PROCEDURE_I, PROCEDURE_J), and so do the whole of PROCEDURE_F, PROCEDURE_I and PROCEDURE_J.
Indicators passed by reference and varying strings passed by reference are native (NATIVE355-356), and so are calls
in expressions whose parameters by reference give nothing back: re-counted on the programs with the 6 procedures that
had one, 3 now run natively (NEGATE_CALLP of PROCEDURE_K, whose `CALLP` is native too, and P_Test of MUDRNRAPU00268
and MUDRNRAPU00269, called natively in an `IF` with literals passed to its `*NOPASS` parameters by reference); the
other 3 are held by something else: NEGATE_EVAL of PROCEDURE_K returns an indicator, P_RxATV of MUTE15_09 and
UNLIMIT_DS returns an array (and in MUTE15_09 has an `EVAL` without a native form).
Strings and numbers passed by reference are native by `CALLP` and in expressions, indicators returned and calls
leaving out `*NOPASS` parameters too (NATIVE357-360): re-counted on the whole unit-test suite (3593 tests) against the
previous commit, 31 places in 9 programs left the old runtime (14 `EVAL`, 10 `RETURN`, 7 `CALLP`: PROCEDURE_K 9,
PROCEDURE_O 6, PROCEDURE_R 5, NATIVE355 5, PROCEDURE_M 2, MUDRNRAPU001129, PROCEDURE2, PROCEDURE_P and NATIVE260 1
each) and none came; PROCEDURE_M, PROCEDURE_O, PROCEDURE_P and PROCEDURE_R now run with nothing on the old runtime,
and NEGATE_EVAL of PROCEDURE_K runs natively (PROCEDURE_K keeps TOTAL_EVAL, which returns an array, and `DSPLY` of
an indicator). Still there: `%CHAR` of a call of a procedure whose `RETURN` adds a call (`RETURN pD + P(...)`: the
old scale of such a value is not computed natively, so `%CHAR(P(I)) + I` stays on the old runtime because of
`%CHAR(P(I))`), and 136 `CALLP` and 137 `EVAL` places with calls (67 programs) of procedures held by something else.
`RETURN` with a value anywhere in a procedure that cannot end without one, arrays passed in expressions, arrays a
procedure declares and procedures returning an array are native (NATIVE362-367): re-counted on the whole unit-test
suite against the previous commit, 30 places in 12 programs left the old runtime (17 `CALLP`, 7 `RETURN`, 6
`EVAL`: PROCEDURE_G 5, MUDRNRAPU001140-1142 and PROCEDURE_K 3 each, MUDRNRAPU001143-1145, NATIVE132, PROCEDURE_H
and IBMI927 2 each, PROCEDURE_F 1) and none came; the procedures that do not run natively went from 97 to 88: CALL1
of PROCEDURE_G, CALL1 of PROCEDURE_H, TOTAL_EVAL of PROCEDURE_K and £MUGTP of T02_A70_P01 run natively, and so do
the procedures with an array parameter of MUDRNRAPU001140-1145, PROCEDURE_F, PROCEDURE_K and NATIVE132 in the runs
where they did not before (a parameter whose instance differs from the one of the procedure's data, as in a
serialized program: it is now found by name too). PROCEDURE_G and PROCEDURE_H now run with nothing on the old
runtime; P_RxATV of UNLIMIT_DS compiles natively, its call is still delegated (not investigated); in its
serialized form £MUGTP stays on the old runtime (`EVAL` of its `STATIC` `LIKE` string, not investigated).
Parameters passed by reference given back by calls in expressions inside procedures (to locals, parameters and
variables of the program, recursion included), arrays passed and returned in calls inside procedures (`EVAL L = P()`
into an array of the procedure) and `%CHAR` of a call whose `RETURN` adds a call are native (NATIVE368-371):
re-counted on the whole unit-test suite against the previous commit (new tests left out), 9 places in 4 programs
left the old runtime (5 `EVAL`, 3 `RETURN`, 1 `CALLP`: MUDRNRAPU001129 and NATIVE357 3 each, NATIVE366 2, NATIVE16 1)
and none came; the procedures that do not run natively went from 88 to 85 (PR2 of MUDRNRAPU001129, PCALLER of
NATIVE357, PWRAP of NATIVE366), and MUDRNRAPU001129, which ran all on the old runtime, now runs natively. Natively, a
data structure of the program passed from a procedure to a string parameter by reference got nothing back (a latent
bug since e57372b9e, fixed: it gets the value back as in the old runtime).
`CALLP` inside procedures is native, and `EVAL ARR += P()` into an array of a procedure (NATIVE372-375): re-counted
on the whole unit-test suite against the previous commit (new tests left out), 266 places in 45 programs left the old
runtime (97 `EVAL`, 84 `CALLP`, 41 `RETURN` and 44 others, all in the procedures that now run natively) and none
came; the procedures that do not run natively went from 82 to 41, and 28 programs (IBMI923, PROCEDURE_S and 26 NATIVE
tests) now run with nothing on the old runtime. The tests that used a procedure with a `CALLP` as a caller on the old
runtime keep its `CALLP` statements there (NativeRuntimeTest.keepingCallPInProceduresOnTheOldRuntime) and check the
native run too. P_RxATV of UNLIMIT_DS stays on the old runtime because its argument passed by reference is a field
with an unlimited string type (`EVAL` of unlimited strings, see the table above).
A `CONST` parameter a program compiled to its serialized AST declares with another instance among its data is found
by name too: £MUGTP of T02_A70_P01 (`EVAL OSZ = XCA`, XCA a `CONST` parameter, OSZ a `STATIC` string) runs natively
in that form as well.
Named constants of the program (`C` lines) read in expressions, arrays a procedure declares with the `INZ` of a
literal and strings assigned to numbers (`%CHAR` of a number or of an indicator into a number) are native
(NATIVE377-379): MUDRNRAPU001130 and MUDRNRAPU001131 (PR0, PR1, PR2 each: `RETURN PR_VAR*MAIN_CONST` and the callers),
PR0 of MUDRNRAPU001137 (`RES = %CHAR(*IN35)`), CALL1 of PROCEDURE_B (`procVarRes = %CHAR(procVarNum1+procVarNum2)`) and
RP of NATIVE275 and NATIVE280 (its array with `INZ`) now run natively. Re-ranked on the whole unit-test suite (tests
that keep `CALLP` inside procedures on the old runtime run without that hook; counting build on 3642 tests), 41
procedures of 32 programs do not run natively, by what holds them:

| # | Reason | Procedures | Where |
|---|---|---|---|
| 1 | data structures (listed below: an overlay field of the program written on purpose) | 2 (10 before NATIVE380, 9 before NATIVE383-387, 5 before NATIVE388-392) | NATIVE261 (2) |
| 2 | a `CONST` parameter assigned (the old runtime fails) | 5 | APIPGM5, PROCEDURE4, PROCEDURE_Q, NATIVE344, NATIVE345 |
| 3 | an argument read before a call that changes it, or of another type (on purpose in the tests) | 5 | NATIVE368 (2), NATIVE369, NATIVE372, NATIVE375 |
| 4 | a call of a procedure that does not run natively (held by another reason of this table) | 2 (3 before NATIVE393) | NATIVE371 PUSE, NATIVE372 PCALLS |
| 5 | a subfield of a data structure of the program passed by reference (issue #957, on purpose; native since NATIVE498) | 2 | IBMI957 PL, NATIVE376 PIN |
| 6 | PA names data its caller RP hides (compiled alone), and RP in the test leg that keeps it on the old runtime | 2 + 2 | NATIVE275, NATIVE280 |
| 7 | an `EVAL` of P_RxSOC (£JAX_PC1): a named constant of the procedure (`EVAL AAA010 = C_CR`) | 0 (2 before NATIVE393) | |
| 8 | a value procedure that can end without `RETURN` (on purpose) | 2 | NATIVE362, NATIVE363 |
| 9 | a `STATIC` array, a varying array with an `INZ` value (on purpose) | 2 | NATIVE377 PST, NATIVE379 |
| - | one each: a division `RETURN` scale, `DSPLY` kept by a test, `RETURN` statements of different decimals (on purpose), PROCEDURE_D CALL1 (not found); `CLEAR` of an array, `%XFOOT` and `TIME` native since NATIVE394-395 and NATIVE142 | 4 (6 before) | NATIVE371 PDIV, NATIVE372 PSAY, NATIVE392 MIX, PROCEDURE_D |

Reason 1 is several statements of its own. Listed with the counting build (2026-12-22, at d8a787255), the first
statement each of the 10 procedures stops at, and what else holds it: NATIVE311 UNQ, a field of a local structure
named without it (`EVAL U = U + 1`); NATIVE07 PROC, the same in `EVAL W = ... + F1 + %CHAR(F2)` and `EVAL F1 = ...`,
then `EVAL %SUBST(TXT:1:3) = 'XYZ'` into a local string; NATIVE311 MVL, `MOVEL` of a literal into a local structure;
MU108006 P_PROCEDTST, `RETURN FileOUT` of a local `LIKEDS` structure (its caller `EVAL FileDS = P()` is delegated
too); NATIVE361 LOCA, array fields of local structures (`LA.BB(1)`, `%LEN(LV.W(1))`, their `EVAL` and `RESET`). The
other five are not about local structures: NATIVE308 GET returns a structure of the program (`RETURN DQ`);
DTAREAPROC POPULATE_DA moves a local array into a structure of the program (`MOVEA ARRP DS1`, with `IN` and `OUT` of a
data area); NATIVE261 W2 writes a field of the program that overlays another one (`F2`, on purpose in the test) and
RP calls W2; NATIVE314 RCS, a recursive procedure with `MOVEL` and `CLEAR` of structures of the program.
Fields named without their local structure are native since NATIVE380: UNQ of NATIVE311 now runs natively, and PROC
of NATIVE07 stops at its `%SUBST` target (re-counted on NativeRuntimeTest, MULANGT10BaseCodopTest and
JarikoCallbackTest, which run the 10). Left: 40 procedures.
`EVAL %SUBST(...) =` targets, `MOVE` and `MOVEL` into local structures and procedures returning a structure are
native since NATIVE383-387: PROC of NATIVE07, MVL of NATIVE311, P_PROCEDTST of MU108006 (its caller `EVAL FileDS =
P_PROCEDTST()` too) and GET of NATIVE308 (`RETURN DQ` of a structure of the program; `EVAL DZ = GET()` too) now run
natively (re-counted at 948664b39 on the same three test classes: the procedures that do not run natively there went
from 32 to 28, the programs with nothing on the old runtime from 320 of 581 to 331 of 588, the 5 new tests among
them). Left: 36 procedures; of reason 1, NATIVE361 LOCA (array fields of local structures) is the only one about
structures of a procedure.
Array fields of structures local to a procedure (`LA.BB(1)`, `LV.W(2) = 'zz'`, `%LEN(LV.W(1))`; integer elements
stored as their digits, issue #1008, as in the old runtime), elements of varying array fields of any data structure,
`MOVEA` of an array of a procedure into a structure of the program and a procedure calling itself before its
`RETURN` statements (when they all return a numeric variable of the same decimals) are native since NATIVE388-392:
LOCA of NATIVE361, POPULATE_DA of DTAREAPROC (its `IN` and `OUT` were native already) and RCS of NATIVE314 now run
natively (re-counted at 62ca335c1 on the same three test classes: the procedures that do not run natively there went
from 28 to 25, the programs with nothing on the old runtime from 331 of 588 to 337 of 593, the 5 new tests among them;
the places left to the old runtime from 404 to 354, 16 `EVAL` of IBMI980 among them). Left: 33 procedures. Of
reason 1 only NATIVE261 is left, on purpose: W2 writes F2, which overlays F1, and the test keeps the statements that
read F1 before calling W2 on the old runtime (RP, which reads F1 before W2, with them; W2 runs natively when a native
statement calls it, on the old runtime when RP does). By number of procedures the rest is: reasons 2 and 3 (5 each,
on purpose in tests or failing on the old runtime), reason 6 (4), reason 4 (3), then reasons 5, 7, 8 and 9 (2 each)
and the singles.
Named constants a procedure declares (NATIVE393), `CLEAR` of arrays of a procedure (NATIVE394), `XFOOT`, `%XFOOT`
and `SORTA` of them and `%CHAR(%XFOOT(...))` (NATIVE395), `TIME` into a numeric local of any length (NATIVE142, the
old error natively) and `Z-ADD` of figurative constants into numbers a `Z-ADD` of the main program defines
(NATIVE396) are native since then: P_RxSOC of MUTE15_07 and MUTE15_09 (`EVAL AAA010 = C_CR`, C_CR a `C` line of
the procedure with `CONST(X'0D')`), p_£G43E of MUTE15_01 (`CLEAR SCH` of its array), LOC of NATIVE132 and TIM of
NATIVE142 now run natively, and so does P_RxATV of MUTE15_09, which called P_RxSOC. Re-counted at 2594d572e plus
these changes on the whole unit-test suite (3678 tests, the tests that keep `CALLP` inside procedures on the old
runtime run without that hook): 28 procedures do not run natively, by reason: 2 and 3 (5 each, on purpose or failing
on the old runtime), 6 (4), then 1, 4, 5, 8 and 9 (2 each) and 4 singles. The places left to the old runtime, all
reasons, went from 3073 (at d8a787255) to 2973: 1820 have no native form, 969 carry MUTE annotations, 116 are mock
statements, 68 are kept there by tests. `Z-ADD` went from 24 programs (40 places) to 13 (28: array fields of data
structures, whole arrays and elements, `UDATE`/`UYEAR`/`UMONTH`/`UDAY`, values the target refuses, `*ZERO` into a
variable that is not a number in JCODFISD), `CLEAR` from 14 programs to 13.

The statement kinds left to the old runtime without a native form, by programs (static places in the unit tests;
runs counted at each execution, the procedure calls and `RETURN` statements of procedures that do not run natively
included):

| # | Statement | Programs | Places | Runs | Main cases |
|---|---|---|---|---|---|
| 1 | `CALL` | 130 | 222 (229) | 382 | all, by design (see the reasons below) |
| 2 | `EVAL` | 128 (127 before NATIVE418-420, 127 before NATIVE417, 128 before NATIVE411-414, 133 before NATIVE403-410, 145 before NATIVE401-402, 174 before NATIVE397-400) | 317 (318, 327, 322, 325, 329, 359, 761; 2 in NATIVE417 and 1 in NATIVE420, on purpose) | 1110 (2131) | see the reasons below |
| 3 | `CHAIN` | 25 | 40 | 77 | files |
| 4 | `READ` | 24 | 79 | 155 | files |
| 5 | `CALLP` | 21 (28 before NATIVE409-410) | 59 (68) | 200 248 | procedures that do not run natively (PERF_PROC_2: 200 000 runs), data structure fields passed |
| 6 | `SETLL` | 19 | 78 | 100 | files |
| 7 | `RETURN` | 12 (13 before NATIVE418-420, 14 before NATIVE417, 14 before NATIVE415-416, 19 before NATIVE411-414, 33 before NATIVE409-410, 66 before NATIVE403-408) | 14 (16, 18, 18, 23, 45, 99) | 75 | procedures that do not run natively, recursive calls (2 of the 14 in NATIVE415 and NATIVE420, on purpose) |
| 8 | `DSPLY` | 1 (7 before NATIVE418-420, 12 before NATIVE415-416, 18) | 1 (15, 20, 29) | 70 | an unresolved name (ERROR15, on purpose) |
| 9 | `MOVEL` | 1 (4 before NATIVE427-432, 7 before NATIVE418-420, 10 before NATIVE415-416, 16 before NATIVE411-414, 31 before NATIVE403-408) | 1 (4, 10, 16, 37, 58) | 147 | a procedure not native (NATIVE275, on purpose) |
| 10 | `MOVE` | 1 (3 before NATIVE427-432, 6 before NATIVE411-414, 14 before NATIVE403-408) | 2 (7, 26, 43) | 80 | a procedure not native (NATIVE275, on purpose) |

Then `Z-ADD` (13 programs), `SETGT` (13), `CLEAR` (13), `ADD` (9, arrays), `OPEN` (9), `READP` (9), `DOWxx` (9,
unlimited strings). The places and programs are those of the count after NATIVE411-414 (the runs of the count
before NATIVE401-402). After NATIVE418-420, by programs: `CLEAR` (13 programs, 47 places), `SETGT` (13, 48) and
`Z-ADD` (13, 27) come before `RETURN` (12, 14), then `DOWxx` (9, 15), `READP` (9, 20), `OPEN` (9, 10), `ADD` (9,
14), `READE` (8, 11), `CLOSE` (7, 8), `RESET` (5, 11), `WRITE` (4, 6), `MOVEL` (4, 4), `FOR` (4, 5), `MOVE` (3, 7),
`DSPLY` (1, 1).

The `EVAL` statements left to the old runtime, by the reason the native runtime refuses them (counted on 2026-12-22
at b81a0e051 with the counting build on the whole unit-test suite, 3678 tests, the tests that keep `CALLP` inside
procedures on the old runtime run without that hook; the reason is the first check that fails: a call the
statement makes, else the target, else the smallest part of the value that compiles in no form). Only the statements
handed whole to the old runtime are counted, once per place: an `EVAL` inside a block delegated for another statement
is not. The places in procedures that do not run natively (statements the old runtime runs because their procedure
is held by something else, see the table of procedures above) are given apart; all the others are refused on their
own. The first column is the count at b81a0e051, the second after NATIVE397-400:

| # | Reason | Programs | Places | Of which in procedures not native | After NATIVE397-400 (programs, places) |
|---|---|---|---|---|---|
| 1 | a field of a data structure as the target, `DS.FIELD` of a structure the native runtime does not read, a structure as the target of a string, a structure into an element | 25 | 42 | 1 | 25, 39 |
| 2 | a call of a procedure that does not run natively (held by the reasons of the table of procedures) | 22 | 35 | 2 | 22, 34 |
| 3 | a number or an indicator into a string (`%ELEM`, `*ON`, a call), numbers the old runtime holds inside `%SUBST` or `%EDITC`, calls inside `%CHAR` | 20 | 35 | 4 | 20, 35 |
| 4 | numbers the old runtime holds read inside built-in functions (`$I = %SCAN(...)`), assignments to constants (the old runtime fails), literals beyond 18 digits | 20 | 35 | 3 | 20, 35 |
| 5 | unlimited strings (read into a string, or the target) | 18 | 41 | 0 | 17, 40 |
| 6 | a call whose order the native runtime cannot keep (the statement reads data the call reaches, on purpose in NATIVE tests) | 15 | 32 | 1 | 15, 32 |
| 7 | a whole data structure in a string expression (`'[' + DS + ']'`, `%TRIMR(DS)`, `%SUBST(DS:...)`) | 15 | 27 | 0 | 4, 4 (on the left of `+`, `%LOOKUPGT` of a structure array, `DS.FIELD` of a nested structure, an SQL record) |
| 8 | `%LEN` of a string the old runtime holds (a field of a structure, varying or with occurrences, a resized variable) | 12 | 62 | 0 | 0 |
| 9 | data a statement defines (`PARM` of `*ENTRY`, `*LIKE DEFINE`) as the target | 8 | 11 | 0 | 8, 11 |
| 10 | a call refused (a procedure without a value, doped or logged programs, an unlimited argument) | 7 | 9 | 2 | 8, 10 |
| 11 | an integer literal into a string (`RES = 0`: the DOWxx tests) | 6 | 84 | 0 | 0 |
| 12 | structures with occurrences (array fields read, whole structures) | 6 | 29 | 0 | 6, 29 |
| 13 | dates and timestamps (`D2 = D3`, `%CHAR` of a date) | 6 | 22 | 0 | 6, 22 |
| 14 | array elements (of structures, an indicator into an element) | 6 | 7 | 3 | 6, 7 |
| 15 | `%CHAR` of `%FOUND`, `%EOF` or `NOT` (db tests) | 5 | 207 | 0 | 0 |
| 16 | an indicator value into an indicator the old runtime holds (JAJAX1, JAJAX2) | 4 | 19 | 0 | 1, 2 (X1X2110 CLOLR) |
| 17 | `*LOVAL` or `*HIVAL` into a string or a structure | 3 | 13 | 1 | 3, 13 |
| - | others, one or two programs each: `%TRIM` with characters to trim, `%EDITC` of an expression, pointers, `%LEN(X) = n`, `*ALL'x'` into an array, a `%SUBST` target in a procedure | 22 | 37 | 0 | 20, 32 |
| | total | 174 | 761 | 17 (12 programs) | 145, 359 |

Ported in NATIVE397-400: reasons 7, 8, 11, 15, 16 (and `%CHAR` of indicator values in general, a whole structure in
`%TRIM`, `%TRIML` and `%SUBST`): 402 places left the old runtime, and 29 programs no longer have an `EVAL` there;
none came (the same tests fail in the counting build as before, but the new ones, whose programs it does not have).
All kinds of statements: the places left to the old runtime went from 2973 to 2566, those without a native form from
1820 to 1413. Of reason 16, an indicator value into an indicator the old runtime holds is native in the main program
only; of reason 7 a structure on the left of a concatenation stays (the old runtime fails there).

Ported in NATIVE401-402 (re-counted at 7f5fc23d7 plus these changes on the whole unit-test suite, 3688 tests, the
same way): `EVAL` into `DS.FIELD` of an `A` field (CharacterType) and of a structure with occurrences or `LIKEDS` of
one (its current occurrence, as the old runtime's eval and assign of a QualifiedAccessExpr take it: STRUCT_1C,
MU500802, SQLEMB11), an integer literal or `%ELEM` into a string field or `DS.FIELD` (coerce of the IntValue:
FILEDEF1 `W$PERI = 12`), a string into a numeric field or `DS.FIELD` (coerce of the StringValue, the characters
decoded as the field's bytes: `'abc'` into a `9P 2` field gives 616.26, NATIVE402; MUDRNRAPU001106, MUDRNRAPU00284),
a concatenation or `%CHAR` into a whole structure (they have no type() of their own; a longer value keeps its length,
issue #998: MU024014, MUTE11_11C), a whole structure into an element of an array of strings (`ARR(I) = DS`: coerce
of the structure, its characters cut to the element: MU044013/14, MUDRNRAPU00106/107), `%ELEM` into string
variables (MUDRNRAPU00252/253) and `*ZEROS` into string variables (zeros over the whole length, varying ones
included: IBMI884V, IBMIREV2). `EVAL` places left to the old runtime: 359 in 145 programs -> 329 in 133 (one of
them, NATIVE398 `DS1 = *ZEROS`, was not counted before: its test failed in the counting build); reason 1 went from
25 programs (39 places) to 13 (21), reason 3 from 20 (35) to 16 (25), reason 2 from 23 (36) to 23 (33); places
without a native form (all statements) from 1413 to 1376. What is left of reason 1: on purpose in tests (NATIVE261,
NATIVE262, NATIVE350, NATIVE376 and IBMI957: overlays written by a procedure, issue #957; 13 places), indicator
fields of structures written or read (NATIVE312 `RF = *ON`, IBMI980B `'E03' + MN`, £MU1PGM `*IN35 = £MU1O_35`), a
structure into a numeric element or one with occurrences (IBMI978C), an array field into a string (PACKEDARR03),
`%LEN` into a string (MUDRNRAPU00291), `DS1 = *ZEROS` (NATIVE398, the old runtime fails), `QD.COD(I) += 1` in a
procedure (NATIVE299). `CLOLR = *OFF` of X1X2110 (reason 16) and the numbers of X1X2110 held by the old runtime
(reasons 3 and 4) stay there because of the test: InterpreterTest.executeX1X2110 puts its structure £UIBDS in the
symbol table in `onEnterPgm`, and when the native runtime compiles the program that structure is the only data in the
symbol table, so none of its variables is a variable of the program for the native runtime (not investigated
further: a test artifact, not a statement kind).

The next kinds by programs, by the reason the native runtime refuses them, counted the same way (2026-12-22, at
8691b5642 with the counting build, which records for each statement handed whole to the old runtime the forms of its
operands; the whole unit-test suite, 3688 tests). "In a procedure that does not run natively" are the statements the
old runtime runs because their procedure is held by something else (see the table of procedures above); the others
are refused on their own. A procedure "the old runtime runs" is one called by a statement of the old runtime (in the
tests, mostly a call kept there on purpose): its FunctionInterpreter hands it to the native runtime, which compiles
it alone, as a program, when it has a native loop. The columns give programs and places, before and after NATIVE403-408.

`CALL` (129 programs, 227 places): all of them, by design (since NATIVE473 the forms of [Calls](#calls) iteration 1,
and since NATIVE479 those of iteration 3, run natively, without the old statement loop: counted on the unit tests before and after NATIVE479-480, in the
programs that run natively 176 places in 63 programs were handed to the old runtime, 75 in 44 are left, and the
places that run natively went from 47 to 163; 70 more places are in 42 programs that run whole on the old runtime; since NATIVE481 every form: see the re-count
below). A called program can assign any variable of its caller through the
program stack (kokos does), so a `CALL` writes all the slots to the symbol table before it and reads them all again
after it, which is what the old runtime's statement does once delegated; a native `CALL` runs `ProgramCall`, as
`CallStmt.execute` does (the name, `findProgram`, the `PARM` values read from the symbol table, the program stack, the
call, the values given back, the error indicator and the error events) with nothing to gain until the old runtime is
deleted. By form (a call may have several): a literal name without `PARM` and nothing else (33 programs, 60 places:
mostly doped programs), without `PARM` at all (43, 71), a name in a variable (`CALL PGM`: 24, 49), `PARM` defining
their result field (`PARM ... 10`: 23, 42), `PARM` with factor 1 or factor 2 (17, 29), an error indicator (15, 19),
the `(E)` extender (3, 4), and calls in procedures the old runtime runs (4, 4: MUTE15_08, MUTE15_10, MUTE15_15, and
MUTE15_07 in a procedure that does not run natively).

Re-count of `CALL` with NATIVE481-483 (counting build on the core suite with the flag on, before and after, without the
programs whose calls the tests also keep on the old runtime): 99 places in 50 programs were handed to the old runtime in the main program, 5 in 2 are left, and
the places that run natively went from 182 to 287 (11 of them in the new tests). The 5 places left carry a MUTE
annotation, which keeps any statement on the old runtime (CALL_DIVIDE, FIZZBUZZTEST). Besides, 86 places are in 51 main programs that run whole on the old runtime, and 6 in procedures (IBMI1016X
Run, MU181003 A10_PR03, MUTE15_07, MUTE15_08, MUTE15_10, MUTE15_15).

With NATIVE485-488 (same count, the new tests apart) no `CALL` of a procedure of the test programs is handed to the
old runtime any more: the 5 that were (P_RxATT in two programs, P_RxELE, P_RxVAL, Run of IBMI1016X) run natively, with
the 5 statements of the main programs that call those procedures. No program hands over a statement it did not before.

| Kind | Reason | Before (programs, places) | After |
|---|---|---|---|
| `RETURN` | in the main program, without a value | 13, 14 | 0 |
| `RETURN` | of a variable, in a procedure the old runtime runs (number 11, 17; string 8, 9) | 19, 26 | 0 |
| `RETURN` | of an expression in a procedure the old runtime runs (`a+b`, `pN * 2`, literals, `%ABS`, `%SCAN`, a call) | 22, 32 | 22, 32; at the next count (NATIVE409-410) 10, 13: string expressions (MUTE15_03, MU181003, NATIVE344/357/375), calls (NATIVE16/334/371), arrays and structures (IBMI927, NATIVE299/371), numbers the old runtime holds (NATIVE16/247/260) |
| `RETURN` | in a procedure that does not run natively (recursion: NATIVE16 FACT, NATIVE334 RS, NATIVE415 RF; the procedures of the reasons table above; MUTE15_07 P_RxATP; MUDRNRAPU001135-1136 PR0), a call of a procedure the old runtime runs (NATIVE371 PMUL `D * PEL()`), NATIVE415 PO and NATIVE420 PB on purpose | 12, 14 | 12, 14 |
| `MOVEL` | an element of a data structure array as source (IBMI978C `MOVEL ARR(1) X`), into an element indexed by a number a `Z-ADD` defines (MUDRNRAPU00267), an unlimited field into an unlimited field with (P) (MUDRNRAPU01101), in a procedure not native (NATIVE275) | 4, 4 | 1, 1 after NATIVE427-432 (NATIVE275, on purpose): elements as targets and sources and unlimited strings are native |
| `MOVE` | into elements (JCODFISD `MOVE TN(Z) CX(XC)`, PROOF), of an element into an indicator (JCODFISD `MOVE SN(XC) *IN57`), in a procedure not native (NATIVE275) | 3, 7 | 1, 2 after NATIVE427-432 (NATIVE275) |
| `FOR` | an index the old runtime holds: named by a statement it runs in the loop (MUDRNRAPU001128, whose `EVAL` of an array field of a structure with occurrences stays there; NATIVE83), a field of a data structure (T12_A03_P06), a number of 21 digits (X1X2110FIB) | 4, 5 | 0 after NATIVE427-428 |
| `OCCUR` | without an occurrence (T40_A10_P07), of a data structure without `OCCURS` (STRUCT_09: the old runtime fails), in a procedure the old runtime runs (IBMI957 PO, NATIVE376 POCC) | 4, 4 | 0 after NATIVE429-430 |
| `SUBDUR` | of a date literal (`D'1900-01-01'`: DAYOFWEEK, SUBDURTES2), into a result the statement defines (T04_A90_P05, 7 places) | 3, 9 | 0 after NATIVE431 |

`RETURN` is left with the procedures that do not run natively: it goes when they do. Counted again after NATIVE427-432
(the counting build on the whole unit-test suite, 3742 tests): 971 places in 330 programs (1011 in 339 before); 37
places went (5 `FOR`, 4 `OCCUR`, 9 `SUBDUR`, 3 `MOVEL`, 5 `MOVE`, and in JCODFISD and MUDRNRAPU00172 3 `DO`, 2
`Z-ADD`, 2 `SUB`, 2 `LOOKUP`, 1 `ADD`, 1 `COMP`: their numbers were held by the old runtime because a `MOVE` into an
element named them), 6 came (statements of the loops that now run natively, counted alone: 2 `EVAL` of MUDRNRAPU001128,
a `CALL` of MUDRNRAPU00172; and 3 `EVAL` of NATIVE429 and NATIVE432 on purpose) and 9 places of `CALL` and `EVAL` that
this run did not reach (MUTE programs, JD_001B, JD_002). The 7 `EVAL` places of
NATIVE421-423 in procedures the old runtime runs and that have no loop stay on the old runtime at run time on
purpose: a procedure without a native loop runs each statement once per call, so the native frame and the
synchronizations of every call cost more than they save (8792a9eb8: ProcedureCallBenchmark 130 ms -> 118 ms per
execution with the native runtime on, 114 ms off). Their statements have native forms (the compile succeeds and is
then dropped), which is what deleting the old runtime needs; until then the rule stays. By programs the kinds left
are now (after NATIVE427-432) `EVAL` (133 programs, 315 places), `CALL` (131, 223), `CHAIN` (25, 40), `READ` (24,
79), `CALLP` (21, 59), `SETLL` (19, 78), `SETGT` (13, 48), `RETURN` (12, 14), then the file kinds `READP`, `OPEN`,
`READE`, `CLOSE`, `WRITE`, `EXFMT`, `READPE`, and `CLEAR` (5, 7), `DIV`, `SCAN` and `CHECK` (3, 3 each), `ADD` (2, 6:
JCODFISD, ZONEDARR01), `Z-ADD` (2, 6: array fields of structures with occurrences), `CABxx` (1, 3) and `COMP` (1, 2)
of JCODFISD, `MOVE` (1, 2) and `MOVEL` (1, 1) of NATIVE275.

Counted again at 7aa7c6dd3 (3742 tests; 980 places in 330 programs, the MUTE programs this run reached included) and
after NATIVE433-439 (3752 tests, the same 86 tests fail in the counting build): 913 places in 307 programs. 69 places
went and 2 came (NATIVE438, on purpose). JCODFISD as a whole: the numbers its statements define and the old runtime
holds (`XFOOT NU IND 5 0`, then `DIV`, `MVR`, `ADD` into `IND` and `CP(IND)` as an index) are read and assigned natively
(4 `ADD`, 1 `CABxx`, 1 `XFOOT`, 1 `DIV`; XFOOT2DEF's `XFOOT` too), and its comparisons of an indicator, a string element
and a string field with `*ZERO` (2 `COMP`, 2 `CABxx`) fail natively as in the old runtime ("Cannot compare"); `ADD`
into elements of 21 digits (ZONEDARR01, 2) and `Z-ADD` into whole array fields of structures with occurrences
(MUDRNRAPU001126/1128, 6). The `EVAL` statements went from 133 programs (317 places) to 113 (270): unlimited strings
read in concatenations and `%TRIM` into strings and unlimited strings (UNLIMIT_S, T15_A20_P04-06, NATIVE65, NATIVE70,
NATIVE101, T10_A35_P07, MUDRNRAPU00162-165, T02_A60_P02/03, T03_A10_P09/10: 27 places), a date into a date and a
timestamp into a timestamp (IBMIDATE1-4, IBMIDATE6: 15), an indicator value into a string of the main program or one a
statement defines (PRSLTCALLEE, PRSLTCALLEE2/3, MUDRNRAPU00176_P2, DTAREAREADIND: 8). The kinds without a native form
left, by programs: `CALL` (131, 230), `EVAL` (113, 270), `CHAIN` (25, 40), `READ` (24, 79), `CALLP` (21, 59), `SETLL`
(19, 78), `SETGT` (13, 48), `RETURN` (12, 14), the file kinds, `CLEAR` (5, 7), `SCAN` and `CHECK` (3, 3 each), `DIV`
(2, 2: elements as factors in T10_A20_P35-38 and T10_A20_P41), `TIME` (1, 3); no `ADD`, `Z-ADD`, `COMP`, `CABxx` or
`XFOOT` is left. The `EVAL` statements left, by reason (the same counting, first check that fails; at 7aa7c6dd3 the
reason rows gave 320 places in 136 programs):

| # | Reason | Programs | Places |
|---|---|---|---|
| 1 | a call of a procedure that does not run natively (held by the reasons of the table of procedures) | 19 | 29 |
| 2 | a call whose order the native runtime cannot keep (on purpose in NATIVE tests) | 15 | 33 |
| 3 | `%CHAR` of forms the native runtime does not compute, into a string (`%DEC` of a date, a call of a procedure that does not run natively or plus a number, `%SQRT`, `%TRIM(%EDITC(...))`) | 9 | 13 |
| 4 | a call refused (doped or logged programs, an unlimited argument) | 6 | 8 |
| 5 | a string target with a value that compiles but not for that target (X1X2110 test artifact, a call in a traced program) | 5 | 6 |
| 6 | array fields of structures with occurrences read into strings (IBMI980, IBMI957) | 4 | 27 |
| 7 | numbers the old runtime holds inside `%SUBST` or `%EDITC` (JAJAX1, X1X2110, T15_A50, MUTE15_13) | 4 | 11 |
| 8 | `*ALL'x'` into a whole array (MUTE09_04/05, MOVEAMUT13) | 4 | 7 |
| 9 | literals beyond 18 digits into numbers (IBMI877, IBMIREV4, NATIVE324) | 3 | 6 |
| - | in procedures that do not run natively, pointers, `*LOVAL`/`*HIVAL`, structures, unlimited strings in other built-in functions or in procedures, and singles | 64 | 131 |
| | total (by the reason rows, which count 3 places more than the kinds above) | 116 | 273 |

Counted again after NATIVE440-443 (3760 tests, the same 86 tests fail in the counting build; IBMI980's test now
expects nothing on the old runtime): 870 places in 293 programs (913 in 307 before); 43 places went and none came.
`MULT` and `DIV` into elements, elements as factors too (T10_A20_P35-38, T10_A20_P41: 3), `SCAN` into a whole array
(T10_A35_P10, IBMI929, MUTE13_24: 3), `CHECK` with an indicator and no result field (T10_A45_P04/05: 2); the `EVAL`
statements went from 113 programs (270 places) to 106 (235): elements of array fields of structures with occurrences
read into strings (IBMI980 20, IBMI957 2, MUDRNRAPU001126 3, MUDRNRAPU001128 2), `%CHAR(%DEC(D))` of dates (IBMIDATE4,
IBMIDATE6, IBMIDATE7: 7) and `%CHAR(%SQRT(...))` (SQRT). Reasons 3 and 6 of the table above are now 5 programs (5
places: `%CHAR` of calls of procedures returning `%ABS` or an element, on purpose in NATIVE217, NATIVE228, NATIVE371,
and IBMI927, `%CHAR(%TRIM(%EDITC(...)))` of IBMI956) and none; the reason rows give 238 places in 109 programs (273 in
116). No `DIV`, `MULT` or `SCAN` is left; of `CHECK` and `CHECKR` only FUNCALLMUTABILITY (into an element of a string
array, with a number as the set of characters, 1 each), then `TIME` of T04_A80_P05 (3). The `CALLP` statements (21 programs, 59 places,
unchanged), by reason:

| # | Reason | Programs | Places |
|---|---|---|---|
| 1 | a subfield of a data structure passed by reference (issue #957, native since NATIVE498: IBMI957, NATIVE376, NATIVE262, NATIVE350) | 4 | 37 |
| 2 | a procedure that does not run natively: a `CONST` parameter assigned (APIPGM5, PROCEDURE4, PROCEDURE_Q, the old runtime fails), file statements (MUDRNRAPU001132/1133), a `RETURN` with a call (MUDRNRAPU001135/1136), data its caller hides or kept on purpose (NATIVE261, NATIVE275, NATIVE280, NATIVE372) | 11 | 14 |
| 3 | doped procedures, by design (DOPED_PROC, DOPED_PROC2, DOPED_PROC3, PERF_PROC_2) | 4 | 6 |
| - | a data area defined in the procedure (DTAREAINPROC), the array passed also named by the procedure (NATIVE347, on purpose) | 2 | 2 |

Nothing of `CALLP` is left that a port of its own would move: it goes with the procedures (reason 2) or stays on
purpose and by design.

Counted again after NATIVE444-445 (3764 tests, the same 86 tests fail in the counting build): 824 places in 288
programs (870 in 293 before); 46 places went and 1 came (the statement NATIVE442 keeps on purpose, which the count
before did not reach), 7 `CALL` places of JD_001B, JD_002 and a program without a name were not reached this run.
`TIME` into numbers the statement defines (T04_A80_P05, 3: no `TIME` is left); the `EVAL` statements went from 101
programs (199 places) from 106 (235): `%EDITC` of products of literals and of `%ABS` of a literal (IBMI930, 10; the
old `editedType` gives their precision without asking `type()`), `*LOVAL` and `*HIVAL` into strings of the main
program (IBMI959 8, WRITELOVAL 1), numbers the old runtime holds inside `%SUBST` (start and length) and `%EDITC`
(JAJAX1 4, T15_A50 4, MUTE15_13 1), `*ALL'x'` into whole arrays (MUTE09_04 3, MUTE09_05 2, MUTE09_05_SIMPLE 1,
MOVEAMUT13 1). The `EVAL` statements left, by reason (the reason rows, 202 places in 104 programs; 238 in 109
before), the rest bucket of the table above broken down:

| # | Reason | Programs | Places |
|---|---|---|---|
| 1 | a call of a procedure that does not run natively (held by the reasons of the table of procedures) | 22 | 33 |
| 2 | a call whose order the native runtime cannot keep (on purpose in NATIVE tests) | 16 | 34 |
| 3 | structures as values: a data structure or one with occurrences into a string, an element, another structure or `%ELEM` of it (DSCHARS, IBMI925, IBMI978, IBMI978C, IBMI980B, MU500802, PACKEDARR03, T16_A70, £MU1PGM), `*LOVAL`/`*ZEROS`/a literal into a whole structure (IBMI959, NATIVE398, NATIVE261), fields of structures with occurrences in procedures (NATIVE429), on purpose in NATIVE312, NATIVE432, NATIVE442 | 16 | 20 |
| 4 | in procedures that do not run natively (a `CONST` parameter assigned: PROCEDURE4, PROCEDURE_Q, NATIVE345; file statements: MUDRNRAPU001132; kept on purpose: NATIVE261, NATIVE275, NATIVE280, NATIVE377; IBMI957) | 9 | 13 |
| 5 | fields of structures in native procedures (`F = F + 100` of a field the call reaches, `DS.FIELD` of a structure passed by reference, issue #957: NATIVE261, NATIVE262, NATIVE350, NATIVE376, IBMI957; MUDRNRAPU001135, `%SUBST(...) =` in MUTE15_13) | 7 | 10 |
| 6 | a call refused (doped or logged programs, an unlimited argument) | 6 | 7 |
| 7 | `%CHAR` of calls of procedures returning `%ABS` or an element, or plus a number (on purpose: NATIVE217, NATIVE228, NATIVE359, NATIVE371; IBMI927) | 5 | 5 |
| 8 | unlimited strings in other built-in functions, into numbers, into `DS.FIELD` or with an indicator (UNLIMIT_DS 7, UNLIMIT_BIF 3, UNLIMIT_S 2, NEGATIONERR 2; NATIVE438 on purpose) | 5 | 16 |
| 9 | pointers (`%ALLOC`, `%REALLOC`, `*NULL`: MOCK01, MUDRNRAPU00219, MUDRNRAPU00252/253) | 4 | 6 |
| 10 | literals beyond 18 digits into numbers (IBMI877, IBMIREV4, NATIVE324) | 3 | 6 |
| 11 | X1X2110 (the test artifact of reason 5 of the table above, its numbers the old runtime holds read in `%SCAN` too) and TRACETST1 (a call in a traced program) | 2 | 19 |
| 12 | `%TRIML`/`%TRIMR` of literals with characters to trim (TRIML, TRIMR) | 2 | 4 |
| 13 | `**` and `**=` (ASSIGN, IBMI932) | 2 | 4 |
| 14 | `*ALL'x'` into a varying string of a procedure (on purpose: NATIVE73, NATIVE263) | 2 | 2 |
| 15 | `*LOVAL` and `*HIVAL` into a field of a data structure (IBMI959) | 1 | 2 |
| - | singles: `%LEN(V) = n` (T15_A80_P09, 2), `X / n * n` (T15_A30_P07, 2), `$I = %SCAN(... %SUBST(S:$C))` of numbers the old runtime holds (JAJAX1, 2), FUNCALLMUTABILITY, MUDRNRAPU00247, EVALARRAY3, DIFFTEST2, a constant assigned, IBMI956, ERRCALLED, T15_A50 (`%EDITC` of a literal with `'Y'`), NATIVE339, T10_A60_P09B, MUDRNRAPU00239, ERRORPGM, SQLEMB01, IBMI896 (`+=` of a string), MUDRNRAPU00291 | 17 | 21 |
| | total | 104 | 202 |

No reason of the rest is a single port of size: the largest (3) is spread over 16 programs, one or two places each;
FUNCALLMUTABILITY's `CHECK` and `CHECKR` (a number as the set of characters, a string element as the result) stay.

Counted again after NATIVE446-447 (3768 tests, the same 86 tests fail in the counting build): 812 places in 281
programs (824 in 288 before); 24 places went, 3 came (the reads of an unlimited `DS.FIELD` NATIVE447 keeps on
purpose) and 9 `CALL` and `EVAL` places of JD_001B, JD_002 and a program without a name, not reached in the count
before, came back. Native since then: `%TRIML` and `%TRIMR` with a literal of characters to trim (TRIML, TRIMR: 4, see
the fidelity rules), `**` of a negated number (`-N ** 2`: IBMI932, 2) and `**=` (an ExpExpr of the target and the
value, as InternalInterpreter.assign makes it: ASSIGN, 2), `%INTH` of a division and of any expression computed on
the old values (the old eval rounds a DecimalValue through a double and fails on anything else: T15_A30_P07, 2),
the start and the length of `%SCAN` read with the numbers of the main program the old runtime holds (as
eval(...).asInt(): JAJAX1, 2), `%INT`, `%DEC` and `%LEN` of an unlimited string of the main program (UNLIMIT_BIF, 3),
`EVAL` into an unlimited `DS.FIELD` of a structure of the main program (a string expression, coerced and set in the
structure as the old assign of a QualifiedAccessExpr does: UNLIMIT_DS, 5) and `*BLANKS`, the other figurative
constants, `*ON` and `*OFF` into an unlimited string or `DS.FIELD` (UNLIMIT_DS 2, UNLIMIT_S 2). An unlimited
`DS.FIELD` read in an expression stays on the old runtime. The `EVAL` statements went from 101 programs (199 places)
to 94 (180). The reason rows (same classifier) give 183 places in 97 programs (202 in 104):

| # | Reason | Programs | Places |
|---|---|---|---|
| 1 | a call of a procedure that does not run natively (held by the reasons of the table of procedures) | 21 | 33 |
| 2 | a call whose order the native runtime cannot keep (on purpose in NATIVE tests) | 16 | 35 |
| 3 | structures as values (as in the table above; NATIVE447's reads of an unlimited `DS.FIELD`, on purpose) | 17 | 23 |
| 4 | in procedures that do not run natively | 9 | 13 |
| 5 | fields of structures in native procedures (issue #957, on purpose, and the others above) | 7 | 10 |
| 6 | a call refused (doped or logged programs, an unlimited argument: UNLIMIT_DS P_RxATV) | 7 | 8 |
| 7 | `%CHAR` of calls (on purpose) | 5 | 5 |
| 8 | pointers | 4 | 6 |
| 9 | literals beyond 18 digits | 3 | 6 |
| 10 | unlimited strings: the negation of one (NEGATIONERR, the old runtime fails) and NATIVE438 on purpose | 2 | 4 |
| 11 | X1X2110 (test artifact) and TRACETST1 | 2 | 19 |
| 12 | `*ALL'x'` into a varying string of a procedure (on purpose) | 2 | 2 |
| 13 | `*LOVAL` and `*HIVAL` into a field of a data structure (IBMI959) | 1 | 2 |
| - | singles: `%LEN(V) = n` (T15_A80_P09, 2), FUNCALLMUTABILITY, MUDRNRAPU00247, EVALARRAY3, DIFFTEST2, a constant assigned, IBMI956, ERRCALLED, T15_A50, NATIVE339, T10_A60_P09B, MUDRNRAPU00239, ERRORPGM, SQLEMB01, IBMI896, MUDRNRAPU00291 | 15 | 17 |
| | total | 97 | 183 |

Of the 183, about 130 places are there on purpose or by design (rows 1, 2, 4, 5, 6, 7, 10, 11, 12: mostly tests
that keep a call order, `CONST` parameters assigned, issue #957, doped programs, failures of the old runtime and test
artifacts, and the calls of procedures they hold); the real work left in `EVAL` is rows 3 (less its cases on
purpose), 8, 9, 13 and the singles: about 45 places in about 30 programs, each a form of its own.

Counted again after NATIVE448-450 (3774 tests, the same 86 tests fail in the counting build): 796 places in 271
programs (812 in 281 before); 16 places went and none came. Native since then: indicator fields of data structures
read (alone or as `DS.FIELD`, in conditions, into indicators and on the right of `+`: IBMI980B 2, £MU1PGM) and
assigned (NATIVE312), `%TRIM` and `%ELEM` of a structure with occurrences (MU500802, T16_A70), a whole array field into
a string (PACKEDARR03), `*ZEROS`, `*HIVAL` and `*LOVAL` into a whole structure (IBMI959, NATIVE398), `DS + x` with a
structure on the left, which fails as in the old runtime (DSCHARS), and decimal literals beyond 18 digits into
numbers (IBMIREV4 4, IBMI877, NATIVE324: the DecimalValue of the old eval given to the old assign, with its status
00103). The `EVAL` statements went from 94 programs (180 places) to 83 (164). The reason rows give 167 places in 86
programs (183 in 97): rows 3 (structures as values) 8 programs, 13 places (17, 23), and 9 (literals beyond 18
digits) is empty; the others are as above. Of the 13 structure places 7 are on purpose (NATIVE432, NATIVE442,
NATIVE447 3) or in procedures held on purpose (NATIVE261 2); 6 are left: `ARR(1) = DS` after a `CALL` (IBMI978C),
copies between a structure and one with occurrences (IBMI978 2: the old `copyDataStructure`, issue #978), `%CHAR` of
`%LOOKUPGT` of an array field (IBMI925), fields of a structure with occurrences in a procedure (NATIVE429 2).

Pointers (row 8, 6 places in MOCK01, MUDRNRAPU00219, MUDRNRAPU00252 and MUDRNRAPU00253) stay on the old runtime:
`%ALLOC` and `%REALLOC` are mock expressions there (the old eval calls `jarikoCallback.onMockExpression` and gives a
default value; `%REALLOC` checks the references the old status keeps for the pointer), and the native runtime has no
pointer type to hold the value; making them native would only call the same old code, with nothing to gain, as for
the mock `EXEC SQL` statements.

Counted again after NATIVE451-456 (3788 tests, the same 86 tests fail in the counting build): 773 places in 256
programs (796 in 271 before); 23 places went and none came. Native since then: `CAT` with the number of blanks in a
variable (T10_A70) and with a `CONST` parameter as a factor (NATIVE344 PCT, and the call of PCT), `DO` with an index
with decimals (NATIVE343), `*LOVAL` and `*HIVAL` into a string field (IBMI959 2), `%LEN(V) = n` (T15_A80_P09 2),
`*ON` into an indicator element (MUDRNRAPU00247), an integer into a string element (FUNCALLMUTABILITY), `%DIFF` of
date literals (DIFFTEST2), `%INT` of a division (ERRCALLED), `%EDITC` Y of a decimal literal (T15_A50), `S += x` of
strings (IBMI896), the sum of two arrays of strings (EVALARRAY3), whole structures from and into one with
occurrences (IBMI978 2), a structure into an element of a structure array (IBMI978C, NATIVE432), `%LOOKUPGT` of an
array field named by `DS.FIELD` (IBMI925), fields of a structure with occurrences in a procedure the old runtime
runs (NATIVE429 2), and a field of a structure assigned in NATIVE350 PDM. The `EVAL` statements went from 83 programs
(164 places) to 68 (145); the reason rows give 147 places in 70 programs (167 in 86): structures as values 3
programs, 6 places, all on purpose (NATIVE261, NATIVE442, NATIVE447); `*LOVAL`/`*HIVAL` into fields and literals
beyond 18 digits none; singles 8 (17 before).

**End of the coverage phase.** What is left to the old runtime in the unit tests (static places, 773 in 256
programs), by why it stays:

| Group | Places | Why it stays |
|---|---|---|
| `CALL` | 250 | by design: a called program may assign any variable of its caller (program stack), so the full synchronization is what the native runtime would do anyway (see above) |
| file statements (`CHAIN`, `READ`, `READE`, `READP`, `READPE`, `SETLL`, `SETGT`, `OPEN`, `CLOSE`, `WRITE`, `UPDATE`, `EXCEPT`, `EXFMT`) and `CLEAR` of record formats (4) | about 315 | a later phase of its own (files, display files); since NATIVE457-459 native in the main program but `EXFMT`, `EXCEPT` and `CLEAR` of record formats (see [Files](#files)) |
| `CALLP` | 59 | with the procedures they call (below), issue #957 (subfields passed by reference) and doped procedures, by design and on purpose |
| `RETURN` | 14 | in procedures that do not run natively (recursion kept by tests, the procedures below) |
| `EVAL`: calls of procedures that do not run natively, call order kept by tests, calls refused (doped or logged programs), `%CHAR` of calls | 80 | on purpose (the tests keep them there to check the other leg) and by design (doped and logged programs) |
| `EVAL` in procedures that do not run natively, fields of structures in native procedures (issue #957), structures kept by tests | 28 | on purpose: `CONST` parameters assigned (the old runtime fails), issue #957, NATIVE tests |
| `EVAL`: X1X2110 and TRACETST1 | 19 | a test artifact (the structure the test puts in the symbol table) and a traced program |
| pointers (`%ALLOC`, `%REALLOC`, `*NULL`) | 6 | by design: mock expressions, no pointer type to hold |
| failures of the old runtime kept as they are: an indicator on the left of `+` (NATIVE339), the negation of an unlimited string (NEGATIONERR), assignments to constants (3 places of `EVAL`, `MOVE`, `ADD`), a string as an index (ERRORPGM), `*ALL'x'` into a varying string of a procedure (2), `DSPLY` of an unresolved name (ERROR15) | about 10 | on purpose: the old error is the expected result |
| `IF`, `DOW` (NATIVE249, NATIVE359), `MOVE`, `MOVEL` (NATIVE275), `CLEAR` (NATIVE261, X1X2110 2) | 8 | on purpose in tests (call order, procedures kept on the old runtime) and the X1X2110 artifact |
| SQL: `SQLSTATE` read in an `EVAL` (SQLEMB01), mock `EXEC SQL` | 1 (+ mocks) | the SQL phase |
| real work left: `CHECK` and `CHECKR` with a number as the set of characters into an element (FUNCALLMUTABILITY 2), `%CHAR(%TRIM(%EDITC(...)))` (IBMI956), a numeric element into a string (MUDRNRAPU00239), `%TRIM` of `*ENTRY` `PARM` data (T10_A60_P09B), `%LEN` into a long varying string of a program with nothing native (MUDRNRAPU00291), `DSPLY` of `UDATE`, `UYEAR`, `UMONTH`, `UDAY` in an inline program (4) | about 11 | forms of their own, one place each: none is a port of size |

Since then `SORTA` and whole-array `EVAL` of `DS.FIELD` are native: of the test programs that existed before, 11 places
went (IBMI1008B 7, IBMI1008F 4) and none came.
Then fields of data structures passed by reference and `OCCUR` in procedures (NATIVE498-501): of the test programs
that existed before, 34 places of main programs went (IBMI957 21, NATIVE376 10, NATIVE350 2, NATIVE262 1) and none
came, and 5 procedures more run natively (PL and PO of IBMI957, PIN and POCC of NATIVE376, POC of NATIVE429).
IBMI957, NATIVE350 and NATIVE376 now run with nothing on the old runtime.

The procedures left on the old runtime (65 of 888 in the unit tests as they were before NATIVE498, not counting those
a test keeps there with a hook), by what holds their `CALLP`, `RETURN` or another statement:

| Reason | Where |
|---|---|
| **a port of its own**: unqualified array fields of a local structure (`CLEAR $JAXATP_A`, `$JAXATP_A(NATP)`) and `RETURN` of the structure, in P_RxATP of the £JAX_PC1 copy | JD_003, JD_003_alt, MUTE15_07-15 |
| P_RxSPL of the same copy (`CLEAR DOVE 1` defines its variable, `DO *HIVAL`): reason not looked into | the same programs |
| a procedure with a value that can end without `RETURN` | NATIVE249 DIVR, NATIVE362 PNOELSE, NATIVE363 PLAST |
| a `CONST` parameter assigned (the old runtime fails) | APIPGM5, PROCEDURE4, PROCEDURE_Q, NATIVE345, NATIVE488 |
| file statements in procedures | NATIVE464, NATIVE489 |
| the order of the arguments, on purpose | NATIVE261, NATIVE368, NATIVE369, NATIVE372, NATIVE375, NATIVE392, NATIVE486, NATIVE488 |
| calls of procedures the old runtime runs, a `STATIC` array, a varying array with `INZ`, `RESET` of a parameter, on purpose | NATIVE371, NATIVE377, NATIVE379, NATIVE410, NATIVE415, NATIVE417, NATIVE420, NATIVE494, NATIVE497 |
| doped procedures, by design | DOPED_PROC, DOPED_PROC2, DOPED_PROC3, PERF_PROC_2, IBMI998T |

The native runtime now covers everything in the unit tests but `CALL` (by design), files and SQL (later phases),
the statements tests keep on the old runtime on purpose, the failures of the old runtime kept as expected results,
and about 11 single places. The next decision is the files phase, and the static scan of real sources (see
[Beyond the test suite](#beyond-the-test-suite)), which tells which of the single forms real programs use.

### Statements still handed to the old runtime (21 of 79)

| Group | Statements |
|---|---|
| Calls | `CALL` in procedures with the few operands listed in [Calls](#calls), and with a MUTE annotation; native otherwise, in the main program since NATIVE473, NATIVE479 and NATIVE481, in procedures since NATIVE485 (a called program can assign any variable of its caller through the program stack, as kokos does: every variable is written out before the call; after it, since NATIVE475, only what was stored or changed in place is read back); `CALLP` is native for RPG procedures, from the main program and from procedures (see below) |
| Files and display files | `EXCEPT`; `EXFMT` and `CLEAR` of a record format in procedures (native in the main program since NATIVE471-472); `CHAIN`, `READ`, `READE`, `READP`, `READPE`, `SETLL`, `SETGT`, `WRITE`, `UPDATE`, `DELETE`, `OPEN`, `CLOSE` only in procedures the old runtime runs, in procedures that may reach data of the same name as a local (of any procedure), with calls in their key or with data not known (native in the main program since NATIVE457-459, in native procedures since NATIVE463-464, see [Files](#files)); `READC`, `UNLOCK` and `FEOD` are native (NATIVE465: they only tell the mock statement callback) |
| SQL | `EXEC SQL`, and the `/EXEC SQL` text and end lines |

### Built-in functions still handed to the old runtime (3 of 39, and 3 in part)

| Group | Functions |
|---|---|
| Numbers | `%INTH` of an integer variable (refused by the old runtime) |
| Dates and times | `%DEC` of a date or time other than `%TIMESTAMP` or a variable of the main program, or with a format other than `*ISO` and `*JUL` |
| Status | `%EOF`, `%EQUAL`, `%ERROR`, `%FOUND` and `%OPEN` are native in conditions of the main program, where the old evaluator reads the status it keeps; `%FOUND`, `%EOF`, `%EQUAL` and `%OPEN` in procedures too, whose old interpreter shares the flag, the last file and the files of its caller (`procedureInterpreter`); `%ERROR` is its own (NATIVE485, NATIVE489) |
| Memory | `%ADDR`, `%ALLOC`, `%REALLOC` |

### Statements native only in part

A statement listed as native still goes to the old runtime in the cases its compile function does not handle. The
main ones:

- `LOOKUP`: arrays a procedure declares, array fields of data structures varying or of structures with occurrences,
  a number searched in a string array or a string in a numeric one (a starting index out of the array fails natively
  with status 00121, as in the old runtime);
- `%LOOKUP` and `%LOOKUPxx`: in procedures, of an array the procedure declares; of array fields of data structures
  with occurrences or declared as arrays (an array field named by `DS.FIELD` is native since NATIVE455 for
  `%LOOKUPxx` and `%LOOKUP` of numbers, read through its structure as the old eval of the QualifiedAccessExpr reads
  it); of a value other than a string or a number;
- `CLEAR`: data structures with occurrences in procedures, data structures declared as arrays, array fields of
  structures with occurrences or declared as arrays (an array a procedure declares, or an array parameter, is native
  since NATIVE394: *BLANKS, or empty varying strings, coerced to a new array, as `ClearStmt` assigns it), record
  formats, indicators `*INxx`, elements with a call in the index; elements of arrays and scalars of the main program
  only the old runtime holds (dates, timestamps, variables named by statements the old runtime runs in a loop) are
  native since NATIVE421, assigned as `ClearStmt` assigns them;
- `Z-ADD`: into whole array fields of structures with occurrences in procedures (in the main program native since
  NATIVE434: the old assign writes the current occurrence), into a field or `DS.FIELD` of a non-numeric type,
  of `UDATE` and the like without ZAddLegacyFlag; with ZAddLegacyFlag (native since NATIVE422 in the main program, into
  a number of the program or one a `Z-ADD` defines, of a literal, a numeric variable or `UDATE`, `UYEAR`, `UMONTH`,
  `UDAY`) into fields, elements and `DS.FIELD`, of other expressions and in procedures;
- `ADD` into a whole numeric array: native since NATIVE425 in the main program, of another numeric array or of a
  number, the sum given by addValues (the old add's own function: a copy of the array of the second addend, so
  arrays of different element types fail as there), then the old assign; not in procedures, nor a number with an
  array as the second addend (the old runtime fails); `ADD` into an element of an array field of 21 digits
  (ZONEDARR01: beyond a long, the element form does not compute big numbers);
- `CAT`: of factors other than fixed-length string variables and literals, into anything but a fixed-length string
  variable; a number of blanks that is not a literal is native since NATIVE451 in the main program (read as the old
  runtime reads it, `asInt()`; a negative one hands the statement to the old runtime, which fails), not in
  procedures; a `CONST` parameter read by `CAT` no longer holds its procedure on the old runtime (NATIVE344);
- `EVAL %LEN(X) = n`: native since NATIVE453 (the length computed natively, then the old assign of the LenExpr,
  which gives the string its new declared length); X stays with the old runtime (see above), and so does a length
  the native runtime does not compute;
- `EVAL`, native since NATIVE451-456 in these cases too: `*LOVAL` and `*HIVAL` into a string field of a data
  structure (the old assign of the field, as for `*ALL'x'`); `*ON` and `*OFF` into an element of an indicator array
  and an integer into an element of a string array (the old assign of the element); `%LEN` into a string of the main
  program (its IntValue given to the old assign); `S += x` of strings (the assignment of `S + x`, a varying S keeping
  its trailing blanks, issue #896); a whole structure from or into one with occurrences in the main program (its
  current occurrence, copied as `copyDataStructure` copies it, issue #978); a structure into an element of an array
  of structures (the old assign of the element); a number into a field of a structure of the program, with
  occurrences too, in a procedure the old runtime runs (assigned through its interpreter); `%INT` of a division (on
  the old values, `asInt()` of the DecimalValue, the old error for anything else); the sum of two arrays of strings
  (plusValues element by element, then the old assign);
- `EVAL %SUBST(S:start:length) = value` (NATIVE383-385): native into a string variable of the program or of a
  procedure (fixed or varying), a string field of a structure (of the program, `DS.FIELD`, a field of a local
  structure named alone) and an element of an array of strings, with a string value and start and length computed
  natively, without procedure calls in the statement and with `=` only. As the old runtime (InternalInterpreter.assign
  of a SubstExpr): the value, then S, the length and the start; S with its characters from start to start + length
  replaced by the value completed with blanks to the length, but not cut (a longer value is put in whole and the
  assignment of the result cuts S: IBM i cuts the value), without length S up to start followed by the value, then
  assigned to S as `EVAL S = string`; a range outside S (of a varying string, its current length) fails as there.
  Since issue #1026 the old runtime cuts the value, as IBM i does, and gives status 00100 for a range outside S: not
  ported here;
- `EVAL` into a whole array or into `%SUBARR`: with `**=`; into a numeric array, with `+=`, `-=`, `*=` or `/=` of
  anything but an array, `%SUBARR`, a number computed natively on the old values or a value with array operands
  computed natively as below (`ND -= NA * 2`: these run element by element by the old runtime's own functions, issue
  #928, and are not rounded by `(H)`, as in the old runtime); into another
  array, with an operator other than `=` (or `+=` of an array or `%SUBARR`, which sums them); or a value
  with an array operand other than a sum, difference, product or division of numeric arrays of the program (`DS.FIELD`
  too), `%SUBARR` of them and numbers
  computed natively on the old values, without procedure calls (these run element by element by the old runtime's own
  functions, issue #928; a division that is the whole value is computed to the decimals of the target and rounded by
  `(H)`, the rest is cut, as in the old runtime); of an array of a procedure or of a structure with
  occurrences (named `DS.FIELD` both are native, NATIVE495 and NATIVE497), of `DS.FIELD` of a structure of the program
  in a procedure the old runtime runs, or of a value other than an array, `%SUBARR`, a figurative constant, or a string or
  number computed natively; `%SUBARR` anywhere else than as the value or the target of such an `EVAL` or the array of
  `SORTA` (in array arithmetic, for example);
- `EVAL` into a number with a division: a division inside a larger expression and `/=` are native into a numeric
  variable of the program (in a procedure, one it does not hide), a numeric field of a data structure,
  `DS.FIELD` or a numeric array element, computed on the old values by the old runtime's own `divideValues`
  (34 digits, `MathContext.DECIMAL128`, then the result truncated to the target, or rounded by `(H)`, issue #934),
  and assigned as the old runtime assigns it (into a numeric local of a procedure, or from a procedure into a
  variable of the program the native runtime holds, coerced and checked as the old assignment does: a value too long
  fails with the same error); not with `(M)` or `(R)`, nor when something that may fail comes before a call of the
  value (see [Procedures](#procedures)). A division that is the whole
  expression of `=` is computed to the decimals of the target and rounded by `(H)`, as the old runtime computes it.
  A string into a number (`N = %CHAR(X)`, `%CHAR` of an indicator, `N = S`) is native into a numeric variable of the
  program or a numeric local of a procedure: the characters computed natively, then coerced as the old assignment
  coerces a string (decoded as a zoned or packed number, with its errors: NATIVE377, NATIVE378). A named constant of
  the program (a `C` line) is read natively as the old runtime holds it (in the main program and in a procedure that
  does not hide it with data of its own): a number as its value, as a variable the old runtime holds is read, a
  string as before. A named constant a procedure declares (a `C` line among its own data) is read natively as its
  literal (NATIVE393): the old runtime gives it at every call its literal coerced to the type of the literal and
  refuses assignments to it; a hexadecimal one (`CONST(X'0D')`) holds the text between the quotes (`'0D'`) on both
  runtimes (see old-runtime differences).
  Into a number the old runtime
  holds, a numeric field or element: a number the old runtime holds read elsewhere than as an operand of a sum,
  difference, product, division or negation (inside a built-in function, for example); into an element of a numeric
  array, `+=`, `-=` and `*=` of a value that calls a procedure naming the array or the data of its index (native
  otherwise: the old runtime reads the element, index first, before the value, so with calls the element is read
  before them and an index out of the array fails before any call, as in the old runtime); into an element of a string
  array, `+=` of a value that calls a procedure naming the array or the data of its index (`+=` is native otherwise:
  a varying element keeps its trailing blanks (#896), then the sum is cut to the element, as in the old runtime; with calls,
  the element is read before them, so an index out of the array fails before any call, as in the old runtime; `-=`
  and the others fail there);
- `%CHAR`: (of an indicator value, `%FOUND`, `%EOF`, `%EQUAL`, `%ERROR`, `%OPEN`, their `NOT`, `*ON`, `*OFF`
  or an indicator variable, native since NATIVE399: `"1"` or `"0"`, the representation of the BooleanValue the old
  runtime evaluates) of a numeric expression other than a variable, an array element, an integer literal, a built-in function
  the old runtime computes as an integer, `%DEC` of a string or of such a sum, variable or literal (the value the old
  runtime gives it: with the decimals asked for, issue #963), or a sum, difference, product, division or
  negation of numeric variables (of the program the old runtime holds too, in the main program and in procedures that
  do not hide them), literals, such built-in functions and elements of arrays the old runtime holds (its representation follows the
  scale of the value the old runtime computes: with elements or divisions, the native runtime computes it on the old
  values, a division by the function of the old runtime; a division alone is written with at least 10 decimals, by
  the function of the old runtime too), and of an expression with a procedure call other than a call of a native
  procedure, alone or as an operand of such sums, differences, products, divisions and negations (`%CHAR(P(x))` and
  `%CHAR(P(x) + 1)` use the value its `RETURN` computed, not coerced to the type of the procedure: a
  string, or a number whose `RETURN` statements all give the scale the old runtime gives them, as a sum of variables
  does, and a call of a procedure that does too, itself included (`RETURN D + P(N - 1)`), and `%ABS`, a division or
  an array element do not); `DSPLY` of a call (in fixed format, the parser reads factor 1 as an array element and fails);
- `%ABS` and `%SQRT`: in `DSPLY` (the decimals of its result depend on the value: the old runtime computes it through a `double`);
  `%CHAR(%SQRT(...))` and `%CHAR(%DEC(D))` of a date, a time or a timestamp are native since NATIVE443 (the
  DecimalValue of the BigDecimal the old runtime computes, as it is: `%CHAR(%SQRT(4))` is `2.0`);
- `%EDITW`: of a number the native runtime does not compute (other than a variable the old runtime holds), of an
  expression the old runtime gives no type (a procedure call), or with an edit word that is
  neither a literal nor a string the native runtime computes;
- `%EDITC`: of a number the native runtime does not compute, of an expression the old runtime gives no type, with an
  edit code that is neither a literal nor a string the native runtime computes, and with the code `Y` (whose digits
  follow the scale of the value the old runtime computes) or a code that is not a literal (it may be `Y`) of anything
  but a variable, an integer literal or a decimal literal (native since NATIVE454: the scale of its text, as the old
  DecimalValue of the literal has it);
- `%DIFF`: of anything but variables of the main program, `%TIMESTAMP` and literals (`D'2010-02-01'`, native since
  NATIVE454: the StringValue the old eval gives, read by `durationBetween`); `%TIMESTAMP` of anything but a string;
  `EVAL` of a timestamp: of anything but `%TIMESTAMP`;
- `%XFOOT`, `XFOOT`, `SORTA`: (of an array a procedure declares or of an array parameter they are native since
  NATIVE395: the old runtime's `xfoot` and `sortA` on the array the procedure holds; `%CHAR(%XFOOT(A))` gives the
  value `xfoot` gives) `XFOOT` into anything but a numeric variable, or, in the main
  program, a numeric field of a data structure or `DS.FIELD` (assigned as the old runtime assigns them); `XFOOT`,
  `%XFOOT` and `SORTA` in a procedure of an array field of a data structure (in the main program they are native: the
  old runtime's `xfoot` and `sortA` on the array field, which `sortA` sorts in the structure, binary elements by value,
  issue #988; `SORTA DS.FIELD` is native in both, NATIVE495 and NATIVE497);
- `CALLP`: with an error indicator, of a procedure that reaches a string variable passed (a number, an indicator or
  a field of a data structure it reaches is native: both runtimes read the arguments before the call, and a parameter passed by reference comes back only when it changed, over what the procedure wrote to the
  variable), with a numeric parameter passed by reference of a type other than the variable's (a variable that got
  `*ZEROS` is native since NATIVE409: it holds the zero of its type, issue #884), or of a procedure that does not run natively (data structures…). A string variable
  passed by reference (fixed or varying) gets the value back as the old runtime gives it: when the copy differs from
  the value passed (by content), converted to the variable, so a varying variable passed to a fixed-length parameter
  gets the copy back padded to the parameter (or cut to its own length), even when the procedure did not change it.
  The same parameters passed by reference are native in calls in expressions of the main program and of procedures
  (to a local, a parameter or a variable of the program, which the old runtime finds by name in the symbol table of
  the procedure, or to `STATIC` data of the procedure, which the old runtime finds by its definition, NATIVE500 and
  STATICREF; not to a `CONST` parameter; in a recursive call the value goes to the variable of the running call
  after its locals are put back): the value goes back right after the call, before the rest of the expression, as
  in the old runtime, so `X = P(X) + X` reads the X that P gave back; a variable read before a call that gives it a value back (`X + P(X)`) keeps the
  statement on the old runtime, as for the data the procedure reaches (see Fallback); so does a local of the
  procedure read before such a call. A structure of the program passed by reference to a fixed-length string
  parameter, from the main program or from a procedure, gets its value back too (see Data structures below).
  Inside a procedure `CALLP` is native as such a call in an expression is (the old `CALLP` evaluates its call): the
  same values given back to locals, parameters and variables of the program, arrays, indicators, `*NOPASS` left out,
  recursion (a `CALLP` of the procedure itself before any of its `RETURN` statements too: its value is not used; a
  call of itself in an expression before its `RETURN` statements is native when all of them return a numeric variable
  of the same decimals, which gives the kind of its value beforehand, NATIVE392),
  calls in its arguments made first in the old order; a local read before a call in the arguments that gives it a
  value back (`CALLP P(L: Q(L))`) keeps the procedure on the old runtime, and so does a `CALLP` of a procedure that
  does not run natively. A subfield of a data structure passed by reference (`P(F)`, `P(DS.F)`, a subfield of a
  structure with occurrences or of a structure of the procedure, an array subfield as a whole), by `CALLP` or in an
  expression, is native (NATIVE498): the copy goes back into the data structure by the code of the old runtime
  (`giveBackToField` in `interpreter/function.kt`), converted to the subfield, at the occurrence current at the call,
  only when it differs from the value passed: a change the procedure made directly to the subfield is kept otherwise
  (issue #957). Not a subfield of an unlimited string type, nor a call that also passes a whole structure by
  reference to a string in an expression. When the system interface gives another function than the one compiled, the
  old runtime makes the call: in a procedure it finds the locals passed by reference in the symbol table of the
  procedure, as in the old runtime, and they are read again after it;
- `SCAN`, `CHECK`, `CHECKR`, `XLATE`, `SUBST`: a start or length that is not an integer the native runtime computes
  (the old runtime reads it as the text of its value parsed as an `Int`, which the native one repeats); at run time,
  a start below 1 or beyond the string and a negative length of `SCAN`, `CHECK`, `CHECKR` and `SUBST` (in a
  procedure, where the length of `SCAN` is a literal, they raise the old error themselves); in a procedure, `SCAN`
  with a length that is not a literal; `SCAN` into a whole array in procedures, `CHECK` and `CHECKR` into elements of
  string arrays (FUNCALLMUTABILITY: a number as the set of characters too). Since NATIVE440-443: `SCAN` into a whole
  numeric array of the main program the old runtime keeps (every occurrence, overlapping ones included, as `ScanStmt`
  lists them, completed with zeros or cut to the elements, all zeros when none, then the old assign), and `SCAN`,
  `CHECK` and `CHECKR` into an indicator (`CHECK` with an indicator and no result field puts the position there: the
  old assign coerces the IntValue to an indicator, on when above 0) and into an element of a numeric array the old
  runtime keeps (the old assign of an element);
- `MULT` and `DIV` (without `MVR`) into an element of a numeric array the old runtime keeps, elements as factors
  too: native since NATIVE440 (the product as the old mult computes it, the quotient as the old div, then the old
  assign of an element); not with calls in the statement, nor `DIV` with `MVR` into an element;
- `%DEC`: with digits or decimals that are not literals, or more than 18 decimals; of a number that is an array
  element, a division or a procedure call (its error when the integer part does not fit, status 00103, shows the
  value as the old runtime computes it);
- `%SIZE`: of anything but a variable; `%LEN` of anything but a variable (a string the old runtime holds, a field
  of a data structure, varying or of a structure with occurrences, too since NATIVE399: the length of the characters
  the old runtime reads), an element of a string array, a string expression or a numeric element or expression the native runtime computes on the old values (sums, differences,
  products, negations and `%ABS` of variables, literals and elements: the value computed for its errors, then the
  digits of its result, issue #926): not with a division or a call;
- `MOVE` and `MOVEL` into an element (NATIVE432) of an array of numbers or strings the old runtime keeps (of the
  program in a procedure the old runtime runs too), of a source the other moves read or of an element: as movel.kt
  moves into a scalar (the source, the element read, the characters moved over it, then the element assigned, the
  array and the index read again); not with calls in the statement, nor into elements of indicators, dates or
  structures. An element (of numbers, strings, or a data structure array into a string or a number: IBMI978C) as the
  source of the other moves, into `*INxx` too; an unlimited string of the program (a field of a structure too) into
  an unlimited one the old runtime holds, of an unlimited string into a field or a variable (MUDRNRAPU01101);
- `FOR` (NATIVE427-428): an index the old runtime holds (named by a statement it runs in the loop, a field of a data
  structure, a number of more than 18 digits, one with decimals), in the main program only, runs as ForStmt.execute
  runs it on the symbol table (the old assign of the start, the step read once, enterCondition before each pass, the
  old increment and its check of the digits); not in procedures, nor with a start `I = I + n` of the index itself;
- `OCCUR` (NATIVE429-430): without a result field and without the error extender; without an occurrence it does
  nothing, of a data structure without `OCCURS` it fails with the old runtime's message, in a procedure it
  moves the occurrence of a structure of the program (NATIVE501), for all the program; not of one whose name a
  procedure of the program declares too (the old runtime may find the data of the caller), nor with an occurrence
  that has decimals (the old runtime fails);
- `MOVE` and `MOVEL` into a whole array (NATIVE406): native into an array of numbers or strings of the program (not of
  a procedure), of an array of numbers or strings of the program or of a string or number variable or literal (into an
  array field of a data structure, of an array only); into `*INxx` (NATIVE407), of a variable of the main program (not
  of a literal or an element, not into `*IN(i)`); into a whole data structure of a string, of another structure, of a
  number or of an unlimited string (NATIVE419: the characters toDataStructureValue gives them, the zoned sign in the
  last digit) and of `*BLANKS`, `*HIVAL` and `*LOVAL` (assigned as `EVAL` assigns them), not of `*ZEROS` or `*ALL'x'`;
  into numbers and strings a statement of the main program defines (NATIVE413), as into the other variables of the
  program;
- `MOVE` and `MOVEL` of dates and timestamps (NATIVE411-412), variables of the program: a date into a string or a
  number of the program, a field of a data structure or `DS.FIELD` (its characters in the format of factor 1 or of the
  date, only its digits into a number, then moved as a string is), into a date (`MOVE` also of a number or a string,
  read as the digits of a date in the format of factor 1 or of the target) and into a timestamp (its time kept), a
  timestamp into a date; factor 1 `*ISO` or `*JUL` only (the old runtime refuses the others); not a timestamp into a
  string or a number (the old runtime fails), `MOVEL` of a number or a string into a date, dates into whole arrays or
  structures, dates a procedure declares;
- `RETURN` outside a native procedure (the main program, a procedure the old runtime runs): without a value, of a
  variable (NATIVE403-405) or of a numeric expression, a string literal or a condition (NATIVE410), of a
  concatenation of strings (NATIVE414: a new StringValue, not varying, as plusValues gives it); with calls of native
  procedures, run before the value as in an `EVAL`, and with numbers and strings of the program read in a procedure
  the old runtime runs (NATIVE415: its FunctionInterpreter reads them in the table of the program, by their
  visibility; strings in a concatenation too, NATIVE417); not of a recursive call of the procedure the old runtime
  runs (the native procedure would share its data), another string expression, an array or a structure; elements of
  arrays of the program in a numeric expression of a procedure the old runtime runs are native (NATIVE420: an array,
  `DS.FIELD`, a field named without its structure, read in the table of the program);
- `EVAL` into a number of the program in a procedure the old runtime runs, and in a native procedure it calls
  (NATIVE417: written in the table of the program, as its FunctionInterpreter writes it): not when the statement
  reads that number before a call that writes it (`G = G + PG(2)`, `G += PG(1)`), which the old runtime reads first;
- `MOVE` and `MOVEL` of a figurative constant: `*ZEROS` and `*ALL'x'` into a whole array, any constant into a whole
  array of varying strings (each element keeps its own length since jariko issue 1001), into an array a
  procedure declares or an array field of a structure with occurrences or declared as an array, into an element
  whose index calls a procedure, into an indicator (`*ON` and `*OFF` into an indicator are native; into a string too,
  NATIVE416: the old runtime assigns the BooleanValue as `EVAL` does, `1` or `0` and blanks, over the current length
  of a varying string since issue 1001; into a number it fails);
  a decimal literal is moved natively into a string or a number (its digits, NATIVE416);
- `EVAL` of a figurative constant into an element: of an array a procedure declares or an array field of a structure
  with occurrences or declared as an array, or whose index calls a procedure;
- Elements of array fields of a structure with occurrences: read into strings (an element of strings joined or
  assigned, `%LEN` of it, `%CHAR` of a numeric element) natively since NATIVE442, in the main program, as the old
  eval reads them (the array of the current occurrence from the symbol table); in procedures, read as numbers, and
  written, they stay on the old runtime;
- `MOVEA`: with a procedure call; in a procedure, into indicators, from indicators, or naming data the procedure
  declares (its parameters included; but an array of its own of fixed-length strings moved into a whole data structure
  of the program is native, as the old moveaDataStructure moves it, NATIVE391), or a field of a data structure of the program when the procedure declares data
  of the name of the field or of its data structure;
- `EVAL` of `*ALL'x'`: into anything but a fixed-length string variable, a string variable of the program the old
  runtime keeps (varying too), a string field of a data structure (`DS.FIELD` too), an element of a fixed-length
  string array or a whole array of the program or `%SUBARR` of one (NATIVE444: the value handed to the old runtime's
  assignment, which repeats the characters to the target, to each element of an array); `*LOVAL` and `*HIVAL` into a
  string are native into a string variable of the main program, varying too, or one a statement defines (NATIVE444,
  the old runtime's own assignment), not into a field of a data structure or in a procedure;
- `IN`, `OUT`: in procedures, of a name some procedure of the program declares (the old runtime looks the name up
  in the procedure, then in its callers); `SUBDUR` in a procedure of dates the procedure declares, or into anything but a number
  of the program, one a statement of the main program defines (NATIVE431) or one of its locals; of operands other than
  dates and timestamps of the program and literals (`D'...'`, the text the old runtime reads as a timestamp, NATIVE431); `TIME` in a procedure into a local other than a number (into a number of a
  length other than 6, 12 or 14 digits it is native, with the error of `timeValue`: NATIVE142; into a number a
  statement of the main program defines, `TIME D 6 0`, it is native since NATIVE445); `RESET` in a procedure of a parameter, of `STATIC` data, of a field of a data structure of the program (in the
  main program native since NATIVE426, with an `INZ` value that is a literal or a figurative constant), or
  of a name the procedure declares otherwise than as a local (a field of one of its data structures): the old runtime
  looks the name up in the procedure's data, then among the names of the program's own data (issue #923), and the
  native runtime resets a local or a variable of the program (a data structure included) as it does, to a copy of
  its initial value every time (issue #955, fixed in the old runtime). In a procedure compiled alone (called by one
  on the old runtime), a variable of
  the program stays with the old runtime;
- `DOWxx` and `DOUxx` (and `COMP`, `CABxx`) comparing a string with a number or a string the native runtime does
  not compute, `*BLANKS`, `*ON` or `*OFF` on the left (and a string on the right), `*ALL'x'`, `*HIVAL` or `*LOVAL`, an
  unlimited string with anything but an unlimited string of the main program (two indicators, a string and an
  indicator, a string and `*BLANKS` on its right and two unlimited strings are native since NATIVE424, compared as the
  old compare compares their values: since jariko issue 1001 `*BLANKS`, `*ON` and `*OFF` against a string are blanks,
  *ALL'1' and *ALL'0' of its length, NATIVE462; an indicator, a string element, a field or a string of the program
  compared with `*ZERO` since NATIVE435-437, through the old compare itself: an indicator fails there, "Cannot
  compare", a string is compared with zeros of its length since issue 1001); `MONITOR`
  with profiling annotations; `DO` with a `*LOVAL` limit (the old runtime fails) or whose index, declared in
  the `DO`, the old runtime holds (an index with decimals is native since NATIVE451: the start assigned as `EVAL`
  assigns it, the integer part of the index compared with the limit, the old increment by 1); a `DO` with a `*HIVAL`
  limit is native: the old runtime reads it as the largest
  long whatever the index type, so only LEAVE, GOTO, RETURN or the index too long for its type ends it;
- indicator parameters (`N`, by reference or `VALUE`) and varying strings by reference are native: as the old
  runtime does, the procedure gets a copy of the argument (for an indicator a condition, or a string literal, `'1'`
  being `*ON` and any other `*OFF`), and at the end of a call that did not fail the copy goes back only to an argument
  that is a variable, when it differs from the value passed: `*INxx` passed by reference never gets the value back
  (on IBM i it would), and a procedure writing the variable of the program it is passed does not see it in its copy.
  An indicator variable gets the value back by `CALLP` and in expressions of the main program and of procedures; an indicator `CONST`
  parameter stays on the old runtime. A procedure returning an indicator is native: its `RETURN` gives the condition
  as it is (the old runtime returns the `BooleanValue` whatever the type of the procedure), read natively as a
  condition (`EVAL` into an indicator, `IF`, recursion); a call of it in a string or a number (`'A' + P()`) stays on
  the old runtime. An array of numbers or strings passed by reference is native, by `CALLP` and in expressions of
  the main program and of procedures (an array of the program or an array field of a data structure, by name, or in
  a procedure one of its array parameters or of the arrays it declares): as the old runtime does,
  the procedure gets a copy of the array converted to the parameter (each element coerced, cut or filled up to the
  `DIM` of the parameter), reads and writes its elements, and at the end of the call (after a `RETURN` too, not after
  an error) the copy is converted back and given to the array passed when it differs from the array as it is then;
  so the caller sees the writes only after the call, and an array of more elements than the parameter loses the
  others (they become zeros or blanks). In an expression the array is given back right after the call, before the
  rest of the expression (`P(A) + P(A)`: the second call gets what the first gave back); an expression that also
  reads the array passed (`P(A) + A(1)`) stays on the old runtime. The procedure must only read and write elements
  of it, or return it; a `CALLP` of a procedure that also names the array passed stays on the old runtime. An array
  field of a data structure gets the copy back into its structure, when it differs from the field as it was at the
  call (issue #957): a change the procedure made to the field directly, by another name of its storage, is kept
  when the copy did not change (always changed for a parameter of another type: the elements get its decimals);
  `DS.FIELD` and array fields of structures with occurrences or of a procedure too (NATIVE498). An array a procedure declares (numbers or strings, without compile-time data or
  `STATIC`, without `INZ` or with the `INZ` of a literal) is native: a new array at every call (the literal, or its
  blank value, coerced to its type, every element getting it, as `FunctionInterpreter` gives it), whose elements it
  reads and writes; a varying array with the `INZ` of a value stays on the old runtime (which refuses the elements it
  makes from the literal, not varying, NATIVE379). A procedure returning an array (`RETURN L` of such a local array or
  of an array parameter) is native: the old `RETURN` gives the array itself, which `EVAL ARR = P(...)` and
  `EVAL ARR += P(...)` of an array of the main program, of an array parameter or of a declared array of a
  procedure (the sum as long as `ARR`: its elements past the end of the result stay as they are), assign as the old
  assignment does (each element converted to
  `ARR`, the elements of `ARR` past the end of a shorter result kept, the ones past its end dropped, an element too
  long an error); any other use of the result (`%XFOOT`, `%ELEM`, an element of it) stays on the old runtime. A
  procedure returning a data structure (`RETURN DS` of one of its own or of one of the program, NATIVE387) is native
  too: the old `RETURN` gives the value the structure holds, not a copy, and `EVAL X = P(...)` of a whole structure X
  (of the program or of a procedure) gives X a copy of it, cut or completed to X (issue #978); any other use of the
  result stays on the old runtime;
  so does `L += P(L)`, which reads `L` before the call gives it back. A `RETURN` without a value ends a procedure without a value natively. A `RETURN` with a value may be
  anywhere (in an `IF`, a `SELECT`, loops, a subroutine): it ends the procedure there, the loops and subroutines it
  is in included; the procedure is native when it cannot end without one: its last statement is a `RETURN` that no
  indicator conditions, or an `IF` with an `ELSE` or a `SELECT` with an `OTHER` whose blocks all end so (only the
  first with `GOTO`, `TAG` or `CABxx`). A procedure with a value that reaches its end without a `RETURN` stays on the
  old runtime, which gives the call no value (`VoidValue`: an `EVAL` of it fails). The end of a native call, as the end
  of an old one, leaves every indicator of the program as it is, and `RETURN` in a procedure does not set `RT` (jariko
  issue 1007, fixed in the old runtime, NATIVE460; before the indicators above 99 were turned off), while `*INZSR`
  stays counted as run (jariko issue 1009: a program exiting in `RT` that calls a procedure does not run its `*INZSR`
  again at its next call). A string or a data structure passed by reference to a shorter fixed-length parameter keeps
  its bytes after the parameter (`keepBytesAfterParameter`, jariko issue 998, NATIVE461). A program called by `CALL` stays on
  the old runtime's activation: ended with `RT` it keeps its variables, indicators and KLISTs and does not run
  `*INZSR` again; ended with `LR` it starts again from scratch (NATIVE381/382). A `CONST` parameter is native, passed
  as a `VALUE` one (the old runtime passes both the same way: a copy converted to the type of the parameter, never
  given back), when the procedure only reads it in the expressions of `EVAL`, `RETURN`, `IF`, `WHEN`, `DOW`, `DOU`,
  the limits of `DO`, and the factors of `COMP`, `Z-ADD`, `ADD`, `SUB`, `MOVE` and `MOVEL`: the old runtime refuses
  an assignment to it (`is a const and cannot be assigned`), so a procedure naming it anywhere else stays there;
- `EVAL` of a date into a date, of a number into a string (an integer literal is native since NATIVE400: its digits,
  as the old runtime coerces an IntValue, into a string variable they fit, completed with blanks when fixed, and into
  any string of the program the old runtime holds by its own assignment), of an indicator into a string; an indicator
  value (a condition, `*ON`, `*OFF`) into an indicator of the main program the old runtime holds is native since
  NATIVE400 (assigned by the old runtime's own assignment);
- a whole data structure in a string expression: native since NATIVE397 on the right of a concatenation (the
  characters of its storage added, as plusValues adds them; a structure holding a figurative constant fails as there)
  and as the operand of `%TRIM`, `%TRIMR`, `%TRIML` and `%SUBST` (its asString, as evalAsString reads it); on the
  left of a concatenation (the old runtime fails) and elsewhere it stays on the old runtime;
- comparisons of unlimited strings (type `0`), which follow their own rules in the old runtime; an `EVAL` into one is
  native, and since NATIVE438 an `EVAL` into a string or an unlimited string that reads unlimited strings of the main
  program (variables or fields) as the whole value, in concatenations and in `%TRIM`, `%TRIMR`, `%TRIML` (their
  characters, which plusValues and evalAsString give alike; an indicator or a structure added to an unlimited string
  on its left stays on the old runtime, which fails there); since NATIVE447 `%INT`, `%DEC` and `%LEN` of one, an
  `EVAL` into an unlimited `DS.FIELD` of a structure of the main program and figurative constants, `*ON` and `*OFF`
  into one; read as `DS.FIELD`, in other built-in functions and in procedures they stay there;
- any statement that names a variable the native runtime does not hold (see below), except an `EVAL` that reads or
  assigns a string variable kept by the old runtime, comparisons and conditions (in the main program and in
  procedures, of variables of the program a procedure does not hide by data of its own of that name; `%CHAR` and
  `DSPLY` of such a variable, `%CHAR` of sums, differences, products, divisions and negations of such numbers,
  and `EVAL` into such a number, too): numbers of the program the old
  runtime holds are read there, natively, as operands (or operands of sums, differences, products and negations) of
  the comparisons of `IF`, `DOW`, `DOU`, `WHEN` (`IFxx`, `DOWxx`... with their `ANDxx` and `ORxx`), `COMP` and
  `CABxx` (by value, = between a value with decimals and an integer too, issue #895), and as operands of the limits
  of a `DO` (not the
  start of a `DO` with an index) and of the indexes of array elements read in expressions or assigned by an `EVAL`
  of a numeric or string element, which the old runtime reads by their integer part (a limit or an index with
  decimals the native runtime holds too), of the value of an `EVAL` into a numeric array element, and of the value
  of an `EVAL` into a number the native runtime holds (a variable of the program or a local of a procedure) or into
  a numeric field of a data structure, with `=`, `+=`, `-=` and `*=` (with a division inside a larger expression or `/=`, as above), and of the value of a `RETURN` of a procedure (without divisions, so that the procedure runs
  natively); a `DO` whose
  index is a number of the program the old runtime holds runs natively as the old runtime runs it (the start,
  which may read such numbers but not divide, assigned to the index there, the index compared by its integer part,
  then increased there by 1), not one whose index is a number with decimals the native runtime holds; `ADD`, `SUB`,
  `Z-ADD` and `Z-SUB` read such numbers (since NATIVE433 also the numbers a statement of the main program defines,
  `XFOOT NU IND 5 0`, read as an index too, and the target of that `XFOOT`, `DIV` and `MVR`) as their operands and
  assign into them natively (the result cut to the
  integer digits of the target, as the old runtime cuts it, then assigned there); `MULT` and `DIV` read them as
  their factors, and `MULT`, `DIV` and the `MVR` that follows it assign into them (the product, the quotient and the
  remainder computed as the old runtime computes them, then assigned there, the remainder first; into a field of a
  data structure too); that `DO` and these assignments run in the main program and in procedures that do not hide
  the number (in a procedure, where there is no old runtime to hand a result too long to, `DIV` and `MVR` into data
  the native runtime holds check each result as the old assign checks it, the remainder first, and raise its error);
  `MOVE` and `MOVEL`
  (from a variable or a literal) write into them and into the strings of the program the old runtime holds, in the
  main program and in procedures that do not hide them (by data of their own of that name),
  through the old runtime's `moveString`, and read them as their source when they write there, into a field of a
  data structure, into a number or string of the program the native runtime holds or into a local of a native
  procedure (the number read as the old
  value it holds, whose scale the digits moved follow); `MOVE` and `MOVEL` into a number or string of the program
  the native runtime holds (in the main program or in a procedure that does not hide it), from a number with
  decimals or a string into a number, run the same way (the current
  value read from its slot, the result assigned by the old runtime, then read again), and so do they into a number
  or string local of a procedure the native runtime runs (the result coerced, checked and stored in its slot as the
  old runtime's assign does it); a condition
  the native runtime does not compute
  is evaluated by the old runtime alone, and its `IF`, `DOW`, `DOU` or `WHEN` and their blocks stay native.

### Data the native runtime does not hold

- **Data structures**, which stay in the old runtime's storage, the bytes their fields share. In the main program and
  in procedures the native statements read and write there the fields of a global structure without occurrences
  (in a procedure, one it does not hide by data of its own of that name): numbers, strings (fields declared with `A`
  included) and array fields, by `EVAL` (`+=`, `-=` and `*=` included), `EVALR`, `ADD`, `SUB`, `Z-ADD`, `Z-SUB`, `MULT`, `DIV`, `MVR`,
  `MOVE`, `MOVEL`, `XLATE`, `SUBST` and `CLEAR`, a whole structure by `CLEAR` (in the main program and in procedures; of a structure with occurrences its current occurrence, in the main program), `EVAL`, `MOVE` and `MOVEL` (see below). Qualified
  names (`DS.FIELD`, of a `QUALIFIED` or `LIKEDS` structure as well, of a structure with occurrences in its current
  occurrence, as the old runtime evaluates `DS.FIELD`; `A` fields too, NATIVE401) are read, compared, given to `%CHAR` and assigned
  by `EVAL` (`EVAL(H)` and divisions included, as for other fields; `*BLANKS`, `*ZEROS`, `*HIVAL` and `*LOVAL` as
  well, coerced to the field and written into the structure as the old runtime does, which fills a string with x'00'
  for `*LOVAL`, issue #959) through the structure named, for numeric and string fields (a varying field is read as
  the old runtime reads it: with the length the structure keeps before its characters, issue #971), in the main
  program and in procedures (of a global structure the procedure does not hide); `ADD`, `SUB`, `Z-ADD` and `Z-SUB` assign them too
  (numeric fields: the result cut to the integer digits of the field, then coerced and set in the structure named, as
  the old runtime assigns it), and `MOVE` and `MOVEL` (`(P)` included, from a string or number variable or literal:
  the old runtime's `moveString` over the current value of the field, as the old runtime reads it, then that
  assignment), and `MULT` and `DIV`
  (`(H)` included: the product or the quotient as the old runtime computes it into a field, then that assignment;
  the remainder of a following `MVR` goes to its own target as for any `DIV`), and `EVALR`, `XLATE` and `SUBST`
  (string fields, fixed-length or varying: the string computed as for a variable, over the current value of a varying
  field as the old runtime reads it, trailing blanks included (#971), then coerced and set in the structure named;
  into a varying field `EVALR` right-adjusts the value to the length of the field plus 2, the size of its type, and
  the coercion cuts it to the length, so its last 2 characters are lost, as in the old runtime);
  `CLEAR` of a qualified name in the main program is native as of any field (in fixed format its result is a
  reference to the field).
  A zoned field of up to 18 digits or a packed field of 2 to 9 bytes (17 digits), plain or `DS.FIELD`, is read and
  written in place, in the characters of the structure (of its current occurrence, after `OCCUR`): its digits are
  decoded straight into a number, without the old runtime's substring, `coerce` and `BigDecimal`, and a number that
  fits the field is encoded there as the old runtime encodes it (a negative zoned number has its last digit written
  `I` to `R` for 0 to 9; a packed number ends with the sign half byte F, or D when negative). Whether the value is a decimal comes from the
  field's type, as the old runtime decides it (a zoned integer field reads as a decimal zero only when it is blank).
  Storage that is not plain digits (blanks, a sign not in the last digit, a packed half byte that is no digit or no
  sign, bytes the old runtime would read as characters), a number that does not fit and any other field type are
  read or written by the old runtime, with its result or its error (NATIVE294 to NATIVE298).
  Elements of array fields named by a qualified name (`QD.COD(J)`, of a `QUALIFIED` or `LIKEDS` structure, with
  `OCCURS` too: the current occurrence) are read, compared, given to `%CHAR` and `%LEN` and assigned by `EVAL`
  (`+=`, `-=`, `*=`, divisions and figurative constants included) as elements of array fields of a plain structure
  are: the array is the field of the structure named, as the old runtime evaluates `DS.FIELD`, and the index any
  numeric expression; an index out of the array is left to the old runtime's own error. The zoned and packed elements
  of array fields, plain (`ACOD(J)`, overlays of an array of records too) or qualified, are read and written in place
  as the fields above, at the element the index gives (NATIVE299 to NATIVE302).
  Fixed-length string fields (not `VARYING`, an `A` field too), plain or `DS.FIELD` (of a `QUALIFIED`, `LIKEDS` or
  local structure; the current occurrence after `OCCUR`), assigned by `EVAL`, `EVALR`, `XLATE`, `SUBST` or `%EDITC`,
  are written in place: the characters of the value, cut to the field, copied straight into the storage of the
  structure, then blanks to the end of the field, as the old runtime leaves it (coerce, then `DataStructValue.set`)
  without building a string as long as the field. A field of more than 64 characters is compared with blanks in blocks
  and only what is not blank is blanked (one `replace` of the whole field when that is more than 64 characters):
  `StringBuilder.replace` moves all the characters after the range at every call, so a long structure (DSPERF01: 1 MB,
  fields of 100 000) paid that at every write. Fields over each other (`OVERLAY`) see the write. Storage shorter than
  the field (`EVAL DS = string` keeps a longer string, a parameter given back) and `VARYING` fields go the old runtime's
  way (NATIVE313).
  The storage of a structure of the program (or of the procedure run by the old runtime) is looked up in the symbol
  table once and kept by the frame (`Frame.structureOf`): the table's lookup hashes and compares the
  `DataDefinition`, a data class, at every statement. It is looked up again only after the table holding it changed:
  `SymbolTable.version` grows at every value stored, removed or cleared there (a field written in the storage is
  not such a change), which is how anything gives a structure new storage, natively or not: `CLEAR`, `MOVE`/`MOVEL`,
  `EVAL DS = ...`, `EVAL DS1 = DS2` (a new copy, #978), a procedure doing so, a statement handed to the old
  runtime. `OCCUR` changes the occurrence inside the value kept (NATIVE314).
  Fixed-length string fields of a structure (not `VARYING`; `A` fields too), plain, `DS.FIELD` (`QUALIFIED`, `LIKEDS`,
  local to a procedure) or of the current occurrence, and the fixed-length string elements of array fields (`QD.DES(J)`,
  overlay arrays such as `ADES(J)`) are read straight from the storage of the structure: their characters copied in
  bulk (`DataStructValueBuilder.getChars`) into the work buffer of the expression, where the old runtime builds a
  string value (`DataStructValue.get`, `ProjectedArrayValue.getElement`: a substring and `coerce`, the size and step of
  the element computed at every read). Start, size, step and number of elements are computed once when compiling. The
  value is a copy: a later write to the structure, `EVAL A = B` of fields over each other included, does not change
  it. An index out of the array, storage too short for the field or a structure that is not there are read the old
  runtime's way, with its errors; `VARYING` and unlimited string fields too (NATIVE315, NATIVE316).
  Whole structures of the program (without occurrences, not arrays), in the main program and in procedures, are moved
  by `EVAL` (`=`) and `MOVE`/`MOVEL` (`(P)` included) natively (NATIVE303 to NATIVE306). `EVAL DS1 = DS2` assigns as
  the old runtime does since issue #978 (`copyDataStructure`, as IBM i): the target gets a new copy of the source
  (`DataStructValue.copyAs`), cut or completed with blanks to the size of the target, so that a later change of either
  is not seen in the other. A structure read as a string (`EVAL STRING =
  DS`, `MOVE`/`MOVEL DS` into a string, a field, a number or another structure) gives all the characters of its
  storage, copied in bulk: packed bytes and the length a varying subfield keeps before its data (issue #971) as they
  are. `EVAL DS = string` goes through the old runtime's assign: new storage of the characters, completed with blanks
  (a longer string is cut to the structure since jariko issue 998, as in the old runtime). `MOVE`/`MOVEL` of a string variable or literal, or of a
  structure, into a structure writes its characters over the right or the left of the storage (with `(P)` over blanks
  of the size of the structure; a longer source is cut; a varying string moves its data, not its length, #971) into new
  storage, as the old runtime's `moveString` makes it, with its errors (before issue 998 a source longer than the
  structure but shorter than the longer storage `EVAL DS = string` of a longer string left failed with `(P)`; now the
  structure keeps its length, NATIVE306). The checks of the order
  of procedure calls see as one storage all the structures that may share it in the old runtime: a structure passed to
  a parameter that is a structure and that parameter, a structure that is factor 2 of a `PARM` and the result it is
  moved to (NATIVE483), wherever the program or one of its procedures does it, whether it runs or not. `EVAL DS1 = DS2` and `EVAL DS1 = P()` of a procedure returning a structure (`RETURN DS2`) give a copy
  (issue #978) and share nothing: `Y = F1 + P(1)`, with `F1` a field of `DS1` and P writing a field of `DS2`, runs
  natively (NATIVE307, NATIVE308).
  Structures local to a native procedure (`QUALIFIED`, `LIKEDS` of a structure of the program, `INZ`; not `STATIC`,
  not with occurrences or declared as arrays, no unlimited string field) live in a slot of the frame that holds their
  storage, new at every call with their initial value (a copy without the configuration's builder callback, as the old
  runtime copies the template of its initial values), as the old runtime initializes them (blanks; with `INZ`, or a
  field's own `INZ`, zeros in the numeric fields and in each element of a binary, integer or unsigned array field;
  then the literal `INZ` of each field, a varying array field getting it in each element: `createBlankFor` and
  `initialFieldValue` of the old runtime; a `LIKEDS(X) INZ` structure gets the defaults of its types, not the `INZ` of
  the fields of X, issue #980, fixed in the old runtime), and kept apart while the procedure calls
  itself. Their `DS.FIELD` are read, compared, given to `%CHAR` and assigned by `EVAL` as those of a structure of the
  program (in place for zoned and packed fields), and the whole structure is moved by `EVAL` to and from strings and
  structures of the program, as the old runtime moves them (`EVAL LOC = DS` and `EVAL DS = LOC` copy, #978; a string
  gives new storage). A structure local to a procedure that may hold the storage of one of the program (a parameter
  that is a structure) counts as that one in the checks of the order of calls (NATIVE309).
  A structure of the program passed by reference to a fixed-length string parameter of a procedure called in an
  expression of the main program (DSPERF07) is passed as its characters, cut or completed with blanks to the
  parameter, and gets the value of the parameter back at the end of every call, as `FunctionWrapper` gives it: the
  string coerced to the structure, new storage (a shorter one
  keeps the longer string, as in the old runtime), also when the procedure does not change or name the parameter (a
  string never equals the structure passed). The checks of the order of calls count the structure as data the call
  reaches: a field read before such a call stays on the old runtime (NATIVE310).
  Still with the old runtime: other statements on qualified names,
  structures with occurrences or declared as arrays (the old runtime refuses `EVAL` of a structure with occurrences
  into a string), a number moved into a whole structure, `EVAL` of a whole structure with an operator other than `=`;
  in procedures, a structure
  of their own that is `STATIC`, has occurrences or an `INZ` of its own or a field `INZ` that is not a literal (`CLEAR`
  and `RESET` of one are native: new storage holding the cleared image or the value it gets at every call, NATIVE312;
  `MOVE` and `MOVEL` into one of a string variable or literal or of another structure too, NATIVE386: new storage, as
  for a structure of the program, assigned as the old runtime assigns a structure of the procedure). The fields of a
  structure of their own named without the
  structure (not `QUALIFIED`, and not arrays) are read and assigned by `EVAL` natively, as the old runtime reads and
  assigns a variable of the procedure: read coerced to the field, assigned coerced, refused when the field cannot take
  the value, written as `forType` gives it (NATIVE380; a field of the program of the same name stays the program's).
  `%SUBST` of them as an `EVAL` target is native too (see above); other statements on them (`MOVE`, `Z-ADD`...)
  keep the procedure on the old runtime. In fixed format a qualified
  name in factor 1 or 2, and the result of `MVR`, is a reference to the field, which the old runtime looks for in the
  procedure only: in a procedure, one of a structure of the program fails there (both runtimes), and so do `MULT`
  and `DIV` without factor 1 (which read their result as factor 1).
- **Pointers** (`BASED`, `%ADDR`) and memory (`%ALLOC`).
- **Arrays**, which stay in the old runtime's symbol table: the native runtime reads and writes their elements there
  (numbers and strings, fixed-length or varying, of global arrays, which a procedure writes too; numbers and
  strings, fixed-length or varying, of array fields of data structures, of the program or local to a procedure:
  `LD.ZA(K)`, `%LEN(LV.W(1))`, NATIVE388).
- **Indicators**, which stay in the old runtime's map (the client API reads it): the native runtime reads them in
  conditions, `%CHAR` and on the right of a concatenation (`'A' + *IN21`: "1" or "0" added to the string, as the
  old runtime's `plusValues` adds them; `*ON`, `*OFF` and indicator variables too; on the left the old runtime fails,
  and the statement stays there), and writes them by `SETON`, `SETOFF` and `EVAL`, there.
- **Unlimited strings** (type `0`), which stay in the old runtime's symbol table: an `EVAL` into one is native, the
  statements that read one are not.

### The activation of a program

`ProgramActivation` (see [Calls](#calls)) does not know the old interpreter, but the old interpreter still does for it
what `ActivationRuntime` lists. The native runtime, which starts only at the main body (`NativeRuntime.executeMain`),
needs before the deletion:

- **`*INZSR`** (`runInzsr`): its statements always run on the old statement loop, also when all of them are native in a
  subroutine called by `EXSR`. The coverage counts above do not show it, since they count the main body and the
  procedures;
- **the expressions of the declarations** (`eval`): `INZ` values (the literal ones at the first run only, then they are
  copied), `*PARMS`, and in `RpgProgram.execute` factor 2 of the `*ENTRY PLIST` when the program ends;
- **the assignments of the activation** (`store`, `assign`): the initial value or the parameter into the symbol table,
  subfields included, and an array element as factor 1 of the `*ENTRY PLIST`;
- **the MUTE annotations** of the data definitions (`executeMutes`), as those of the statements (see [Hooks](#hooks));
- **the main body** (`runMain`): the call of `NativeRuntime.executeMain`, the statement loop when it gives false, the
  top-level `GOTO` of that loop. Only the first stays.

The other members (`beforeInitialization`, `afterInitialization`, `memorySliceId`, `memorySliceMgr`,
`releaseFilesAndIndicators`, `clearStatelessIndicators`) are there for the procedures the old runtime runs, which
override them in `FunctionInterpreter`: when every procedure is native, `ProgramActivation` can do the program's part
itself and they go.

Not part of the activation, but what else keeps an `InternalInterpreter` for each program:

- `RpgProgram` creates it and gives it to the host (`onInterpreterCreation`, `getIntepreterCore`, as `InterpreterCore`:
  jardis reads and assigns variables and indicators with it), so something must go on implementing `InterpreterCore`;
- the native runtime takes from it the symbol table, the status (indicators, files, `%FOUND`, `%ERROR`, KLISTs), the
  assignments with their coercions and logs (`assign`, `increment`, `assignedValue`), the file layer (`dbFile`,
  `fillDataFrom`, INFDS), the errors of the statements (`statementError`, `procedureFailure`), the expressions and
  statements it delegates (`eval`, `execute`, `executeUnwrappedAt`), and an interpreter of the procedure for a `CALL`
  in a procedure (`procedureInterpreter`);
- the MUTE runner (`mute/muterunner.kt`) and some tests create one and run a `CompilationUnit` on it, without a
  `RpgProgram`.

### Hooks

The native runtime steps aside whenever something observes each statement: logging, statement callbacks (the
jardis debugger), copy blocks and profiling (kokos). To delete the old runtime, it has to call those hooks itself,
at the same points and with the same data.

### What stays

The client API (`getIndicators()`, `SystemInterface`, `setOnEnterFunction`, …) and the data model (`Value` and its
subclasses, the symbol table, the memory slices) are not part of the deletion: they stay, or are rewritten behind the
same signatures. The contract tests check them.

### Order of the work

1. control flow, indicators, data and strings: small statements, often in loops (done, apart from the leftovers of
   the [Coverage gap](#coverage-gap));
2. data structures, the largest piece (done; its starting point, per performance test: times with the native runtime
   on and off, the statements handed to the old runtime and the items to start with, is
   [native_runtime_perf_baseline.md](native_runtime_perf_baseline.md));
3. dates and times, `DSPLY`, the remaining built-in functions (done, apart from the leftovers of the coverage gap);
4. `CALL` (done but for the forms [Calls](#calls) lists) and `CALLP` (in progress);
5. files, display files and SQL, whose time goes to the database: needed for the deletion, not for speed (files and
   display files done, see [Files](#files); SQL not started);
6. the hooks (not started);
7. then the phases of [Switch-over and rollback](#switch-over-and-rollback).

Before phase 1 of the switch-over, both are in place: the per-program list of programs that stay on the old runtime
(`jariko.nativeRuntime.exclude`), and the CI job that runs the suite with the flag on (`unit-test-native-runtime` in
`.github/workflows/unit-test.yml`, started by hand) next to the one with the flag off.

## Status and next work

**The migration is stopped** (see [Migration stopped](#migration-stopped-2026-12-27)): the list under "Next" is kept
for reference and is not being worked on.

The branch `refactor/native-runtime` was merged into `develop` in December 2026 (753b93178); the work goes on in the
branch `feat/native-calls`, started from there.
Update this section with each change, so that whoever picks up the work starts from here.

**Done**: the prototype; control flow, indicators, numbers, strings and the built-in functions (36 of 39 native, 3 of
them in part); data structures (DSPERF03-07 2.5-5.3 times faster with the native runtime, no data structure statement
handed to the old runtime in any loop); the coverage phase (places handed to the old runtime on the test programs from
3474 to 773); files (`CHAIN`, `READ*`, `SETLL`/`SETGT`, `WRITE`, `UPDATE`, `DELETE`, `OPEN`/`CLOSE`, `READC`,
`UNLOCK`, `FEOD`, `CLEAR` of record formats, `EXFMT`; 4 of 354 file places left, all on purpose); `CALL` iterations 1
(literal name, plain `PARM` variables), 2 (the call module `ProgramCall`, shared by both runtimes), 3 (a name in a
variable, the error indicator, `(E)`, named `PLIST`s), 4 (every form of `PARM`), 5 (in procedures: 1.2 to 1.7 times
faster than before), 6 (read-back of only the changed variables: with 150 variables a call went from 3.4 to 2.0 microseconds, as fast as the old runtime)
and 7 (the activation module `ProgramActivation`, shared by both runtimes);
`%ERROR` of a procedure after `OPEN(E)` and `CLOSE(E)` (NATIVE489), programs that call themselves (NATIVE490), `RESET` in
a program run again (NATIVE494), `SORTA` and whole-array `EVAL` of a qualified `DS.FIELD` (NATIVE495-497), and fields
of data structures passed by reference and `OCCUR` in procedures (NATIVE498-501). Fixed in both runtimes: `STATIC` data
of a procedure passed by reference gets its value back (NATIVE500, STATICREF, verified on IBM i 7.5).

**Before the first change on a new machine**: measure a performance baseline there. Every time in this document
was measured on one Apple M4 Pro; on a slower machine every duration is longer and more `MU* TIMEOUT` tests fail, on
both runtimes (see [Results so far](#results-so-far)). Run the performance suite 3 times with the flag on and 3 with
it off, alternated, on `develop`; record here the machine, the commit, the median times (the data structure tests
apart from the others), the off/on ratio and the list of failing tests. That list becomes the known failures to
compare with: a test is a regression only if it passed in the baseline of the same machine.

**Next**, in this order unless an issue or a measurement says otherwise:

1. The procedures still run by the old runtime (table at the end of the [Coverage gap](#coverage-gap)): first
   P_RxATP and P_RxSPL of £JAX_PC1, which production programs copy, then the procedures that can end without `RETURN`.
2. `*INZSR` run natively (see [The activation of a program](#the-activation-of-a-program)).
3. Embedded SQL (`ExecSqlStmt`, `CsqlTextStmt`, `CsqlEndStmt`) and the rest of the file closing status (data
   structure subfields, dates and timestamps of records, INFDS, file statements of procedures).
4. The hooks: logging, statement callbacks, copy blocks and profiling called by the native runtime itself.
5. The work of [Beyond the test suite](#beyond-the-test-suite): a static scan of real sources, telemetry of the
   statements handed over in production, differential runs. It should then set the order of the rest.
6. The phases of [Switch-over and rollback](#switch-over-and-rollback).

Open decisions:

- A program in which the native runtime holds no variable, and a procedure without a native loop, run all on the old
  runtime to save the synchronization (a speed choice, see `compile` in `NativeRuntime.kt`). Both rules must go
  before the deletion; measure their cost when removing them.
- `DataStructValue.equals` does not compare the content (#1043): fixing it changes every `==` between structures.

## Known differences without an issue

Differences between the old runtime and IBM i found while porting, which the native runtime copies, with no issue
opened yet (IBM i behaviour per the ILE RPG reference, not run on IBM i):

- A record field of type `B`, `I` or `U` of an externally described file gets the text the database gives decoded
  as its storage bytes (`coerce` of a string: "12" into a 2-byte binary field reads 12849); IBM i reads the number.
  NATIVE468-469.
- A `DATE` field of a file cannot be read ("Converting String to DateType"), and a `TIMESTAMP` field is read only in
  the RPG text form. NATIVE468-469.
- `CLEAR` of a record format gives a varying field its full length of blanks; IBM i, as for `CLEAR` of the field
  alone, gives it length 0. NATIVE471.
- Data structures of the `*ENTRY PLIST` of a program share their bytes where IBM i copies them (NATIVE484): factor 1 and
  the result of a `PARM`; and two structures of the caller for which the program gives back the same one (its factor 2).
  Related to #1049, which is about factor 2 of the `PARM` of a `CALL`.

- A `PLIST` of the main program naming a variable that a local of the procedure hides, used by a `CALL` in that
  procedure, passes the local and gives back to the variable. IBM i passes the variable the name means where the
  `PARM` is. NATIVE488.
- A program that calls itself, directly or not, runs on the same symbol table, which LR clears: the outer run fails when
  it reads a variable not assigned again. IBM i does not allow a recursive call of a program. The native runtime does the
  same (NATIVE490, see [Calls](#calls)) but for one case: when the `CALL` is in a native procedure and leaves a variable
  the native runtime holds without a value, the error is reported at that `CALL`, also when the old runtime fails later
  or not at all.

Opened as issues on 2026-12-26, reproduced in jariko, not verified on IBM i and not fixed: an array with fewer elements
into `DS.FIELD` clears the others (#1067, NATIVE495), `RESET` of a `STATIC` variable of a procedure fails (#1068), a
string concatenation into a whole array fails (#1069), `*ALL'x'` into a whole array gives blanks or zeros (#1070,
NATIVE495).

Left without an issue on purpose, because the IBM i result is undefined: `DO *HIVAL` with an index that overflows
(NATIVE341-342), and reading a `*NOPASS` parameter that was not passed (NATIVE355, NATIVE360).
