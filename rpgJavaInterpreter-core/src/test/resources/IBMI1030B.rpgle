      * IBMI1030B: the value of an indicator, unlike *ON and *OFF,
      * stays one character when moved or assigned (jariko issue 1030).
      * Run by Ibmi1030Test.indicatorValuesStayOneCharacter.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * field, DS = data structure with its subfields below it,
      * VARYING = string of varying length, DIM = array, INZ = initial
      * value); C = code. *ON and *OFF are the constants '1' and '0'.
      * MOVE and MOVEL copy factor 2 into the result, from the right
      * and from the left ((P) clears the rest first). Each case is in
      * MONITOR, shows its result between [ ] with DSPLY, and has the
      * expected one in its comment.
     D M               S             52
     D C1              S              1
     D C4              S              4
     D C10             S             10
     D V10             S             10    VARYING
     D Z50             S              5S 0
     D Z52             S              5S 2
     D P72             S              7P 2
     D P96             S              9P 6
     D P150            S             15P 0
     D I3              S              3I 0
     D I5              S              5I 0
     D I10             S             10I 0
     D I20             S             20I 0
     D U3              S              3U 0
     D U5              S              5U 0
     D U10             S             10U 0
     D B40             S              4B 0
     D B92             S              9B 2
     D IND             S              1N
     D A3              S              3    DIM(3)
     D AV              S              5    DIM(3) VARYING
     D AZ              S              3S 0 DIM(3)
     D AP              S              5P 2 DIM(3)
     D AI              S              5I 0 DIM(3)
     D DS1             DS
     D  SC                            3
     D  SP                            5P 0
     D  SZ                            3S 0
     D OC              DS                  OCCURS(2)
     D  OCF                           4
     D OVB             DS
     D  OV                            6
     D  OVA                           2    OVERLAY(OV:3)
     D INZON           S              4    INZ(*ON)
     D INZOFF          S              4    INZ(*OFF)
     D INZV            S              4    INZ(*ON) VARYING
     D INZA            S              3    DIM(2) INZ(*ON)
      * K01 *IN50 C4 [abc1]
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   EVAL      C4 = 'abcd'
     C                   MOVE      *IN50         C4
     C                   EVAL      M = 'K01 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K01 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * K02 *IN50 C4 [1bcd]
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   EVAL      C4 = 'abcd'
     C                   MOVEL     *IN50         C4
     C                   EVAL      M = 'K02 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K02 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * K03 *IN50 C4 [1   ]
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   EVAL      C4 = 'abcd'
     C                   MOVEL(P)  *IN50         C4
     C                   EVAL      M = 'K03 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K03 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * K04 *IN50 C4 [1   ]
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   EVAL      C4 = 'abcd'
     C                   EVAL      C4 = *IN50
     C                   EVAL      M = 'K04 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K04 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * K05 *IN50 V10 [1/1]
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   EVAL      V10 = 'qrs'
     C                   EVAL      V10 = *IN50
     C                   EVAL      M = 'K05 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K05 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * K06 *IN50 A3 [1  /1  /1  ]
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   EVAL      A3 = 'xyz'
     C                   EVAL      A3 = *IN50
     C                   EVAL      M = 'K06 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K06 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * K07 *IN50 Z50 [99991]
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   EVAL      Z50 = 99999
     C                   MOVE      *IN50         Z50
     C                   EVAL      M = 'K07 [' + %CHAR(Z50) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K07 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * K08 IND C4 [abc1]
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   EVAL      C4 = 'abcd'
     C                   MOVE      IND           C4
     C                   EVAL      M = 'K08 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K08 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * K09 IND C4 [1bcd]
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   EVAL      C4 = 'abcd'
     C                   MOVEL     IND           C4
     C                   EVAL      M = 'K09 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K09 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * K10 IND C4 [1   ]
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   EVAL      C4 = 'abcd'
     C                   MOVEL(P)  IND           C4
     C                   EVAL      M = 'K10 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K10 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * K11 IND C4 [1   ]
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   EVAL      C4 = 'abcd'
     C                   EVAL      C4 = IND
     C                   EVAL      M = 'K11 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K11 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * K12 IND V10 [1/1]
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   EVAL      V10 = 'qrs'
     C                   EVAL      V10 = IND
     C                   EVAL      M = 'K12 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K12 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * K13 IND A3 [1  /1  /1  ]
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   EVAL      A3 = 'xyz'
     C                   EVAL      A3 = IND
     C                   EVAL      M = 'K13 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K13 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * K14 IND Z50 [99991]
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   EVAL      Z50 = 99999
     C                   MOVE      IND           Z50
     C                   EVAL      M = 'K14 [' + %CHAR(Z50) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'K14 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
     C                   SETON                                        LR
