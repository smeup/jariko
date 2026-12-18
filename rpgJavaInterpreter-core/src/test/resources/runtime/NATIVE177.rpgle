      * NATIVE177: %CHAR of a sum with an array element whose index is
      * beyond the array: the same error on both runtimes. Run by
      * NativeRuntimeTest.charOfExpressionWithElementOutOfRange.
      *
      * RPG notes: see NATIVE176 (D = declarations, DIM(3) = an array
      * of 3 elements, X(I) = element I; DSPLY = output; SETON LR = end
      * of program). The loop reads P(1) to P(4): P(4) fails.
     DP                S              9P 3 DIM(3)
     DK                S              3  0
     DR                S             80    VARYING
     C                   DO        4             K
     C                   EVAL      R = %CHAR(P(K) + 1.5)
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
