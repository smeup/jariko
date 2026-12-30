      * NATIVE195: MOVE of a character that gives no digit into a number
      * the native runtime holds (no statement is left to the old
      * runtime). The first pass moves 'A.' into N: the test
      * NativeRuntimeTest.moveOfLettersIntoANumberTheNativeRuntimeHolds
      * checks that both runtimes fail with the same error.
      *
      * RPG notes: see NATIVE168 and NATIVE192.
     DN                S              7  2 INZ(1)
     DK                S              9  0
     DR                S             80    VARYING
     C     1             DO        2             K
     C                   MOVE      'A.'          N
     C                   EVAL      R = %CHAR(N)
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
