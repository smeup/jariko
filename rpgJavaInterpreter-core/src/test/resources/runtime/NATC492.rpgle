      * NATC492: called by NATC491, it calls NATC491 again (case 55).
      * RPG notes: see NATIVE473.
     D MODE            S              3  0
     D LEV             S              3  0
     C     *ENTRY        PLIST
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   CALL      'NATC491'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   SETON                                        LR
