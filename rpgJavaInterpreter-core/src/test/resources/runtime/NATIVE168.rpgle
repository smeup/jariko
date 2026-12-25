      * NATIVE168: EVAL into numbers the old runtime holds, natively: an
      * increment (X = X + n and X += n, n an integer literal) and a
      * division that is the whole expression. P, I, N, Q and H are named
      * by a statement left to the old runtime in the loop (the one with
      * %SQRT, which NativeRuntimeTest.incrementAndDivisionIntoNumbersThe-
      * OldRuntimeHolds keeps there), so the native runtime keeps no copy
      * of them. The old runtime increments the value without coercing it
      * and divides to the decimals of the target (truncated, or rounded
      * half up with EVAL(H)); the test checks the same output on both
      * runtimes and that no statement is handed to the old runtime but
      * the one with %SQRT (values in the test).
      *
      * RPG notes: fixed format, D = declarations (numbers: digits and
      * decimals; 10I 0: integer; R: varying string), C = code. EVAL =
      * assignment; EVAL(H) = assignment rounded half up; %SQRT = square
      * root; %CHAR = a value as text; + of strings joins them; DO =
      * counted loop; DSPLY = displayed output (what the test checks);
      * SETON LR = end of program.
     DP                S              7  2
     DI                S              9  0
     DN                S             10I 0
     DQ                S              5  3
     DH                S              7  2
     DK                S              9  0
     DR                S             80    VARYING
     C     1             DO        2             K
      * Increments: P by 3 and N by 3 at each pass
     C                   EVAL      P = P + 1
     C                   EVAL      P += 2
     C                   EVAL      N += 3
      * Divisions: 7.5 / 8.1 truncated to 3 decimals (.925), 7 / K
      * truncated to an integer then incremented by 5, 20 / 3 rounded
      * half up to 2 decimals
     C                   EVAL      Q = 7.5 / 8.1
     C                   EVAL      I = 7 / K
     C                   EVAL      I = I + 5
     C                   EVAL(H)   H = 20 / 3
     C                   EVAL      R = %CHAR(P) + ',' + %CHAR(I) + ','
     C                   EVAL      R = R + %CHAR(N) + ',' + %CHAR(Q)
     C                   EVAL      R = R + ',' + %CHAR(H)
     C     R             DSPLY
      * Left to the old runtime by the test: it names P, I, N, Q and H
     C                   EVAL      P = %SQRT(P * P) + I + N + Q + H - I - N
     C                   ENDDO
     C                   SETON                                        LR
