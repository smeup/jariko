      * NATIVE194: MOVE and MOVEL into numbers and strings the native
      * runtime holds, of sources it used to leave to the old runtime:
      * a number with decimals (negative), digits in a string, a number
      * the old runtime holds. O is named by a statement left to the old
      * runtime in the loop (the one with %SQRT, which NativeRuntimeTest.
      * moveIntoDataTheNativeRuntimeHolds keeps there), so the native
      * runtime keeps no copy of it; N, I, S, C, P, V and Y are held
      * natively. The test checks the same output on both runtimes and
      * that no statement is handed to the old runtime but the one with
      * %SQRT (values in the test).
      *
      * RPG notes: see NATIVE168 and NATIVE192. MOVE: the digits or
      * characters of factor 2 written over the right end of the result;
      * MOVEL: over its left end; (P): the result cleared first (blanks or
      * zeros). VARYING: a string whose length changes.
     DN                S              7  2 INZ(-12.34)
     DO                S              5  2 INZ(3.21)
     DI                S              5  0 INZ(98765)
     DS                S             10    INZ('ABCDEFGHIJ')
     DC                S              8    INZ('12345678')
     DP                S              6  0 INZ(-1)
     DV                S              9  2 INZ(7777777.77)
     DY                S              6    VARYING INZ('abcd')
     DK                S              9  0
     DR                S             80    VARYING
     C     1             DO        2             K
      * I: the right digits of N (a number with decimals, negative)
     C                   MOVE      N             I
      * S: the digits of N on its left
     C                   MOVEL     N             S
      * P: the right digits of the string C (P was negative at first)
     C                   MOVE      C             P
      * V cleared, then the digits of O (held by the old runtime)
     C                   MOVE(P)   O             V
      * Y (varying): 'XY' on its left
     C                   MOVEL     'XY'          Y
      * C: the digits of O on its right
     C                   MOVE      O             C
      * N decreases by 100.5 at each pass
     C                   EVAL      N = N - 100.5
     C                   EVAL      R = %CHAR(K) + ':' + %CHAR(I) + ' '
     C                             + S + ' ' + %CHAR(P) + ' ' + %CHAR(V)
     C                             + ' ' + Y + ' ' + C
     C     R             DSPLY
      * Left to the old runtime by the test: it names O
     C                   EVAL      O = %SQRT(O*O) + 1
     C                   ENDDO
     C                   SETON                                        LR
