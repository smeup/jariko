      * EVAL of an element of a numeric array out of range, in a loop
      * that runs natively: the same error on both runtimes. Run by
      * NativeRuntimeTest (numericArrayWriteOutOfRange). RPG notes: see
      * NATIVE19. The loop writes N(1) to N(4): the fourth write fails.
     D N               S              5  2 DIM(3)
     D I               S              3  0
     C                   FOR       I = 1 TO 4
     C                   EVAL      N(I) = I * 1.5
     C                   ENDFOR
     C     I             DSPLY
     C                   SETON                                        LR
