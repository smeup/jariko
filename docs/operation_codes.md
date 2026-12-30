# Operation Codes

_Last refreshed: 2026-12-22_

In this document, we are going to list which **Operation Codes** are so far implemented in Jariko.

| Operation Code | Support level | Rationale | Example |
| ------ | ------ | ------ | ------ |
| ACQ | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| ADD | Partial | `(H)` works, but resulting indicators are not set | `Dr                S              5  1`<br>`C                   ADD       1             r                    505152` — indicators are not set |
| ADDDUR | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| ALLOC | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| ANDEQ | Partial | Works on `IFxx` and `WHENxx`, but is dropped on `DOWxx` and `DOUxx` | `C     i             DOWLT     10`<br>`C     i             ANDLT     3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — ends with 10, expected 3 |
| ANDGE | Partial | Works on `IFxx` and `WHENxx`, but is dropped on `DOWxx` and `DOUxx` | `C     i             DOWLT     10`<br>`C     i             ANDLT     3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — ends with 10, expected 3 |
| ANDGT | Partial | Works on `IFxx` and `WHENxx`, but is dropped on `DOWxx` and `DOUxx` | `C     i             DOWLT     10`<br>`C     i             ANDLT     3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — ends with 10, expected 3 |
| ANDLE | Partial | Works on `IFxx` and `WHENxx`, but is dropped on `DOWxx` and `DOUxx` | `C     i             DOWLT     10`<br>`C     i             ANDLT     3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — ends with 10, expected 3 |
| ANDLT | Partial | Works on `IFxx` and `WHENxx`, but is dropped on `DOWxx` and `DOUxx` | `C     i             DOWLT     10`<br>`C     i             ANDLT     3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — ends with 10, expected 3 |
| ANDNE | Partial | Works on `IFxx` and `WHENxx`, but is dropped on `DOWxx` and `DOUxx` | `C     i             DOWLT     10`<br>`C     i             ANDLT     3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — ends with 10, expected 3 |
| BEGSR | Full | Parse-time subroutine delimiter; no runtime execution needed | - |
| BITOFF | Not implemented | `MockStatement`; execute is a no-op; bit manipulation not actually performed | - |
| BITON | Not implemented | `MockStatement`; execute is a no-op; bit manipulation not actually performed | - |
| CAB | Full | Compares, sets indicators and branches | - |
| CABEQ | Full | `CabStmt` computes comparison, sets HI/LO/EQ indicators, and throws `GotoException` when condition is met | - |
| CABGE | Full | `CabStmt` computes comparison, sets HI/LO/EQ indicators, and throws `GotoException` when condition is met | - |
| CABGT | Full | `CabStmt` computes comparison, sets HI/LO/EQ indicators, and throws `GotoException` when condition is met | - |
| CABLE | Full | `CabStmt` computes comparison, sets HI/LO/EQ indicators, and throws `GotoException` when condition is met | - |
| CABLT | Full | `CabStmt` computes comparison, sets HI/LO/EQ indicators, and throws `GotoException` when condition is met | - |
| CABNE | Full | `CabStmt` computes comparison, sets HI/LO/EQ indicators, and throws `GotoException` when condition is met | - |
| CALL | Partial | `(E)`, the error indicator and parameters work, but the `LR` indicator is ignored and a named `PLIST` fails | `C                   CALL      'SUBB'                                 50` — the LR indicator (75-76) is ignored |
| CALLB | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| CALLP | Partial | Calls and by-reference parameters work, but a conditioning indicator and `(E)` are ignored | `C   10              CALLP     P(x)` — called although `*IN10` is off; `(E)` does not set `%ERROR` |
| CASE | Partial | `CASxx` and `CAS` call the subroutine, but conditioning and resulting indicators are ignored | `C     a             CASEQ     0             sr                       55`<br>`C                   ENDCS` — indicator 55 stays off |
| CAT | Partial | Fixed-length concatenation and `(P)` work, but a `VARYING` result keeps its current length | `Dr                S             10A   VARYING INZ('ab')`<br>`C                   CAT       'cd'          r` — a `VARYING` result stays `ab` |
| CHAIN | Partial | `(E)` and the error indicator are ignored, and a data structure result is not filled | `C     KEY           CHAIN     FILE1         DS` — `DS` stays blank |
| CHECK | Partial | Scans from the start position, but ignores the indicator when there is a result field, `(E)` and array results | `C     'ab'          CHECK     'abXab'       p                        50` — indicator 50 is not set when there is a result field |
| CHECKR | Partial | Without a start position only the first character is checked, and the `CHECK` gaps also apply | `C     'ab'          CHECKR    'abXba'       p` — gives 0, expected 3 |
| CLEAR | Full | Data structures, occurrences, varying strings and array elements are cleared as on IBM i and tested | - |
| CLOSE | Partial | Closes DB files and supports `(E)`, but printer files and `*ALL` fail | `C                   CLOSE     *ALL` — fails |
| COMMIT | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| COMP | Full | Sets HI/LO/EQ indicators based on Factor 1 vs Factor 2 comparison | - |
| DEALLOC | Not implemented | `MockStatement`; execute is a no-op; memory deallocation not actually performed | - |
| DEFINE | Partial | `*LIKE` and `*DTAARA` work, but the `*LIKE` length adjustment is ignored | `C     *LIKE         DEFINE    a             b             + 3`<br>`C                   EVAL      b='12345678'` — b holds `12345`: the `+3` is ignored |
| DELETE | Partial | The search argument is ignored, so the current record is deleted, and `(E)` and `%FOUND` are not handled | `C     'A'           CHAIN     FILE1`<br>`C     'B'           DELETE    FILE1` — deletes record `A` |
| DIV | Partial | `(H)` and `MVR` work, but resulting indicators are ignored, arrays crash and `MONITOR` cannot catch a zero divisor | `C                   MONITOR`<br>`C     1             DIV       z             r`<br>`C                   ON-ERROR`<br>`C                   ENDMON` — divide by zero is not caught |
| DO | Partial | Loop, `ITER` and `LEAVE` work, but the increment on the closing `ENDDO` is ignored | `C     1             DO        10            i`<br>`C                   ADD       1             n`<br>`C                   ENDDO     2` — increment ignored: 10 passes, expected 5 |
| DOU | Full | Executes body at least once; `LEAVE` and `ITER` handled and tested | - |
| DOUxx | Partial | Simple comparisons work, but the following `ANDxx`/`ORxx` lines are dropped | `C     i             DOUGT     10`<br>`C     i             OREQ      3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — `ORxx` is ignored: ends with 11, expected 3 |
| DOW | Full | Executes body while the condition is true; `LEAVE` and `ITER` handled and tested | - |
| DOWxx | Partial | Simple comparisons work, but the following `ANDxx`/`ORxx` lines are dropped | `C     i             DOWLT     10`<br>`C     i             ANDLT     3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — `ANDxx` is ignored: ends with 10, expected 3 |
| DSPLY | Partial | Displays factor 1 and the result field, but never reads a reply into the result field | `Da                S              5A`<br>`C     'Y/N'         DSPLY                   a` — no answer is read into `a` |
| DUMP | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| ELSE | Full | Handled as `ElseClause` inside `IfStmt`; no standalone execute needed | - |
| ELSEIF | Full | Handled as `ElseIfClause` inside `IfStmt`; evaluates condition and executes matching body | - |
| END | Partial | Closes blocks, but an increment in factor 2 of a `DO` loop is ignored | `C     1             DO        10            i`<br>`C                   ADD       1             n`<br>`C                   END       2` — increment ignored: 10 passes, expected 5 |
| ENDCS | Full | Closes a `CASxx` group | - |
| ENDDO | Partial | Closes loops, but an increment in factor 2 of a `DO` loop is ignored | `C     1             DO        10            i`<br>`C                   ADD       1             n`<br>`C                   ENDDO     2` — increment ignored: 10 passes, expected 5 |
| ENDFOR | Full | Closes a `FOR` loop | - |
| ENDIF | Full | Parse-time block terminator; no runtime execution needed | - |
| ENDMON | Full | Closes a `MONITOR` block | - |
| ENDSL | Full | Parse-time SELECT terminator; no runtime execution needed | - |
| ENDSR | Full | Parse-time subroutine terminator; no runtime execution needed | - |
| EVAL | Partial | `(M)` and `(R)` hit `TODO` on division, and `(H)` is ignored for array targets | `C                   EVAL(R)   r=20/3` — `(R)` on a division hits `TODO` |
| EVAL-CORR | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| EVALR | Partial | Right-adjusts fields, but a `%SUBST` target adjusts the whole field and an array target throws | `Ds                S              5A   INZ('.....')`<br>`C                   EVALR     %SUBST(s:1:3)='A'` — gives `    A`, expected `  A..` |
| EXCEPT | Not implemented | Immediately throws `NotImplementedError`; operation code not implemented | - |
| EXFMT | Partial | Field round trip works, but `(E)`, the error indicator and function key indicators are not supported | `C                   EXFMT(E)  FMT` — a failure stops the program |
| EXSR | Full | Full goto-within-subroutine and goto-to-top-level handling; `LeaveSrException` caught correctly | - |
| EXTRCT | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| FEOD | Not implemented | `MockStatement`; execute is a no-op; forced end-of-data not actually performed | - |
| FOR | Partial | `BY`, `DOWNTO`, `ITER` and `LEAVE` work, but a loop without a start value crashes | `Di                S              3  0 INZ(1)`<br>`C                   FOR       i to 3`<br>`C                   ENDFOR` — a missing start value throws |
| FORCE | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| GOTO | Partial | Jumps within the program, subroutines and `IF` blocks work, but branching into a `DO` loop does not loop | `C                   GOTO      INNER`<br>`C     1             DO        3             i`<br>`C     INNER         TAG`<br>`C     'body'        DSPLY`<br>`C                   ENDDO` — branching into a `DO` runs the body once |
| IF | Full | Handles ELSEIF chains and ELSE clause; condition evaluated before each branch | - |
| IFEQ | Full | Old-form IF variant; handled as `IfStmt` with equality comparison expression | - |
| IFGE | Full | Old-form IF variant; handled as `IfStmt` with greater-or-equal comparison expression | - |
| IFGT | Full | Old-form IF variant; handled as `IfStmt` with greater-than comparison expression | - |
| IFLE | Full | Old-form IF variant; handled as `IfStmt` with less-or-equal comparison expression | - |
| IFLT | Full | Old-form IF variant; handled as `IfStmt` with less-than comparison expression | - |
| IFNE | Full | Old-form IF variant; handled as `IfStmt` with not-equal comparison expression | - |
| IN | Partial | `(E)` is ignored, and `*DTAARA` or a data area declared with the `DTAARA` keyword is not found | `C                   IN(E)     DTA` — a failure stops the program |
| ITER | Full | Throws `IterException`, caught by `DO`, `DOW`, `DOU`, `DOWxx`, `DOUxx` and `FOR` loops | - |
| KFLD | Partial | Plain and subfield keys work, but a qualified subfield or an array element is not found | `C                   KFLD                    DSQ.KA` — fails with "Cannot find searchedValued" |
| KLIST | Partial | Keys work, but the list is executable, so using it before its definition has run crashes | `C     KL            CHAIN     FILE1`<br>`C     KL            KLIST`<br>`C                   KFLD                    KA` — `NullPointerException` |
| LEAVE | Full | Throws `LeaveException` caught by DO/DOW/DOU loop execute methods | - |
| LEAVESR | Full | Throws `LeaveSrException` caught by `ExecuteSubroutine` execute method | - |
| LOOKUP | Partial | Array lookup and indicators work, but lookup with tables does not select the second table entry | `C     'b'           LOOKUP    TABA          TABB                     50`<br>`C                   MOVE      TABB          r` — tables are not supported |
| MHHZO | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| MHLZO | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| MLHZO | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| MLLZO | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| MONITOR | Partial | Catches program status errors, but ignores its conditioning indicator and misses errors such as a zero divisor in `DIV` | `C   10              MONITOR`<br>`C     'RAN'         DSPLY`<br>`C                   ENDMON` — the conditioning indicator is ignored |
| MOVE | Partial | Date formats other than `*ISO` and `*JUL` fail, and resulting indicators are ignored | `Dd                S               D   INZ(D'2024-01-15')`<br>`Df                S             10A`<br>`C     *EUR          MOVE      d             f` — `*EUR` is not supported |
| MOVEA | Partial | Character moves work, but a numeric array taken from a start element crashes | `Dm                S              3  0 DIM(3)`<br>`Dn                S              3  0 DIM(3)`<br>`C                   MOVEA     m(2)          n` — numeric start element crashes |
| MOVEL | Partial | A non-date value cannot be moved into a date field, and resulting indicators are ignored | `Dd                S               D`<br>`C                   MOVEL     '2024-01-15'  d` — throws `UnsupportedOperationException` |
| MULT | Partial | `(H)` and overflow truncation work, but resulting indicators are ignored and array operands crash | `Dr                S              5  0`<br>`C     1             MULT      1             r                    505152` — indicators are not set |
| MVR | Partial | Stores the remainder of the previous `DIV`, but ignores its own conditioning and resulting indicators | `C     5             DIV       2             q`<br>`C   10              MVR                     r` — stores 1 although `*IN10` is off |
| NEXT | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| OCCUR | Partial | Sets and reads the occurrence, but `(E)` is rejected and the error indicator is never turned off | `Dd                DS                  OCCURS(3)`<br>`C     5             OCCUR(E)  d` — `(E)` is rejected |
| ON-ERROR | Full | Catches the status codes raised inside `MONITOR` and is tested | - |
| OPEN | Partial | Opens DB files and supports `(E)`, but printer files are only logged and `USROPN` is ignored | `C                   OPEN      MYRPT` — for a `PRINTER` file only a warning is logged |
| OREQ | Partial | Works on `IFxx` and `WHENxx`, but is dropped on `DOWxx` and `DOUxx` | `C     i             DOUGT     10`<br>`C     i             OREQ      3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — ends with 11, expected 3 |
| ORGE | Partial | Works on `IFxx` and `WHENxx`, but is dropped on `DOWxx` and `DOUxx` | `C     i             DOUGT     10`<br>`C     i             OREQ      3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — ends with 11, expected 3 |
| ORGT | Partial | Works on `IFxx` and `WHENxx`, but is dropped on `DOWxx` and `DOUxx` | `C     i             DOUGT     10`<br>`C     i             OREQ      3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — ends with 11, expected 3 |
| ORLE | Partial | Works on `IFxx` and `WHENxx`, but is dropped on `DOWxx` and `DOUxx` | `C     i             DOUGT     10`<br>`C     i             OREQ      3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — ends with 11, expected 3 |
| ORLT | Partial | Works on `IFxx` and `WHENxx`, but is dropped on `DOWxx` and `DOUxx` | `C     i             DOUGT     10`<br>`C     i             OREQ      3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — ends with 11, expected 3 |
| ORNE | Partial | Works on `IFxx` and `WHENxx`, but is dropped on `DOWxx` and `DOUxx` | `C     i             DOUGT     10`<br>`C     i             OREQ      3`<br>`C                   ADD       1             i`<br>`C                   ENDDO` — ends with 11, expected 3 |
| OTHER | Full | `SelectOtherClause` body executed directly by `SelectStmt`; `OtherStmt.execute()` has `TODO` but is never reached in normal SELECT context | - |
| OUT | Partial | Writes the data area, but `(E)` is ignored | `C                   OUT(E)    DTA` — a failure stops the program |
| PARM | Full | `PlistParam` carries parameter metadata; value copying handled by CALL and program execution | - |
| PLIST | Partial | The `*ENTRY` list works, but a named list used by `CALL` fails | `C     pl            PLIST`<br>`C                   PARM                    a`<br>`C                   CALL      'PGM'         pl` — a named `PLIST` fails to parse |
| POST | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| READ | Partial | `(E)` is ignored, and a data structure result is not filled | `C                   READ      FILE1         DS` — `DS` is not filled |
| READC | Not implemented | `MockStatement`; execute is a no-op; subfile READC not implemented | - |
| READE | Partial | `%FOUND` is overwritten, and `(E)` and a data structure result are ignored | `C     KEY           CHAIN     FILE1`<br>`C     KEY           READE     FILE2`<br>`C                   IF        %FOUND` — reports the `READE` outcome |
| READP | Partial | `(E)` is ignored, and a data structure result is not filled | `C                   READP(E)  FILE1` — a failure stops the program |
| READPE | Partial | `%FOUND` is overwritten, and `(E)` and a data structure result are ignored | `C     KEY           CHAIN     FILE1`<br>`C     KEY           READPE    FILE2`<br>`C                   IF        %FOUND` — reports the `READPE` outcome |
| REALLOC | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| REL | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| RESET | Partial | Restores fields, structures and subfields, but `*ALL`, indicators and array elements are rejected | `Da                S              1A`<br>`C                   RESET     *ALL          a` — `*ALL` is rejected |
| RETURN | Full | Returns values and honours `LR`, so the next call initializes the program again | - |
| ROLBK | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| SCAN | Partial | Search and empty-string error work, but a start position past the end crashes despite `(E)` or an indicator | `Dp                S              3  0`<br>`C     'a'           SCAN      'abc':9       p                      50` — start past the end crashes |
| SELECT | Partial | Branches work, but a conditioning indicator on `SELECT` is ignored | `C   10              SELECT`<br>`C     1             WHENEQ    1`<br>`C     'RAN'         DSPLY`<br>`C                   ENDSL` — runs although `*IN10` is off |
| SETGT | Partial | Positions and sets indicators, but `(E)` and the error indicator are ignored | `C     KEY           SETGT(E)  FILE1` — on a closed file the program stops |
| SETLL | Partial | Positions and sets indicators, but `(E)` is ignored and `%EOF(file)` is not reset | `C     KEY           SETLL(E)  FILE1` — on a closed file the program stops |
| SETOFF | Partial | Numbered, `LR` and `RT` indicators work, but `H1`, `U1`, `L1` or `OA` fail to translate | `C                   SETOFF                                       H1` — fails to translate |
| SETON | Partial | Numbered, `LR` and `RT` indicators work, but `H1`, `U1`, `L1` or `OA` fail to translate | `C                   SETON                                        H1` — fails with "Problem translating SETON" |
| SHTDN | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| SORTA | Partial | Sorts arrays and array subfields, but `(D)` is ignored and the `ds(*).subfield` form does not parse | `Da                S              1A   DIM(3)`<br>`C                   MOVEA     'bac'         a`<br>`C                   SORTA(D)  a` — `(D)` is ignored: sorts ascending |
| SQL | Partial | Executed through Reload connections (flag `EmbeddedSqlFlag`, otherwise mocked); `WHENEVER`, `DESCRIBE`, multi-row `FETCH` and others are unsupported | `C/EXEC SQL`<br>`C+ FETCH C1 FOR 10 ROWS INTO :arr`<br>`C/END-EXEC` — returns SQLCODE -84 |
| SQRT | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| SUB | Partial | `(H)` works, but resulting indicators are not set, and array operands crash | `Dr                S              5  1`<br>`C                   SUB       1             r                    505152` — indicators are not set |
| SUBDUR | Partial | Difference between dates and timestamps works, but subtracting a duration from a date is rejected at parse time | `Dd                S               D   INZ(D'2024-01-15')`<br>`C                   SUBDUR    5:*DAYS       d` — parse error on `*DAYS` |
| SUBST | Partial | Length, start and `(P)` work, but `(E)` and the error indicator are ignored | `Dr                S              5A`<br>`C     5             SUBST(E)  'abcd':9      r` — `(E)` does not trap the error |
| TAG | Full | Execute is a no-op; serves as jump target resolved at execution time by GOTO/CAB | - |
| TEST | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| TESTB | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| TESTN | Partial | Sets the indicators, but wrongly for values such as `' abc'` or `'-12'` | `Da                S              4A   INZ(' abc')`<br>`C                   TESTN                   a                    505152` — sets the LO indicator for `' abc'`, expected none |
| TESTZ | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| TIME | Partial | Timestamp and zoned or untyped numeric results work, but packed 6-digit and date results throw | `Da                S              6P 0`<br>`C                   TIME                    a` — a packed 6-digit field throws |
| UNLOCK | Not implemented | `MockStatement`; execute is a no-op; record unlocking not actually performed | - |
| UPDATE | Partial | `(E)` is ignored, and a data structure result is ignored, so the file fields are written instead | `C                   UPDATE    FILE1         DS` — the content of `DS` is not stored |
| WHEN | Full | `SelectCase` condition evaluated by `SelectStmt`; no standalone execute needed | - |
| WHENEQ | Full | `SelectCase` variant with equality operator; handled by `SelectStmt` | - |
| WHENGE | Full | `SelectCase` variant with greater-or-equal operator; handled by `SelectStmt` | - |
| WHENGT | Full | `SelectCase` variant with greater-than operator; handled by `SelectStmt` | - |
| WHENLE | Full | `SelectCase` variant with less-or-equal operator; handled by `SelectStmt` | - |
| WHENLT | Full | `SelectCase` variant with less-than operator; handled by `SelectStmt` | - |
| WHENNE | Full | `SelectCase` variant with not-equal operator; handled by `SelectStmt` | - |
| WRITE | Partial | `(E)` is ignored, and a data structure result is ignored, so the file fields are written instead | `C                   WRITE     FILE1         DS` — the content of `DS` is not stored |
| XFOOT | Partial | Sums the array, but `(H)` is ignored and overflow raises an error | `Da                S              3  2 DIM(3) INZ(1.25)`<br>`Dr                S              5  1`<br>`C                   XFOOT(H)  a             r` — gives 3.7, expected 3.8 |
| XLATE | Partial | Replacements are applied one after another, and without `(P)` the rest of the result is not kept | `C     'ab':'ba'     XLATE     'abab'        r` — gives `aaaa`, expected `baba` |
| XML-INTO | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| XML-SAX | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| Z-ADD | Partial | `(H)` works, but resulting indicators are not set | `Dr                S              5  1`<br>`C                   Z-ADD     1             r                    505152` — indicators are not set |
| Z-SUB | Partial | `(H)` works, but resulting indicators are not set, and an array in factor 2 crashes | `Dr                S              5  1`<br>`C                   Z-SUB     1             r                    505152` — indicators are not set |
