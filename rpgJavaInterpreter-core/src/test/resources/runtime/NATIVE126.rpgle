      * NATIVE126: XLATE with a start too big for the old runtime, which
      * reads the start as the text of the number parsed as a 32-bit
      * integer: both runtimes must fail with the same error. Run by
      * NativeRuntimeTest.xlateStartTooBig.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 5 = 5 characters, 10 0 = number of 10 digits with 0
      * decimals); C = code. F:T XLATE S:P X = S with each character of F
      * turned into the one of T, from position P, into X. DSPLY = output
      * (not reached); SETON LR = end of program.
     DL                S              5    INZ('abcab')
     DBIG              S             10  0 INZ(3000000000)
     DX                S              5
      * The start (3000000000) does not fit: the error of the parsing.
     C     'ab':'AB'     XLATE     L:BIG         X
     C     X             DSPLY
     C                   SETON                                        LR
