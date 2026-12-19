      * NATIVE221: LOOKUP, in a procedure that runs natively, of an array
      * of the program from an index beyond its end, in a loop: it fails
      * at the second pass with status 00121 (index not valid), as on IBM
      * i. Run by NativeRuntimeTest.lookupBeyondLastElementInProcedure,
      * which expects the same error on both runtimes.
      *
      * RPG notes: see NATIVE150 (the same from the index 0).
     DARR              S              1    DIM(4)
     DR                S             10I 0
     DFIND             PR            10I 0
     DpN                             10I 0 VALUE
     C                   EVAL      ARR(1) = 'A'
     C                   EVAL      R = FIND(2)
     C     R             DSPLY
     C                   SETON                                        LR
      * FIND(n): K from 1 to n searches A from the index 3 + K: from 4
      * (I = 1), then from 5, which fails
     PFIND             B
     DFIND             PI            10I 0
     DpN                             10I 0 VALUE
     DK                S             10I 0
     DI                S              3  0
     C                   DO        pN            K
     C                   EVAL      I = 3 + K
     C     'A'           LOOKUP    ARR(I)                                 22
     C                   ENDDO
     C                   RETURN    I
     PFIND             E
