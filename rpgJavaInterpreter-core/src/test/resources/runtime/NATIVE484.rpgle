      * NATIVE484: data structures that share their bytes in jariko (not
      * so on IBM i for all of them) because a CALL passed them or gave
      * them back: a procedure that changes one changes the other too, so
      * the native runtime must read them in the order of the old one.
      * Run by NativeRuntimeTest.dataStructuresSharedByCalls (the same
      * output with the native runtime on and off).
      * RPG notes: see NATIVE473, NATIVE481 and NATIVE483. OCCURS(2) = a
      * structure with 2 occurrences, the first one current at the start.
     D ADD4            PR             7  0
     D  A                             7  0 VALUE
     D ADD5            PR             7  0
     D  A                             7  0 VALUE
     D ADD8            PR             7  0
     D  A                             7  0 VALUE
     D DS1             DS            17
     D  A1                           10
     D  A2                            7  0
     D DS2             DS            17
     D  B1                           10
     D  B2                            7  0
     D DS3             DS            17
     D  C1                           10
     D  C2                            7  0
     D DS4             DS            17
     D  D1                           10
     D  D2                            7  0
     D DS5             DS            17
     D  E1                           10
     D  E2                            7  0
     D DS6             DS            17
     D  F1                           10
     D  F2                            7  0
     D OC1             DS                  OCCURS(2)
     D  G1                           10
     D  G2                            7  0
     D OC2             DS                  OCCURS(2)
     D  H1                           10
     D  H2                            7  0
     D N               S              7  0
     D Msg             S             52
      * 1. The same structure in two parameters: NATC484A adds 5 to its
      * first one after reading the second. Expected A 19 12 12
     C                   EVAL      A2 = 7
     C                   CALL      'NATC484A'
     C                   PARM                    DS1
     C                   PARM                    DS1
      * 2. Two structures shared already by a factor 2 (DS1 gets the
      * bytes of DS2). Expected A 45 25 25
     C                   EVAL      B2 = 20
     C                   CALL      'NATC484A'
     C                   PARM      DS2           DS1
     C                   PARM                    DS2
      * 3. Two different ones, not shared. Expected A 50 20 30
     C                   EVAL      C2 = 25
     C                   EVAL      D2 = 20
     C                   CALL      'NATC484A'
     C                   PARM                    DS3
     C                   PARM                    DS4
      * 4. Received in factor 1 and in the result field of *ENTRY: the two
      * share the bytes. Expected B 65 35 35
     C                   CALL      'NATC484B'
     C                   PARM                    DS3
      * 5. Received by *ENTRY, then moved by a factor 2.
      * Expected C 75 40 40
     C                   CALL      'NATC484C'
     C                   PARM                    DS3
      * 6. NATC484D gives the same structure back for both: DS3 and DS4
      * share it from here. 2 is read, ADD4 gives 5. Expected
      * 6 7 5 5
     C                   CALL      'NATC484D'
     C                   PARM                    DS3
     C                   PARM                    DS4
     C                   EVAL      C2 = 2
     C                   EVAL      N = C2 + ADD4(3)
     C                   EVAL      Msg = '6 ' + %CHAR(N) + ' ' + %CHAR(C2) +
     C                                   ' ' + %CHAR(D2)
     C     Msg           DSPLY
      * 7. NATC484E keeps the structure of its first call and gives it
      * back at the second one, to another structure: 4 is read, ADD5
      * gives 7. Expected 7 11 7 7
     C                   EVAL      E2 = 1
     C                   CALL      'NATC484E'
     C                   PARM                    DS5
     C                   CALL      'NATC484E'
     C                   PARM                    DS6
     C                   EVAL      E2 = 4
     C                   EVAL      N = E2 + ADD5(3)
     C                   EVAL      Msg = '7 ' + %CHAR(N) + ' ' + %CHAR(E2) +
     C                                   ' ' + %CHAR(F2)
     C     Msg           DSPLY
      * 8. Structures with occurrences, in two parameters, then moved by a
      * factor 2: 6 and then 11 are read in NATC484F, 16 here.
      * Expected F 17 11 11, F 27 16 16, 8 35 19 19
     C                   EVAL      G2 = 6
     C                   CALL      'NATC484F'
     C                   PARM                    OC1
     C                   PARM                    OC1
     C                   CALL      'NATC484F'
     C                   PARM      OC1           OC2
     C                   PARM                    OC1
     C                   EVAL      N = G2 + ADD8(3)
     C                   EVAL      Msg = '8 ' + %CHAR(N) + ' ' + %CHAR(G2) +
     C                                   ' ' + %CHAR(H2)
     C     Msg           DSPLY
     C                   SETON                                        LR
      * ADD4 adds A to D2 and returns it; ADD5 to F2, ADD8 to H2
     P ADD4            B
     D ADD4            PI             7  0
     D  A                             7  0 VALUE
     C                   EVAL      D2 = D2 + A
     C                   RETURN    D2
     P ADD4            E
     P ADD5            B
     D ADD5            PI             7  0
     D  A                             7  0 VALUE
     C                   EVAL      F2 = F2 + A
     C                   RETURN    F2
     P ADD5            E
     P ADD8            B
     D ADD8            PI             7  0
     D  A                             7  0 VALUE
     C                   EVAL      H2 = H2 + A
     C                   RETURN    H2
     P ADD8            E
