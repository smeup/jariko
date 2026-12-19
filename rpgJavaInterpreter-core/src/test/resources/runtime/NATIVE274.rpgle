      * NATIVE274: MOVE of *ALL'xy' into a number, run by
      * NativeRuntimeTest.figurativeConstantMovedIntoShortNumber, which
      * expects the same error on both runtimes: the old runtime reads
      * the repeated characters as a number too long for N and fails.
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 7 2 = a number of 7 digits, 2 of them decimal), C =
      * code. EVAL = assignment; MOVE = factor 2 written over the right
      * of the result; *ALL'xy' = 'xy' repeated; DSPLY = displayed
      * output; SETON LR = end.
     DN                S              7  2
      * N gets 1 first, so that the native runtime holds it; the MOVE
      * fails
     C                   EVAL      N = 1
     C                   MOVE      *ALL'xy'      N
     C     N             DSPLY
     C                   SETON                                        LR
