      * NATIVE345: a procedure that assigns its CONST parameter, run by
      * NativeRuntimeTest.constParameterAssigned, which expects the same
      * error on both runtimes: the old runtime refuses the assignment
      * (pN is a const and cannot be assigned), so the native runtime
      * leaves the procedure to it.
      *
      * RPG notes: see NATIVE344. ADD1 adds 1 to its CONST parameter pN,
      * then returns it.
     DJ                S              7  0
     DADD1             PR             7  0
     DpN                              5  0 CONST
     C                   EVAL      J = ADD1(5)
     C     J             DSPLY
     C                   SETON                                        LR
      * ADD1: pN + 1, assigned to pN (refused)
     PADD1             B
     DADD1             PI             7  0
     DpN                              5  0 CONST
     C                   EVAL      pN = pN + 1
     C                   RETURN    pN
     PADD1             E
