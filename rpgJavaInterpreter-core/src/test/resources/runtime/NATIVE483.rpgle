      * NATIVE483: factor 2 of a PARM which is a data structure, moved
      * to another one: in jariko the two then hold the same bytes (not
      * so on IBM i), so a procedure that changes one changes the other,
      * and the native runtime must read them in the order of the old one.
      * Run by NativeRuntimeTest.dataStructuresSharedByFactor2 (the same
      * output with the native runtime on and off).
      * RPG notes: see NATIVE473 and NATIVE481. P/B ... P/E is a
      * procedure (a function), PR its prototype, PI its parameters.
     D ADD             PR             7  0
     D  A                             7  0 VALUE
     D ADD3            PR             7  0
     D  A                             7  0 VALUE
     D DS1             DS            17
     D  D1                           10
     D  D2                            7  0
     D DS2             DS            17
     D  E1                           10
     D  E2                            7  0
     D DS3             DS            17
     D  F1                           10
     D  F2                            7  0
     D DS4             DS            17
     D  G1                           10
     D  G2                            7  0
     D ARR             S              7  0 DIM(3)
     D SAR             S             10    DIM(3)
     D N               S              7  0
     D Msg             S             52
     C                   EVAL      E1 = 'FROMDS2'
     C                   EVAL      E2 = 7
      * DS1 gets the bytes of DS2, NATC481B adds 1: E2 is 8
     C                   CALL      'NATC481B'
     C                   PARM      DS2           DS1
     C                   PARM                    ARR
     C                   PARM                    SAR
      * E2 (8) is read before ADD adds 5 to D2, its own bytes: 8 + 13,
      * then 13 is left in both. Expected 21 13 13
     C                   EVAL      N = E2 + ADD(5)
     C                   EVAL      Msg = %CHAR(N) + ' ' + %CHAR(E2) + ' ' +
     C                                   %CHAR(D2)
     C     Msg           DSPLY
      * The same with a named PLIST: F2 is 21 after the call, then
      * 21 + 26, and 26 is left in both. Expected 47 26 26
     C                   EVAL      F2 = 20
     C                   CALL      'NATC481B'    PL1
     C     PL1           PLIST
     C                   PARM      DS3           DS4
     C                   PARM                    ARR
     C                   PARM                    SAR
     C                   EVAL      N = F2 + ADD3(5)
     C                   EVAL      Msg = %CHAR(N) + ' ' + %CHAR(F2) + ' ' +
     C                                   %CHAR(G2)
     C     Msg           DSPLY
     C                   SETON                                        LR
      * ADD adds A to D2 and returns it
     P ADD             B
     D ADD             PI             7  0
     D  A                             7  0 VALUE
     C                   EVAL      D2 = D2 + A
     C                   RETURN    D2
     P ADD             E
      * ADD3 adds A to G2 and returns it
     P ADD3            B
     D ADD3            PI             7  0
     D  A                             7  0 VALUE
     C                   EVAL      G2 = G2 + A
     C                   RETURN    G2
     P ADD3            E
