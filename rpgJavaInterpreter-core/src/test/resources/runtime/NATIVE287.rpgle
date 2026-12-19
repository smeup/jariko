      * NATIVE287: %DEC of a blank varying string, with decimals. Run
      * by NativeRuntimeTest.decOfBlankString, which expects the same
      * error on both runtimes: the old runtime reads an empty string,
      * which is not a number (status 00105).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 10A = a string of 10 characters; VARYING = a string
      * as long as its value; 9 2 = a number of 9 digits, 2 of them
      * decimal), C = code. EVAL = assignment; DSPLY = displayed
      * output; SETON LR = end of program.
     DV                S             10A   VARYING
     DTOT              S              9  2
     C                   EVAL      V = '   '
     C                   EVAL      TOT = %DEC(V:9:2)
     C     TOT           DSPLY
     C                   SETON                                        LR
