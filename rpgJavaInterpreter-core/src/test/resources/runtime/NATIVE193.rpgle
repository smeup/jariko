      * NATIVE193: MOVE of a character that gives no digit into a number
      * the old runtime holds. N is named by a statement left to the old
      * runtime in the loop (the one with %SQRT, which NativeRuntimeTest.
      * moveOfLettersIntoANumberTheOldRuntimeHolds keeps there), so the
      * native runtime keeps no copy of it. The first pass moves 'A.'
      * into N, a decimal data error: the test checks that both runtimes
      * fail with the same error.
      *
      * RPG notes: see NATIVE168 and NATIVE192.
     DN                S              7  2 INZ(1)
     DK                S              9  0
     DR                S             80    VARYING
     C     1             DO        2             K
     C                   MOVE      'A.'          N
     C                   EVAL      R = %CHAR(N)
     C     R             DSPLY
      * Left to the old runtime by the test: it names N
     C                   EVAL      N = %SQRT(N * N)
     C                   ENDDO
     C                   SETON                                        LR
