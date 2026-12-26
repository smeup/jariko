      * NATC484B: called by NATIVE484 with a data structure, received in
      * the result field and in factor 1 of its *ENTRY PLIST.
      * RPG notes: see NATC484A.
     D ADD             PR             7  0
     D  A                             7  0 VALUE
     D DSA             DS
     D  PA1                          10
     D  PA2                           7  0
     D DSB             DS
     D  PB1                          10
     D  PB2                           7  0
     D N               S              7  0
     D Msg             S             52
     C     *ENTRY        PLIST
     C     DSA           PARM                    DSB
     C                   EVAL      N = PB2 + ADD(5)
     C                   EVAL      Msg = 'B ' + %CHAR(N) + ' ' + %CHAR(PB2) +
     C                                   ' ' + %CHAR(PA2)
     C     Msg           DSPLY
     C                   SETON                                        LR
      * ADD adds A to PA2 and returns it
     P ADD             B
     D ADD             PI             7  0
     D  A                             7  0 VALUE
     C                   EVAL      PA2 = PA2 + A
     C                   RETURN    PA2
     P ADD             E
