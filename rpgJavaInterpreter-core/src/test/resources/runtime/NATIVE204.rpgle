      * NATIVE204: EVAL into an element of a string array whose index
      * reads a number the old runtime holds, out of the array: P is
      * named by a statement left to the old runtime in the loop (the
      * one with %SQRT, which NativeRuntimeTest.
      * stringElementEvalWithIndexOfOldNumberOutOfTheArray keeps there),
      * so the native runtime reads it where the old runtime keeps it.
      * At the first pass S(P) is S(2) (P is 2.5); at the second P is
      * 7.5, S(7) does not exist: the test checks that both runtimes
      * fail with the same error.
      *
      * RPG notes: see NATIVE168 and NATIVE183.
     DP                S              5  2 INZ(2.5)
     DS                S              4    DIM(6)
     DK                S              9  0
     C     1             DO        2             K
      * Fails at the second pass: the element 7 of S
     C                   EVAL      S(P) = 'X'
     C     S(2)          DSPLY
      * Left to the old runtime by the test: it names P
     C                   EVAL      P = %SQRT(P * P) + 5
     C                   ENDDO
     C                   SETON                                        LR
