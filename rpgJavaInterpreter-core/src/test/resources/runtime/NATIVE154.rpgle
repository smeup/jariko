      * NATIVE154: a numeric qualified field (DS.FIELD) of a data
      * structure of the program that overflows in a procedure that runs
      * natively, in a loop: the third pass gives 1200, which does not
      * fit 3 digits. Run by
      * NativeRuntimeTest.qualifiedFieldOverflowInProcedure, which
      * expects the same error on both runtimes.
      *
      * RPG notes: see NATIVE120 (QUALIFIED = fields named DS.FIELD, 3 0
      * = zoned number of 3 digits) and NATIVE151 (PR/PI and P ... B/E =
      * a procedure, RETURN = its value; DO n K ... ENDDO = loop with K
      * from 1 to n; DSPLY = displayed output; SETON LR = end of
      * program).
     DQ1               DS                  QUALIFIED
     D CNT                            3  0
     DR                S             10I 0
     DADD              PR            10I 0
     DpN                             10I 0 VALUE
     C                   EVAL      Q1.CNT = 0
     C                   EVAL      R = ADD(3)
     C     R             DSPLY
     C                   SETON                                        LR
      * ADD(n): K from 1 to n adds 400 to Q1.CNT
     PADD              B
     DADD              PI            10I 0
     DpN                             10I 0 VALUE
     DK                S             10I 0
     C                   DO        pN            K
     C                   EVAL      Q1.CNT = Q1.CNT + 400
     C                   ENDDO
     C                   RETURN    Q1.CNT
     PADD              E
