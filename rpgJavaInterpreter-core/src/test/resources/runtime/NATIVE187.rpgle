      * NATIVE187: a DO whose index is a number the old runtime holds,
      * from a start it cannot hold. I (3 digits) is named by a statement
      * left to the old runtime in the loop (the one with %SQRT, which
      * NativeRuntimeTest.doIndexOfANumberTheOldRuntimeHoldsFromTooBigAStart
      * keeps there), so the native runtime keeps no copy of it. The start
      * B (1000) has 4 digits: the test checks that both runtimes fail with
      * the same error when it is assigned to I.
      *
      * RPG notes: see NATIVE168 and NATIVE183.
     DI                S              3  0
     DB                S              9  0 INZ(1000)
     DK                S              9  0
     DR                S             80    VARYING
     C     1             DO        2             K
     C                   EVAL      R = ''
      * Fails: 1000 assigned to I
     C     B             DO        2000          I
     C                   EVAL      R = R + 'X'
     C                   ENDDO
     C     R             DSPLY
      * Left to the old runtime by the test: it names I
     C                   EVAL      I = %SQRT(I * I)
     C                   ENDDO
     C                   SETON                                        LR
