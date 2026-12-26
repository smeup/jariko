      * NATC484F: as NATC484A, called by NATIVE484 with two structures
      * with 2 occurrences, of which it uses the first.
      * RPG notes: see NATC484A.
     D ADD             PR             7  0
     D  A                             7  0 VALUE
     D DSA             DS                  OCCURS(2)
     D  PA1                          10
     D  PA2                           7  0
     D DSB             DS                  OCCURS(2)
     D  PB1                          10
     D  PB2                           7  0
     D N               S              7  0
     D Msg             S             52
     C     *ENTRY        PLIST
     C                   PARM                    DSA
     C                   PARM                    DSB
     C                   EVAL      N = PB2 + ADD(5)
     C                   EVAL      Msg = 'F ' + %CHAR(N) + ' ' + %CHAR(PB2) +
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
