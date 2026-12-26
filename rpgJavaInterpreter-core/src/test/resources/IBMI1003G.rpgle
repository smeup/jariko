      * jariko #1003: MOVE, MOVEL of *ALL'x' with characters that are not digits
     D P50             S              5P 0
     D P40             S              4P 0
     D P72             S              7P 2
     D Z50             S              5S 0
     D Z52             S              5S 2
     D I3              S              3I 0
     D I5              S              5I 0
     D I10             S             10I 0
     D I20             S             20I 0
     D U3              S              3U 0
     D U5              S              5U 0
     D U10             S             10U 0
     D U20             S             20U 0
     D B40             S              4B 0
     D B90             S              9B 0
     D B42             S              4B 2
     D MSG             S             50
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVE      *ALL'x7'      Z50
     C                   EVAL      MSG = 'MOVE Z50 ALLx7 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z50 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z50 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVE      *ALL'A'       Z50
     C                   EVAL      MSG = 'MOVE Z50 ALLA ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z50 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z50 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVE      *ALL'J1'      Z50
     C                   EVAL      MSG = 'MOVE Z50 ALLJ1 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z50 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z50 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVE      *ALL'1J'      Z50
     C                   EVAL      MSG = 'MOVE Z50 ALL1J ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z50 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z50 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVE      *ALL'K'       Z50
     C                   EVAL      MSG = 'MOVE Z50 ALLK ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z50 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z50 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVE      *ALL' 5'      Z50
     C                   EVAL      MSG = 'MOVE Z50 ALL 5 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z50 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z50 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVE      *ALL'-3'      Z50
     C                   EVAL      MSG = 'MOVE Z50 ALL-3 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z50 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z50 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVE      *ALL'x7'      P50
     C                   EVAL      MSG = 'MOVE P50 ALLx7 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P50 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P50 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVE      *ALL'A'       P50
     C                   EVAL      MSG = 'MOVE P50 ALLA ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P50 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P50 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVE      *ALL'J1'      P50
     C                   EVAL      MSG = 'MOVE P50 ALLJ1 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P50 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P50 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVE      *ALL'1J'      P50
     C                   EVAL      MSG = 'MOVE P50 ALL1J ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P50 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P50 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVE      *ALL'K'       P50
     C                   EVAL      MSG = 'MOVE P50 ALLK ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P50 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P50 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVE      *ALL' 5'      P50
     C                   EVAL      MSG = 'MOVE P50 ALL 5 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P50 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P50 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVE      *ALL'-3'      P50
     C                   EVAL      MSG = 'MOVE P50 ALL-3 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P50 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P50 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVE      *ALL'x7'      P72
     C                   EVAL      MSG = 'MOVE P72 ALLx7 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P72 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P72 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVE      *ALL'A'       P72
     C                   EVAL      MSG = 'MOVE P72 ALLA ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P72 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P72 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVE      *ALL'J1'      P72
     C                   EVAL      MSG = 'MOVE P72 ALLJ1 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P72 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P72 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVE      *ALL'1J'      P72
     C                   EVAL      MSG = 'MOVE P72 ALL1J ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P72 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P72 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVE      *ALL'K'       P72
     C                   EVAL      MSG = 'MOVE P72 ALLK ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P72 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P72 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVE      *ALL' 5'      P72
     C                   EVAL      MSG = 'MOVE P72 ALL 5 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P72 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P72 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVE      *ALL'-3'      P72
     C                   EVAL      MSG = 'MOVE P72 ALL-3 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P72 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P72 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVE      *ALL'x7'      I3
     C                   EVAL      MSG = 'MOVE I3 ALLx7 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I3 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I3 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVE      *ALL'A'       I3
     C                   EVAL      MSG = 'MOVE I3 ALLA ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I3 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I3 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVE      *ALL'J1'      I3
     C                   EVAL      MSG = 'MOVE I3 ALLJ1 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I3 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I3 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVE      *ALL'1J'      I3
     C                   EVAL      MSG = 'MOVE I3 ALL1J ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I3 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I3 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVE      *ALL'K'       I3
     C                   EVAL      MSG = 'MOVE I3 ALLK ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I3 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I3 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVE      *ALL' 5'      I3
     C                   EVAL      MSG = 'MOVE I3 ALL 5 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I3 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I3 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVE      *ALL'-3'      I3
     C                   EVAL      MSG = 'MOVE I3 ALL-3 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I3 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I3 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVE      *ALL'x7'      I10
     C                   EVAL      MSG = 'MOVE I10 ALLx7 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I10 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I10 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVE      *ALL'A'       I10
     C                   EVAL      MSG = 'MOVE I10 ALLA ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I10 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I10 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVE      *ALL'J1'      I10
     C                   EVAL      MSG = 'MOVE I10 ALLJ1 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I10 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I10 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVE      *ALL'1J'      I10
     C                   EVAL      MSG = 'MOVE I10 ALL1J ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I10 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I10 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVE      *ALL'K'       I10
     C                   EVAL      MSG = 'MOVE I10 ALLK ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I10 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I10 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVE      *ALL' 5'      I10
     C                   EVAL      MSG = 'MOVE I10 ALL 5 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I10 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I10 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVE      *ALL'-3'      I10
     C                   EVAL      MSG = 'MOVE I10 ALL-3 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I10 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I10 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVE      *ALL'x7'      U10
     C                   EVAL      MSG = 'MOVE U10 ALLx7 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U10 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U10 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVE      *ALL'A'       U10
     C                   EVAL      MSG = 'MOVE U10 ALLA ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U10 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U10 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVE      *ALL'J1'      U10
     C                   EVAL      MSG = 'MOVE U10 ALLJ1 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U10 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U10 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVE      *ALL'1J'      U10
     C                   EVAL      MSG = 'MOVE U10 ALL1J ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U10 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U10 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVE      *ALL'K'       U10
     C                   EVAL      MSG = 'MOVE U10 ALLK ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U10 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U10 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVE      *ALL' 5'      U10
     C                   EVAL      MSG = 'MOVE U10 ALL 5 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U10 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U10 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVE      *ALL'-3'      U10
     C                   EVAL      MSG = 'MOVE U10 ALL-3 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U10 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U10 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVE      *ALL'x7'      U20
     C                   EVAL      MSG = 'MOVE U20 ALLx7 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U20 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U20 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVE      *ALL'A'       U20
     C                   EVAL      MSG = 'MOVE U20 ALLA ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U20 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U20 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVE      *ALL'J1'      U20
     C                   EVAL      MSG = 'MOVE U20 ALLJ1 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U20 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U20 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVE      *ALL'1J'      U20
     C                   EVAL      MSG = 'MOVE U20 ALL1J ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U20 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U20 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVE      *ALL'K'       U20
     C                   EVAL      MSG = 'MOVE U20 ALLK ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U20 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U20 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVE      *ALL' 5'      U20
     C                   EVAL      MSG = 'MOVE U20 ALL 5 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U20 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U20 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVE      *ALL'-3'      U20
     C                   EVAL      MSG = 'MOVE U20 ALL-3 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U20 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U20 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVE      *ALL'x7'      B40
     C                   EVAL      MSG = 'MOVE B40 ALLx7 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B40 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B40 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVE      *ALL'A'       B40
     C                   EVAL      MSG = 'MOVE B40 ALLA ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B40 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B40 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVE      *ALL'J1'      B40
     C                   EVAL      MSG = 'MOVE B40 ALLJ1 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B40 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B40 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVE      *ALL'1J'      B40
     C                   EVAL      MSG = 'MOVE B40 ALL1J ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B40 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B40 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVE      *ALL'K'       B40
     C                   EVAL      MSG = 'MOVE B40 ALLK ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B40 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B40 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVE      *ALL' 5'      B40
     C                   EVAL      MSG = 'MOVE B40 ALL 5 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B40 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B40 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVE      *ALL'-3'      B40
     C                   EVAL      MSG = 'MOVE B40 ALL-3 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B40 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B40 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVEL     *ALL'x7'      Z50
     C                   EVAL      MSG = 'MOVEL Z50 ALLx7 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z50 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z50 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVEL     *ALL'A'       Z50
     C                   EVAL      MSG = 'MOVEL Z50 ALLA ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z50 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z50 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVEL     *ALL'J1'      Z50
     C                   EVAL      MSG = 'MOVEL Z50 ALLJ1 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z50 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z50 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVEL     *ALL'1J'      Z50
     C                   EVAL      MSG = 'MOVEL Z50 ALL1J ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z50 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z50 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVEL     *ALL'K'       Z50
     C                   EVAL      MSG = 'MOVEL Z50 ALLK ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z50 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z50 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVEL     *ALL' 5'      Z50
     C                   EVAL      MSG = 'MOVEL Z50 ALL 5 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z50 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z50 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVEL     *ALL'-3'      Z50
     C                   EVAL      MSG = 'MOVEL Z50 ALL-3 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z50 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z50 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVEL     *ALL'x7'      P50
     C                   EVAL      MSG = 'MOVEL P50 ALLx7 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P50 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P50 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVEL     *ALL'A'       P50
     C                   EVAL      MSG = 'MOVEL P50 ALLA ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P50 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P50 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVEL     *ALL'J1'      P50
     C                   EVAL      MSG = 'MOVEL P50 ALLJ1 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P50 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P50 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVEL     *ALL'1J'      P50
     C                   EVAL      MSG = 'MOVEL P50 ALL1J ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P50 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P50 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVEL     *ALL'K'       P50
     C                   EVAL      MSG = 'MOVEL P50 ALLK ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P50 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P50 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVEL     *ALL' 5'      P50
     C                   EVAL      MSG = 'MOVEL P50 ALL 5 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P50 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P50 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVEL     *ALL'-3'      P50
     C                   EVAL      MSG = 'MOVEL P50 ALL-3 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P50 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P50 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVEL     *ALL'x7'      P72
     C                   EVAL      MSG = 'MOVEL P72 ALLx7 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P72 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P72 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVEL     *ALL'A'       P72
     C                   EVAL      MSG = 'MOVEL P72 ALLA ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P72 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P72 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVEL     *ALL'J1'      P72
     C                   EVAL      MSG = 'MOVEL P72 ALLJ1 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P72 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P72 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVEL     *ALL'1J'      P72
     C                   EVAL      MSG = 'MOVEL P72 ALL1J ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P72 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P72 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVEL     *ALL'K'       P72
     C                   EVAL      MSG = 'MOVEL P72 ALLK ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P72 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P72 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVEL     *ALL' 5'      P72
     C                   EVAL      MSG = 'MOVEL P72 ALL 5 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P72 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P72 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVEL     *ALL'-3'      P72
     C                   EVAL      MSG = 'MOVEL P72 ALL-3 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P72 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P72 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVEL     *ALL'x7'      I3
     C                   EVAL      MSG = 'MOVEL I3 ALLx7 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I3 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I3 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVEL     *ALL'A'       I3
     C                   EVAL      MSG = 'MOVEL I3 ALLA ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I3 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I3 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVEL     *ALL'J1'      I3
     C                   EVAL      MSG = 'MOVEL I3 ALLJ1 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I3 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I3 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVEL     *ALL'1J'      I3
     C                   EVAL      MSG = 'MOVEL I3 ALL1J ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I3 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I3 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVEL     *ALL'K'       I3
     C                   EVAL      MSG = 'MOVEL I3 ALLK ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I3 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I3 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVEL     *ALL' 5'      I3
     C                   EVAL      MSG = 'MOVEL I3 ALL 5 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I3 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I3 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVEL     *ALL'-3'      I3
     C                   EVAL      MSG = 'MOVEL I3 ALL-3 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I3 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I3 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVEL     *ALL'x7'      I10
     C                   EVAL      MSG = 'MOVEL I10 ALLx7 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I10 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I10 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVEL     *ALL'A'       I10
     C                   EVAL      MSG = 'MOVEL I10 ALLA ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I10 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I10 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVEL     *ALL'J1'      I10
     C                   EVAL      MSG = 'MOVEL I10 ALLJ1 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I10 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I10 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVEL     *ALL'1J'      I10
     C                   EVAL      MSG = 'MOVEL I10 ALL1J ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I10 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I10 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVEL     *ALL'K'       I10
     C                   EVAL      MSG = 'MOVEL I10 ALLK ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I10 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I10 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVEL     *ALL' 5'      I10
     C                   EVAL      MSG = 'MOVEL I10 ALL 5 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I10 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I10 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVEL     *ALL'-3'      I10
     C                   EVAL      MSG = 'MOVEL I10 ALL-3 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I10 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I10 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVEL     *ALL'x7'      U10
     C                   EVAL      MSG = 'MOVEL U10 ALLx7 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U10 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U10 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVEL     *ALL'A'       U10
     C                   EVAL      MSG = 'MOVEL U10 ALLA ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U10 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U10 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVEL     *ALL'J1'      U10
     C                   EVAL      MSG = 'MOVEL U10 ALLJ1 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U10 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U10 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVEL     *ALL'1J'      U10
     C                   EVAL      MSG = 'MOVEL U10 ALL1J ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U10 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U10 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVEL     *ALL'K'       U10
     C                   EVAL      MSG = 'MOVEL U10 ALLK ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U10 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U10 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVEL     *ALL' 5'      U10
     C                   EVAL      MSG = 'MOVEL U10 ALL 5 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U10 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U10 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVEL     *ALL'-3'      U10
     C                   EVAL      MSG = 'MOVEL U10 ALL-3 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U10 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U10 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVEL     *ALL'x7'      U20
     C                   EVAL      MSG = 'MOVEL U20 ALLx7 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U20 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U20 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVEL     *ALL'A'       U20
     C                   EVAL      MSG = 'MOVEL U20 ALLA ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U20 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U20 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVEL     *ALL'J1'      U20
     C                   EVAL      MSG = 'MOVEL U20 ALLJ1 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U20 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U20 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVEL     *ALL'1J'      U20
     C                   EVAL      MSG = 'MOVEL U20 ALL1J ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U20 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U20 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVEL     *ALL'K'       U20
     C                   EVAL      MSG = 'MOVEL U20 ALLK ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U20 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U20 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVEL     *ALL' 5'      U20
     C                   EVAL      MSG = 'MOVEL U20 ALL 5 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U20 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U20 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVEL     *ALL'-3'      U20
     C                   EVAL      MSG = 'MOVEL U20 ALL-3 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U20 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U20 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVEL     *ALL'x7'      B40
     C                   EVAL      MSG = 'MOVEL B40 ALLx7 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B40 ALLx7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B40 ALLx7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVEL     *ALL'A'       B40
     C                   EVAL      MSG = 'MOVEL B40 ALLA ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B40 ALLA E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B40 ALLA ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVEL     *ALL'J1'      B40
     C                   EVAL      MSG = 'MOVEL B40 ALLJ1 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B40 ALLJ1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B40 ALLJ1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVEL     *ALL'1J'      B40
     C                   EVAL      MSG = 'MOVEL B40 ALL1J ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B40 ALL1J E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B40 ALL1J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVEL     *ALL'K'       B40
     C                   EVAL      MSG = 'MOVEL B40 ALLK ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B40 ALLK E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B40 ALLK ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVEL     *ALL' 5'      B40
     C                   EVAL      MSG = 'MOVEL B40 ALL 5 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B40 ALL 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B40 ALL 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVEL     *ALL'-3'      B40
     C                   EVAL      MSG = 'MOVEL B40 ALL-3 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B40 ALL-3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B40 ALL-3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
