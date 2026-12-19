      * NATIVE220: LOOKUP from an index beyond the end of the array, in a
      * loop: it fails at the second pass with status 00121 (index not
      * valid), as on IBM i. Run by NativeRuntimeTest.lookupBeyondLastElement,
      * which expects the same error on both runtimes.
      *
      * RPG notes: see NATIVE36 (V LOOKUP ARR(I) = search of V in ARR from
      * element I, 22 = the indicator set when found; DIM(n) = array of n
      * elements; DO n K ... ENDDO = loop with K from 1 to n; EVAL =
      * assignment; DSPLY = displayed output; SETON LR = end of program).
     DARR              S              1    DIM(4)
     DI                S              3  0
     DK                S              3  0
      * Searches A from the index 3 + K: from 4 (I = 1), then from 5
     C                   EVAL      ARR(1) = 'A'
     C                   DO        2             K
     C                   EVAL      I = 3 + K
     C     'A'           LOOKUP    ARR(I)                                 22
     C                   ENDDO
     C     I             DSPLY
     C                   SETON                                        LR
