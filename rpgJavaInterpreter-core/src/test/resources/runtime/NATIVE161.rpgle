      * NATIVE161: EVAL += of a string array to a numeric array, in a
      * loop: an error on both runtimes (the elements cannot be summed).
      * Run by NativeRuntimeTest.arrayPlusAssignOfStrings, which expects
      * the same error on both runtimes.
      *
      * RPG notes: see NATIVE159 (DIM(n) = array of n elements, EVAL A +=
      * B = each element of A plus the element of B at its position; DO n
      * I ... ENDDO = loop with I from 1 to n). DSPLY = displayed output,
      * never reached; SETON LR = end of program.
     DNA               S              5  0 DIM(3)
     DSA               S              2    DIM(3)
     DI                S              3  0
     C                   DO        3             I
     C                   EVAL      NA += SA
     C                   ENDDO
     C     'END'         DSPLY
     C                   SETON                                        LR
