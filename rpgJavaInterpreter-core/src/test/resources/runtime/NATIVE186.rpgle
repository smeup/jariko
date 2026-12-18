      * NATIVE186: a DO whose index is a number the old runtime holds,
      * growing beyond its digits. I (3 digits) is named by a statement
      * left to the old runtime in the loop (the one with %SQRT, which
      * NativeRuntimeTest.doIndexOfANumberTheOldRuntimeHoldsBeyondItsDigits
      * keeps there), so the native runtime keeps no copy of it. After the
      * last pass of the DO up to 999, the index grows to 1000, which has 4
      * digits: the test checks that both runtimes fail with the same error
      * (the old runtime adds 1 to the index and refuses to store 1000).
      *
      * RPG notes: see NATIVE168 and NATIVE183.
     DI                S              3  0
     DC                S              9  0
     DK                S              9  0
     DR                S             80    VARYING
     C     1             DO        2             K
      * C counts the passes of I from 997 to 999: fails after the last
     C                   EVAL      C = 0
     C     997           DO        999           I
     C                   EVAL      C += 1
     C                   ENDDO
     C                   EVAL      R = %CHAR(C)
     C     R             DSPLY
      * Left to the old runtime by the test: it names I
     C                   EVAL      I = %SQRT(I * I)
     C                   ENDDO
     C                   SETON                                        LR
