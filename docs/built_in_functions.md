# Built in functions

_Last refreshed: 2026-12-22_

In this document, we are going to list which **Built in functions** are so far implemented in Jariko.

| Built in function | Support level | Rationale | Example |
| ------ | ------ | ------ | ------ |
| %ABS | Full | Computed on the decimal value, so no precision is lost; negative-scale quotients are handled and tested | - |
| %ADDR | Not implemented | Implements `MockExpression`; always returns null pointer with no actual address resolution | - |
| %ALLOC | Not implemented | Implements `MockExpression`; always returns null pointer with no actual memory allocation | - |
| %CHAR | Full | Delegates to `stringRepresentation(format)` for both numeric and date formatting | - |
| %CHECK | Full | Handles start position and comparator-set scanning; returns first non-match position | - |
| %DEC | Partial | `%DEC(number:digits:decimals)` truncates and raises status 00103 on overflow, but `%DEC(date:format)` accepts only `*ISO` and `*JUL` | `C     EVAL      x = %DEC(d:*EUR)` — format other than `*ISO`/`*JUL` is rejected at parse time |
| %DIFF | Full | All seven duration codes dispatched; dates, timestamps and mixed operands are accepted and tested | - |
| %DIV | Partial | Integer quotient works and is tested, but a zero divisor raises a plain `ArithmeticException` that `MONITOR` cannot catch | `C                   MONITOR`<br>`C                   EVAL      r = %DIV(a:0)`<br>`C                   ON-ERROR  102` — error is not handled by `MONITOR` |
| %EDITC | Partial | Uses the IBM i result precision for expressions, but the optional third parameter (currency or asterisk fill) is parsed and then ignored | `C     EVAL      r = %EDITC(val:'1':*ASTFILL)` — third parameter silently ignored |
| %EDITW | Partial | Uses the IBM i result precision and blanks leading constants, but not all edit-word placeholder types are confirmed covered | `C     EVAL      r = %EDITW(val:'   ,   .  CR')` — complex edit-word placeholder behavior unconfirmed |
| %ELEM | Partial | Handles `ArrayType` and `OccurableDataStructureType`; throws `IllegalStateException` for plain data structures | `D myDS          DS`<br>`C     EVAL      n = %ELEM(myDS)` — plain `DS` throws `IllegalStateException` |
| %EOF | Partial | Named-file variant reads `dbFileMap`; unnamed variant reads `lastDBFile` which may be stale across statements | `C     READ      FILE1`<br>`C     READ      FILE2`<br>`C     %EOF          IFEQ      *ON` — unnamed `%EOF` returns FILE2's stale state |
| %EQUAL | Partial | Named-file variant has `TODO` in `ExpressionEvaluation` | `C     %EQUAL(MYFILE)   IFEQ      *ON` — named-file variant hits `TODO` |
| %ERROR | Partial | Set only by the `(E)` extender of `CALL`, `OPEN` and `CLOSE`; other operations do not set it | `C     KEY           CHAIN(E)  MYFILE`<br>`C                   IF        %ERROR` — `CHAIN(E)` does not set `%ERROR` |
| %FOUND | Partial | Named and unnamed variants work after `CHAIN`, `SETLL`, `SETGT`, but `DELETE` does not set it and `READE`/`READPE` overwrite it | `C     KEY           DELETE    MYFILE`<br>`C                   IF        %FOUND(MYFILE)` — `DELETE` does not set `%FOUND` |
| %INT | Partial | `IntValue` input falls to `throw UnsupportedOperationException`; only `StringValue`, `DecimalValue`, and `UnlimitedStringValue` handled | `D x   S             10I 0 INZ(42)`<br>`C     EVAL      y = %INT(x)` — `IntValue` argument throws `UnsupportedOperationException` |
| %INTH | Full | Handles `StringValue`, `DecimalValue`, and `UnlimitedStringValue` with half-adjustment rounding | - |
| %LEN | Partial | Numeric fields, elements and expressions return their digits, but a numeric expression made only of literals hits `TODO` | `C                   EVAL      n = %LEN(100 + 5)` — literal-only expression hits `TODO` |
| %LOOKUP | Full | Linear search for unsorted arrays; sequenced arrays follow their order and return the first equal element | - |
| %LOOKUPGE | Full | Binary search for first value >= target; requires ASCEND or DESCEND array definition | - |
| %LOOKUPGT | Full | Binary search for first value > target; requires ASCEND or DESCEND array definition | - |
| %LOOKUPLE | Full | Binary search for last value <= target; requires ASCEND or DESCEND array definition | - |
| %LOOKUPLT | Full | Binary search for last value < target; requires ASCEND or DESCEND array definition | - |
| %OPEN | Full | Reads `open` flag from `EnrichedDBFile`; requires non-null file-name argument | - |
| %PARMS | Partial | Returns caller-parameter count; does not validate that it is called only inside a procedure or program | `D n   S             10I 0`<br>`C     EVAL      n = %PARMS` — returns a value at module level without raising the required error |
| %REALLOC | Not implemented | Implements `MockExpression`; delegates to `onMockExpression` callback with no actual memory reallocation | - |
| %REM | Full | Correctly computes integer remainder via `n % m` | - |
| %REPLACE | Full | All three overload forms (no-start, start-only, start+length) correctly implemented | - |
| %SCAN | Full | Optional start and length parameters supported; returns 0 when not found; an empty search string raises status 00100 | - |
| %SIZE | Partial | Only `DataRefExpr` handled; literals, arrays with `*ALL`, and tables throw `UnsupportedOperationException` | `C     EVAL      n = %SIZE('ABC')` — literal argument throws `UnsupportedOperationException` |
| %SQRT | Full | Throws status 00101 for negative input, catchable by `MONITOR`, and is tested | - |
| %SUBST | Full | Works as r-value and l-value (assignable); padding and length semantics match RPG spec | - |
| %SUBARR | Full | Works as r-value and l-value, including scalar and figurative constant assignment to the portion | - |
| %TIMESTAMP | Partial | Non-null non-string value hits `TODO` in `ExpressionEvaluation` | `D n   S             14P 0 INZ(20240101120000)`<br>`C     EVAL      ts = %TIMESTAMP(n)` — non-string value hits `TODO` |
| %TRIM | Partial | Optional `charactersToTrim` parameter is silently ignored in eval; only whitespace is trimmed | `C     EVAL      r = %TRIM(str:'*')` — `'*'` argument silently ignored; only whitespace trimmed |
| %TRIML | Full | Optional `charactersToTrim` correctly strips prefix characters | - |
| %TRIMR | Full | Optional `charactersToTrim` correctly strips suffix characters | - |
| %XLATE | Full | Handles optional start position; builds full character-substitution map | - |
| %XFOOT | Full | Sums all numeric array elements as decimals, also for arrays without decimals; enforces an array argument | - |