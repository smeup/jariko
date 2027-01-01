# Built in functions

_Last refreshed: 2026-12-22_

In this document, we are going to list which **Built in functions** are so far implemented in Jariko.

| Built in function | Support level | Rationale | Example |
| ------ | ------ | ------ | ------ |
| %ABS | Full | Computed on the decimal value, so no precision is lost; negative-scale quotients are handled and tested | - |
| %ADDR | Not implemented | Implements `MockExpression`; always returns null pointer with no actual address resolution | - |
| %ALLOC | Not implemented | Implements `MockExpression`; always returns null pointer with no actual memory allocation | - |
| %BITAND | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %BITNOT | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %BITOR | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %BITXOR | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %CHAR | Partial | Numbers and `*ISO`/`*JUL` dates work, but other date formats, including `*ISO0`, throw at run time | `Dd                S               D   INZ(D'2024-01-15')`<br>`C                   EVAL      MSG=%CHAR(d:*ISO0)` — format not supported |
| %CHECK | Full | Handles start position and comparator-set scanning; returns first non-match position | - |
| %CHECKR | Full | Last position, from start back, whose character is not one of the first argument, 0 if none | `C                   EVAL      n = %CHECKR('0123456789':'12a45')` — gives `3` |
| %DATE | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %DAYS | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %DEC | Partial | `%DEC(date:format)` accepts only `*ISO` and `*JUL`, and a string with a trailing sign is rejected | `C                   EVAL      x=%DEC(' 12.5- ':7:2)` — trailing sign is rejected |
| %DECH | Full | As %DEC on a number or a string, with half-adjust | `C                   EVAL      r = %DECH(2.345:5:2)` — gives `2.35` |
| %DECPOS | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %DIFF | Partial | Day differences are computed through the JVM time zone, so a daylight saving change can shift the result by one | `C                   EVAL      n=%DIFF(d2:d1:*DAYS)` — d1=2024-03-31 and d2=2024-04-01 give 0 in the Europe/Rome time zone, expected 1 |
| %DIV | Supported | Integer quotient; a zero divisor is status 00102, which `MONITOR` catches | `C                   MONITOR`<br>`C                   EVAL      r = %DIV(a:0)`<br>`C                   ON-ERROR  102`<br>`C                   ENDMON` |
| %EDITC | Partial | The currency parameter is parsed and ignored, `*ASTFILL` does not parse and edit codes 5-9 are unsupported | `Dn                S              7  2 INZ(1234.5)`<br>`C                   EVAL      MSG=%EDITC(n:'1':'$')` — currency symbol ignored |
| %EDITFLT | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %EDITW | Partial | The currency symbol is always `$`: another one set with `CURSYM` is not used | - |
| %ELEM | Full | Arrays, data structure arrays, array subfields and multiple occurrence data structures are handled | - |
| %EOF | Partial | Unnamed `%EOF` follows any later file operation, and a successful `SETLL` does not turn it off | `C                   READ      FILE1`<br>`C     KEY           CHAIN     FILE2`<br>`C                   IF        %EOF` — reports the `CHAIN` on `FILE2`, not the `READ` |
| %EQUAL | Partial | The file-name variant hits `TODO`, and the unnamed variant ignores `LOOKUP` | `C                   IF        %EQUAL(MYFILE)` — file-name variant hits `TODO` |
| %ERROR | Partial | Set only by the `(E)` extender of `CALL`, `OPEN` and `CLOSE`; other operations do not set it | `C     KEY           CHAIN(E)  MYFILE`<br>`C                   IF        %ERROR` — `CHAIN(E)` does not set `%ERROR` |
| %FIELDS | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %FLOAT | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %FOUND | Partial | Named and unnamed variants work after `CHAIN`, `SETLL`, `SETGT`, but `DELETE` does not set it and `READE`/`READPE` overwrite it | `C     KEY           DELETE    MYFILE`<br>`C                   IF        %FOUND(MYFILE)` — `DELETE` does not set `%FOUND` |
| %GRAPH | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %HANDLER | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %HOURS | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %INT | Partial | `IntValue` input falls to `throw UnsupportedOperationException`; only `StringValue`, `DecimalValue`, and `UnlimitedStringValue` handled | `D x   S             10I 0 INZ(42)`<br>`C     EVAL      y = %INT(x)` — `IntValue` argument throws `UnsupportedOperationException` |
| %INTH | Partial | Integer and zero-decimal arguments throw, and a string with a trailing sign fails | `Dz                S              5  0 INZ(4)`<br>`Dr                S              5  0`<br>`C                   EVAL      r=%INTH(z)` — integer argument throws |
| %KDS | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %LEN | Partial | A numeric expression of literals only hits `TODO`, and `*MAX` is ignored | `C                   EVAL      n=%LEN(100 + 5)` — literal-only expression hits `TODO` |
| %LOOKUP | Partial | Plain and sequenced arrays work, but a data structure array subfield does not parse | `Dd                DS                  QUALIFIED DIM(3)`<br>`D k                              1A`<br>`Di                S              5  0`<br>`C                   EVAL      i=%LOOKUP('b':d(*).k)` — parse error |
| %LOOKUPGE | Full | Binary search for first value >= target; requires ASCEND or DESCEND array definition | - |
| %LOOKUPGT | Full | Binary search for first value > target; requires ASCEND or DESCEND array definition | - |
| %LOOKUPLE | Full | Binary search for last value <= target; requires ASCEND or DESCEND array definition | - |
| %LOOKUPLT | Full | Binary search for last value < target; requires ASCEND or DESCEND array definition | - |
| %LOWER | Full | As %UPPER, to lower case | `C                   EVAL      r = %LOWER('ABC':2)` — gives `Abc` |
| %MINUTES | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %MONTHS | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %MSECONDS | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %NULLIND | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %OCCUR | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %OPEN | Partial | `USROPN` is ignored, so a file never opened reports on, and a printer file throws | `FMYFILE    IF   E           K DISK    USROPN`<br>`C                   IF        %OPEN(MYFILE)` — true before any `OPEN` |
| %PADDR | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %PARMNUM | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %PARMS | Full | Returns the number of passed parameters in programs and procedures, also with `*NOPASS` | - |
| %REALLOC | Not implemented | Implements `MockExpression`; delegates to `onMockExpression` callback with no actual memory reallocation | - |
| %REM | Supported | Integer remainder; a zero divisor is status 00102, which `MONITOR` catches | `C                   MONITOR`<br>`C                   EVAL      r = %REM(a:0)`<br>`C                   ON-ERROR  102`<br>`C                   ENDMON` |
| %REPLACE | Partial | The result is cut to the source's declared length, and a replacement longer than the source crashes | `Ds                S              8A   INZ('abcdefgh')`<br>`C                   EVAL      MSG='['+%REPLACE('XX':s:3:0)+']'` — gives `abXXcdef`, expected `abXXcdefgh` |
| %SCAN | Full | Optional start and length parameters supported; returns 0 when not found; an empty search string raises status 00100 | - |
| %SCANRPL | Full | Replaces every occurrence inside start and length; the result can be longer than the source | `C                   EVAL      r = %SCANRPL('a':'o':'banana')` — gives `bonono` |
| %SECONDS | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %SHTDN | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %SIZE | Partial | Literals and qualified subfields throw, and an array without `*ALL` returns the size of all elements | `Da                S              7A   DIM(3)`<br>`C                   EVAL      MSG=%CHAR(%SIZE(a))` — gives 21, expected 7 |
| %SQRT | Full | Throws status 00101 for negative input, catchable by `MONITOR`, and is tested | - |
| %STATUS | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %STR | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %SUBARR | Full | Works as r-value and l-value, including scalar and figurative constant assignment to the portion | - |
| %SUBDT | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %SUBST | Partial | Length 0 returns the rest of the string, and an out-of-range length is padded instead of raising status 00100 | `C                   EVAL      MSG='['+%SUBST('abcdef':2:0)+']'` — gives `bcdef`, expected empty |
| %THIS | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %TIME | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %TIMESTAMP | Partial | Numeric and date arguments and `*ISO` hit `TODO`, and an input format such as `*ISO0` is ignored | `Dt                S               Z`<br>`Dn                S             14  0 INZ(20240101120000)`<br>`C                   EVAL      t=%TIMESTAMP(n)` — non-string value hits `TODO` |
| %TLOOKUP | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %TLOOKUPGE | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %TLOOKUPGT | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %TLOOKUPLE | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %TLOOKUPLT | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %TRIM | Full | Removes blanks from both sides, or any of the characters given in the second argument | `C                   EVAL      r = %TRIM('**a*b**':'*')` — gives `a*b` |
| %TRIML | Full | As %TRIM, on the left side only | `C                   EVAL      r = %TRIML('-*abc':'*-')` — gives `abc` |
| %TRIMR | Full | As %TRIM, on the right side only | `C                   EVAL      r = %TRIMR('a*b*':'*')` — gives `a*b` |
| %UCS2 | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %UNS | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %UNSH | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %UPPER | Full | Upper case of the whole string, or of the characters from start, for length | `C                   EVAL      r = %UPPER('abc':2)` — gives `aBC` |
| %XFOOT | Partial | Only a plain array name is accepted, so qualified subfields and `%SUBARR` throw | `Da                S              5  0 DIM(3)`<br>`Dn                S              7  0`<br>`C                   EVAL      n=%XFOOT(%SUBARR(a:1:2))` — throws "only allowed for array expression" |
| %XLATE | Partial | The last character is not translated when it is at the start position, and replacements are chained | `C                   EVAL      MSG='['+%XLATE('ab':'bc':'ab')+']'` — gives `cc`, expected `bc` |
| %XML | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
| %YEARS | Not implemented | Accepted by the grammar, but the AST conversion has no case for it | - |
