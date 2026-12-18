      * NATIVE150: LOOKUP, in a procedure that runs natively, of an array
      * field of a data structure of the program from the index 0, in a
      * loop: it fails at the second pass (index not valid). Run by
      * NativeRuntimeTest.dataStructureLookupFromZeroInProcedure, which
      * expects the same error on both runtimes.
      *
      * RPG notes: see NATIVE149 (DS = data structure, DIM(n) = array
      * of n elements, V LOOKUP ARR(I) = search of V in ARR from element
      * I, 22 = the indicator set when found, PR/PI and P ... B/E = a
      * procedure, RETURN = its value; DO n K ... ENDDO = loop with K
      * from 1 to n; DSPLY = displayed output; SETON LR = end of
      * program).
     DADS              DS
     DNAM                             3    DIM(4)
     DR                S             10I 0
     DFIND             PR            10I 0
     DpN                             10I 0 VALUE
     C                   EVAL      NAM(1) = 'AA'
     C                   EVAL      R = FIND(3)
     C     R             DSPLY
     C                   SETON                                        LR
      * FIND(n): K from 1 to n searches AA from the index 2 - K: from
      * 1 (found: I = 1), then from 0, which fails
     PFIND             B
     DFIND             PI            10I 0
     DpN                             10I 0 VALUE
     DK                S             10I 0
     DI                S              3  0
     DKEY              S              3
     C                   EVAL      KEY = 'AA'
     C                   DO        pN            K
     C                   EVAL      I = 2 - K
     C     KEY           LOOKUP    NAM(I)                                 22
     C                   ENDDO
     C                   RETURN    I
     PFIND             E
