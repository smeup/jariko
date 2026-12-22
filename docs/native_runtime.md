# Native runtime

The native runtime is a new way of running RPG programs in jariko. It is being developed on the branch
`refactor/native-runtime`, behind the feature flag `jariko.features.NativeRuntimeFlag` (off by default). This
document explains why it exists, how it works, how it is kept faithful to the existing interpreter, and what is left
before it can replace it.

In this document, **old runtime** means the existing interpreter (`InternalInterpreter`), as it is on `develop`.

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
3. **Migration behind the flag** (in progress): more statements, built-in functions and data run natively; every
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
    program only, NATIVE417 PW, runs natively all the same);
  - a variable it holds has no value, such as a parameter that was not passed (the old runtime reports
    "Void value for ..." where the program reads it);
  - it is a procedure without a native loop: the cost of setting up the frame would exceed what it saves.
- **A procedure called by one the old runtime runs** (which the native runtime compiles alone, as a program) runs on
  the old runtime too when it names data of the program with the name of data of that caller: there data is found by
  name, so the native procedure would reach the caller's own data, where the old runtime reaches the program's.

## Fidelity rules

The native runtime reproduces what the old runtime does, including behaviours that may look odd. Each one has a test
(see Verification). The main ones:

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
  procedure: coerced, checked and stored in its slot as that assignment does it); `*ZEROS` into a varying string
  gives as many zeros as its current length (the old runtime's `zerosOfLength`, over the value as it reads it: a
  varying field of a data structure keeps its length there, issue #971, fixed in the old runtime).
  Native into string and numeric variables of the program, fields of data structures, `DS.FIELD` and string and
  numeric locals of a procedure, in the main program and in procedures (of data of the program they do not hide);
  into a number the native runtime holds, the value computed once (see above).
  Into an element of an array of the program or an array field of a data structure, the constant (for `*ZEROS` into a
  varying element, `zerosOfLength` of the element, read with its index first) is assigned as the old runtime assigns
  an element; into a whole array, `*BLANKS`, `*HIVAL` and `*LOVAL` are given to every element by the old assignment of
  the constant itself, not element by element.
- `EVAL` of `*BLANKS`, `*ZEROS`, `*HIVAL`, `*LOVAL` and `*ALL'x'` into an element of an array of the program or an
  array field of a data structure is native, in the main program and in procedures: the constant is coerced to the
  element and assigned as the old runtime assigns an element; `*ZEROS` into a varying element fills its whole length
  (`EVAL` has no `zerosOfLength`), and `*BLANKS`, `*LOVAL` (x'00', issue #959, fixed in the old runtime) and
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

## Keeping up with develop

Until the old runtime is deleted, `develop` keeps changing it. How the two stay aligned:

- **What is delegated needs nothing.** A statement the native runtime hands over runs the old code itself: a fix on
  `develop` to `CHAIN`, say, reaches the native runtime with the merge of `develop` into this branch.
- **What is native can drift**, when `develop` changes the behaviour the native code reproduces. Against that:
  1. merge `develop` into the branch often (every week, or after each jariko release), so that each merge is small;
  2. run the whole test suite with `NativeRuntimeFlag` on and off, in the CI as well: the test that comes with a fix
     on `develop` fails on the native runtime when the native code still behaves the old way, and says what to port;
  3. every native piece names, in its comment, the old function it reproduces (for example "as `lookUp` does it"):
     after a merge, the commits of `develop` that touched those functions are the ones to review.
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
| 5 | a subfield of a data structure of the program passed by reference (issue #957, on purpose) | 2 | IBMI957 PL, NATIVE376 PIN |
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
| 9 | `MOVEL` | 4 (7 before NATIVE418-420, 10 before NATIVE415-416, 16 before NATIVE411-414, 31 before NATIVE403-408) | 4 (10, 16, 37, 58) | 147 | elements, unlimited strings, a procedure not native |
| 10 | `MOVE` | 3 (6 before NATIVE411-414, 14 before NATIVE403-408) | 7 (26, 43) | 80 | elements (JCODFISD, PROOF), a procedure not native (NATIVE275) |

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

`CALL` (129 programs, 227 places): all of them, by design. A called program can assign any variable of its caller
through the program stack (kokos does), so a `CALL` writes all the slots to the symbol table before it and reads them
all again after it, which is what the old runtime's statement does once delegated; a native `CALL` would run
`CallStmt.execute` itself (the name, `findProgram`, the `PARM` values read from the symbol table, the program stack,
the call, the values given back, the error indicator and the error events) with nothing to gain until the old
runtime is deleted. By form (a call may have several): a literal name without `PARM` and nothing else (33 programs,
60 places: mostly doped programs), without `PARM` at all (43, 71), a name in a variable (`CALL PGM`: 24, 49), `PARM`
defining their result field (`PARM ... 10`: 23, 42), `PARM` with factor 1 or factor 2 (17, 29), an error indicator
(15, 19), the `(E)` extender (3, 4), and calls in procedures the old runtime runs (4, 4: MUTE15_08, MUTE15_10,
MUTE15_15, and MUTE15_07 in a procedure that does not run natively).

| Kind | Reason | Before (programs, places) | After |
|---|---|---|---|
| `RETURN` | in the main program, without a value | 13, 14 | 0 |
| `RETURN` | of a variable, in a procedure the old runtime runs (number 11, 17; string 8, 9) | 19, 26 | 0 |
| `RETURN` | of an expression in a procedure the old runtime runs (`a+b`, `pN * 2`, literals, `%ABS`, `%SCAN`, a call) | 22, 32 | 22, 32; at the next count (NATIVE409-410) 10, 13: string expressions (MUTE15_03, MU181003, NATIVE344/357/375), calls (NATIVE16/334/371), arrays and structures (IBMI927, NATIVE299/371), numbers the old runtime holds (NATIVE16/247/260) |
| `RETURN` | in a procedure that does not run natively | 21, 27 | 13, 15 (the others were held by a `RETURN` of a variable) |
| `MOVEL` | a whole array: of an array (IBMI880B, MUDRNRAPU00135-140, into an array field MUDRNRAPU00147), of a variable or a literal (EVALARRAY1, IBMI880A, MOVEL, MUDRNRAPU00127) | 12, 14 | 0 |
| `MOVEL` | into `*INxx`, of a variable (MOVEL07, MU101017, MU101019) | 3, 7 | 0 |
| `MOVEL` | dates and timestamps (IBMIDATE3, IBMIDATE6, MU022501) | 3, 17 | 3, 17; 0 since NATIVE411-412 |
| `MOVEL` | into data a statement defines (`MOVEL x Y 8 0`: T10_A60_P09B, MUDRNRAPU00161, MUDRNRAPU00241, JCODFISD, MOVEL02) | 5, 8 | 5, 8; 2, 2 since NATIVE413 (`*OFF` into a string MUDRNRAPU00241, a decimal literal MOVEL02); 0 since NATIVE416 |
| `MOVEL` | into a whole structure (`*LOVAL`, `*HIVAL` IBMI959, a number MUDRNRAPU00110, an unlimited field MUDRNRAPU01102) | 3, 6 | 3, 6; 0 since NATIVE419 |
| `MOVEL` | one each: `*ON`/`*OFF` into a string (MUDRNRAPU00113), an element target (MUDRNRAPU00267) or source (IBMI978C), unlimited strings (MUDRNRAPU01101), in a procedure not native (NATIVE275) | 5, 6 | 5, 6; 4, 4 since NATIVE416 (MUDRNRAPU00113 native) |
| `MOVE` | a whole array: of an array (IBMI880C), of a variable or a literal (IBMI880A, MOVE, MOVEP, MUDRNRAPU00126) | 5, 9 | 0 |
| `MOVE` | into `*INxx`, of a variable (MOVE01, MU101016, MU101018) | 3, 7 | 0 |
| `MOVE` | dates and timestamps (IBMIDATE2, IBMIDATE4, IBMIDATE7) | 3, 16 | 3, 16; 0 since NATIVE411-412 |
| `MOVE` | JCODFISD (data a statement defines, elements into indicators, an array field), PROOF (an element into an element), NATIVE275 (a procedure not native) | 3, 10 | 3, 10; 3, 7 since NATIVE413 (elements, an array field, NATIVE275) |
| `CALLP` | the procedure does not run natively (held by the reasons of the table of procedures: APIPGM5, DOPED_PROC, IBMI957, PERF_PROC_2, PROCEDURE4, PROCEDURE_Q, NATIVE tests on purpose) | 15, 20 | 15, 20 |
| `CALLP` | the call refused, by sub-reason (NATIVE409-410 count): a number that got `*ZEROS` passed by reference (APIPGM3, PROCEDURE1/3/5/6/C/T: 7, 9); a field of a data structure passed by reference or reached, `DS.FIELD`, an array or a structure the procedure reaches (IBMI957, NATIVE347, NATIVE350, NATIVE376: issue #957, on purpose); a string the procedure reaches (NATIVE262, NATIVE376); a number passed to a string parameter by reference (DOPED_PROC2, doped); a procedure with `DEFINE *DTAARA` (DTAREAINPROC) | 14, 41 | 14, 41; at the next count 7, 32 (the `*ZEROS` ones native) |
| `CALLP` | in a procedure that does not run natively | 5, 7 | 5, 7 |
| `DSPLY` | an indicator variable the native runtime holds (BOOLSTRING, COLDFILEFN, MUDRNRAPU00280, PROCEDURE_K, NATIVE25, NATIVE356) | 6, 9 | 0 |
| `DSPLY` | unlimited strings (UNLIMIT_DS, MUDRNRAPU01101), array fields of structures (MUDRNRAPU00249/250), a string of a procedure the old runtime runs (MUDRNRAPU001135/1136), data a statement defines (MUDRNRAPU00273), an expression (FREE_HELLO), an unresolved name (ERROR15) | 9, 17 | 9, 17; 1, 1 since NATIVE418 (ERROR15, on purpose: the old runtime fails there) |
| `DSPLY` | in a procedure that does not run natively | 3, 3 | 3, 3; 0 since NATIVE415 (with the strings of MUDRNRAPU001135/1136: a variable of the program read in a procedure the old runtime runs) |

Ported in NATIVE403-408 (re-counted at 8691b5642 plus these changes, the same way, 3696 tests): `RETURN` outside a
native procedure, as `ReturnStmt.execute` does it (RT on, then the value, and the ReturnException thrown, which ends the
main program or gives its value to the FunctionInterpreter of a procedure the old runtime runs), without a value or of
a variable, read as the old eval reads it: its slot written to the symbol table first, then the value the symbol table
holds, the same instance (`FlushedValue`); `DSPLY` of such variables (an indicator variable the native runtime holds:
the BooleanValue or whatever value its symbol table holds); `MOVE` and `MOVEL` into whole arrays of the program, of an
array (element by element up to the shorter, movelFactorAsArray) or of a string or number variable or literal (into
every element, an array field of a structure excluded: the old runtime reads the target as a ConcreteArrayValue), each
element as `moveString` moves into a scalar, the array assigned again; `MOVE` and `MOVEL` of a variable into
`*INxx`, with the old rules (the text of the value: `0` or `1` as an integer kept as it is, `01` too, a decimal from 0
to 1 giving `0`, `1.00` too, blank giving `0`, anything else an error). Places left to the old runtime without a native
form: 1356 -> 1257 (101 gone; the 2 new are the `CALL` statements of NATIVE403); `RETURN` 66 programs (99 places) -> 33
(45), `MOVEL` 31 (58) -> 16 (37), `MOVE` 14 (43) -> 6 (26), `DSPLY` 18 (29) -> 12 (20).

Ported in NATIVE409-410 (re-counted at 626ab0b3f plus these changes, the same way, 3696 tests; the counting build now
records for each refused `CALLP` the first check of compileCallP it fails): a number that got `*ZEROS` passed by
reference, by `CALLP` and in expressions. The native runtime kept it on the old runtime because the old one held
`*ZEROS` as a ZeroValue, which differs from any value the procedure leaves, so it gave the value back even when
unchanged; since issue #884 was fixed in the old runtime, `*ZEROS` assigned to a number (`Z-ADD`, `EVAL`, `MOVE`, the
`INZ(*ZEROS)` of a variable) is the zero of its type, given back as any other value. A procedure's scalar local with
`INZ(*ZEROS)` is native too (the zero of its type at every call, as initialize gives it). `RETURN` of an expression in
a procedure the old runtime runs (and in the main program): the Value the old eval gives, which FunctionInterpreter
hands to the caller as it is, not coerced: a numeric expression computed on the old values as the old runtime computes
it (compileOldValue: IntValue of IntValues, else a DecimalValue with the scale of BigDecimal, a division with
DECIMAL128), a string literal as a new StringValue, a condition (`*ON`, `*OFF`, comparisons, `NOT`, `AND`, `OR`) as a
BooleanValue; not a call, another string expression, an array or a structure. Places left to the old runtime without
a native form: 1257 (392 programs) -> 1221 (382); `CALLP` 28 programs (68 places) -> 21 (59), `RETURN` 33 (45) -> 19
(23), `EVAL` 132 (330) -> 128 (325) (in the procedures that now run natively).

Ported in NATIVE411-414 (re-counted at 61d4b6e4d plus these changes, the same way, 3706 tests): `MOVE` and `MOVEL` of
dates and timestamps of the program (see [Statements native only in part](#statements-native-only-in-part)), through
the old runtime's own date helpers of movel.kt; `MOVE` and `MOVEL` into numbers and strings a statement of the main
program defines (`MOVEL(P) '4' A60_P9_1`, `MOVEL ... DATE_JUL 8`), which the old runtime keeps in the symbol table of
the program as the others; `RETURN` of a concatenation of strings in a procedure the old runtime runs (a new
StringValue, not varying, as plusValues gives it). Places left to the old runtime without a native form: 1221 (382
programs) -> 1164 (379); 9 of the places gone (4 `CALL` and 2 `EVAL` of a program the counting build does not name,
3 `CALL` of JD_001B and JD_002) were not reached in this run, nothing to do with these changes. `MOVE` 6 programs (26
places) -> 3 (7), `MOVEL` 16 (37) -> 10 (16), `RETURN` 19 (23) -> 14 (18) (the 3 concatenations, and NATIVE344 and
NATIVE375, whose procedures now run natively), `EVAL` 128 (325) -> 127 (322). What is left of `RETURN` (outside the
procedures that do not run natively, 8 programs and places): numbers the old runtime holds in an expression
(NATIVE16, NATIVE247, NATIVE260), calls (NATIVE16, NATIVE334, NATIVE371), a string the old runtime holds in a
concatenation (NATIVE260), arrays and structures (IBMI927, NATIVE299, NATIVE371).

Ported in NATIVE415-416 (re-counted at 1e4d29c16 plus these changes, the same way, 3710 tests): in a procedure the
old runtime runs (compiled alone), numbers and strings of the program read as its FunctionInterpreter reads them,
in the table of the program by their visibility (`RETURN pV + N`, `RETURN C`, `DSPLY` of a string of the program),
and calls of native procedures in a `RETURN` outside native procedures, run before the value as in an `EVAL`; a
recursive call of the procedure compiled alone stays on the old runtime (the native procedure would share its data:
NATIVE415 RF gave 1 for 120). `MOVE` and `MOVEL` of `*ON` and `*OFF` into a string (the old runtime assigns the
BooleanValue: `1` or `0` and blanks) and of a decimal literal into a string or a number. Places left to the old
runtime without a native form: 1164 (379 programs) -> 1165 (378): 13 gone (2 `RETURN`, 5 `DSPLY`, 6 `MOVEL`), 5
new in NATIVE415 on purpose, and the 9 places of the last count not reached then (4 `CALL` and 2 `EVAL` of a
program the counting build does not name, 3 `CALL` of JD_001B and JD_002) reached again. `RETURN` 14 programs (18
places) -> 14 (18: NATIVE247 and NATIVE260 RD gone, NATIVE415 2 new), `DSPLY` 12 (20) -> 7 (15), `MOVEL` 10 (16) ->
7 (10). What is left of `RETURN` outside the procedures that do not run natively: NATIVE16 COUNT (its `EVAL C = C +
1` of a variable of the program, compiled alone, is not native, so nothing of it is), a string of the program in a
concatenation (NATIVE260 SR), arrays and structures (IBMI927, NATIVE299, NATIVE371 PEL), NATIVE415 on purpose. The
recursive `RETURN` of NATIVE16 FACT and NATIVE334 RS count now with the procedures that do not run natively.

Ported in NATIVE417 (re-counted at 90f5760f0 plus these changes, the same way, 3712 tests): in a procedure the old
runtime runs (compiled alone), `EVAL` into a number of the program (`C = C + 1`, `G += pN`, `G = G * 2 - pN`) is
written as its FunctionInterpreter writes it, in the table of the program by the visibility of the data (the old
assign and increment), and a string of the program is read in a concatenation (`RETURN %TRIM(pS) + S`). A native
procedure called from there (PG) writes such a variable the same way, so the call order counts it now: a statement
reading it before a call that writes it stays on the old runtime, which reads it first (`G = G + PG(2)`,
`G += PG(1)`, NATIVE415 `RETURN G + PG(1)`; natively they would give 41, 69 and 34 for 39, 66 and 33), one reading it
after the call is native (`PG(1) + G`). A procedure compiled alone counted as one of the program before when it
declared no data at all (NATIVE16 COUNT: nothing of it was native); one that loops natively over data of the program
only (no slot) runs natively too (NATIVE417 PW). Places left to the old runtime without a native form: 1165 (378
programs) -> 1154 (379, NATIVE417 new): 13 gone (11 `EVAL`: MU181003 A10_PR03, NATIVE16 COUNT, NATIVE243 and
NATIVE245 BUMP, NATIVE247 CNT, NATIVE260 CH, NATIVE334 PG and RS, NATIVE415 PA, PC and PG; 2 `RETURN`: NATIVE16
COUNT, NATIVE260 SR), 2 new in NATIVE417 on purpose. `EVAL` 128 programs (327 places) -> 127 (318), `RETURN` 14 (18)
-> 13 (16). What is left of `RETURN` outside the procedures that do not run natively: arrays and structures
(IBMI927, NATIVE299, NATIVE371 PEL), NATIVE415 PO on purpose.

Ported in NATIVE418-420 (re-counted at 93f3f5913 plus these changes, the same way, 3718 tests): `DSPLY` of data only
the old runtime holds, read as its eval reads it (the old DSPLY joins factor 1 and the response field, each by
rawRender): `DS.FIELD` and fields named without their structure of any type (unlimited strings, whole array fields,
which it shows as a list, `[0, 0]`, of a structure with occurrences too), variables a statement of the main program
defines (`*LIKE DEFINE`), and a concatenation whose type() is not known (`'n=' + %CHAR(N1 * N2)` in free format).
`MOVE` and `MOVEL` into a whole data structure of the program of a number or of an unlimited string (the characters
getStringOfValueBaseOfTarget gives: toDataStructureValue of the type of the source, a zoned number with its sign in
the last digit, `-12` of 5 digits is `0001K`), and of `*BLANKS`, `*HIVAL` and `*LOVAL` (assigned to the structure as
`EVAL` assigns them). In a procedure the old runtime runs (compiled alone), elements of arrays of the program read in
a numeric expression (`RETURN NUM(I) * 2 + NUM(1)`, `RETURN QD.COD(I) * 2`, `RETURN DAE(1)`): read in the table of
the program, as its FunctionInterpreter reads them by the visibility of the data (of the structure for a field). Places
left to the old runtime without a native form: 1154 (379 programs) -> 1124 (374): 23 gone (14 `DSPLY`: UNLIMIT_DS 6,
MUDRNRAPU01101 2, MUDRNRAPU00273 2, FREE_HELLO 2, MUDRNRAPU00249, MUDRNRAPU00250; 6 `MOVEL`: IBMI959 3, MUDRNRAPU00110
2, MUDRNRAPU01102; 3 `RETURN`: IBMI927 GETNUM, NATIVE299 PQ, NATIVE371 PEL), 2 new in NATIVE420 on purpose (the
`RETURN` of PB reading `NUM(3)` before a call that writes it, and `EVAL NUM(3) = 100` of PW, an element of the program
written in a procedure the old runtime runs), and 9 places of the last count not reached in this run, nothing to do
with these changes (4 `CALL` and 2 `EVAL` of a program the counting build does not name, 3 `CALL` of JD_001B and
JD_002). `DSPLY` 7
programs (15 places) -> 1 (1: ERROR15), `MOVEL` 7 (10) -> 4 (4: MUDRNRAPU00267 and IBMI978C elements, MUDRNRAPU01101
an unlimited field into an unlimited field, NATIVE275 in a procedure not native), `RETURN` 13 (16) -> 12 (14). What is
left of `RETURN` outside the procedures that do not run natively: NATIVE371 PMUL (`D * PEL()`, a call of a procedure
the old runtime runs), NATIVE415 PO and NATIVE420 PB on purpose.

The reasons of `CLEAR`, `Z-ADD` and `SETGT`, and of the statements on files, counted the same way (2026-12-23, at
a71bf81b9 with the counting build, which now also records the target and the value of each `CLEAR` and `Z-ADD`
handed whole to the old runtime; the whole unit-test suite, 3718 tests). The counting build now names the programs
the MUTE tests run without a program stack (they were all counted as one program before), so at a71bf81b9 the
places left to the old runtime without a native form are 1144 in 383 programs (1124 in 374 before), `CLEAR` 19
programs (58 places) and `Z-ADD` 13 (27). The columns give programs and places, before and after NATIVE421-423:

| Kind | Reason | Before (programs, places) | After |
|---|---|---|---|
| `CLEAR` | a scalar of the main program only the old runtime holds: named by statements the old runtime runs in a loop or a subroutine (MUTE12_11-14 `RESULT`, MUTE09_04/05, MUTE13_07, JAJAX1 `$XMLVAL`), a timestamp (TIMEST_CLR) | 9, 40 | 0 |
| `CLEAR` | an element of an array (CLEARARRAY1, IBMI892, JAJAX0) or of an array field (CLEARARRAY, IBMI971) | 5, 5 | 0 |
| `CLEAR` | a record format (db/CLEARRECF, db/OPEN, db/OPEN_RENAME: the old runtime blanks each field of the record by its name, fields the native runtime may hold) | 3, 4 | 3, 4 |
| `CLEAR` | X1X2110 (a test artifact, see `EVAL` above), NATIVE261 CD (on purpose) | 2, 3 | 2, 3 |
| `Z-ADD` | with ZAddLegacyFlag (MUDRNRAPU00168-171, MUDRNRAPU00206 with `UDATE`, `UYEAR`, `UMONTH`, `UDAY`): the native runtime left every `Z-ADD` to the old runtime when the flag is on | 5, 8 | 0 |
| `Z-ADD` | into a whole array (MUDRNRAPU00120) or array field (MUDRNRAPU00115, MUDRNRAPU001127) | 3, 6 | 0 |
| `Z-ADD` | into an element (RESULTTARG, T10_A20_P19) | 2, 3 | 0 |
| `Z-ADD` | into a number a `Z-ADD` defines that the old runtime holds (JCODFISD `Z-ADD 1 Y 5 0`) | 1, 2 | 0 |
| `Z-ADD` | into a whole array field of a structure with occurrences (MUDRNRAPU001126, MUDRNRAPU001128) | 2, 6 | 2, 6 |
| `Z-ADD` | an element of an array the old runtime holds into another one (JCODFISD `Z-ADD PA(Y) NU(XC)`) | 1, 2 | 1, 2 |
| `SETGT` | on database files: the db tests (IBMI859 20 places, DESCKEYS1 and DESCKEYS2 6 each, SELOMIT 4, IBMI918, SETGTHIVALUNKEYED, SETGTHIVALUNKEYEDEMPTY 2 each, JOINLF 1) and MUDRNRAPU001102, MUDRNRAPU001103, MUDRNRAPU001120, MUDRNRAPU001139 (1 each), by design (see below) | 12, 47 | 12, 47 |
| `SETGT` | in a procedure that does not run natively (MUDRNRAPU001138) | 1, 1 | 1, 1 |

The statements on files are left to the old runtime by design, as `CALL`: `CHAIN` (25 programs, 40 places), `READ`
(24, 79), `SETLL` (19, 78), `SETGT` (13, 48), `OPEN` (9, 10), `READP` (9, 20), `READE` (8, 11), `CLOSE` (7, 8),
`EXFMT` (4, 4), `WRITE` (4, 6), `READPE` (4, 4): 310 places in 58 programs, 32 of them db tests. Their work is the
old runtime's file layer (the database access the SystemInterface gives, the display files of `EXFMT`), which fills
the fields of the record in the symbol table and sets `%FOUND`, `%EOF`, `%EQUAL` and the indicators; they synchronize
only the data they reach (see [Synchronization](#synchronization-with-the-symbol-table)), and their time goes to the
database, so a native form would gain nothing on speed. A native form would run their own execute (the key, the
access, the record fields, the status) and is needed only to delete the old runtime (see
[Order of the work](#order-of-the-work)).

Ported in NATIVE421-423 (re-counted at a71bf81b9 plus these changes, the same way, 3724 tests): `CLEAR` of an element
of an array (the old runtime's own assignment of *BLANKS to the element, an empty varying string to an element of an
array of varying strings named by itself) and of a scalar of the main program only the old runtime holds (its own
assignment of *BLANKS, or of an empty varying string, in the symbol table; not a structure, an array or a record
format); `Z-ADD`, `ADD`, `SUB` and `Z-SUB` into an element of a numeric array (the value cut to the integer digits of
the element, then assigned as the old runtime assigns an element); `Z-ADD` of a number into a whole numeric array or
array field (the old assign, which gives every element the value) and into a number a `Z-ADD` of the main program
defines that the old runtime holds; `Z-ADD` with ZAddLegacyFlag in the main program, into a number of the program or
one a `Z-ADD` defines, of a literal, a numeric variable, `UDATE`, `UYEAR`, `UMONTH` or `UDAY` (the old zadd's own
function, legacyZAddValue, which cuts the integer and the decimal digits apart as text: the minus sign of -241122
cut to 4 digits is lost, as there); in a procedure the old runtime runs (compiled alone), elements of arrays of the
program as the targets of `EVAL`, `CLEAR`, `Z-ADD`, `ADD`, `SUB` and `Z-SUB`, and read in any numeric expression.
Places left to the old runtime without a native form: 1144 (383 programs) -> 1064 (361): 80 gone (51 `CLEAR`, 19
`Z-ADD`, 7 `EVAL` of elements in procedures the old runtime runs: IBMI957 PX and PY, NATIVE299 PQ, NATIVE347 PGLB,
NATIVE350 PBOTH and PDIR, NATIVE420 PW; 1 `ADD` and 1 `SUB` of T10_A20_P35-38, 1 `Z-SUB` of T10_A20_P40), none new.
The 7 `EVAL` places are procedures the old runtime runs that have no loop: compiled alone they hold nothing natively,
so they still run all on the old runtime. `CLEAR` 19 programs (58 places) -> 5 (7), `Z-ADD` 13 (27) -> 3 (8),
`EVAL` 131 (319) -> 130 (312). By programs the kinds left are now `CALL` (130 programs, 229 places), `EVAL` (130,
312), `CHAIN` (25, 40), `READ` (24, 79), `CALLP` (21, 59), `SETLL` (19, 78), `SETGT` (13, 48), `RETURN` (12, 14),
then `DOWxx` (9, 15), `READP` (9, 20), `OPEN` (9, 10), `ADD` (8, 13), `READE` (8, 11), `CLOSE` (7, 8), `CLEAR` (5,
7), `RESET` (5, 11), `MOVEL` (4, 4), `Z-ADD` (3, 8), `MOVE` (3, 7).

### Statements still handed to the old runtime (21 of 79)

| Group | Statements |
|---|---|
| Calls | `CALL` (a called program can assign any variable of its caller through the program stack, as kokos does: it keeps the full synchronization); `CALLP` is native for RPG procedures, from the main program and from procedures (see below) |
| Files and display files | `CHAIN`, `READ`, `READE`, `READP`, `READPE`, `READC`, `SETLL`, `SETGT`, `WRITE`, `UPDATE`, `DELETE`, `UNLOCK`, `OPEN`, `CLOSE`, `FEOD`, `EXCEPT`, `EXFMT` (those on database files synchronize only the data they reach, see [Synchronization](#synchronization-with-the-symbol-table)) |
| SQL | `EXEC SQL`, and the `/EXEC SQL` text and end lines |

### Built-in functions still handed to the old runtime (3 of 39, and 3 in part)

| Group | Functions |
|---|---|
| Numbers | `%INTH` of an integer variable (refused by the old runtime) |
| Dates and times | `%DEC` of a date or time other than `%TIMESTAMP` or a variable of the main program, or with a format other than `*ISO` and `*JUL` |
| Status | `%EOF`, `%EQUAL`, `%ERROR`, `%FOUND` and `%OPEN` are native in conditions of the main program, where the old evaluator reads the status it keeps; `%FOUND` in procedures too, whose old interpreter shares the flag of its caller |
| Memory | `%ADDR`, `%ALLOC`, `%REALLOC` |

### Statements native only in part

A statement listed as native still goes to the old runtime in the cases its compile function does not handle. The
main ones:

- `LOOKUP`: arrays a procedure declares, array fields of data structures varying or of structures with occurrences,
  a number searched in a string array or a string in a numeric one (a starting index out of the array fails natively
  with status 00121, as in the old runtime);
- `%LOOKUP` and `%LOOKUPxx`: in procedures, of an array the procedure declares; of array fields of data structures
  with occurrences or declared as arrays; of a value other than a string or a number;
- `CLEAR`: data structures with occurrences in procedures, data structures declared as arrays, array fields of
  structures with occurrences or declared as arrays (an array a procedure declares, or an array parameter, is native
  since NATIVE394: *BLANKS, or empty varying strings, coerced to a new array, as `ClearStmt` assigns it), record
  formats, indicators `*INxx`, elements with a call in the index; elements of arrays and scalars of the main program
  only the old runtime holds (dates, timestamps, variables named by statements the old runtime runs in a loop) are
  native since NATIVE421, assigned as `ClearStmt` assigns them;
- `Z-ADD`: into whole array fields of structures with occurrences, into a field or `DS.FIELD` of a non-numeric type,
  of `UDATE` and the like without ZAddLegacyFlag; with ZAddLegacyFlag (native since NATIVE422 in the main program, into
  a number of the program or one a `Z-ADD` defines, of a literal, a numeric variable or `UDATE`, `UYEAR`, `UMONTH`,
  `UDAY`) into fields, elements and `DS.FIELD`, of other expressions and in procedures;
- `EVAL %SUBST(S:start:length) = value` (NATIVE383-385): native into a string variable of the program or of a
  procedure (fixed or varying), a string field of a structure (of the program, `DS.FIELD`, a field of a local
  structure named alone) and an element of an array of strings, with a string value and start and length computed
  natively, without procedure calls in the statement and with `=` only. As the old runtime (InternalInterpreter.assign
  of a SubstExpr): the value, then S, the length and the start; S with its characters from start to start + length
  replaced by the value completed with blanks to the length, but not cut (a longer value is put in whole and the
  assignment of the result cuts S: IBM i cuts the value), without length S up to start followed by the value, then
  assigned to S as `EVAL S = string`; a range outside S (of a varying string, its current length) fails as there;
- `EVAL` into a whole array or into `%SUBARR`: with `**=`; into a numeric array, with `+=`, `-=`, `*=` or `/=` of
  anything but an array, `%SUBARR`, a number computed natively on the old values or a value with array operands
  computed natively as below (`ND -= NA * 2`: these run element by element by the old runtime's own functions, issue
  #928, and are not rounded by `(H)`, as in the old runtime); into another
  array, with an operator other than `=` (or `+=` of an array or `%SUBARR`, which sums them); or a value
  with an array operand other than a sum, difference, product or division of numeric arrays of the program, `%SUBARR`
  of them (as the left operand of a product or a division, the old runtime gives it no array type) and numbers
  computed natively on the old values, without procedure calls (these run element by element by the old runtime's own
  functions, issue #928; a division that is the whole value is computed to the decimals of the target and rounded by
  `(H)`, the rest is cut, as in the old runtime); of an array of a procedure or of a structure with
  occurrences, or of a value other than an array, `%SUBARR`, a figurative constant, or a string or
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
- `%EDITW`: of a number the native runtime does not compute (other than a variable the old runtime holds), of an
  expression the old runtime gives no type (a procedure call), or with an edit word that is
  neither a literal nor a string the native runtime computes;
- `%EDITC`: of a number the native runtime does not compute, of an expression the old runtime gives no type, with an
  edit code that is neither a literal nor a string the native runtime computes, and with the code `Y` (whose digits
  follow the scale of the value the old runtime computes) or a code that is not a literal (it may be `Y`) of anything
  but a variable or an integer literal;
- `%DIFF`: of anything but variables of the main program and `%TIMESTAMP`; `%TIMESTAMP` of anything but a string;
  `EVAL` of a timestamp: of anything but `%TIMESTAMP`;
- `%XFOOT`, `XFOOT`, `SORTA`: (of an array a procedure declares or of an array parameter they are native since
  NATIVE395: the old runtime's `xfoot` and `sortA` on the array the procedure holds; `%CHAR(%XFOOT(A))` gives the
  value `xfoot` gives) `XFOOT` into anything but a numeric variable, or, in the main
  program, a numeric field of a data structure or `DS.FIELD` (assigned as the old runtime assigns them); `XFOOT`,
  `%XFOOT` and `SORTA` in a procedure of an array field of a data structure (in the main program they are native: the
  old runtime's `xfoot` and `sortA` on the array field, which `sortA` sorts in the structure, binary elements by value,
  issue #988);
- `CALLP`: with an error indicator, of a procedure that reaches a string passed or a data structure
  field passed by reference (a number or an indicator it reaches is native: both runtimes read the arguments before
  the call, and a parameter passed by reference comes back only when it changed, over what the procedure wrote to the
  variable), with a numeric parameter passed by reference of a type other than the variable's (a variable that got
  `*ZEROS` is native since NATIVE409: it holds the zero of its type, issue #884), or of a procedure that does not run natively (data structures…). A string variable
  passed by reference (fixed or varying) gets the value back as the old runtime gives it: when the copy differs from
  the value passed (by content), converted to the variable, so a varying variable passed to a fixed-length parameter
  gets the copy back padded to the parameter (or cut to its own length), even when the procedure did not change it.
  The same parameters passed by reference are native in calls in expressions of the main program and of procedures
  (to a local, a parameter or a variable of the program, which the old runtime finds by name in the symbol table of
  the procedure; not to a `CONST` parameter; in a recursive call the value goes to the variable of the running call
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
  does not run natively. A subfield of a data structure passed by reference to a string, number or indicator
  parameter (`P(F)`, `P(DS.F)`, a subfield of a structure with occurrences), by `CALLP` or in an expression, keeps
  the statement (inside a procedure, the procedure) on the old runtime, which gives the copy back into the data
  structure, converted to the subfield, at the occurrence current at the call, only when it differs from the value
  passed: a change the procedure made directly to the subfield is kept otherwise (issue #957). An array subfield
  passed by its name (of a structure without occurrences) is native, see Procedures;
- `SCAN`, `CHECK`, `CHECKR`, `XLATE`, `SUBST`: a start or length that is not an integer the native runtime computes
  (the old runtime reads it as the text of its value parsed as an `Int`, which the native one repeats); at run time,
  a start below 1 or beyond the string and a negative length of `SCAN`, `CHECK`, `CHECKR` and `SUBST` (in a
  procedure, where the length of `SCAN` is a literal, they raise the old error themselves); in a procedure, `SCAN`
  with a length that is not a literal;
- `%DEC`: with digits or decimals that are not literals, or more than 18 decimals; of a number that is an array
  element, a division or a procedure call (its error when the integer part does not fit, status 00103, shows the
  value as the old runtime computes it);
- `%SIZE`: of anything but a variable; `%LEN` of anything but a variable (a string the old runtime holds, a field
  of a data structure, varying or of a structure with occurrences, too since NATIVE399: the length of the characters
  the old runtime reads), an element of a string array, a string expression or a numeric element or expression the native runtime computes on the old values (sums, differences,
  products, negations and `%ABS` of variables, literals and elements: the value computed for its errors, then the
  digits of its result, issue #926): not with a division or a call;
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
- `MOVE` and `MOVEL` of a figurative constant: `*ZEROS` and `*ALL'x'` into a whole array, into an array a
  procedure declares or an array field of a structure with occurrences or declared as an array, into an element
  whose index calls a procedure, into an indicator (`*ON` and `*OFF` into an indicator are native; into a string too,
  NATIVE416: the old runtime assigns the BooleanValue as `EVAL` does, `1` or `0` and blanks; into a number it fails);
  a decimal literal is moved natively into a string or a number (its digits, NATIVE416);
- `EVAL` of a figurative constant into an element: of an array a procedure declares or an array field of a structure
  with occurrences or declared as an array, or whose index calls a procedure;
- `MOVEA`: with a procedure call; in a procedure, into indicators, from indicators, or naming data the procedure
  declares (its parameters included; but an array of its own of fixed-length strings moved into a whole data structure
  of the program is native, as the old moveaDataStructure moves it, NATIVE391), or a field of a data structure of the program when the procedure declares data
  of the name of the field or of its data structure;
- `EVAL` of `*ALL'x'`: into anything but a fixed-length string variable, a string variable of the program the old
  runtime keeps (varying too), a string field of a data structure (`DS.FIELD` too) or an element of a fixed-length
  string array (the value handed to the old runtime's assignment, which repeats the characters to the target);
- `IN`, `OUT`: in procedures, of a name some procedure of the program declares (the old runtime looks the name up
  in the procedure, then in its callers); `SUBDUR` in a procedure of dates the procedure declares, or into anything but a number
  of the program or one of its locals; `TIME` in a procedure into a local other than a number (into a number of a
  length other than 6, 12 or 14 digits it is native, with the error of `timeValue`: NATIVE142); `RESET` in a procedure of a parameter, of `STATIC` data, of a field of a data structure of the program, or
  of a name the procedure declares otherwise than as a local (a field of one of its data structures): the old runtime
  looks the name up in the procedure's data, then among the names of the program's own data (issue #923), and the
  native runtime resets a local or a variable of the program (a data structure included) as it does, to a copy of
  its initial value every time (issue #955, fixed in the old runtime). In a procedure compiled alone (called by one
  on the old runtime), a variable of
  the program stays with the old runtime;
- `DOWxx` and `DOUxx` comparing a string with a number or a string the native runtime does not compute; `MONITOR`
  with profiling annotations; `DO` with a `*LOVAL` limit (the old runtime fails) or whose index, declared in
  the `DO`, the old runtime holds; a `DO` with a `*HIVAL` limit is native: the old runtime reads it as the largest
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
  `DS.FIELD` and array fields of structures with occurrences stay on the old runtime. An array a procedure declares (numbers or strings, without compile-time data or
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
  old runtime, which gives the call no value (`VoidValue`: an `EVAL` of it fails). At the end of a native call, as at the end of an old one, the indicators above 99 (`LR`,
  `RT`, `OF`, `KA`...) are turned off, while `*INZSR` stays counted as run (jariko issue 1009: a program exiting in
  `RT` that calls a procedure does not run its `*INZSR` again at its next call). A program called by `CALL` stays on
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
  native;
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
  `Z-ADD` and `Z-SUB` read such numbers as their operands and assign into them natively (the result cut to the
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
  (a longer string keeps its length, as in the old runtime). `MOVE`/`MOVEL` of a string variable or literal, or of a
  structure, into a structure writes its characters over the right or the left of the storage (with `(P)` over blanks
  of the size of the structure; a longer source is cut; a varying string moves its data, not its length, #971) into new
  storage, as the old runtime's `moveString` makes it, with its errors (a source longer than the structure but shorter
  than a longer storage, which `EVAL DS = string` of a longer string leaves, fails with `(P)`). The checks of the order
  of procedure calls see as one storage all the structures that may share it in the old runtime: a structure passed to
  a parameter that is a structure and that parameter, wherever the program or one of its procedures does it, whether it
  runs or not. `EVAL DS1 = DS2` and `EVAL DS1 = P()` of a procedure returning a structure (`RETURN DS2`) give a copy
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

### Hooks

The native runtime steps aside whenever something observes each statement: logging, statement callbacks (the
jardis debugger), copy blocks and profiling (kokos). To delete the old runtime, it has to call those hooks itself,
at the same points and with the same data.

### What stays

The client API (`getIndicators()`, `SystemInterface`, `setOnEnterFunction`, …) and the data model (`Value` and its
subclasses, the symbol table, the memory slices) are not part of the deletion: they stay, or are rewritten behind the
same signatures. The contract tests check them.

### Order of the work

1. control flow, indicators, data and strings: small statements, often in loops;
2. data structures, the largest piece (its starting point, per performance test: times with the native runtime on
   and off, the statements handed to the old runtime and the items to start with, is
   [native_runtime_perf_baseline.md](native_runtime_perf_baseline.md));
3. dates and times, `DSPLY`, the remaining built-in functions;
4. `CALL` and `CALLP`;
5. files, display files and SQL, whose time goes to the database: needed for the deletion, not for speed;
6. the hooks;
7. then the phases of [Switch-over and rollback](#switch-over-and-rollback).

Before phase 1 of the switch-over, both are in place: the per-program list of programs that stay on the old runtime
(`jariko.nativeRuntime.exclude`), and the CI job that runs the suite with the flag on (`unit-test-native-runtime` in
`.github/workflows/unit-test.yml`) next to the one with the flag off.
