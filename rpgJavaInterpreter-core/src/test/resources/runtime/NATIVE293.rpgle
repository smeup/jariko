      * NATIVE293: %DEC of a string whose integer part does not fit in
      * the digits asked for. Run by NativeRuntimeTest.decOfStringThat
      * DoesNotFit, which expects the same error on both runtimes:
      * status 00103 (issue #963, as on IBM i): '123.45' with 4 digits,
      * 2 of them decimal, leaves 2 digits for its 3 integer digits.
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 10A = a string of 10 characters; 7 2 = a number of 7
      * digits, 2 of them decimal), C = code. EVAL = assignment;
      * DSPLY = displayed output; SETON LR = end of program.
     DS                S             10A
     DTOT              S              7  2
      * '12.34' fits (12.34), '123.45' does not
     C                   EVAL      S = '12.34'
     C                   EVAL      TOT = %DEC(S:4:2)
     C     TOT           DSPLY
     C                   EVAL      S = '123.45'
     C                   EVAL      TOT = %DEC(S:4:2)
     C     TOT           DSPLY
     C                   SETON                                        LR
