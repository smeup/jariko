      * %SQRT of a negative value, natively: the same error as the old
      * runtime gives, status 00101 as on IBM i (issue #893).
      * Run by NativeRuntimeTest. RPG notes: fixed format, D =
      * declarations (numbers: digits and decimals), C = code. %SQRT =
      * square root; EVAL = assignment; DO = counted loop; SETON LR = end
      * of program.
     DK                S              3  0
     DP                S              7  2
      * The second pass takes the root of -1
     C     1             DO        2             K
     C                   EVAL      P = %SQRT(2 - K * K + 1)
     C                   ENDDO
     C                   SETON                                        LR
