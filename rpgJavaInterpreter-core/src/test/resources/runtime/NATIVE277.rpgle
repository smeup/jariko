      * NATIVE277: MOVEL of *BLANKS into an element of a numeric array
      * with an index out of the array, run by
      * NativeRuntimeTest.figurativeConstantMovedOutOfArray, which
      * expects the same error on both runtimes (index 0 of an array
      * of 3).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; DIM(3) = an array of 3 elements, NA(I) its element
      * I, from 1; 5 2 = a number of 5 digits, 2 of them decimal), C =
      * code. EVAL = assignment; MOVEL = factor 2 written over the
      * left of the result; DSPLY = displayed output; SETON LR = end.
     DNA               S              5  2 DIM(3)
     DI                S              5  0
      * I gets 0, held by the native runtime; the MOVEL fails
     C                   EVAL      I = 0
     C                   MOVEL     *BLANKS       NA(I)
     C     I             DSPLY
     C                   SETON                                        LR
