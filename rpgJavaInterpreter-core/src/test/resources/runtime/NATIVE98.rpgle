      * EVAL into numbers the old runtime holds, natively: P, I and B are named
      * by a statement left to the old runtime in the loop (the one with %SQRT,
      * which the test keeps there), so the native runtime keeps no copy of
      * them. The value is computed natively and assigned through the old
      * runtime, which coerces it to the target: decimals added or cut, an
      * integer variable assigned a decimal value. Run by NativeRuntimeTest,
      * with the native runtime off and on: the output must be the same. RPG
      * notes: fixed format, D = declarations (numbers: digits and decimals; S:
      * string; R: varying string), C = code. %SQRT = square root; %LEN =
      * length; %CHAR = a value as text; + of strings joins them; EVAL =
      * assignment; DO = counted loop; DSPLY = displayed output (what the test
      * checks); SETON LR = end of program.
     DP                S              7  2
     DI                S              9  0
     DB                S             18  0
     DK                S              9  0
     DS                S             12    INZ('abc')
     DR                S             80    VARYING
     C     1             DO        2             K
     C                   EVAL      P = 2.5
     C                   EVAL      R = %CHAR(P)
     C                   EVAL      P = 3
     C                   EVAL      R = R + ' ' + %CHAR(P)
     C                   EVAL      P = 1.234 * K
     C                   EVAL      R = R + ' ' + %CHAR(P)
     C                   EVAL      I = 1.5 * 2 * K
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C                   EVAL      I = %LEN(S) + K
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C                   EVAL      B = 123456789012345678 - K
     C                   EVAL      R = R + ' ' + %CHAR(B)
     C     R             DSPLY
     C                   EVAL      P = %SQRT(P * P) + I + B - B
     C                   ENDDO
     C                   SETON                                        LR
