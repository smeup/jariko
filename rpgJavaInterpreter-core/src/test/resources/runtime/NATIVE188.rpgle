      * NATIVE188: ADD, SUB, Z-ADD and Z-SUB into and from numbers the old
      * runtime holds, natively. P, N, Q, I and X are named by a statement
      * left to the old runtime in the loop (the one with %SQRT, which
      * NativeRuntimeTest.fixedArithmeticOfNumbersTheOldRuntimeHolds keeps
      * there), so the native runtime keeps no copy of them; V is a number
      * the native runtime holds and F a field of a data structure. As the
      * old runtime does, the result loses the integer digits the target
      * does not have (I has 3: 999 + 4 is 3), then is converted to the
      * type of the target (-2.25 into N, an integer, is -2). The test
      * checks the same output on both runtimes and that no statement is
      * handed to the old runtime but the one with %SQRT (values in the
      * test).
      *
      * RPG notes: see NATIVE168; DS: a data structure, F its field. ADD:
      * result = factor 1 + factor 2 (result + factor 2 when factor 1 is
      * empty); SUB: the same with -; Z-ADD: result = factor 2; Z-SUB:
      * result = -factor 2.
     DP                S              7  2 INZ(3.75)
     DN                S             10I 0 INZ(-2)
     DQ                S              5  3 INZ(-1.5)
     DI                S              3  0 INZ(995)
     DX                S              5  2
     DV                S              9  2
     DK                S              9  0
     DR                S             80    VARYING
     DDS               DS
     D F                              7  2
     C     1             DO        2             K
      * P = P + Q: 3.75 - 1.5 = 2.25, then 2.25 - 0.5 = 1.75
     C                   ADD       Q             P
      * Q = Q - N: -1.5 - (-2) = 0.5, then -0.5 - (-2) = 1.5
     C                   SUB       N             Q
      * N = -P: -2.25 is -2, then -1.75 is -1
     C                   Z-SUB     P             N
      * I = I + 4: 999, then 1003, which loses its 1: 3
     C                   ADD       4             I
      * X = Q: 0.5, then 1.5; Q = 123.456 loses its 1: 23.456 (Q has 2
      * integer digits), then negated: -23.456
     C                   Z-ADD     Q             X
     C                   Z-ADD     123.456       Q
     C                   Z-SUB     Q             Q
      * V (held natively) = P + N: .25, then .75; F (the data structure)
      * = X - I: -998.50, then -1.50
     C     P             ADD       N             V
     C     X             SUB       I             F
     C                   EVAL      R = %CHAR(K) + ':' + %CHAR(P) + ' '
     C                             + %CHAR(N) + ' ' + %CHAR(Q) + ' '
     C                             + %CHAR(I) + ' ' + %CHAR(X) + ' '
     C                             + %CHAR(V) + ' ' + %CHAR(F)
     C     R             DSPLY
      * Q set to -0.5, P to 2.25 (a decimal literal into a number)
     C                   Z-ADD     -0.5          Q
     C                   Z-ADD     2.25          P
      * Left to the old runtime by the test: it names P, N, Q, I and X
     C                   EVAL      I = %SQRT(I*I) + N*0 + Q*0 + P*0 + X*0
     C                   ENDDO
     C                   SETON                                        LR
