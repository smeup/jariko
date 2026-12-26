      * NATC485A: called by NATIVE485 with an indicator, which it sets on.
      * RPG notes: see NATIVE473. N = indicator, *ON or *OFF.
     D PF              S               N
     C     *ENTRY        PLIST
     C                   PARM                    PF
     C                   EVAL      PF = *ON
     C                   SETON                                        LR
