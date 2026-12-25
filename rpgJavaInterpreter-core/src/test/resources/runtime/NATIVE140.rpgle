      * NATIVE140: %LEN of an element of a string array with an index
      * beyond the array: it fails as in the old runtime. Run by
      * NativeRuntimeTest.elementLengthOutOfRange, which expects the same
      * error on both runtimes.
      *
      * RPG notes: see NATIVE139. The loop reads the elements 1 to 4 of an
      * array of 3: the 4th does not exist.
     DVAR              S              5    DIM(3) VARYING
     DK                S              3  0
     DN                S              5  0
     C                   DO        4             K
     C                   EVAL      N = N + %LEN(VAR(K))
     C                   ENDDO
     C     N             DSPLY
     C                   SETON                                        LR
