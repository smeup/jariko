      * NATIVE152: a numeric field of a data structure of the program
      * that overflows in a procedure that runs natively, in a loop: the
      * third pass gives 1200, which does not fit 3 digits. Run by
      * NativeRuntimeTest.dataStructureFieldOverflowInProcedure, which
      * expects the same error on both runtimes.
      *
      * RPG notes: see NATIVE151 (DS = data structure, 3 0 = zoned
      * number of 3 digits, PR/PI and P ... B/E = a procedure, RETURN =
      * its value; DO n K ... ENDDO = loop with K from 1 to n; DSPLY =
      * displayed output; SETON LR = end of program).
     DADS              DS
     DCNT                             3  0
     DR                S             10I 0
     DADD              PR            10I 0
     DpN                             10I 0 VALUE
     C                   EVAL      CNT = 0
     C                   EVAL      R = ADD(3)
     C     R             DSPLY
     C                   SETON                                        LR
      * ADD(n): K from 1 to n adds 400 to CNT
     PADD              B
     DADD              PI            10I 0
     DpN                             10I 0 VALUE
     DK                S             10I 0
     C                   DO        pN            K
     C                   EVAL      CNT = CNT + 400
     C                   ENDDO
     C                   RETURN    CNT
     PADD              E
