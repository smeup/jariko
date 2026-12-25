      * NATIVE192: MOVE and MOVEL into and from numbers and strings the
      * old runtime holds, natively. N, I, S, T and U are named by a
      * statement left to the old runtime in the loop (the one with
      * %SQRT, which NativeRuntimeTest.moveOfDataTheOldRuntimeHolds keeps
      * there), so the native runtime keeps no copy of them; V and C are
      * held natively and F is a field of a data structure. The moves go
      * from a number with decimals and a negative value, an integer,
      * a literal and a string, into numbers and strings: the test checks
      * the same output on both runtimes and that no statement is handed
      * to the old runtime but the one with %SQRT (values in the test).
      *
      * RPG notes: see NATIVE168 and NATIVE190. MOVE: the digits or
      * characters of factor 2 written over the right end of the result;
      * MOVEL: over its left end; (P): the result cleared first (blanks or
      * zeros).
     DN                S              7  2 INZ(-12.34)
     DI                S              5  0 INZ(98765)
     DS                S             10    INZ('ABCDEFGHIJ')
     DT                S              5    INZ('VWXYZ')
     DU                S              6    INZ('UUUUUU')
     DV                S              9  2
     DC                S              8    INZ('12345678')
     DK                S              9  0
     DR                S             80    VARYING
     DDS               DS
     D F                              5  0
     C     1             DO        2             K
      * I: the right digits of N (a number with decimals, negative)
     C                   MOVE      N             I
      * S: the digits of N on its left
     C                   MOVEL     N             S
      * T cleared, then 'ab' on its right
     C                   MOVE(P)   'ab'          T
      * F (the data structure): the digits of I
     C                   MOVE      I             F
      * V (held natively) decreases by 1012.75 at each pass
     C                   EVAL      V = V - 1012.75
      * N: the left digits of V, then 7 as its last digit
     C                   MOVEL     V             N
     C                   MOVE      7             N
      * U: the right characters of C (held natively), then of S
     C                   MOVE      C             U
     C                   MOVEL     S             U
     C                   EVAL      R = %CHAR(K) + ':' + %CHAR(N) + ' '
     C                             + %CHAR(I) + ' ' + S + ' ' + T + ' '
     C                             + U + ' ' + %CHAR(F)
     C     R             DSPLY
      * Left to the old runtime by the test: it names N, I, S, T and U
     C                   EVAL      I = %SQRT(I*I) + N*0 + %LEN(S)*0
     C                             + %LEN(T)*0 + %LEN(U)*0
     C                   ENDDO
     C                   SETON                                        LR
