      * NATIVE179: EVAL M *= 10 into a number the old runtime holds (M
      * is named by the statement with %SQRT in the loop, which NativeRun-
      * timeTest.productBeyondTheDigitsOfANumberTheOldRuntimeHolds keeps
      * there) until M has more digits than its type: the same output and
      * the same error with the native runtime as with the old one.
      *
      * RPG notes: see NATIVE168; M: number of 3 digits, 0 decimals.
     DM                S              3  0 INZ(-5)
     DK                S              9  0
     C     1             DO        5             K
     C                   EVAL      M *= 10
     C     M             DSPLY
     C                   EVAL      M = %SQRT(M * M) * -1
     C                   ENDDO
     C                   SETON                                        LR
