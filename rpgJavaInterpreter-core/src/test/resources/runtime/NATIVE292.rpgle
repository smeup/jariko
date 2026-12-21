      * NATIVE292: %DEC of a number whose integer part does not fit in
      * the digits asked for. Run by NativeRuntimeTest.decOfNumberThat
      * DoesNotFit, which expects the same error on both runtimes:
      * status 00103 (issue #963, as on IBM i), at the third pass of
      * the loop (%DEC(30 * 4:3:1) = 120.0 needs 3 integer digits, 2
      * are left by 3 digits with 1 decimal).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 7 2 = a number of 7 digits, 2 of them decimal), C =
      * code. FOR ... ENDFOR = loop; EVAL = assignment; DSPLY =
      * displayed output; SETON LR = end of program.
     DN                S              7  0
     DI                S              5  0
     DTOT              S              7  2
      * 10 * 4 = 40.0 and 20 * 4 = 80.0 fit, 30 * 4 = 120.0 does not
     C                   FOR       I = 1 TO 3
     C                   EVAL      N = I * 10
     C                   EVAL      TOT = %DEC(N * 4:3:1)
     C     TOT           DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
