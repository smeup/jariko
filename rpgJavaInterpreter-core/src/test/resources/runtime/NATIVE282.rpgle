      * NATIVE282: EVAL of *HIVAL into an element of a numeric array
      * field of a data structure with an index out of the array, run
      * by NativeRuntimeTest.figurativeConstantEvaluatedOutOfArray,
      * which expects the same error on both runtimes (index 0 of an
      * array of 3).
      *
      * RPG notes: fixed format, D = declarations (DS = data
      * structure, the lines under it its fields; DIM(3) = an array of
      * 3 elements, DN(I) its element I, from 1; 3 1 = a number of 3
      * digits, 1 of them decimal; S = standalone variable), C = code.
      * EVAL = assignment; DSPLY = displayed output; SETON LR = end.
     DDF               DS
     D  DN                            3  1 DIM(3)
     DI                S              5  0
      * I gets 0, held by the native runtime; the second EVAL fails
     C                   EVAL      I = 0
     C                   EVAL      DN(I) = *HIVAL
     C     I             DSPLY
     C                   SETON                                        LR
