      * NATIVE234: EVAL ARR(I) += 1 with I out of the array (5 of 4
      * elements). Run by NativeRuntimeTest.evalOperatorIntoElementOut
      * OfRange, which expects the same error on both runtimes: the
      * element is read before the sum, and the read fails.
      *
      * RPG notes: D = declarations (DIM(n) = array of n elements), C =
      * code; EVAL = assignment; DSPLY = displayed output; SETON LR =
      * end of program.
     DARR              S              7  2 DIM(4)
     DI                S              5  0 INZ(4)
     C                   EVAL      ARR(I) += 1.5
     C     ARR(4)        DSPLY
     C                   EVAL      I = I + 1
     C                   EVAL      ARR(I) += 1
     C     ARR(4)        DSPLY
     C                   SETON                                        LR
