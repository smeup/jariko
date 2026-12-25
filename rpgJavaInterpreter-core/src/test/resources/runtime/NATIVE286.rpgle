      * NATIVE286: %DEC of a string that is not a number, with
      * decimals. Run by NativeRuntimeTest.decOfInvalidString, which
      * expects the same error on both runtimes: status 00105
      * (invalid characters) for '12.5X', after the first DSPLY.
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 10A = a string of 10 characters; 9 2 = a number of 9
      * digits, 2 of them decimal; INZ = initial value), C = code.
      * EVAL = assignment; DSPLY = displayed output; SETON LR = end of
      * program.
     DS                S             10A   INZ('12.5')
     DTOT              S              9  2
      * The first EVAL gives 12.50, the second fails
     C                   EVAL      TOT = %DEC(S:9:2)
     C     TOT           DSPLY
     C                   EVAL      S = '12.5X'
     C                   EVAL      TOT = %DEC(S:9:2)
     C     TOT           DSPLY
     C                   SETON                                        LR
