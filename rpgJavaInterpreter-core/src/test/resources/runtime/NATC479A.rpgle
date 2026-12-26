      * NATC479A: called by NATIVE479 and NATIVE480 (NativeRuntimeTest.
      * callsByNameInAVariable, failuresOfCallsByNameInAVariable). It adds
      * 1 to its first parameter and puts 'CHANGED' in the second, then
      * divides by the first less 50: passed 49 it fails (division by
      * zero), and its caller gets nothing back.
      * RPG notes: see NATIVE473. *ENTRY PLIST lists the parameters the
      * program receives, by reference.
     D X               S              7  0
     D Y               S             10
     D Z               S              7  0
     C     *ENTRY        PLIST
     C                   PARM                    X
     C                   PARM                    Y
     C                   EVAL      X = X + 1
     C                   EVAL      Y = 'CHANGED'
     C                   EVAL      Z = 100 / (X - 50)
     C                   SETON                                        LR
