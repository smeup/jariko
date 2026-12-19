      * NATIVE170: EVAL Q = 10 / D into a number the old runtime holds (Q
      * is named by the statement with %SQRT in the loop, which NativeRun-
      * timeTest.divisionByZeroIntoANumberTheOldRuntimeHolds keeps there),
      * D counting down to 0: the same output and the same error (division
      * by zero) with the native runtime as with the old one.
      *
      * RPG notes: see NATIVE168; Q: number of 5 digits, 2 decimals.
     DQ                S              5  2
     DD                S              9  0 INZ(2)
     DK                S              9  0
     C     1             DO        3             K
     C                   EVAL      Q = 10 / D
     C     Q             DSPLY
     C                   EVAL      Q = %SQRT(Q * Q)
     C                   EVAL      D = D - 1
     C                   ENDDO
     C                   SETON                                        LR
