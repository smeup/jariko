      * EVAL into a number the old runtime holds (named by the statement with
      * %SQRT in the loop, which the test keeps on the old runtime) of a value
      * too large for it: the same error with the native runtime as with the old
      * one. Run by NativeRuntimeTest. RPG notes: fixed format, D = declarations
      * (P: number of 3 digits, 1 decimal; K: number), C = code. %SQRT = square
      * root; EVAL = assignment; DO = counted loop; SETON LR = end of program.
     DP                S              3  1
     DK                S              9  0
     C     1             DO        2             K
     C                   EVAL      P = 50 * K
     C                   EVAL      P = %SQRT(P * P)
     C                   ENDDO
     C                   SETON                                        LR
