      * NATC475B: called by NATIVE475 (NativeRuntimeTest.
      * callsChangingTheCaller) with a data structure of 6 characters,
      * which it fills with X.
      * RPG notes: see NATIVE473. *ENTRY PLIST lists the parameters the
      * program receives, by reference.
     D P               S              6
     C     *ENTRY        PLIST
     C                   PARM                    P
     C                   EVAL      P = 'XXXXXX'
     C                   SETON                                        LR
