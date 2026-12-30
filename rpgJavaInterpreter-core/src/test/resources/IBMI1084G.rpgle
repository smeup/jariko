     D* jariko #1084: numeric source (MOVE/MOVEL, with and without P) into
     D* one array element, a qualified subfield and whole arrays.
     D* Hypothesis: out of range for 3I 0/3U 0 is status 00103; (P) drops
     D* the old digits and the old sign.
     D AI              S              3I 0 DIM(3)
     D AU              S              3U 0 DIM(3)
     D AZ              S              5S 0 DIM(3)
     D AP              S              5P 0 DIM(3)
     D DQ              DS                  QUALIFIED
     D  I                             3I 0
     D  U                             3U 0
     D  Z                             5S 0
     D P200            S              3P 0 INZ(200)
     D P999            S              3P 0 INZ(999)
     D P100            S              3P 0 INZ(100)
     D N100            S              3P 0 INZ(-100)
     D N12             S              2P 0 INZ(-12)
     D P12             S              2P 0 INZ(12)
     D ST              S              5S 0
     D MSG             S             50
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P200          AI(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G01 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P999          AI(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G02 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P100          AI(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G03 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      N100          AI(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G04 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      DQ.I=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P200          DQ.I
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G05 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.I)
     C     MSG           DSPLY
     C                   EVAL      DQ.I=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P999          DQ.I
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G06 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.I)
     C     MSG           DSPLY
     C                   EVAL      DQ.I=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P100          DQ.I
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G07 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.I)
     C     MSG           DSPLY
     C                   EVAL      DQ.I=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      N100          DQ.I
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G08 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.I)
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P200          AI
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G09 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P999          AI
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G10 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P100          AI
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G11 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      N100          AI
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G12 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AU=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P200          AU(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G13 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(3))
     C     MSG           DSPLY
     C                   EVAL      AU=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P999          AU(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G14 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(3))
     C     MSG           DSPLY
     C                   EVAL      AU=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P100          AU(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G15 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(3))
     C     MSG           DSPLY
     C                   EVAL      AU=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      N100          AU(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G16 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(3))
     C     MSG           DSPLY
     C                   EVAL      DQ.U=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P200          DQ.U
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G17 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.U)
     C     MSG           DSPLY
     C                   EVAL      DQ.U=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P999          DQ.U
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G18 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.U)
     C     MSG           DSPLY
     C                   EVAL      DQ.U=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P100          DQ.U
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G19 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.U)
     C     MSG           DSPLY
     C                   EVAL      DQ.U=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      N100          DQ.U
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G20 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.U)
     C     MSG           DSPLY
     C                   EVAL      AU=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P200          AU
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G21 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(3))
     C     MSG           DSPLY
     C                   EVAL      AU=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P999          AU
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G22 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(3))
     C     MSG           DSPLY
     C                   EVAL      AU=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P100          AU
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G23 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(3))
     C     MSG           DSPLY
     C                   EVAL      AU=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      N100          AU
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G24 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AU(3))
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  P200          AI(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G25 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     P200          AI(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G26 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  N12           AI(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G27 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     N12           AI(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G28 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      DQ.I=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  P200          DQ.I
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G29 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.I)
     C     MSG           DSPLY
     C                   EVAL      DQ.I=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     P200          DQ.I
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G30 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.I)
     C     MSG           DSPLY
     C                   EVAL      DQ.I=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  N12           DQ.I
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G31 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.I)
     C     MSG           DSPLY
     C                   EVAL      DQ.I=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     N12           DQ.I
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G32 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.I)
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  P200          AI
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G33 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     P200          AI
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G34 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  N12           AI
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G35 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AI=7
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     N12           AI
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G36 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AI(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P12           AZ(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G37 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      N12           AZ(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G38 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE(P)   P12           AZ(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G39 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE(P)   N12           AZ(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G40 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     P12           AZ(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G41 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     N12           AZ(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G42 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  P12           AZ(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G43 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  N12           AZ(2)
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G44 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      DQ.Z=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P12           DQ.Z
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G45 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.Z)
     C     MSG           DSPLY
     C                   EVAL      DQ.Z=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      N12           DQ.Z
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G46 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.Z)
     C     MSG           DSPLY
     C                   EVAL      DQ.Z=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE(P)   P12           DQ.Z
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G47 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.Z)
     C     MSG           DSPLY
     C                   EVAL      DQ.Z=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE(P)   N12           DQ.Z
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G48 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.Z)
     C     MSG           DSPLY
     C                   EVAL      DQ.Z=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     P12           DQ.Z
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G49 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.Z)
     C     MSG           DSPLY
     C                   EVAL      DQ.Z=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     N12           DQ.Z
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G50 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.Z)
     C     MSG           DSPLY
     C                   EVAL      DQ.Z=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  P12           DQ.Z
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G51 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.Z)
     C     MSG           DSPLY
     C                   EVAL      DQ.Z=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  N12           DQ.Z
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G52 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(DQ.Z)
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P12           AZ
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G53 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      N12           AZ
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G54 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE(P)   P12           AZ
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G55 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE(P)   N12           AZ
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G56 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     P12           AZ
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G57 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     N12           AZ
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G58 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  P12           AZ
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G59 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AZ=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  N12           AZ
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G60 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AZ(3))
     C     MSG           DSPLY
     C                   EVAL      AP=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      P12           AP
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G61 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(3))
     C     MSG           DSPLY
     C                   EVAL      AP=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE      N12           AP
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G62 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(3))
     C     MSG           DSPLY
     C                   EVAL      AP=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE(P)   P12           AP
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G63 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(3))
     C     MSG           DSPLY
     C                   EVAL      AP=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVE(P)   N12           AP
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G64 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(3))
     C     MSG           DSPLY
     C                   EVAL      AP=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     P12           AP
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G65 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(3))
     C     MSG           DSPLY
     C                   EVAL      AP=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL     N12           AP
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G66 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(3))
     C     MSG           DSPLY
     C                   EVAL      AP=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  P12           AP
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G67 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(3))
     C     MSG           DSPLY
     C                   EVAL      AP=-34567
     C                   EVAL      ST=0
     C                   MONITOR
     C                   MOVEL(P)  N12           AP
     C                   ON-ERROR  00103
     C                   EVAL      ST=103
     C                   ENDMON
     C                   EVAL      MSG='G68 '+%CHAR(ST)+' '
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(1))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(2))
     C                   EVAL      MSG=%TRIMR(MSG)+' '+%CHAR(AP(3))
     C     MSG           DSPLY
     C                   SETON                                        LR
