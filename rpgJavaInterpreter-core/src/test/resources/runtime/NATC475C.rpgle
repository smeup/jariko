      * NATC475C: called by NATIVE475 (NativeRuntimeTest.
      * callsChangingTheCaller) with an element of an array of 3
      * characters, which it fills with Z.
      * RPG notes: see NATIVE473. *ENTRY PLIST lists the parameters the
      * program receives, by reference.
     D P               S              3
     C     *ENTRY        PLIST
     C                   PARM                    P
     C                   EVAL      P = 'ZZZ'
     C                   SETON                                        LR
