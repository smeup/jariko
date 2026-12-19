      * NATIVE257: EVAL ND /= NA - NA into a whole numeric array, a
      * division of each element by zero (issue #928). Run by
      * NativeRuntimeTest.arrayExpressionDivideAssignByZero, which
      * expects the same error on both runtimes (the old runtime's
      * division raises it).
      *
      * RPG notes: D = declarations (7 2 = a number of 7 digits with 2
      * decimals; DIM(3) = an array of 3 elements, ND(1) its first),
      * C = code; EVAL = assignment, EVAL ND /= v = ND = ND / v,
      * element by element; DSPLY = displayed output; SETON LR = end
      * of program.
     DNA               S              5  0 DIM(3)
     DND               S              7  2 DIM(3)
     C                   EVAL      NA(1) = -9
     C                   EVAL      ND(1) = 4.5
     C                   EVAL      ND -= NA * 2
     C     ND(1)         DSPLY
     C                   EVAL      ND /= NA - NA
     C     ND(1)         DSPLY
     C                   SETON                                        LR
