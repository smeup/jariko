      * NATC479B: called by NATIVE479 (NativeRuntimeTest.
      * callsByNameInAVariable), which passes it the variable that holds
      * the name of the program to call: it puts there 'NATC473C'.
      * RPG notes: see NATIVE473. *ENTRY PLIST lists the parameters the
      * program receives, by reference.
     D P               S             10
     C     *ENTRY        PLIST
     C                   PARM                    P
     C                   EVAL      P = 'NATC473C'
     C                   SETON                                        LR
