      * NATIVE236: EVAL ARR(I) += 'x' into a string array with I out
      * of the array (4 of 3 elements). Run by NativeRuntimeTest.
      * evalPlusIntoStringElementOutOfRange, which expects the same
      * error on both runtimes: the element is read before the text is
      * added, and the read fails.
      *
      * RPG notes: D = declarations (DIM(n) = array of n elements, 5 =
      * a string of 5 characters), C = code; EVAL = assignment, + joins
      * strings; DSPLY = displayed output; SETON LR = end of program.
     DARR              S              5    DIM(3)
     DI                S              5  0 INZ(3)
     C                   EVAL      ARR(I) += 'A'
     C     ARR(3)        DSPLY
     C                   EVAL      I = I + 1
     C                   EVAL      ARR(I) += 'B'
     C     ARR(3)        DSPLY
     C                   SETON                                        LR
