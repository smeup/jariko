      * NATIVE336: an error in the middle of runs of plain copies (EVAL
      * X = Y between numbers with the same decimals, which the native
      * runtime runs as one statement, CopyRun). Run by NativeRuntimeTest.
      * errorAmongCopyRuns, which expects the same error, at the same line,
      * on both runtimes: S has 3 digits and cannot hold 12345 (the EVAL
      * fails); nothing after it runs.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * 10I 0 = integer, 5 0 = 5 digits without decimals); C = code; DOU
      * cond = loop until cond, tested after each pass; EVAL = assignment;
      * DSPLY = output; SETON LR = end of program.
     D X               S             10I 0
     D A               S             10I 0
     D B               S             10I 0
     D C               S             10I 0
     D E               S             10I 0
     D BIG             S              5  0
     D S               S              3  0
      * A loop of copies: A, B copy X; at the 3rd pass BIG gets 12345 and
      * the EVAL S = BIG between the two runs fails; C and E are not copied
      * then. Expected: 1 and 2 displayed, then the error.
     C                   EVAL      X = 0
     C                   DOU       X = 5
     C                   EVAL      X = X + 1
     C                   EVAL      A = X
     C                   EVAL      B = X
     C                   IF        X = 3
     C                   EVAL      BIG = 12345
     C                   ENDIF
     C                   EVAL      S = BIG
     C                   EVAL      C = A
     C                   EVAL      E = B
     C     E             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
