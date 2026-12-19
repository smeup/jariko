      * NATIVE276: MOVE of *ZEROS into an element of a VARYING array
      * with an index out of the array, run by
      * NativeRuntimeTest.figurativeConstantMovedOutOfArray, which
      * expects the same error on both runtimes: the element is read
      * (for its current length) with index 4 of an array of 3.
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; DIM(3) = an array of 3 elements, VA(I) its element
      * I, from 1; VARYING = a string whose length changes; 5 0 = a
      * number of 5 digits), C = code. EVAL = assignment; MOVE =
      * factor 2 written over the right of the result; DSPLY =
      * displayed output; SETON LR = end.
     DVA               S              6    VARYING DIM(3)
     DI                S              5  0
      * I gets 4, held by the native runtime; the MOVE fails
     C                   EVAL      I = 4
     C                   MOVE      *ZEROS        VA(I)
     C     I             DSPLY
     C                   SETON                                        LR
