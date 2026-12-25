      * NATIVE253: EVAL ND /= Z into a whole numeric array with Z = 0,
      * a division by zero of each element (issue #928). Run by
      * NativeRuntimeTest.arrayDivideAssignByZero, which expects the
      * same error on both runtimes (the old runtime's division raises
      * it).
      *
      * RPG notes: D = declarations (7 2 = a number of 7 digits with 2
      * decimals; DIM(3) = an array of 3 elements, ND(1) its first;
      * INZ = initial value), C = code; EVAL = assignment, EVAL ND /= 2
      * = ND = ND / 2 for each element; DSPLY = displayed output; SETON
      * LR = end of program.
     DND               S              7  2 DIM(3)
     DZ                S              5  2
     C                   EVAL      ND(1) = -4.5
     C                   EVAL      ND /= 2
     C     ND(1)         DSPLY
     C                   EVAL      ND /= Z
     C     ND(1)         DSPLY
     C                   SETON                                        LR
