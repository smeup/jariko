      * NATIVE255: EVAL ND = NA / Z into a whole numeric array with
      * Z = 0, a division by zero of each element (issue #928). Run by
      * NativeRuntimeTest.arrayExpressionDivideByZero, which expects
      * the same error on both runtimes (the old runtime's division
      * raises it).
      *
      * RPG notes: D = declarations (7 2 = a number of 7 digits with 2
      * decimals; DIM(3) = an array of 3 elements, ND(1) its first),
      * C = code; EVAL = assignment, EVAL ND = NA * 2 = each element
      * of NA times 2 into ND; DSPLY = displayed output; SETON LR =
      * end of program.
     DNA               S              5  0 DIM(3)
     DND               S              7  2 DIM(3)
     DZ                S              5  2
     C                   EVAL      NA(1) = -9
     C                   EVAL      ND = NA * 2
     C     ND(1)         DSPLY
     C                   EVAL      ND = NA / Z
     C     ND(1)         DSPLY
     C                   SETON                                        LR
