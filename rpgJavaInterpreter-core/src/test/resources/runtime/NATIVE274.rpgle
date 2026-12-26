      * NATIVE274: MOVE of *ALL'xy' into a number, run by
      * NativeRuntimeTest.figurativeConstantMovedIntoShortNumber: each
      * character gives the digit of its EBCDIC code ('x' 7, 'y' 8), as on IBM
      * i (issue #1003).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 7 2 = a number of 7 digits, 2 of them decimal), C =
      * code. EVAL = assignment; MOVE = factor 2 written over the right
      * of the result; *ALL'xy' = 'xy' repeated; DSPLY = displayed
      * output; SETON LR = end.
     DN                S              7  2
     DR                S             20
      * N gets 1 first, so that the native runtime holds it
     C                   EVAL      N = 1
     C                   MOVE      *ALL'xy'      N
     C                   EVAL      R = %CHAR(N)
     C     R             DSPLY
     C                   SETON                                        LR
