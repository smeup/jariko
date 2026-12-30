      * IBMI1030: *ON and *OFF moved (MOVE, MOVEL), assigned (EVAL)
      * or given by INZ to every kind of target fill it; into an
      * indicator they are one character (jariko issue 1030).
      * Run by Ibmi1030Test.onAndOffFillTheTarget.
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
     D DS2             DS
     D  AS                            2    DIM(3)
     D  NS                            3S 0 DIM(2)
     D INZON           S              4    INZ(*ON)
     D INZOFF          S              4    INZ(*OFF)
     D INZV            S              4    INZ(*ON) VARYING
     D INZA            S              3    DIM(2) INZ(*ON)
      * M01 MOVE *ON C1 [1]
     C                   MONITOR
     C                   EVAL      C1 = 'x'
     C                   MOVE      *ON           C1
     C                   EVAL      M = 'M01 [' + C1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M01 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M02 MOVE *OFF C1 [0]
     C                   MONITOR
     C                   EVAL      C1 = 'x'
     C                   MOVE      *OFF          C1
     C                   EVAL      M = 'M02 [' + C1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M02 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M03 MOVE *ON C4 [1111]
     C                   MONITOR
     C                   EVAL      C4 = 'abcd'
     C                   MOVE      *ON           C4
     C                   EVAL      M = 'M03 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M03 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M04 MOVE *OFF C4 [0000]
     C                   MONITOR
     C                   EVAL      C4 = 'abcd'
     C                   MOVE      *OFF          C4
     C                   EVAL      M = 'M04 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M04 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M05 MOVE *ON C10 [1111111111]
     C                   MONITOR
     C                   EVAL      C10 = 'abcdefghij'
     C                   MOVE      *ON           C10
     C                   EVAL      M = 'M05 [' + C10 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M05 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M06 MOVE *OFF C10 [0000000000]
     C                   MONITOR
     C                   EVAL      C10 = 'abcdefghij'
     C                   MOVE      *OFF          C10
     C                   EVAL      M = 'M06 [' + C10 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M06 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M07 MOVE *ON V10 [111/3]
     C                   MONITOR
     C                   EVAL      V10 = 'qrs'
     C                   MOVE      *ON           V10
     C                   EVAL      M = 'M07 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M07 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M08 MOVE *OFF V10 [000/3]
     C                   MONITOR
     C                   EVAL      V10 = 'qrs'
     C                   MOVE      *OFF          V10
     C                   EVAL      M = 'M08 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M08 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M09 MOVE *ON V10 [/0]
     C                   MONITOR
     C                   EVAL      V10 = ''
     C                   MOVE      *ON           V10
     C                   EVAL      M = 'M09 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M09 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M10 MOVE *OFF V10 [/0]
     C                   MONITOR
     C                   EVAL      V10 = ''
     C                   MOVE      *OFF          V10
     C                   EVAL      M = 'M10 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M10 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M11 MOVE *ON Z50 [11111]
     C                   MONITOR
     C                   Z-ADD     99999         Z50
     C                   MOVE      *ON           Z50
     C                   EVAL      M = 'M11 [' + %CHAR(Z50) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M11 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M12 MOVE *OFF Z50 [0]
     C                   MONITOR
     C                   Z-ADD     99999         Z50
     C                   MOVE      *OFF          Z50
     C                   EVAL      M = 'M12 [' + %CHAR(Z50) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M12 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M13 MOVE *ON Z52 [111.11]
     C                   MONITOR
     C                   EVAL      Z52 = -222.22
     C                   MOVE      *ON           Z52
     C                   EVAL      M = 'M13 [' + %CHAR(Z52) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M13 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M14 MOVE *OFF Z52 [.00]
     C                   MONITOR
     C                   EVAL      Z52 = -222.22
     C                   MOVE      *OFF          Z52
     C                   EVAL      M = 'M14 [' + %CHAR(Z52) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M14 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M15 MOVE *ON P72 [11111.11]
     C                   MONITOR
     C                   EVAL      P72 = -22222.22
     C                   MOVE      *ON           P72
     C                   EVAL      M = 'M15 [' + %CHAR(P72) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M15 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M16 MOVE *OFF P72 [.00]
     C                   MONITOR
     C                   EVAL      P72 = -22222.22
     C                   MOVE      *OFF          P72
     C                   EVAL      M = 'M16 [' + %CHAR(P72) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M16 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M17 MOVE *ON P96 [111.111111]
     C                   MONITOR
     C                   EVAL      P96 = 222.222222
     C                   MOVE      *ON           P96
     C                   EVAL      M = 'M17 [' + %CHAR(P96) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M17 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M18 MOVE *OFF P96 [.000000]
     C                   MONITOR
     C                   EVAL      P96 = 222.222222
     C                   MOVE      *OFF          P96
     C                   EVAL      M = 'M18 [' + %CHAR(P96) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M18 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M19 MOVE *ON P150 [111111111111111]
     C                   MONITOR
     C                   EVAL      P150 = -5
     C                   MOVE      *ON           P150
     C                   EVAL      M = 'M19 [' + %CHAR(P150) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M19 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M20 MOVE *OFF P150 [0]
     C                   MONITOR
     C                   EVAL      P150 = -5
     C                   MOVE      *OFF          P150
     C                   EVAL      M = 'M20 [' + %CHAR(P150) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M20 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M21 MOVE *ON I3 [111]
     C                   MONITOR
     C                   EVAL      I3 = -5
     C                   MOVE      *ON           I3
     C                   EVAL      M = 'M21 [' + %CHAR(I3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M21 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M22 MOVE *OFF I3 [0]
     C                   MONITOR
     C                   EVAL      I3 = -5
     C                   MOVE      *OFF          I3
     C                   EVAL      M = 'M22 [' + %CHAR(I3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M22 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M23 MOVE *ON I5 [11111]
     C                   MONITOR
     C                   EVAL      I5 = -5
     C                   MOVE      *ON           I5
     C                   EVAL      M = 'M23 [' + %CHAR(I5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M23 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M24 MOVE *OFF I5 [0]
     C                   MONITOR
     C                   EVAL      I5 = -5
     C                   MOVE      *OFF          I5
     C                   EVAL      M = 'M24 [' + %CHAR(I5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M24 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M25 MOVE *ON I10 [1111111111]
     C                   MONITOR
     C                   EVAL      I10 = -5
     C                   MOVE      *ON           I10
     C                   EVAL      M = 'M25 [' + %CHAR(I10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M25 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M26 MOVE *OFF I10 [0]
     C                   MONITOR
     C                   EVAL      I10 = -5
     C                   MOVE      *OFF          I10
     C                   EVAL      M = 'M26 [' + %CHAR(I10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M26 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M27 MOVE *ON I20 [1111111111111111111]
     C                   MONITOR
     C                   EVAL      I20 = -5
     C                   MOVE      *ON           I20
     C                   EVAL      M = 'M27 [' + %CHAR(I20) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M27 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M28 MOVE *OFF I20 [0]
     C                   MONITOR
     C                   EVAL      I20 = -5
     C                   MOVE      *OFF          I20
     C                   EVAL      M = 'M28 [' + %CHAR(I20) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M28 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M29 MOVE *ON U3 [111]
     C                   MONITOR
     C                   EVAL      U3 = 5
     C                   MOVE      *ON           U3
     C                   EVAL      M = 'M29 [' + %CHAR(U3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M29 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M30 MOVE *OFF U3 [0]
     C                   MONITOR
     C                   EVAL      U3 = 5
     C                   MOVE      *OFF          U3
     C                   EVAL      M = 'M30 [' + %CHAR(U3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M30 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M31 MOVE *ON U5 [11111]
     C                   MONITOR
     C                   EVAL      U5 = 5
     C                   MOVE      *ON           U5
     C                   EVAL      M = 'M31 [' + %CHAR(U5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M31 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M32 MOVE *OFF U5 [0]
     C                   MONITOR
     C                   EVAL      U5 = 5
     C                   MOVE      *OFF          U5
     C                   EVAL      M = 'M32 [' + %CHAR(U5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M32 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M33 MOVE *ON U10 [1111111111]
     C                   MONITOR
     C                   EVAL      U10 = 5
     C                   MOVE      *ON           U10
     C                   EVAL      M = 'M33 [' + %CHAR(U10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M33 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M34 MOVE *OFF U10 [0]
     C                   MONITOR
     C                   EVAL      U10 = 5
     C                   MOVE      *OFF          U10
     C                   EVAL      M = 'M34 [' + %CHAR(U10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M34 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M35 MOVE *ON B40 [1111]
     C                   MONITOR
     C                   EVAL      B40 = -5
     C                   MOVE      *ON           B40
     C                   EVAL      M = 'M35 [' + %CHAR(B40) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M35 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M36 MOVE *OFF B40 [0]
     C                   MONITOR
     C                   EVAL      B40 = -5
     C                   MOVE      *OFF          B40
     C                   EVAL      M = 'M36 [' + %CHAR(B40) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M36 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M37 MOVE *ON B92 [1111111.11]
     C                   MONITOR
     C                   EVAL      B92 = -5.55
     C                   MOVE      *ON           B92
     C                   EVAL      M = 'M37 [' + %CHAR(B92) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M37 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M38 MOVE *OFF B92 [.00]
     C                   MONITOR
     C                   EVAL      B92 = -5.55
     C                   MOVE      *OFF          B92
     C                   EVAL      M = 'M38 [' + %CHAR(B92) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M38 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M39 MOVE *ON A3 [111/111/111]
     C                   MONITOR
     C                   EVAL      A3 = 'xyz'
     C                   MOVE      *ON           A3
     C                   EVAL      M = 'M39 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M39 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M40 MOVE *OFF A3 [000/000/000]
     C                   MONITOR
     C                   EVAL      A3 = 'xyz'
     C                   MOVE      *OFF          A3
     C                   EVAL      M = 'M40 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M40 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M41 MOVE *ON AV [1/111/]
     C                   MONITOR
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'abc'
     C                   EVAL      AV(3) = ''
     C                   MOVE      *ON           AV
     C                   EVAL      M = 'M41 [' + AV(1) + '/' + AV(2) + '/'
     C                             + AV(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M41 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M42 MOVE *OFF AV [0/000/]
     C                   MONITOR
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'abc'
     C                   EVAL      AV(3) = ''
     C                   MOVE      *OFF          AV
     C                   EVAL      M = 'M42 [' + AV(1) + '/' + AV(2) + '/'
     C                             + AV(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M42 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M43 MOVE *ON AZ [111/111/111]
     C                   MONITOR
     C                   EVAL      AZ = 2
     C                   MOVE      *ON           AZ
     C                   EVAL      M = 'M43 [' + %CHAR(AZ(1)) + '/'
     C                             + %CHAR(AZ(2)) + '/' + %CHAR(AZ(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M43 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M44 MOVE *OFF AZ [0/0/0]
     C                   MONITOR
     C                   EVAL      AZ = 2
     C                   MOVE      *OFF          AZ
     C                   EVAL      M = 'M44 [' + %CHAR(AZ(1)) + '/'
     C                             + %CHAR(AZ(2)) + '/' + %CHAR(AZ(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M44 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M45 MOVE *ON AP [111.11/111.11/111.11]
     C                   MONITOR
     C                   EVAL      AP = -2
     C                   MOVE      *ON           AP
     C                   EVAL      M = 'M45 [' + %CHAR(AP(1)) + '/'
     C                             + %CHAR(AP(2)) + '/' + %CHAR(AP(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M45 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M46 MOVE *OFF AP [.00/.00/.00]
     C                   MONITOR
     C                   EVAL      AP = -2
     C                   MOVE      *OFF          AP
     C                   EVAL      M = 'M46 [' + %CHAR(AP(1)) + '/'
     C                             + %CHAR(AP(2)) + '/' + %CHAR(AP(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M46 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M47 MOVE *ON AI [11111/11111/11111]
     C                   MONITOR
     C                   EVAL      AI = -2
     C                   MOVE      *ON           AI
     C                   EVAL      M = 'M47 [' + %CHAR(AI(1)) + '/'
     C                             + %CHAR(AI(2)) + '/' + %CHAR(AI(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M47 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M48 MOVE *OFF AI [0/0/0]
     C                   MONITOR
     C                   EVAL      AI = -2
     C                   MOVE      *OFF          AI
     C                   EVAL      M = 'M48 [' + %CHAR(AI(1)) + '/'
     C                             + %CHAR(AI(2)) + '/' + %CHAR(AI(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M48 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M49 MOVE *ON DS1 [111111111]
     C                   MONITOR
     C                   EVAL      DS1 = 'abcdefghi'
     C                   MOVE      *ON           DS1
     C                   EVAL      M = 'M49 [' + DS1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M49 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M50 MOVE *OFF DS1 [000000000]
     C                   MONITOR
     C                   EVAL      DS1 = 'abcdefghi'
     C                   MOVE      *OFF          DS1
     C                   EVAL      M = 'M50 [' + DS1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M50 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M51 MOVE *ON SP [11111]
     C                   MONITOR
     C                   EVAL      SP = -5
     C                   MOVE      *ON           SP
     C                   EVAL      M = 'M51 [' + %CHAR(SP) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M51 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M52 MOVE *OFF SP [0]
     C                   MONITOR
     C                   EVAL      SP = -5
     C                   MOVE      *OFF          SP
     C                   EVAL      M = 'M52 [' + %CHAR(SP) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M52 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M53 MOVE *ON SZ [111]
     C                   MONITOR
     C                   EVAL      SZ = -5
     C                   MOVE      *ON           SZ
     C                   EVAL      M = 'M53 [' + %CHAR(SZ) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M53 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M54 MOVE *OFF SZ [0]
     C                   MONITOR
     C                   EVAL      SZ = -5
     C                   MOVE      *OFF          SZ
     C                   EVAL      M = 'M54 [' + %CHAR(SZ) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M54 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M55 MOVE *ON OVA [ab11ef]
     C                   MONITOR
     C                   EVAL      OV = 'abcdef'
     C                   MOVE      *ON           OVA
     C                   EVAL      M = 'M55 [' + OV + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M55 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M56 MOVE *OFF OVA [ab00ef]
     C                   MONITOR
     C                   EVAL      OV = 'abcdef'
     C                   MOVE      *OFF          OVA
     C                   EVAL      M = 'M56 [' + OV + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M56 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M57 MOVE(P) *ON C1 [1]
     C                   MONITOR
     C                   EVAL      C1 = 'x'
     C                   MOVE(P)   *ON           C1
     C                   EVAL      M = 'M57 [' + C1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M57 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M58 MOVE(P) *OFF C1 [0]
     C                   MONITOR
     C                   EVAL      C1 = 'x'
     C                   MOVE(P)   *OFF          C1
     C                   EVAL      M = 'M58 [' + C1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M58 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M59 MOVE(P) *ON C4 [1111]
     C                   MONITOR
     C                   EVAL      C4 = 'abcd'
     C                   MOVE(P)   *ON           C4
     C                   EVAL      M = 'M59 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M59 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M60 MOVE(P) *OFF C4 [0000]
     C                   MONITOR
     C                   EVAL      C4 = 'abcd'
     C                   MOVE(P)   *OFF          C4
     C                   EVAL      M = 'M60 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M60 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M61 MOVE(P) *ON C10 [1111111111]
     C                   MONITOR
     C                   EVAL      C10 = 'abcdefghij'
     C                   MOVE(P)   *ON           C10
     C                   EVAL      M = 'M61 [' + C10 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M61 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M62 MOVE(P) *OFF C10 [0000000000]
     C                   MONITOR
     C                   EVAL      C10 = 'abcdefghij'
     C                   MOVE(P)   *OFF          C10
     C                   EVAL      M = 'M62 [' + C10 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M62 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M63 MOVE(P) *ON V10 [111/3]
     C                   MONITOR
     C                   EVAL      V10 = 'qrs'
     C                   MOVE(P)   *ON           V10
     C                   EVAL      M = 'M63 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M63 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M64 MOVE(P) *OFF V10 [000/3]
     C                   MONITOR
     C                   EVAL      V10 = 'qrs'
     C                   MOVE(P)   *OFF          V10
     C                   EVAL      M = 'M64 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M64 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M65 MOVE(P) *ON V10 [/0]
     C                   MONITOR
     C                   EVAL      V10 = ''
     C                   MOVE(P)   *ON           V10
     C                   EVAL      M = 'M65 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M65 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M66 MOVE(P) *OFF V10 [/0]
     C                   MONITOR
     C                   EVAL      V10 = ''
     C                   MOVE(P)   *OFF          V10
     C                   EVAL      M = 'M66 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M66 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M67 MOVE(P) *ON Z50 [11111]
     C                   MONITOR
     C                   Z-ADD     99999         Z50
     C                   MOVE(P)   *ON           Z50
     C                   EVAL      M = 'M67 [' + %CHAR(Z50) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M67 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M68 MOVE(P) *OFF Z50 [0]
     C                   MONITOR
     C                   Z-ADD     99999         Z50
     C                   MOVE(P)   *OFF          Z50
     C                   EVAL      M = 'M68 [' + %CHAR(Z50) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M68 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M69 MOVE(P) *ON Z52 [111.11]
     C                   MONITOR
     C                   EVAL      Z52 = -222.22
     C                   MOVE(P)   *ON           Z52
     C                   EVAL      M = 'M69 [' + %CHAR(Z52) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M69 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M70 MOVE(P) *OFF Z52 [.00]
     C                   MONITOR
     C                   EVAL      Z52 = -222.22
     C                   MOVE(P)   *OFF          Z52
     C                   EVAL      M = 'M70 [' + %CHAR(Z52) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M70 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M71 MOVE(P) *ON P72 [11111.11]
     C                   MONITOR
     C                   EVAL      P72 = -22222.22
     C                   MOVE(P)   *ON           P72
     C                   EVAL      M = 'M71 [' + %CHAR(P72) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M71 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M72 MOVE(P) *OFF P72 [.00]
     C                   MONITOR
     C                   EVAL      P72 = -22222.22
     C                   MOVE(P)   *OFF          P72
     C                   EVAL      M = 'M72 [' + %CHAR(P72) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M72 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M73 MOVE(P) *ON P96 [111.111111]
     C                   MONITOR
     C                   EVAL      P96 = 222.222222
     C                   MOVE(P)   *ON           P96
     C                   EVAL      M = 'M73 [' + %CHAR(P96) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M73 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M74 MOVE(P) *OFF P96 [.000000]
     C                   MONITOR
     C                   EVAL      P96 = 222.222222
     C                   MOVE(P)   *OFF          P96
     C                   EVAL      M = 'M74 [' + %CHAR(P96) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M74 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M75 MOVE(P) *ON P150 [111111111111111]
     C                   MONITOR
     C                   EVAL      P150 = -5
     C                   MOVE(P)   *ON           P150
     C                   EVAL      M = 'M75 [' + %CHAR(P150) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M75 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M76 MOVE(P) *OFF P150 [0]
     C                   MONITOR
     C                   EVAL      P150 = -5
     C                   MOVE(P)   *OFF          P150
     C                   EVAL      M = 'M76 [' + %CHAR(P150) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M76 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M77 MOVE(P) *ON I3 [111]
     C                   MONITOR
     C                   EVAL      I3 = -5
     C                   MOVE(P)   *ON           I3
     C                   EVAL      M = 'M77 [' + %CHAR(I3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M77 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M78 MOVE(P) *OFF I3 [0]
     C                   MONITOR
     C                   EVAL      I3 = -5
     C                   MOVE(P)   *OFF          I3
     C                   EVAL      M = 'M78 [' + %CHAR(I3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M78 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M79 MOVE(P) *ON I5 [11111]
     C                   MONITOR
     C                   EVAL      I5 = -5
     C                   MOVE(P)   *ON           I5
     C                   EVAL      M = 'M79 [' + %CHAR(I5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M79 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M80 MOVE(P) *OFF I5 [0]
     C                   MONITOR
     C                   EVAL      I5 = -5
     C                   MOVE(P)   *OFF          I5
     C                   EVAL      M = 'M80 [' + %CHAR(I5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M80 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M81 MOVE(P) *ON I10 [1111111111]
     C                   MONITOR
     C                   EVAL      I10 = -5
     C                   MOVE(P)   *ON           I10
     C                   EVAL      M = 'M81 [' + %CHAR(I10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M81 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M82 MOVE(P) *OFF I10 [0]
     C                   MONITOR
     C                   EVAL      I10 = -5
     C                   MOVE(P)   *OFF          I10
     C                   EVAL      M = 'M82 [' + %CHAR(I10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M82 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M83 MOVE(P) *ON I20 [1111111111111111111]
     C                   MONITOR
     C                   EVAL      I20 = -5
     C                   MOVE(P)   *ON           I20
     C                   EVAL      M = 'M83 [' + %CHAR(I20) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M83 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M84 MOVE(P) *OFF I20 [0]
     C                   MONITOR
     C                   EVAL      I20 = -5
     C                   MOVE(P)   *OFF          I20
     C                   EVAL      M = 'M84 [' + %CHAR(I20) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M84 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M85 MOVE(P) *ON U3 [111]
     C                   MONITOR
     C                   EVAL      U3 = 5
     C                   MOVE(P)   *ON           U3
     C                   EVAL      M = 'M85 [' + %CHAR(U3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M85 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M86 MOVE(P) *OFF U3 [0]
     C                   MONITOR
     C                   EVAL      U3 = 5
     C                   MOVE(P)   *OFF          U3
     C                   EVAL      M = 'M86 [' + %CHAR(U3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M86 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M87 MOVE(P) *ON U5 [11111]
     C                   MONITOR
     C                   EVAL      U5 = 5
     C                   MOVE(P)   *ON           U5
     C                   EVAL      M = 'M87 [' + %CHAR(U5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M87 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M88 MOVE(P) *OFF U5 [0]
     C                   MONITOR
     C                   EVAL      U5 = 5
     C                   MOVE(P)   *OFF          U5
     C                   EVAL      M = 'M88 [' + %CHAR(U5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M88 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M89 MOVE(P) *ON U10 [1111111111]
     C                   MONITOR
     C                   EVAL      U10 = 5
     C                   MOVE(P)   *ON           U10
     C                   EVAL      M = 'M89 [' + %CHAR(U10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M89 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M90 MOVE(P) *OFF U10 [0]
     C                   MONITOR
     C                   EVAL      U10 = 5
     C                   MOVE(P)   *OFF          U10
     C                   EVAL      M = 'M90 [' + %CHAR(U10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M90 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M91 MOVE(P) *ON B40 [1111]
     C                   MONITOR
     C                   EVAL      B40 = -5
     C                   MOVE(P)   *ON           B40
     C                   EVAL      M = 'M91 [' + %CHAR(B40) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M91 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M92 MOVE(P) *OFF B40 [0]
     C                   MONITOR
     C                   EVAL      B40 = -5
     C                   MOVE(P)   *OFF          B40
     C                   EVAL      M = 'M92 [' + %CHAR(B40) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M92 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M93 MOVE(P) *ON B92 [1111111.11]
     C                   MONITOR
     C                   EVAL      B92 = -5.55
     C                   MOVE(P)   *ON           B92
     C                   EVAL      M = 'M93 [' + %CHAR(B92) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M93 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M94 MOVE(P) *OFF B92 [.00]
     C                   MONITOR
     C                   EVAL      B92 = -5.55
     C                   MOVE(P)   *OFF          B92
     C                   EVAL      M = 'M94 [' + %CHAR(B92) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M94 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M95 MOVE(P) *ON A3 [111/111/111]
     C                   MONITOR
     C                   EVAL      A3 = 'xyz'
     C                   MOVE(P)   *ON           A3
     C                   EVAL      M = 'M95 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M95 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M96 MOVE(P) *OFF A3 [000/000/000]
     C                   MONITOR
     C                   EVAL      A3 = 'xyz'
     C                   MOVE(P)   *OFF          A3
     C                   EVAL      M = 'M96 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M96 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M97 MOVE(P) *ON AV [1/111/]
     C                   MONITOR
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'abc'
     C                   EVAL      AV(3) = ''
     C                   MOVE(P)   *ON           AV
     C                   EVAL      M = 'M97 [' + AV(1) + '/' + AV(2) + '/'
     C                             + AV(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M97 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M98 MOVE(P) *OFF AV [0/000/]
     C                   MONITOR
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'abc'
     C                   EVAL      AV(3) = ''
     C                   MOVE(P)   *OFF          AV
     C                   EVAL      M = 'M98 [' + AV(1) + '/' + AV(2) + '/'
     C                             + AV(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M98 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M99 MOVE(P) *ON AZ [111/111/111]
     C                   MONITOR
     C                   EVAL      AZ = 2
     C                   MOVE(P)   *ON           AZ
     C                   EVAL      M = 'M99 [' + %CHAR(AZ(1)) + '/'
     C                             + %CHAR(AZ(2)) + '/' + %CHAR(AZ(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M99 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M100 MOVE(P) *OFF AZ [0/0/0]
     C                   MONITOR
     C                   EVAL      AZ = 2
     C                   MOVE(P)   *OFF          AZ
     C                   EVAL      M = 'M100 [' + %CHAR(AZ(1)) + '/'
     C                             + %CHAR(AZ(2)) + '/' + %CHAR(AZ(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M100 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M101 MOVE(P) *ON AP [111.11/111.11/111.11]
     C                   MONITOR
     C                   EVAL      AP = -2
     C                   MOVE(P)   *ON           AP
     C                   EVAL      M = 'M101 [' + %CHAR(AP(1)) + '/'
     C                             + %CHAR(AP(2)) + '/' + %CHAR(AP(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M101 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M102 MOVE(P) *OFF AP [.00/.00/.00]
     C                   MONITOR
     C                   EVAL      AP = -2
     C                   MOVE(P)   *OFF          AP
     C                   EVAL      M = 'M102 [' + %CHAR(AP(1)) + '/'
     C                             + %CHAR(AP(2)) + '/' + %CHAR(AP(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M102 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M103 MOVE(P) *ON AI [11111/11111/11111]
     C                   MONITOR
     C                   EVAL      AI = -2
     C                   MOVE(P)   *ON           AI
     C                   EVAL      M = 'M103 [' + %CHAR(AI(1)) + '/'
     C                             + %CHAR(AI(2)) + '/' + %CHAR(AI(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M103 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M104 MOVE(P) *OFF AI [0/0/0]
     C                   MONITOR
     C                   EVAL      AI = -2
     C                   MOVE(P)   *OFF          AI
     C                   EVAL      M = 'M104 [' + %CHAR(AI(1)) + '/'
     C                             + %CHAR(AI(2)) + '/' + %CHAR(AI(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M104 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M105 MOVE(P) *ON DS1 [111111111]
     C                   MONITOR
     C                   EVAL      DS1 = 'abcdefghi'
     C                   MOVE(P)   *ON           DS1
     C                   EVAL      M = 'M105 [' + DS1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M105 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M106 MOVE(P) *OFF DS1 [000000000]
     C                   MONITOR
     C                   EVAL      DS1 = 'abcdefghi'
     C                   MOVE(P)   *OFF          DS1
     C                   EVAL      M = 'M106 [' + DS1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M106 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M107 MOVE(P) *ON SP [11111]
     C                   MONITOR
     C                   EVAL      SP = -5
     C                   MOVE(P)   *ON           SP
     C                   EVAL      M = 'M107 [' + %CHAR(SP) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M107 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M108 MOVE(P) *OFF SP [0]
     C                   MONITOR
     C                   EVAL      SP = -5
     C                   MOVE(P)   *OFF          SP
     C                   EVAL      M = 'M108 [' + %CHAR(SP) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M108 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M109 MOVE(P) *ON SZ [111]
     C                   MONITOR
     C                   EVAL      SZ = -5
     C                   MOVE(P)   *ON           SZ
     C                   EVAL      M = 'M109 [' + %CHAR(SZ) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M109 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M110 MOVE(P) *OFF SZ [0]
     C                   MONITOR
     C                   EVAL      SZ = -5
     C                   MOVE(P)   *OFF          SZ
     C                   EVAL      M = 'M110 [' + %CHAR(SZ) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M110 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M111 MOVE(P) *ON OVA [ab11ef]
     C                   MONITOR
     C                   EVAL      OV = 'abcdef'
     C                   MOVE(P)   *ON           OVA
     C                   EVAL      M = 'M111 [' + OV + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M111 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M112 MOVE(P) *OFF OVA [ab00ef]
     C                   MONITOR
     C                   EVAL      OV = 'abcdef'
     C                   MOVE(P)   *OFF          OVA
     C                   EVAL      M = 'M112 [' + OV + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M112 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M113 MOVEL *ON C1 [1]
     C                   MONITOR
     C                   EVAL      C1 = 'x'
     C                   MOVEL     *ON           C1
     C                   EVAL      M = 'M113 [' + C1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M113 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M114 MOVEL *OFF C1 [0]
     C                   MONITOR
     C                   EVAL      C1 = 'x'
     C                   MOVEL     *OFF          C1
     C                   EVAL      M = 'M114 [' + C1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M114 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M115 MOVEL *ON C4 [1111]
     C                   MONITOR
     C                   EVAL      C4 = 'abcd'
     C                   MOVEL     *ON           C4
     C                   EVAL      M = 'M115 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M115 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M116 MOVEL *OFF C4 [0000]
     C                   MONITOR
     C                   EVAL      C4 = 'abcd'
     C                   MOVEL     *OFF          C4
     C                   EVAL      M = 'M116 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M116 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M117 MOVEL *ON C10 [1111111111]
     C                   MONITOR
     C                   EVAL      C10 = 'abcdefghij'
     C                   MOVEL     *ON           C10
     C                   EVAL      M = 'M117 [' + C10 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M117 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M118 MOVEL *OFF C10 [0000000000]
     C                   MONITOR
     C                   EVAL      C10 = 'abcdefghij'
     C                   MOVEL     *OFF          C10
     C                   EVAL      M = 'M118 [' + C10 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M118 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M119 MOVEL *ON V10 [111/3]
     C                   MONITOR
     C                   EVAL      V10 = 'qrs'
     C                   MOVEL     *ON           V10
     C                   EVAL      M = 'M119 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M119 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M120 MOVEL *OFF V10 [000/3]
     C                   MONITOR
     C                   EVAL      V10 = 'qrs'
     C                   MOVEL     *OFF          V10
     C                   EVAL      M = 'M120 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M120 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M121 MOVEL *ON V10 [/0]
     C                   MONITOR
     C                   EVAL      V10 = ''
     C                   MOVEL     *ON           V10
     C                   EVAL      M = 'M121 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M121 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M122 MOVEL *OFF V10 [/0]
     C                   MONITOR
     C                   EVAL      V10 = ''
     C                   MOVEL     *OFF          V10
     C                   EVAL      M = 'M122 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M122 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M123 MOVEL *ON Z50 [11111]
     C                   MONITOR
     C                   Z-ADD     99999         Z50
     C                   MOVEL     *ON           Z50
     C                   EVAL      M = 'M123 [' + %CHAR(Z50) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M123 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M124 MOVEL *OFF Z50 [0]
     C                   MONITOR
     C                   Z-ADD     99999         Z50
     C                   MOVEL     *OFF          Z50
     C                   EVAL      M = 'M124 [' + %CHAR(Z50) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M124 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M125 MOVEL *ON Z52 [111.11]
     C                   MONITOR
     C                   EVAL      Z52 = -222.22
     C                   MOVEL     *ON           Z52
     C                   EVAL      M = 'M125 [' + %CHAR(Z52) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M125 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M126 MOVEL *OFF Z52 [.00]
     C                   MONITOR
     C                   EVAL      Z52 = -222.22
     C                   MOVEL     *OFF          Z52
     C                   EVAL      M = 'M126 [' + %CHAR(Z52) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M126 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M127 MOVEL *ON P72 [11111.11]
     C                   MONITOR
     C                   EVAL      P72 = -22222.22
     C                   MOVEL     *ON           P72
     C                   EVAL      M = 'M127 [' + %CHAR(P72) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M127 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M128 MOVEL *OFF P72 [.00]
     C                   MONITOR
     C                   EVAL      P72 = -22222.22
     C                   MOVEL     *OFF          P72
     C                   EVAL      M = 'M128 [' + %CHAR(P72) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M128 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M129 MOVEL *ON P96 [111.111111]
     C                   MONITOR
     C                   EVAL      P96 = 222.222222
     C                   MOVEL     *ON           P96
     C                   EVAL      M = 'M129 [' + %CHAR(P96) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M129 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M130 MOVEL *OFF P96 [.000000]
     C                   MONITOR
     C                   EVAL      P96 = 222.222222
     C                   MOVEL     *OFF          P96
     C                   EVAL      M = 'M130 [' + %CHAR(P96) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M130 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M131 MOVEL *ON P150 [111111111111111]
     C                   MONITOR
     C                   EVAL      P150 = -5
     C                   MOVEL     *ON           P150
     C                   EVAL      M = 'M131 [' + %CHAR(P150) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M131 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M132 MOVEL *OFF P150 [0]
     C                   MONITOR
     C                   EVAL      P150 = -5
     C                   MOVEL     *OFF          P150
     C                   EVAL      M = 'M132 [' + %CHAR(P150) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M132 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M133 MOVEL *ON I3 [111]
     C                   MONITOR
     C                   EVAL      I3 = -5
     C                   MOVEL     *ON           I3
     C                   EVAL      M = 'M133 [' + %CHAR(I3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M133 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M134 MOVEL *OFF I3 [0]
     C                   MONITOR
     C                   EVAL      I3 = -5
     C                   MOVEL     *OFF          I3
     C                   EVAL      M = 'M134 [' + %CHAR(I3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M134 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M135 MOVEL *ON I5 [11111]
     C                   MONITOR
     C                   EVAL      I5 = -5
     C                   MOVEL     *ON           I5
     C                   EVAL      M = 'M135 [' + %CHAR(I5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M135 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M136 MOVEL *OFF I5 [0]
     C                   MONITOR
     C                   EVAL      I5 = -5
     C                   MOVEL     *OFF          I5
     C                   EVAL      M = 'M136 [' + %CHAR(I5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M136 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M137 MOVEL *ON I10 [1111111111]
     C                   MONITOR
     C                   EVAL      I10 = -5
     C                   MOVEL     *ON           I10
     C                   EVAL      M = 'M137 [' + %CHAR(I10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M137 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M138 MOVEL *OFF I10 [0]
     C                   MONITOR
     C                   EVAL      I10 = -5
     C                   MOVEL     *OFF          I10
     C                   EVAL      M = 'M138 [' + %CHAR(I10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M138 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M139 MOVEL *ON I20 [1111111111111111111]
     C                   MONITOR
     C                   EVAL      I20 = -5
     C                   MOVEL     *ON           I20
     C                   EVAL      M = 'M139 [' + %CHAR(I20) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M139 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M140 MOVEL *OFF I20 [0]
     C                   MONITOR
     C                   EVAL      I20 = -5
     C                   MOVEL     *OFF          I20
     C                   EVAL      M = 'M140 [' + %CHAR(I20) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M140 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M141 MOVEL *ON U3 [111]
     C                   MONITOR
     C                   EVAL      U3 = 5
     C                   MOVEL     *ON           U3
     C                   EVAL      M = 'M141 [' + %CHAR(U3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M141 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M142 MOVEL *OFF U3 [0]
     C                   MONITOR
     C                   EVAL      U3 = 5
     C                   MOVEL     *OFF          U3
     C                   EVAL      M = 'M142 [' + %CHAR(U3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M142 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M143 MOVEL *ON U5 [11111]
     C                   MONITOR
     C                   EVAL      U5 = 5
     C                   MOVEL     *ON           U5
     C                   EVAL      M = 'M143 [' + %CHAR(U5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M143 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M144 MOVEL *OFF U5 [0]
     C                   MONITOR
     C                   EVAL      U5 = 5
     C                   MOVEL     *OFF          U5
     C                   EVAL      M = 'M144 [' + %CHAR(U5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M144 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M145 MOVEL *ON U10 [1111111111]
     C                   MONITOR
     C                   EVAL      U10 = 5
     C                   MOVEL     *ON           U10
     C                   EVAL      M = 'M145 [' + %CHAR(U10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M145 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M146 MOVEL *OFF U10 [0]
     C                   MONITOR
     C                   EVAL      U10 = 5
     C                   MOVEL     *OFF          U10
     C                   EVAL      M = 'M146 [' + %CHAR(U10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M146 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M147 MOVEL *ON B40 [1111]
     C                   MONITOR
     C                   EVAL      B40 = -5
     C                   MOVEL     *ON           B40
     C                   EVAL      M = 'M147 [' + %CHAR(B40) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M147 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M148 MOVEL *OFF B40 [0]
     C                   MONITOR
     C                   EVAL      B40 = -5
     C                   MOVEL     *OFF          B40
     C                   EVAL      M = 'M148 [' + %CHAR(B40) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M148 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M149 MOVEL *ON B92 [1111111.11]
     C                   MONITOR
     C                   EVAL      B92 = -5.55
     C                   MOVEL     *ON           B92
     C                   EVAL      M = 'M149 [' + %CHAR(B92) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M149 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M150 MOVEL *OFF B92 [.00]
     C                   MONITOR
     C                   EVAL      B92 = -5.55
     C                   MOVEL     *OFF          B92
     C                   EVAL      M = 'M150 [' + %CHAR(B92) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M150 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M151 MOVEL *ON A3 [111/111/111]
     C                   MONITOR
     C                   EVAL      A3 = 'xyz'
     C                   MOVEL     *ON           A3
     C                   EVAL      M = 'M151 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M151 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M152 MOVEL *OFF A3 [000/000/000]
     C                   MONITOR
     C                   EVAL      A3 = 'xyz'
     C                   MOVEL     *OFF          A3
     C                   EVAL      M = 'M152 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M152 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M153 MOVEL *ON AV [1/111/]
     C                   MONITOR
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'abc'
     C                   EVAL      AV(3) = ''
     C                   MOVEL     *ON           AV
     C                   EVAL      M = 'M153 [' + AV(1) + '/' + AV(2) + '/'
     C                             + AV(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M153 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M154 MOVEL *OFF AV [0/000/]
     C                   MONITOR
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'abc'
     C                   EVAL      AV(3) = ''
     C                   MOVEL     *OFF          AV
     C                   EVAL      M = 'M154 [' + AV(1) + '/' + AV(2) + '/'
     C                             + AV(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M154 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M155 MOVEL *ON AZ [111/111/111]
     C                   MONITOR
     C                   EVAL      AZ = 2
     C                   MOVEL     *ON           AZ
     C                   EVAL      M = 'M155 [' + %CHAR(AZ(1)) + '/'
     C                             + %CHAR(AZ(2)) + '/' + %CHAR(AZ(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M155 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M156 MOVEL *OFF AZ [0/0/0]
     C                   MONITOR
     C                   EVAL      AZ = 2
     C                   MOVEL     *OFF          AZ
     C                   EVAL      M = 'M156 [' + %CHAR(AZ(1)) + '/'
     C                             + %CHAR(AZ(2)) + '/' + %CHAR(AZ(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M156 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M157 MOVEL *ON AP [111.11/111.11/111.11]
     C                   MONITOR
     C                   EVAL      AP = -2
     C                   MOVEL     *ON           AP
     C                   EVAL      M = 'M157 [' + %CHAR(AP(1)) + '/'
     C                             + %CHAR(AP(2)) + '/' + %CHAR(AP(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M157 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M158 MOVEL *OFF AP [.00/.00/.00]
     C                   MONITOR
     C                   EVAL      AP = -2
     C                   MOVEL     *OFF          AP
     C                   EVAL      M = 'M158 [' + %CHAR(AP(1)) + '/'
     C                             + %CHAR(AP(2)) + '/' + %CHAR(AP(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M158 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M159 MOVEL *ON AI [11111/11111/11111]
     C                   MONITOR
     C                   EVAL      AI = -2
     C                   MOVEL     *ON           AI
     C                   EVAL      M = 'M159 [' + %CHAR(AI(1)) + '/'
     C                             + %CHAR(AI(2)) + '/' + %CHAR(AI(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M159 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M160 MOVEL *OFF AI [0/0/0]
     C                   MONITOR
     C                   EVAL      AI = -2
     C                   MOVEL     *OFF          AI
     C                   EVAL      M = 'M160 [' + %CHAR(AI(1)) + '/'
     C                             + %CHAR(AI(2)) + '/' + %CHAR(AI(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M160 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M161 MOVEL *ON DS1 [111111111]
     C                   MONITOR
     C                   EVAL      DS1 = 'abcdefghi'
     C                   MOVEL     *ON           DS1
     C                   EVAL      M = 'M161 [' + DS1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M161 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M162 MOVEL *OFF DS1 [000000000]
     C                   MONITOR
     C                   EVAL      DS1 = 'abcdefghi'
     C                   MOVEL     *OFF          DS1
     C                   EVAL      M = 'M162 [' + DS1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M162 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M163 MOVEL *ON SP [11111]
     C                   MONITOR
     C                   EVAL      SP = -5
     C                   MOVEL     *ON           SP
     C                   EVAL      M = 'M163 [' + %CHAR(SP) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M163 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M164 MOVEL *OFF SP [0]
     C                   MONITOR
     C                   EVAL      SP = -5
     C                   MOVEL     *OFF          SP
     C                   EVAL      M = 'M164 [' + %CHAR(SP) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M164 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M165 MOVEL *ON SZ [111]
     C                   MONITOR
     C                   EVAL      SZ = -5
     C                   MOVEL     *ON           SZ
     C                   EVAL      M = 'M165 [' + %CHAR(SZ) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M165 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M166 MOVEL *OFF SZ [0]
     C                   MONITOR
     C                   EVAL      SZ = -5
     C                   MOVEL     *OFF          SZ
     C                   EVAL      M = 'M166 [' + %CHAR(SZ) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M166 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M167 MOVEL *ON OVA [ab11ef]
     C                   MONITOR
     C                   EVAL      OV = 'abcdef'
     C                   MOVEL     *ON           OVA
     C                   EVAL      M = 'M167 [' + OV + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M167 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M168 MOVEL *OFF OVA [ab00ef]
     C                   MONITOR
     C                   EVAL      OV = 'abcdef'
     C                   MOVEL     *OFF          OVA
     C                   EVAL      M = 'M168 [' + OV + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M168 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M169 MOVEL(P) *ON C1 [1]
     C                   MONITOR
     C                   EVAL      C1 = 'x'
     C                   MOVEL(P)  *ON           C1
     C                   EVAL      M = 'M169 [' + C1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M169 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M170 MOVEL(P) *OFF C1 [0]
     C                   MONITOR
     C                   EVAL      C1 = 'x'
     C                   MOVEL(P)  *OFF          C1
     C                   EVAL      M = 'M170 [' + C1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M170 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M171 MOVEL(P) *ON C4 [1111]
     C                   MONITOR
     C                   EVAL      C4 = 'abcd'
     C                   MOVEL(P)  *ON           C4
     C                   EVAL      M = 'M171 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M171 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M172 MOVEL(P) *OFF C4 [0000]
     C                   MONITOR
     C                   EVAL      C4 = 'abcd'
     C                   MOVEL(P)  *OFF          C4
     C                   EVAL      M = 'M172 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M172 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M173 MOVEL(P) *ON C10 [1111111111]
     C                   MONITOR
     C                   EVAL      C10 = 'abcdefghij'
     C                   MOVEL(P)  *ON           C10
     C                   EVAL      M = 'M173 [' + C10 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M173 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M174 MOVEL(P) *OFF C10 [0000000000]
     C                   MONITOR
     C                   EVAL      C10 = 'abcdefghij'
     C                   MOVEL(P)  *OFF          C10
     C                   EVAL      M = 'M174 [' + C10 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M174 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M175 MOVEL(P) *ON V10 [111/3]
     C                   MONITOR
     C                   EVAL      V10 = 'qrs'
     C                   MOVEL(P)  *ON           V10
     C                   EVAL      M = 'M175 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M175 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M176 MOVEL(P) *OFF V10 [000/3]
     C                   MONITOR
     C                   EVAL      V10 = 'qrs'
     C                   MOVEL(P)  *OFF          V10
     C                   EVAL      M = 'M176 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M176 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M177 MOVEL(P) *ON V10 [/0]
     C                   MONITOR
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  *ON           V10
     C                   EVAL      M = 'M177 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M177 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M178 MOVEL(P) *OFF V10 [/0]
     C                   MONITOR
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  *OFF          V10
     C                   EVAL      M = 'M178 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M178 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M179 MOVEL(P) *ON Z50 [11111]
     C                   MONITOR
     C                   Z-ADD     99999         Z50
     C                   MOVEL(P)  *ON           Z50
     C                   EVAL      M = 'M179 [' + %CHAR(Z50) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M179 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M180 MOVEL(P) *OFF Z50 [0]
     C                   MONITOR
     C                   Z-ADD     99999         Z50
     C                   MOVEL(P)  *OFF          Z50
     C                   EVAL      M = 'M180 [' + %CHAR(Z50) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M180 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M181 MOVEL(P) *ON Z52 [111.11]
     C                   MONITOR
     C                   EVAL      Z52 = -222.22
     C                   MOVEL(P)  *ON           Z52
     C                   EVAL      M = 'M181 [' + %CHAR(Z52) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M181 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M182 MOVEL(P) *OFF Z52 [.00]
     C                   MONITOR
     C                   EVAL      Z52 = -222.22
     C                   MOVEL(P)  *OFF          Z52
     C                   EVAL      M = 'M182 [' + %CHAR(Z52) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M182 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M183 MOVEL(P) *ON P72 [11111.11]
     C                   MONITOR
     C                   EVAL      P72 = -22222.22
     C                   MOVEL(P)  *ON           P72
     C                   EVAL      M = 'M183 [' + %CHAR(P72) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M183 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M184 MOVEL(P) *OFF P72 [.00]
     C                   MONITOR
     C                   EVAL      P72 = -22222.22
     C                   MOVEL(P)  *OFF          P72
     C                   EVAL      M = 'M184 [' + %CHAR(P72) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M184 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M185 MOVEL(P) *ON P96 [111.111111]
     C                   MONITOR
     C                   EVAL      P96 = 222.222222
     C                   MOVEL(P)  *ON           P96
     C                   EVAL      M = 'M185 [' + %CHAR(P96) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M185 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M186 MOVEL(P) *OFF P96 [.000000]
     C                   MONITOR
     C                   EVAL      P96 = 222.222222
     C                   MOVEL(P)  *OFF          P96
     C                   EVAL      M = 'M186 [' + %CHAR(P96) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M186 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M187 MOVEL(P) *ON P150 [111111111111111]
     C                   MONITOR
     C                   EVAL      P150 = -5
     C                   MOVEL(P)  *ON           P150
     C                   EVAL      M = 'M187 [' + %CHAR(P150) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M187 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M188 MOVEL(P) *OFF P150 [0]
     C                   MONITOR
     C                   EVAL      P150 = -5
     C                   MOVEL(P)  *OFF          P150
     C                   EVAL      M = 'M188 [' + %CHAR(P150) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M188 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M189 MOVEL(P) *ON I3 [111]
     C                   MONITOR
     C                   EVAL      I3 = -5
     C                   MOVEL(P)  *ON           I3
     C                   EVAL      M = 'M189 [' + %CHAR(I3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M189 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M190 MOVEL(P) *OFF I3 [0]
     C                   MONITOR
     C                   EVAL      I3 = -5
     C                   MOVEL(P)  *OFF          I3
     C                   EVAL      M = 'M190 [' + %CHAR(I3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M190 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M191 MOVEL(P) *ON I5 [11111]
     C                   MONITOR
     C                   EVAL      I5 = -5
     C                   MOVEL(P)  *ON           I5
     C                   EVAL      M = 'M191 [' + %CHAR(I5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M191 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M192 MOVEL(P) *OFF I5 [0]
     C                   MONITOR
     C                   EVAL      I5 = -5
     C                   MOVEL(P)  *OFF          I5
     C                   EVAL      M = 'M192 [' + %CHAR(I5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M192 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M193 MOVEL(P) *ON I10 [1111111111]
     C                   MONITOR
     C                   EVAL      I10 = -5
     C                   MOVEL(P)  *ON           I10
     C                   EVAL      M = 'M193 [' + %CHAR(I10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M193 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M194 MOVEL(P) *OFF I10 [0]
     C                   MONITOR
     C                   EVAL      I10 = -5
     C                   MOVEL(P)  *OFF          I10
     C                   EVAL      M = 'M194 [' + %CHAR(I10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M194 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M195 MOVEL(P) *ON I20 [1111111111111111111]
     C                   MONITOR
     C                   EVAL      I20 = -5
     C                   MOVEL(P)  *ON           I20
     C                   EVAL      M = 'M195 [' + %CHAR(I20) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M195 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M196 MOVEL(P) *OFF I20 [0]
     C                   MONITOR
     C                   EVAL      I20 = -5
     C                   MOVEL(P)  *OFF          I20
     C                   EVAL      M = 'M196 [' + %CHAR(I20) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M196 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M197 MOVEL(P) *ON U3 [111]
     C                   MONITOR
     C                   EVAL      U3 = 5
     C                   MOVEL(P)  *ON           U3
     C                   EVAL      M = 'M197 [' + %CHAR(U3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M197 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M198 MOVEL(P) *OFF U3 [0]
     C                   MONITOR
     C                   EVAL      U3 = 5
     C                   MOVEL(P)  *OFF          U3
     C                   EVAL      M = 'M198 [' + %CHAR(U3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M198 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M199 MOVEL(P) *ON U5 [11111]
     C                   MONITOR
     C                   EVAL      U5 = 5
     C                   MOVEL(P)  *ON           U5
     C                   EVAL      M = 'M199 [' + %CHAR(U5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M199 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M200 MOVEL(P) *OFF U5 [0]
     C                   MONITOR
     C                   EVAL      U5 = 5
     C                   MOVEL(P)  *OFF          U5
     C                   EVAL      M = 'M200 [' + %CHAR(U5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M200 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M201 MOVEL(P) *ON U10 [1111111111]
     C                   MONITOR
     C                   EVAL      U10 = 5
     C                   MOVEL(P)  *ON           U10
     C                   EVAL      M = 'M201 [' + %CHAR(U10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M201 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M202 MOVEL(P) *OFF U10 [0]
     C                   MONITOR
     C                   EVAL      U10 = 5
     C                   MOVEL(P)  *OFF          U10
     C                   EVAL      M = 'M202 [' + %CHAR(U10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M202 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M203 MOVEL(P) *ON B40 [1111]
     C                   MONITOR
     C                   EVAL      B40 = -5
     C                   MOVEL(P)  *ON           B40
     C                   EVAL      M = 'M203 [' + %CHAR(B40) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M203 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M204 MOVEL(P) *OFF B40 [0]
     C                   MONITOR
     C                   EVAL      B40 = -5
     C                   MOVEL(P)  *OFF          B40
     C                   EVAL      M = 'M204 [' + %CHAR(B40) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M204 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M205 MOVEL(P) *ON B92 [1111111.11]
     C                   MONITOR
     C                   EVAL      B92 = -5.55
     C                   MOVEL(P)  *ON           B92
     C                   EVAL      M = 'M205 [' + %CHAR(B92) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M205 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M206 MOVEL(P) *OFF B92 [.00]
     C                   MONITOR
     C                   EVAL      B92 = -5.55
     C                   MOVEL(P)  *OFF          B92
     C                   EVAL      M = 'M206 [' + %CHAR(B92) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M206 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M207 MOVEL(P) *ON A3 [111/111/111]
     C                   MONITOR
     C                   EVAL      A3 = 'xyz'
     C                   MOVEL(P)  *ON           A3
     C                   EVAL      M = 'M207 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M207 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M208 MOVEL(P) *OFF A3 [000/000/000]
     C                   MONITOR
     C                   EVAL      A3 = 'xyz'
     C                   MOVEL(P)  *OFF          A3
     C                   EVAL      M = 'M208 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M208 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M209 MOVEL(P) *ON AV [1/111/]
     C                   MONITOR
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'abc'
     C                   EVAL      AV(3) = ''
     C                   MOVEL(P)  *ON           AV
     C                   EVAL      M = 'M209 [' + AV(1) + '/' + AV(2) + '/'
     C                             + AV(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M209 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M210 MOVEL(P) *OFF AV [0/000/]
     C                   MONITOR
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'abc'
     C                   EVAL      AV(3) = ''
     C                   MOVEL(P)  *OFF          AV
     C                   EVAL      M = 'M210 [' + AV(1) + '/' + AV(2) + '/'
     C                             + AV(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M210 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M211 MOVEL(P) *ON AZ [111/111/111]
     C                   MONITOR
     C                   EVAL      AZ = 2
     C                   MOVEL(P)  *ON           AZ
     C                   EVAL      M = 'M211 [' + %CHAR(AZ(1)) + '/'
     C                             + %CHAR(AZ(2)) + '/' + %CHAR(AZ(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M211 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M212 MOVEL(P) *OFF AZ [0/0/0]
     C                   MONITOR
     C                   EVAL      AZ = 2
     C                   MOVEL(P)  *OFF          AZ
     C                   EVAL      M = 'M212 [' + %CHAR(AZ(1)) + '/'
     C                             + %CHAR(AZ(2)) + '/' + %CHAR(AZ(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M212 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M213 MOVEL(P) *ON AP [111.11/111.11/111.11]
     C                   MONITOR
     C                   EVAL      AP = -2
     C                   MOVEL(P)  *ON           AP
     C                   EVAL      M = 'M213 [' + %CHAR(AP(1)) + '/'
     C                             + %CHAR(AP(2)) + '/' + %CHAR(AP(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M213 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M214 MOVEL(P) *OFF AP [.00/.00/.00]
     C                   MONITOR
     C                   EVAL      AP = -2
     C                   MOVEL(P)  *OFF          AP
     C                   EVAL      M = 'M214 [' + %CHAR(AP(1)) + '/'
     C                             + %CHAR(AP(2)) + '/' + %CHAR(AP(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M214 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M215 MOVEL(P) *ON AI [11111/11111/11111]
     C                   MONITOR
     C                   EVAL      AI = -2
     C                   MOVEL(P)  *ON           AI
     C                   EVAL      M = 'M215 [' + %CHAR(AI(1)) + '/'
     C                             + %CHAR(AI(2)) + '/' + %CHAR(AI(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M215 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M216 MOVEL(P) *OFF AI [0/0/0]
     C                   MONITOR
     C                   EVAL      AI = -2
     C                   MOVEL(P)  *OFF          AI
     C                   EVAL      M = 'M216 [' + %CHAR(AI(1)) + '/'
     C                             + %CHAR(AI(2)) + '/' + %CHAR(AI(3)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M216 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M217 MOVEL(P) *ON DS1 [111111111]
     C                   MONITOR
     C                   EVAL      DS1 = 'abcdefghi'
     C                   MOVEL(P)  *ON           DS1
     C                   EVAL      M = 'M217 [' + DS1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M217 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M218 MOVEL(P) *OFF DS1 [000000000]
     C                   MONITOR
     C                   EVAL      DS1 = 'abcdefghi'
     C                   MOVEL(P)  *OFF          DS1
     C                   EVAL      M = 'M218 [' + DS1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M218 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M219 MOVEL(P) *ON SP [11111]
     C                   MONITOR
     C                   EVAL      SP = -5
     C                   MOVEL(P)  *ON           SP
     C                   EVAL      M = 'M219 [' + %CHAR(SP) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M219 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M220 MOVEL(P) *OFF SP [0]
     C                   MONITOR
     C                   EVAL      SP = -5
     C                   MOVEL(P)  *OFF          SP
     C                   EVAL      M = 'M220 [' + %CHAR(SP) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M220 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M221 MOVEL(P) *ON SZ [111]
     C                   MONITOR
     C                   EVAL      SZ = -5
     C                   MOVEL(P)  *ON           SZ
     C                   EVAL      M = 'M221 [' + %CHAR(SZ) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M221 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M222 MOVEL(P) *OFF SZ [0]
     C                   MONITOR
     C                   EVAL      SZ = -5
     C                   MOVEL(P)  *OFF          SZ
     C                   EVAL      M = 'M222 [' + %CHAR(SZ) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M222 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M223 MOVEL(P) *ON OVA [ab11ef]
     C                   MONITOR
     C                   EVAL      OV = 'abcdef'
     C                   MOVEL(P)  *ON           OVA
     C                   EVAL      M = 'M223 [' + OV + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M223 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * M224 MOVEL(P) *OFF OVA [ab00ef]
     C                   MONITOR
     C                   EVAL      OV = 'abcdef'
     C                   MOVEL(P)  *OFF          OVA
     C                   EVAL      M = 'M224 [' + OV + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'M224 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R225 MOVEL *ALL'1' C1 [1]
     C                   MONITOR
     C                   EVAL      C1 = 'x'
     C                   MOVEL     *ALL'1'       C1
     C                   EVAL      M = 'R225 [' + C1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R225 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R226 MOVEL *ALL'1' C4 [1111]
     C                   MONITOR
     C                   EVAL      C4 = 'abcd'
     C                   MOVEL     *ALL'1'       C4
     C                   EVAL      M = 'R226 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R226 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R227 MOVEL *ALL'1' C10 [1111111111]
     C                   MONITOR
     C                   EVAL      C10 = 'abcdefghij'
     C                   MOVEL     *ALL'1'       C10
     C                   EVAL      M = 'R227 [' + C10 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R227 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R228 MOVEL *ALL'1' V10 [111/3]
     C                   MONITOR
     C                   EVAL      V10 = 'qrs'
     C                   MOVEL     *ALL'1'       V10
     C                   EVAL      M = 'R228 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R228 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R229 MOVEL *ALL'1' V10 [/0]
     C                   MONITOR
     C                   EVAL      V10 = ''
     C                   MOVEL     *ALL'1'       V10
     C                   EVAL      M = 'R229 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R229 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R230 MOVEL *ALL'1' Z50 [11111]
     C                   MONITOR
     C                   Z-ADD     99999         Z50
     C                   MOVEL     *ALL'1'       Z50
     C                   EVAL      M = 'R230 [' + %CHAR(Z50) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R230 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R231 MOVEL *ALL'1' Z52 [111.11]
     C                   MONITOR
     C                   EVAL      Z52 = -222.22
     C                   MOVEL     *ALL'1'       Z52
     C                   EVAL      M = 'R231 [' + %CHAR(Z52) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R231 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R232 MOVEL *ALL'1' P72 [11111.11]
     C                   MONITOR
     C                   EVAL      P72 = -22222.22
     C                   MOVEL     *ALL'1'       P72
     C                   EVAL      M = 'R232 [' + %CHAR(P72) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R232 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R233 MOVEL *ALL'1' P96 [111.111111]
     C                   MONITOR
     C                   EVAL      P96 = 222.222222
     C                   MOVEL     *ALL'1'       P96
     C                   EVAL      M = 'R233 [' + %CHAR(P96) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R233 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R234 MOVEL *ALL'1' P150 [111111111111111]
     C                   MONITOR
     C                   EVAL      P150 = -5
     C                   MOVEL     *ALL'1'       P150
     C                   EVAL      M = 'R234 [' + %CHAR(P150) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R234 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R235 MOVEL *ALL'1' I3 [111]
     C                   MONITOR
     C                   EVAL      I3 = -5
     C                   MOVEL     *ALL'1'       I3
     C                   EVAL      M = 'R235 [' + %CHAR(I3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R235 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R236 MOVEL *ALL'1' I5 [11111]
     C                   MONITOR
     C                   EVAL      I5 = -5
     C                   MOVEL     *ALL'1'       I5
     C                   EVAL      M = 'R236 [' + %CHAR(I5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R236 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R237 MOVEL *ALL'1' I10 [1111111111]
     C                   MONITOR
     C                   EVAL      I10 = -5
     C                   MOVEL     *ALL'1'       I10
     C                   EVAL      M = 'R237 [' + %CHAR(I10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R237 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R238 MOVEL *ALL'1' I20 [1111111111111111111]
     C                   MONITOR
     C                   EVAL      I20 = -5
     C                   MOVEL     *ALL'1'       I20
     C                   EVAL      M = 'R238 [' + %CHAR(I20) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R238 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R239 MOVEL *ALL'1' U3 [111]
     C                   MONITOR
     C                   EVAL      U3 = 5
     C                   MOVEL     *ALL'1'       U3
     C                   EVAL      M = 'R239 [' + %CHAR(U3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R239 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R240 MOVEL *ALL'1' U5 [11111]
     C                   MONITOR
     C                   EVAL      U5 = 5
     C                   MOVEL     *ALL'1'       U5
     C                   EVAL      M = 'R240 [' + %CHAR(U5) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R240 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R241 MOVEL *ALL'1' U10 [1111111111]
     C                   MONITOR
     C                   EVAL      U10 = 5
     C                   MOVEL     *ALL'1'       U10
     C                   EVAL      M = 'R241 [' + %CHAR(U10) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R241 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R242 MOVEL *ALL'1' B40 [1111]
     C                   MONITOR
     C                   EVAL      B40 = -5
     C                   MOVEL     *ALL'1'       B40
     C                   EVAL      M = 'R242 [' + %CHAR(B40) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R242 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R243 MOVEL *ALL'1' B92 [1111111.11]
     C                   MONITOR
     C                   EVAL      B92 = -5.55
     C                   MOVEL     *ALL'1'       B92
     C                   EVAL      M = 'R243 [' + %CHAR(B92) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R243 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R244 MOVEL *ALL'1' A3 [111/111/111]
     C                   MONITOR
     C                   EVAL      A3 = 'xyz'
     C                   MOVEL     *ALL'1'       A3
     C                   EVAL      M = 'R244 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R244 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R245 MOVEL *ALL'1' AV [1/111/]
     C                   MONITOR
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'abc'
     C                   EVAL      AV(3) = ''
     C                   MOVEL     *ALL'1'       AV
     C                   EVAL      M = 'R245 [' + AV(1) + '/' + AV(2) + '/'
     C                             + AV(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R245 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R250 MOVEL *ALL'1' SP [11111]
     C                   MONITOR
     C                   EVAL      SP = -5
     C                   MOVEL     *ALL'1'       SP
     C                   EVAL      M = 'R250 [' + %CHAR(SP) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R250 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R251 MOVEL *ALL'1' SZ [111]
     C                   MONITOR
     C                   EVAL      SZ = -5
     C                   MOVEL     *ALL'1'       SZ
     C                   EVAL      M = 'R251 [' + %CHAR(SZ) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R251 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * R252 MOVEL *ALL'1' OVA [ab11ef]
     C                   MONITOR
     C                   EVAL      OV = 'abcdef'
     C                   MOVEL     *ALL'1'       OVA
     C                   EVAL      M = 'R252 [' + OV + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'R252 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E253 EVAL C1 = *ON [1]
     C                   MONITOR
     C                   EVAL      C1 = 'x'
     C                   EVAL      C1 = *ON
     C                   EVAL      M = 'E253 [' + C1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E253 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E254 EVAL C1 = *OFF [0]
     C                   MONITOR
     C                   EVAL      C1 = 'x'
     C                   EVAL      C1 = *OFF
     C                   EVAL      M = 'E254 [' + C1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E254 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E255 EVAL C4 = *ON [1111]
     C                   MONITOR
     C                   EVAL      C4 = 'abcd'
     C                   EVAL      C4 = *ON
     C                   EVAL      M = 'E255 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E255 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E256 EVAL C4 = *OFF [0000]
     C                   MONITOR
     C                   EVAL      C4 = 'abcd'
     C                   EVAL      C4 = *OFF
     C                   EVAL      M = 'E256 [' + C4 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E256 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E257 EVAL C10 = *ON [1111111111]
     C                   MONITOR
     C                   EVAL      C10 = 'abcdefghij'
     C                   EVAL      C10 = *ON
     C                   EVAL      M = 'E257 [' + C10 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E257 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E258 EVAL C10 = *OFF [0000000000]
     C                   MONITOR
     C                   EVAL      C10 = 'abcdefghij'
     C                   EVAL      C10 = *OFF
     C                   EVAL      M = 'E258 [' + C10 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E258 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E259 EVAL V10 = *ON [1111111111/10]
     C                   MONITOR
     C                   EVAL      V10 = 'qrs'
     C                   EVAL      V10 = *ON
     C                   EVAL      M = 'E259 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E259 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E260 EVAL V10 = *OFF [0000000000/10]
     C                   MONITOR
     C                   EVAL      V10 = 'qrs'
     C                   EVAL      V10 = *OFF
     C                   EVAL      M = 'E260 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E260 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E261 EVAL V10 = *ON [1111111111/10]
     C                   MONITOR
     C                   EVAL      V10 = ''
     C                   EVAL      V10 = *ON
     C                   EVAL      M = 'E261 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E261 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E262 EVAL V10 = *OFF [0000000000/10]
     C                   MONITOR
     C                   EVAL      V10 = ''
     C                   EVAL      V10 = *OFF
     C                   EVAL      M = 'E262 [' + V10 + '/' + %CHAR(%LEN(V10))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E262 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E263 EVAL A3 = *ON [111/111/111]
     C                   MONITOR
     C                   EVAL      A3 = 'xyz'
     C                   EVAL      A3 = *ON
     C                   EVAL      M = 'E263 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E263 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E264 EVAL A3 = *OFF [000/000/000]
     C                   MONITOR
     C                   EVAL      A3 = 'xyz'
     C                   EVAL      A3 = *OFF
     C                   EVAL      M = 'E264 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E264 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E265 EVAL AV = *ON [11111/11111/11111]
     C                   MONITOR
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'abc'
     C                   EVAL      AV(3) = ''
     C                   EVAL      AV = *ON
     C                   EVAL      M = 'E265 [' + AV(1) + '/' + AV(2) + '/'
     C                             + AV(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E265 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E266 EVAL AV = *OFF [00000/00000/00000]
     C                   MONITOR
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'abc'
     C                   EVAL      AV(3) = ''
     C                   EVAL      AV = *OFF
     C                   EVAL      M = 'E266 [' + AV(1) + '/' + AV(2) + '/'
     C                             + AV(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E266 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E267 EVAL DS1 = *ON [111111111]
     C                   MONITOR
     C                   EVAL      DS1 = 'abcdefghi'
     C                   EVAL      DS1 = *ON
     C                   EVAL      M = 'E267 [' + DS1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E267 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E268 EVAL DS1 = *OFF [000000000]
     C                   MONITOR
     C                   EVAL      DS1 = 'abcdefghi'
     C                   EVAL      DS1 = *OFF
     C                   EVAL      M = 'E268 [' + DS1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E268 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E269 EVAL A3(2) = *ON [xyz/111/xyz]
     C                   MONITOR
     C                   EVAL      A3 = 'xyz'
     C                   EVAL      A3(2) = *ON
     C                   EVAL      M = 'E269 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E269 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E270 EVAL A3(2) = *OFF [xyz/000/xyz]
     C                   MONITOR
     C                   EVAL      A3 = 'xyz'
     C                   EVAL      A3(2) = *OFF
     C                   EVAL      M = 'E270 [' + A3(1) + '/' + A3(2) + '/'
     C                             + A3(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E270 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E271 EVAL %SUBST(C10:3:4) = *ON [ab1111ghij]
     C                   MONITOR
     C                   EVAL      C10 = 'abcdefghij'
     C                   EVAL      %SUBST(C10:3:4) = *ON
     C                   EVAL      M = 'E271 [' + C10 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E271 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E272 EVAL %SUBST(C10:3:4) = *OFF [ab0000ghij]
     C                   MONITOR
     C                   EVAL      C10 = 'abcdefghij'
     C                   EVAL      %SUBST(C10:3:4) = *OFF
     C                   EVAL      M = 'E272 [' + C10 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E272 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E273 EVAL SC = *ON [111defghi]
     C                   MONITOR
     C                   EVAL      DS1 = 'abcdefghi'
     C                   EVAL      SC = *ON
     C                   EVAL      M = 'E273 [' + DS1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E273 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E274 EVAL SC = *OFF [000defghi]
     C                   MONITOR
     C                   EVAL      DS1 = 'abcdefghi'
     C                   EVAL      SC = *OFF
     C                   EVAL      M = 'E274 [' + DS1 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E274 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E275 EVAL OVA = *ON [ab11ef]
     C                   MONITOR
     C                   EVAL      OV = 'abcdef'
     C                   EVAL      OVA = *ON
     C                   EVAL      M = 'E275 [' + OV + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E275 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E276 EVAL OVA = *OFF [ab00ef]
     C                   MONITOR
     C                   EVAL      OV = 'abcdef'
     C                   EVAL      OVA = *OFF
     C                   EVAL      M = 'E276 [' + OV + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E276 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E277 EVAL OCF = *ON [1111]
     C                   MONITOR
     C                   EVAL      OCF = 'abcd'
     C                   EVAL      OCF = *ON
     C                   EVAL      M = 'E277 [' + OCF + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E277 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * E278 EVAL OCF = *OFF [0000]
     C                   MONITOR
     C                   EVAL      OCF = 'abcd'
     C                   EVAL      OCF = *OFF
     C                   EVAL      M = 'E278 [' + OCF + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'E278 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I279 INZ INZON [1111]
     C                   MONITOR
     C                   EVAL      C1 = C1
     C                   EVAL      M = 'I279 [' + INZON + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I279 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I280 INZ INZOFF [0000]
     C                   MONITOR
     C                   EVAL      C1 = C1
     C                   EVAL      M = 'I280 [' + INZOFF + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I280 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I281 INZ INZV [1111/4]
     C                   MONITOR
     C                   EVAL      C1 = C1
     C                   EVAL      M = 'I281 [' + INZV + '/' + %CHAR(%LEN(INZV))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I281 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I282 INZ INZA [111/111]
     C                   MONITOR
     C                   EVAL      C1 = C1
     C                   EVAL      M = 'I282 [' + INZA(1) + '/' + INZA(2) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I282 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S283 MOVE *ON AS [111111]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVE      *ON           AS
     C                   EVAL      M = 'S283 [' + AS(1) + AS(2) + AS(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S283 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S284 MOVE *OFF AS [000000]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVE      *OFF          AS
     C                   EVAL      M = 'S284 [' + AS(1) + AS(2) + AS(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S284 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S285 MOVE *ON NS [111111]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVE      *ON           NS
     C                   EVAL      M = 'S285 [' + %CHAR(NS(1)) + %CHAR(NS(2))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S285 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S286 MOVE *OFF NS [00]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVE      *OFF          NS
     C                   EVAL      M = 'S286 [' + %CHAR(NS(1)) + %CHAR(NS(2))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S286 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S287 MOVE *ON AS(2) [ab11ef123456]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVE      *ON           AS(2)
     C                   EVAL      M = 'S287 [' + DS2 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S287 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S288 MOVE *OFF AS(2) [ab00ef123456]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVE      *OFF          AS(2)
     C                   EVAL      M = 'S288 [' + DS2 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S288 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S289 MOVE *ON NS(2) [111]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVE      *ON           NS(2)
     C                   EVAL      M = 'S289 [' + %CHAR(NS(2)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S289 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S290 MOVE *OFF NS(2) [0]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVE      *OFF          NS(2)
     C                   EVAL      M = 'S290 [' + %CHAR(NS(2)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S290 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S291 MOVEL *ON AS [111111]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVEL     *ON           AS
     C                   EVAL      M = 'S291 [' + AS(1) + AS(2) + AS(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S291 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S292 MOVEL *OFF AS [000000]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVEL     *OFF          AS
     C                   EVAL      M = 'S292 [' + AS(1) + AS(2) + AS(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S292 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S293 MOVEL *ON NS [111111]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVEL     *ON           NS
     C                   EVAL      M = 'S293 [' + %CHAR(NS(1)) + %CHAR(NS(2))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S293 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S294 MOVEL *OFF NS [00]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVEL     *OFF          NS
     C                   EVAL      M = 'S294 [' + %CHAR(NS(1)) + %CHAR(NS(2))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S294 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S295 MOVEL *ON AS(2) [ab11ef123456]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVEL     *ON           AS(2)
     C                   EVAL      M = 'S295 [' + DS2 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S295 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S296 MOVEL *OFF AS(2) [ab00ef123456]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVEL     *OFF          AS(2)
     C                   EVAL      M = 'S296 [' + DS2 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S296 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S297 MOVEL *ON NS(2) [111]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVEL     *ON           NS(2)
     C                   EVAL      M = 'S297 [' + %CHAR(NS(2)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S297 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S298 MOVEL *OFF NS(2) [0]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   MOVEL     *OFF          NS(2)
     C                   EVAL      M = 'S298 [' + %CHAR(NS(2)) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S298 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S299 EVAL *ON AS [111111]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   EVAL      AS = *ON
     C                   EVAL      M = 'S299 [' + AS(1) + AS(2) + AS(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S299 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S300 EVAL *OFF AS [000000]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   EVAL      AS = *OFF
     C                   EVAL      M = 'S300 [' + AS(1) + AS(2) + AS(3) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S300 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S301 EVAL *ON AS(2) [ab11ef123456]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   EVAL      AS(2) = *ON
     C                   EVAL      M = 'S301 [' + DS2 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S301 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * S302 EVAL *OFF AS(2) [ab00ef123456]
     C                   MONITOR
     C                   EVAL      DS2 = 'abcdef123456'
     C                   EVAL      AS(2) = *OFF
     C                   EVAL      M = 'S302 [' + DS2 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'S302 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * N303 MOVE *ON IND [1]
     C                   MONITOR
     C                   MOVE      *ON           IND
     C                   EVAL      M = 'N303 [' + IND + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'N303 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * N304 MOVE *ON *IN50 [1]
     C                   MONITOR
     C                   MOVE      *ON           *IN50
     C                   EVAL      M = 'N304 [' + *IN50 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'N304 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * N305 MOVE *ON *IN [111]
     C                   MONITOR
     C                   MOVE      *ON           *IN
     C                   EVAL      M = 'N305 [' + *IN01 + *IN50 + *IN99 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'N305 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
     C                   EVAL      *IN = *OFF
      * N306 MOVE *OFF IND [0]
     C                   MONITOR
     C                   MOVE      *OFF          IND
     C                   EVAL      M = 'N306 [' + IND + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'N306 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * N307 MOVE *OFF *IN50 [0]
     C                   MONITOR
     C                   MOVE      *OFF          *IN50
     C                   EVAL      M = 'N307 [' + *IN50 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'N307 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * N308 MOVE *OFF *IN [000]
     C                   MONITOR
     C                   MOVE      *OFF          *IN
     C                   EVAL      M = 'N308 [' + *IN01 + *IN50 + *IN99 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'N308 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
     C                   EVAL      *IN = *OFF
      * N309 MOVEL *ON IND [1]
     C                   MONITOR
     C                   MOVEL     *ON           IND
     C                   EVAL      M = 'N309 [' + IND + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'N309 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * N310 MOVEL *ON *IN50 [1]
     C                   MONITOR
     C                   MOVEL     *ON           *IN50
     C                   EVAL      M = 'N310 [' + *IN50 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'N310 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * N311 MOVEL *ON *IN [111]
     C                   MONITOR
     C                   MOVEL     *ON           *IN
     C                   EVAL      M = 'N311 [' + *IN01 + *IN50 + *IN99 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'N311 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
     C                   EVAL      *IN = *OFF
      * N312 MOVEL *OFF IND [0]
     C                   MONITOR
     C                   MOVEL     *OFF          IND
     C                   EVAL      M = 'N312 [' + IND + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'N312 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * N313 MOVEL *OFF *IN50 [0]
     C                   MONITOR
     C                   MOVEL     *OFF          *IN50
     C                   EVAL      M = 'N313 [' + *IN50 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'N313 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * N314 MOVEL *OFF *IN [000]
     C                   MONITOR
     C                   MOVEL     *OFF          *IN
     C                   EVAL      M = 'N314 [' + *IN01 + *IN50 + *IN99 + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'N314 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
     C                   EVAL      *IN = *OFF
     C                   SETON                                        LR
