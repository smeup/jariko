      * NATIVE189: ADD into an integer the old runtime holds, beyond its
      * digits. N (an integer of 3 digits) is named by a statement left to
      * the old runtime in the loop (the one with %SQRT, which
      * NativeRuntimeTest.addIntoAnIntegerTheOldRuntimeHoldsBeyondItsDigits
      * keeps there), so the native runtime keeps no copy of it. ADD does
      * not cut the integer digits of an integer target (as on IBM i): the
      * third pass makes N 120 + 60 = 180, which the old runtime refuses
      * to store; the test checks that both runtimes fail with the same
      * error.
      *
      * RPG notes: see NATIVE168 and NATIVE188; 3I 0: an integer of 3
      * digits (up to 127 and down to -128 here: one byte).
     DN                S              3I 0 INZ(0)
     DK                S              9  0
     DR                S             80    VARYING
     C     1             DO        3             K
     C                   ADD       60            N
     C                   EVAL      R = %CHAR(N)
     C     R             DSPLY
      * Left to the old runtime by the test: it names N
     C                   EVAL      N = %SQRT(N * N)
     C                   ENDDO
     C                   SETON                                        LR
