      * jariko #1003: EVAL num = *ALL'x' for every numeric type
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
     C                   EVAL      P50 = 0
     C                   EVAL      P50 = *ALL'9'
     C                   EVAL      MSG = 'EVAL P50 ALL9 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P50 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P50 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      P50 = *ALL'1'
     C                   EVAL      MSG = 'EVAL P50 ALL1 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P50 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P50 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      P50 = *ALL'12'
     C                   EVAL      MSG = 'EVAL P50 ALL12 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P50 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P50 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      P50 = *ALL'123'
     C                   EVAL      MSG = 'EVAL P50 ALL123 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P50 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P50 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   EVAL      P40 = *ALL'9'
     C                   EVAL      MSG = 'EVAL P40 ALL9 ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P40 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P40 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   EVAL      P40 = *ALL'1'
     C                   EVAL      MSG = 'EVAL P40 ALL1 ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P40 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P40 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   EVAL      P40 = *ALL'12'
     C                   EVAL      MSG = 'EVAL P40 ALL12 ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P40 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P40 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   EVAL      P40 = *ALL'123'
     C                   EVAL      MSG = 'EVAL P40 ALL123 ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P40 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P40 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   EVAL      P72 = *ALL'9'
     C                   EVAL      MSG = 'EVAL P72 ALL9 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P72 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P72 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   EVAL      P72 = *ALL'1'
     C                   EVAL      MSG = 'EVAL P72 ALL1 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P72 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P72 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   EVAL      P72 = *ALL'12'
     C                   EVAL      MSG = 'EVAL P72 ALL12 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P72 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P72 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   EVAL      P72 = *ALL'123'
     C                   EVAL      MSG = 'EVAL P72 ALL123 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P72 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P72 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   EVAL      Z50 = *ALL'9'
     C                   EVAL      MSG = 'EVAL Z50 ALL9 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL Z50 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL Z50 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   EVAL      Z50 = *ALL'1'
     C                   EVAL      MSG = 'EVAL Z50 ALL1 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL Z50 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL Z50 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   EVAL      Z50 = *ALL'12'
     C                   EVAL      MSG = 'EVAL Z50 ALL12 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL Z50 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL Z50 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   EVAL      Z50 = *ALL'123'
     C                   EVAL      MSG = 'EVAL Z50 ALL123 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL Z50 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL Z50 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   EVAL      Z52 = *ALL'9'
     C                   EVAL      MSG = 'EVAL Z52 ALL9 ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL Z52 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL Z52 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   EVAL      Z52 = *ALL'1'
     C                   EVAL      MSG = 'EVAL Z52 ALL1 ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL Z52 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL Z52 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   EVAL      Z52 = *ALL'12'
     C                   EVAL      MSG = 'EVAL Z52 ALL12 ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL Z52 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL Z52 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   EVAL      Z52 = *ALL'123'
     C                   EVAL      MSG = 'EVAL Z52 ALL123 ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL Z52 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL Z52 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   EVAL      I3 = *ALL'9'
     C                   EVAL      MSG = 'EVAL I3 ALL9 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I3 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I3 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   EVAL      I3 = *ALL'1'
     C                   EVAL      MSG = 'EVAL I3 ALL1 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I3 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I3 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   EVAL      I3 = *ALL'12'
     C                   EVAL      MSG = 'EVAL I3 ALL12 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I3 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I3 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   EVAL      I3 = *ALL'123'
     C                   EVAL      MSG = 'EVAL I3 ALL123 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I3 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I3 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   EVAL      I5 = *ALL'9'
     C                   EVAL      MSG = 'EVAL I5 ALL9 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I5 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I5 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   EVAL      I5 = *ALL'1'
     C                   EVAL      MSG = 'EVAL I5 ALL1 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I5 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I5 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   EVAL      I5 = *ALL'12'
     C                   EVAL      MSG = 'EVAL I5 ALL12 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I5 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I5 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   EVAL      I5 = *ALL'123'
     C                   EVAL      MSG = 'EVAL I5 ALL123 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I5 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I5 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   EVAL      I10 = *ALL'9'
     C                   EVAL      MSG = 'EVAL I10 ALL9 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I10 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I10 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   EVAL      I10 = *ALL'1'
     C                   EVAL      MSG = 'EVAL I10 ALL1 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I10 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I10 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   EVAL      I10 = *ALL'12'
     C                   EVAL      MSG = 'EVAL I10 ALL12 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I10 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I10 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   EVAL      I10 = *ALL'123'
     C                   EVAL      MSG = 'EVAL I10 ALL123 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I10 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I10 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   EVAL      I20 = *ALL'9'
     C                   EVAL      MSG = 'EVAL I20 ALL9 ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I20 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I20 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   EVAL      I20 = *ALL'1'
     C                   EVAL      MSG = 'EVAL I20 ALL1 ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I20 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I20 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   EVAL      I20 = *ALL'12'
     C                   EVAL      MSG = 'EVAL I20 ALL12 ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I20 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I20 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   EVAL      I20 = *ALL'123'
     C                   EVAL      MSG = 'EVAL I20 ALL123 ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I20 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I20 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   EVAL      U3 = *ALL'9'
     C                   EVAL      MSG = 'EVAL U3 ALL9 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U3 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U3 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   EVAL      U3 = *ALL'1'
     C                   EVAL      MSG = 'EVAL U3 ALL1 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U3 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U3 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   EVAL      U3 = *ALL'12'
     C                   EVAL      MSG = 'EVAL U3 ALL12 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U3 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U3 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   EVAL      U3 = *ALL'123'
     C                   EVAL      MSG = 'EVAL U3 ALL123 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U3 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U3 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   EVAL      U5 = *ALL'9'
     C                   EVAL      MSG = 'EVAL U5 ALL9 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U5 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U5 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   EVAL      U5 = *ALL'1'
     C                   EVAL      MSG = 'EVAL U5 ALL1 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U5 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U5 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   EVAL      U5 = *ALL'12'
     C                   EVAL      MSG = 'EVAL U5 ALL12 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U5 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U5 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   EVAL      U5 = *ALL'123'
     C                   EVAL      MSG = 'EVAL U5 ALL123 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U5 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U5 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   EVAL      U10 = *ALL'9'
     C                   EVAL      MSG = 'EVAL U10 ALL9 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U10 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U10 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   EVAL      U10 = *ALL'1'
     C                   EVAL      MSG = 'EVAL U10 ALL1 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U10 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U10 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   EVAL      U10 = *ALL'12'
     C                   EVAL      MSG = 'EVAL U10 ALL12 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U10 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U10 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   EVAL      U10 = *ALL'123'
     C                   EVAL      MSG = 'EVAL U10 ALL123 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U10 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U10 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   EVAL      U20 = *ALL'9'
     C                   EVAL      MSG = 'EVAL U20 ALL9 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U20 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U20 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   EVAL      U20 = *ALL'1'
     C                   EVAL      MSG = 'EVAL U20 ALL1 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U20 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U20 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   EVAL      U20 = *ALL'12'
     C                   EVAL      MSG = 'EVAL U20 ALL12 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U20 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U20 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   EVAL      U20 = *ALL'123'
     C                   EVAL      MSG = 'EVAL U20 ALL123 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U20 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U20 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   EVAL      B40 = *ALL'9'
     C                   EVAL      MSG = 'EVAL B40 ALL9 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B40 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B40 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   EVAL      B40 = *ALL'1'
     C                   EVAL      MSG = 'EVAL B40 ALL1 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B40 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B40 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   EVAL      B40 = *ALL'12'
     C                   EVAL      MSG = 'EVAL B40 ALL12 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B40 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B40 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   EVAL      B40 = *ALL'123'
     C                   EVAL      MSG = 'EVAL B40 ALL123 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B40 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B40 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   EVAL      B90 = *ALL'9'
     C                   EVAL      MSG = 'EVAL B90 ALL9 ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B90 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B90 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   EVAL      B90 = *ALL'1'
     C                   EVAL      MSG = 'EVAL B90 ALL1 ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B90 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B90 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   EVAL      B90 = *ALL'12'
     C                   EVAL      MSG = 'EVAL B90 ALL12 ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B90 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B90 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   EVAL      B90 = *ALL'123'
     C                   EVAL      MSG = 'EVAL B90 ALL123 ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B90 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B90 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   EVAL      B42 = *ALL'9'
     C                   EVAL      MSG = 'EVAL B42 ALL9 ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B42 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B42 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   EVAL      B42 = *ALL'1'
     C                   EVAL      MSG = 'EVAL B42 ALL1 ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B42 ALL1 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B42 ALL1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   EVAL      B42 = *ALL'12'
     C                   EVAL      MSG = 'EVAL B42 ALL12 ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B42 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B42 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   EVAL      B42 = *ALL'123'
     C                   EVAL      MSG = 'EVAL B42 ALL123 ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B42 ALL123 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B42 ALL123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
