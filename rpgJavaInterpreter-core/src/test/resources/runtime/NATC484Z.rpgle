      * NATC484Z: called by NATC484C and NATC484E, it does nothing with
      * the data structure it receives. RPG notes: see NATIVE473.
     D PDS             DS
     D  P1                           10
     D  P2                            7  0
     C     *ENTRY        PLIST
     C                   PARM                    PDS
     C                   SETON                                        LR
