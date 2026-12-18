      * NATIVE169: EVAL P = P + 1 into a number the old runtime holds (P
      * is named by the statement with %SQRT in the loop, which NativeRun-
      * timeTest.incrementBeyondTheDigitsOfANumberTheOldRuntimeHolds keeps
      * there) until P has more digits than its type: the same output and
      * the same error with the native runtime as with the old one.
      *
      * RPG notes: see NATIVE168; P: number of 3 digits, 1 decimal.
     DP                S              3  1 INZ(97.5)
     DK                S              9  0
     C     1             DO        5             K
     C                   EVAL      P = P + 1
     C     P             DSPLY
     C                   EVAL      P = %SQRT(P * P)
     C                   ENDDO
     C                   SETON                                        LR
