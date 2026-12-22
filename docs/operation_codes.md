# Operation Codes

_Last refreshed: 2026-12-22_

In this document, we are going to list which **Operation Codes** are so far implemented in Jariko.

| Operation Code | Support level | Rationale | Example |
| ------ | ------ | ------ | ------ |
| ADD | Partial | Delegates to `add()` and truncates an overflowing result, but the `(H)` extender is ignored | `D r               S              5  1`<br>`C                   ADD (H)   1.25          r` — gives 1.2 instead of 1.3 |
| ANDGE | Full | Handled via `continuedIndicators` mechanism on any statement | - |
| ANDGT | Full | Handled via `continuedIndicators` mechanism on any statement | - |
| ANDEQ | Full | Handled via `continuedIndicators` mechanism on any statement | - |
| ANDLE | Full | Handled via `continuedIndicators` mechanism on any statement | - |
| ANDLT | Full | Handled via `continuedIndicators` mechanism on any statement | - |
| ANDNE | Full | Handled via `continuedIndicators` mechanism on any statement | - |
| BEGSR | Full | Parse-time subroutine delimiter; no runtime execution needed | - |
| BITOFF | Not implemented | `MockStatement`; execute is a no-op; bit manipulation not actually performed | - |
| BITON | Not implemented | `MockStatement`; execute is a no-op; bit manipulation not actually performed | - |
| CABLE | Full | `CabStmt` computes comparison, sets HI/LO/EQ indicators, and throws `GotoException` when condition is met | - |
| CABEQ | Full | `CabStmt` computes comparison, sets HI/LO/EQ indicators, and throws `GotoException` when condition is met | - |
| CABGE | Full | `CabStmt` computes comparison, sets HI/LO/EQ indicators, and throws `GotoException` when condition is met | - |
| CABGT | Full | `CabStmt` computes comparison, sets HI/LO/EQ indicators, and throws `GotoException` when condition is met | - |
| CABLT | Full | `CabStmt` computes comparison, sets HI/LO/EQ indicators, and throws `GotoException` when condition is met | - |
| CABNE | Full | `CabStmt` computes comparison, sets HI/LO/EQ indicators, and throws `GotoException` when condition is met | - |
| CALL | Partial | `(E)` extender, `%ERROR`, error indicator and parameter passing handled; `*OMIT` parameters not supported | `C     CALL      'MYPGM'`<br>`C     PARM                    *OMIT` — `*OMIT` parameter not supported |
| CALLP | Partial | Calls and by-reference parameters work, but the `(E)` extender does not set `%ERROR` nor trap the failure | `C                   CALLP(E)  myProc()`<br>`C                   IF        %ERROR` — a failing procedure still stops the program |
| CASE | Full | `CaseStmt` dispatches to correct subroutine via full comparison; OTHER subroutine falls to `other?.function` | - |
| CAT | Full | Handles Factor 1 absent (target as source), blanks-in-between, and `(P)` extender | - |
| CHAIN | Full | Delegates to `dbFile.chain(kList)`; sets `%FOUND` per file and the INFDS relative record number | - |
| CHECK | Full | Scans forward from start position; sets `lastFound` and result field for first character mismatch | - |
| CHECKR | Full | Scans backward from start position; sets `lastFound` and result field for first character mismatch | - |
| CLEAR | Full | Data structures, occurrences, varying strings and array elements are cleared as on IBM i and tested | - |
| CLOSE | Partial | Closes DB files, resets their position and supports `(E)`; printer files have no `dbFile` entry | `C     CLOSE     MYRPT` (MYRPT declared as PRINTER) — printer file cannot be closed |
| COMP | Full | Sets HI/LO/EQ indicators based on Factor 1 vs Factor 2 comparison | - |
| DEALLOC | Not implemented | `MockStatement`; execute is a no-op; memory deallocation not actually performed | - |
| DEFINE | Full | `DefineStmt` derives variable type from original name; `DefineDataAreaStmt` is declarative only | - |
| DELETE | Partial | Deletes through `dbFile.delete(record)`, but the Factor 1 search argument is discarded and `%FOUND` is not set | `C     KEY           DELETE    MYFILE` — `KEY` is ignored |
| DIV | Full | Supports optional Factor 1, half-adjust extender, and MVR companion; divide-by-zero raises `ProgramStatusCode` | - |
| DO | Full | Supports index variable, start and end limits; handles ITER and LEAVE exceptions | - |
| DOU | Full | Executes body at least once; `LEAVE` and `ITER` handled and tested | - |
| DOUxx | Full | Old-form do-until with all comparison operators; `LEAVE` and `ITER` handled | - |
| DOW | Full | Executes body while the condition is true; `LEAVE` and `ITER` handled and tested | - |
| DOWxx | Full | Old-form do-while with all comparison operators; `LEAVE` and `ITER` handled | - |
| DSPLY | Partial | Sends output to `systemInterface.display()`; response-input `TODO` not implemented | `C     'Enter Y/N'   DSPLY                   resp` — response-input result field hits `TODO` |
| ELSE | Full | Handled as `ElseClause` inside `IfStmt`; no standalone execute needed | - |
| ELSEIF | Full | Handled as `ElseIfClause` inside `IfStmt`; evaluates condition and executes matching body | - |
| END | Full | Parse-time block terminator; no runtime execution needed | - |
| ENDDO | Full | Parse-time loop terminator; no runtime execution needed | - |
| ENDIF | Full | Parse-time block terminator; no runtime execution needed | - |
| ENDSL | Full | Parse-time SELECT terminator; no runtime execution needed | - |
| ENDSR | Full | Parse-time subroutine terminator; no runtime execution needed | - |
| EVAL | Partial | Assignment operators, whole-array arithmetic, `(H)` and data structure copy work, but `(M)` and `(R)` hit `TODO` on division | `C     EVAL(M)   result = a / b` — `EVAL(M)` extender hits `TODO` in `DivExpr` |
| EVALR | Partial | Only `StringType` and `DataStructureType` targets allowed; throws for numeric or other result fields | `D n   S              5P 0`<br>`C     EVALR     n = *BLANKS` — numeric target field throws |
| EXCEPT | Not implemented | Immediately throws `NotImplementedError`; operation code not implemented | - |
| EXFMT | Full | Builds record from symbol table, calls `onExfmt` callback, and copies response back into data definitions | - |
| EXSR | Full | Full goto-within-subroutine and goto-to-top-level handling; `LeaveSrException` caught correctly | - |
| FEOD | Not implemented | `MockStatement`; execute is a no-op; forced end-of-data not actually performed | - |
| FOR | Full | Supports BY value, DOWNTO direction, ITER and LEAVE exceptions | - |
| GOTO | Partial | Throws `GotoException`; handled at subroutine and top-level loops; GOTO into nested structures may misbehave | `C     GOTO      INNER`<br>`C     IF        *IN01`<br>`C     INNER     TAG`<br>`C     ENDIF` — GOTO into nested IF body may misbehave |
| IF | Full | Handles ELSEIF chains and ELSE clause; condition evaluated before each branch | - |
| IFEQ | Full | Old-form IF variant; handled as `IfStmt` with equality comparison expression | - |
| IFGE | Full | Old-form IF variant; handled as `IfStmt` with greater-or-equal comparison expression | - |
| IFGT | Full | Old-form IF variant; handled as `IfStmt` with greater-than comparison expression | - |
| IFLE | Full | Old-form IF variant; handled as `IfStmt` with less-or-equal comparison expression | - |
| IFLT | Full | Old-form IF variant; handled as `IfStmt` with less-than comparison expression | - |
| IFNE | Full | Old-form IF variant; handled as `IfStmt` with not-equal comparison expression | - |
| IN | Full | Calls `readDataArea` callback and assigns result; error indicator supported for lock failures | - |
| ITER | Full | Throws `IterException`, caught by `DO`, `DOW`, `DOU`, `DOWxx`, `DOUxx` and `FOR` loops | - |
| KFLD | Partial | Fields stored within `KListStmt`; actual key-type coercion delegated to `accessFieldsType` metadata | `C     KL1           KLIST`<br>`C     KFLD                    numKey` (char-keyed file) — key-type coercion via `accessFieldsType` metadata may fail |
| KLIST | Partial | Stores field list in `status.klists`; used by CHAIN/SETLL/SETGT via `toSearchValues()` | `C     KL1           KLIST`<br>`C     KFLD                    keyFld`<br>`C     KL1           CHAIN     MYFILE` — `toSearchValues()` may fail if `accessFieldsType` metadata is incomplete |
| LEAVE | Full | Throws `LeaveException` caught by DO/DOW/DOU loop execute methods | - |
| LEAVESR | Full | Throws `LeaveSrException` caught by `ExecuteSubroutine` execute method | - |
| LOOKUP | Full | Sets HI/LO/EQ following the array sequence; a start index out of range raises status 00121 | - |
| MONITOR | Full | Executes body; catches `InterpreterProgramStatusErrorException`; routes to matching ON-ERROR clause | - |
| MOVE | Partial | Numeric signs, dates and array-to-array moves are tested, but date formats other than `*ISO` and `*JUL` are not supported | `C     *EUR          MOVE      dateFld       charFld` — `*EUR` format not supported |
| MOVEA | Full | Array, field and indicator moves handled, including start element and figurative constants | - |
| MOVEL | Partial | Numeric signs, varying fields and date sources are tested, but a non-date value cannot be moved into a date field | `D d               S               D`<br>`C                   MOVEL     '2024-01-15'  d` — throws `UnsupportedOperationException` |
| MULT | Full | Factor 1 optional, half-adjust supported; high-order digits are truncated on overflow | - |
| MVR | Partial | Execute is a no-op; remainder is stored to target by `DivStmt` during DIV execution | `C     MVR                     rem` — execute is a no-op; valid only immediately after DIV |
| OCCUR | Full | Sets or gets occurrence index of an `OccurableDataStructValue`; error indicator for out-of-range | - |
| OPEN | Partial | Opens DB files and supports `(E)`; printer files only log a warning and return | `C     OPEN      MYRPT` (MYRPT declared as PRINTER) — printer file open only logs a warning |
| OREQ | Full | Handled via `continuedIndicators` mechanism on any statement | - |
| ORGE | Full | Handled via `continuedIndicators` mechanism on any statement | - |
| ORGT | Full | Handled via `continuedIndicators` mechanism on any statement | - |
| ORLE | Full | Handled via `continuedIndicators` mechanism on any statement | - |
| ORLT | Full | Handled via `continuedIndicators` mechanism on any statement | - |
| ORNE | Full | Handled via `continuedIndicators` mechanism on any statement | - |
| OTHER | Full | `SelectOtherClause` body executed directly by `SelectStmt`; `OtherStmt.execute()` has `TODO` but is never reached in normal SELECT context | - |
| OUT | Full | Calls `writeDataArea` callback; error indicator supported for write failures | - |
| PARM | Full | `PlistParam` carries parameter metadata; value copying handled by CALL and program execution | - |
| PLIST | Full | Verifies global symbol table contains each param; param type coercion done at call site | - |
| READ | Full | Delegates to `dbFile.read()`; sets indicators and INFDS record number, leaving `%FOUND` unchanged | - |
| READE | Partial | Reads by key and sets indicators, but also changes `%FOUND`, which IBM i leaves untouched | `C     KEY           CHAIN     FILE1`<br>`C     KEY           READE     FILE2`<br>`C                   IF        %FOUND` — reports the `READE` outcome instead of `CHAIN` |
| READC | Not implemented | `MockStatement`; execute is a no-op; subfile READC not implemented | - |
| READP | Full | Delegates to `dbFile.readPrevious()`; sets indicators and INFDS record number, leaving `%FOUND` unchanged | - |
| READPE | Partial | Reads the previous record by key, but also changes `%FOUND`, which IBM i leaves untouched | `C     KEY           CHAIN     FILE1`<br>`C     KEY           READPE    FILE2`<br>`C                   IF        %FOUND` — reports the `READPE` outcome instead of `CHAIN` |
| RESET | Partial | Restores standalone fields, data structures and subfields, but the `*ALL` operand is not handled | `C     RESET     *ALL` — `*ALL` operand not handled; throws |
| RETURN | Partial | Sets RT indicator and throws `ReturnException`; LR indicator semantics not fully implemented | `C     SETON                                 LR`<br>`C     RETURN` — LR-mode program deinitialization incomplete; subsequent call may not reinitialize |
| SCAN | Full | Finds all occurrences; an empty search string sets the error indicator or raises status 00100 | - |
| SELECT | Full | Evaluates WHEN conditions in order; executes first matching body or OTHER clause | - |
| SETON | Full | Sets specified indicators to `true` via `SetStmt(ValueSet.ON)` | - |
| SETOFF | Full | Sets specified indicators to `false` via `SetStmt(ValueSet.OFF)` | - |
| SETGT | Full | Positions after the key; sets `%FOUND` and the not-found indicator, and accepts `*HIVAL` on unkeyed files | - |
| SETLL | Full | Positions at or before the key; sets `%FOUND`, the not-found and the EQ indicators | - |
| SORTA | Partial | Sorts arrays and data structure array subfields, including binary ones, but the qualified keyed-ds-array form is not supported | `D myDS            DS                  QUALIFIED DIM(5)`<br>`D  keyFld                        5A`<br>`C                   SORTA     myDS(*).keyFld` — keyed-ds-array operand not supported |
| SQL | Partial | Executed through Reload connections (flag `EmbeddedSqlFlag`, otherwise mocked); `WHENEVER`, `DESCRIBE`, multi-row `FETCH` and others are unsupported | `C/EXEC SQL`<br>`C+ FETCH C1 FOR 10 ROWS INTO :arr`<br>`C/END-EXEC` — returns SQLCODE -84 |
| SQRT | Full | No `SqrtStmt` class found; likely converted to EVAL with `%SQRT` during parse; `%SQRT` BIF is fully implemented | - |
| SUB | Partial | Delegates to `sub()` and truncates an overflowing result, but the `(H)` extender is ignored | `D r               S              5  1`<br>`C     2             SUB (H)   1.25          r` — gives 0.7 instead of 0.8 |
| SUBDUR | Partial | Difference between dates and timestamps works, but subtracting a duration from a date is rejected at parse time | `C                   SUBDUR    5:*DAYS       dateFld` — parse error on `*DAYS` |
| SUBST | Full | Handles optional length and start; `(P)` extender replaces entire target string | - |
| TAG | Full | Execute is a no-op; serves as jump target resolved at execution time by GOTO/CAB | - |
| TESTN | Full | Distinguishes numeric, all-blank, leading-blank, and other-non-numeric string values via HI/LO/EQ | - |
| TIME | Partial | Handles `TimeStampType` and 6/12/14-digit `NumberType`; character result field not supported | `D timeStr S              6A`<br>`C     TIME                    timeStr` — character result field not supported |
| UNLOCK | Not implemented | `MockStatement`; execute is a no-op; record unlocking not actually performed | - |
| UPDATE | Full | Builds `Record` from symbol table and delegates to `dbFile.update(record)` | - |
| WHEN | Full | `SelectCase` condition evaluated by `SelectStmt`; no standalone execute needed | - |
| WHENEQ | Full | `SelectCase` variant with equality operator; handled by `SelectStmt` | - |
| WHENGE | Full | `SelectCase` variant with greater-or-equal operator; handled by `SelectStmt` | - |
| WHENGT | Full | `SelectCase` variant with greater-than operator; handled by `SelectStmt` | - |
| WHENLE | Full | `SelectCase` variant with less-or-equal operator; handled by `SelectStmt` | - |
| WHENLT | Full | `SelectCase` variant with less-than operator; handled by `SelectStmt` | - |
| WHENNE | Full | `SelectCase` variant with not-equal operator; handled by `SelectStmt` | - |
| WRITE | Full | Builds `Record` from symbol table and delegates to `dbFile.write(record)` | - |
| XLATE | Full | Handles optional start position; builds full character-substitution map | - |
| XFOOT | Full | Sums array elements as decimals and assigns the result field; HI/LO/EQ indicators set | - |
| Z-ADD | Partial | Delegates to `zadd()` and truncates on overflow, but the `(H)` extender is ignored | `D r               S              5  1`<br>`C                   Z-ADD (H) 1.25          r` — gives 1.2 instead of 1.3 |
| Z-SUB | Partial | Negates the value and truncates on overflow, but the `(H)` extender is ignored | `D r               S              5  1`<br>`C                   Z-SUB (H) 1.25          r` — gives -1.2 instead of -1.3 |