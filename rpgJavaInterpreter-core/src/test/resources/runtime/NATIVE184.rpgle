      * NATIVE184: an array index that reads a number the old runtime
      * holds, out of the array: N is named by a statement left to the old
      * runtime in the loop (the one with %SQRT, which NativeRuntimeTest.-
      * indexOfANumberTheOldRuntimeHoldsOutOfTheArray keeps there), so the
      * native runtime reads it where the old runtime keeps it. A(N + 2) is
      * A(0), which does not exist: the test checks that both runtimes fail
      * with the same error.
      *
      * RPG notes: see NATIVE168 and NATIVE183.
     DN                S             10I 0 INZ(-2)
     DA                S              5  2 DIM(6)
     DK                S              9  0
     DR                S             80    VARYING
     C     1             DO        2             K
      * Fails: the element 0 of A
     C                   EVAL      R = %CHAR(A(N + 2))
     C     R             DSPLY
      * Left to the old runtime by the test: it names N
     C                   EVAL      N = %SQRT(N * N) + 1
     C                   ENDDO
     C                   SETON                                        LR
