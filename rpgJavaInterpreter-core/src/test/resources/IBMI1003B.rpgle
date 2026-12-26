      * jariko #1003: Z-ADD, MOVE, MOVEL of *ALL'x' into every numeric type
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
     C                   Z-ADD     *ALL'9'       P50
     C                   EVAL      MSG = 'Z-ADD P50 ALL9 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD P50 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD P50 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   Z-ADD     *ALL'12'      P50
     C                   EVAL      MSG = 'Z-ADD P50 ALL12 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD P50 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD P50 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   Z-ADD     *ALL'9'       P40
     C                   EVAL      MSG = 'Z-ADD P40 ALL9 ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD P40 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD P40 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   Z-ADD     *ALL'12'      P40
     C                   EVAL      MSG = 'Z-ADD P40 ALL12 ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD P40 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD P40 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   Z-ADD     *ALL'9'       P72
     C                   EVAL      MSG = 'Z-ADD P72 ALL9 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD P72 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD P72 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   Z-ADD     *ALL'12'      P72
     C                   EVAL      MSG = 'Z-ADD P72 ALL12 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD P72 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD P72 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   Z-ADD     *ALL'9'       Z50
     C                   EVAL      MSG = 'Z-ADD Z50 ALL9 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD Z50 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD Z50 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   Z-ADD     *ALL'12'      Z50
     C                   EVAL      MSG = 'Z-ADD Z50 ALL12 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD Z50 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD Z50 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   Z-ADD     *ALL'9'       Z52
     C                   EVAL      MSG = 'Z-ADD Z52 ALL9 ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD Z52 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD Z52 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   Z-ADD     *ALL'12'      Z52
     C                   EVAL      MSG = 'Z-ADD Z52 ALL12 ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD Z52 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD Z52 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   Z-ADD     *ALL'9'       I3
     C                   EVAL      MSG = 'Z-ADD I3 ALL9 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I3 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I3 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   Z-ADD     *ALL'12'      I3
     C                   EVAL      MSG = 'Z-ADD I3 ALL12 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I3 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I3 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   Z-ADD     *ALL'9'       I5
     C                   EVAL      MSG = 'Z-ADD I5 ALL9 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I5 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I5 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   Z-ADD     *ALL'12'      I5
     C                   EVAL      MSG = 'Z-ADD I5 ALL12 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I5 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I5 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   Z-ADD     *ALL'9'       I10
     C                   EVAL      MSG = 'Z-ADD I10 ALL9 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I10 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I10 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   Z-ADD     *ALL'12'      I10
     C                   EVAL      MSG = 'Z-ADD I10 ALL12 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I10 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I10 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   Z-ADD     *ALL'9'       I20
     C                   EVAL      MSG = 'Z-ADD I20 ALL9 ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I20 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I20 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   Z-ADD     *ALL'12'      I20
     C                   EVAL      MSG = 'Z-ADD I20 ALL12 ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I20 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I20 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   Z-ADD     *ALL'9'       U3
     C                   EVAL      MSG = 'Z-ADD U3 ALL9 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U3 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U3 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   Z-ADD     *ALL'12'      U3
     C                   EVAL      MSG = 'Z-ADD U3 ALL12 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U3 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U3 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   Z-ADD     *ALL'9'       U5
     C                   EVAL      MSG = 'Z-ADD U5 ALL9 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U5 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U5 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   Z-ADD     *ALL'12'      U5
     C                   EVAL      MSG = 'Z-ADD U5 ALL12 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U5 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U5 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   Z-ADD     *ALL'9'       U10
     C                   EVAL      MSG = 'Z-ADD U10 ALL9 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U10 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U10 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   Z-ADD     *ALL'12'      U10
     C                   EVAL      MSG = 'Z-ADD U10 ALL12 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U10 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U10 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   Z-ADD     *ALL'9'       U20
     C                   EVAL      MSG = 'Z-ADD U20 ALL9 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U20 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U20 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   Z-ADD     *ALL'12'      U20
     C                   EVAL      MSG = 'Z-ADD U20 ALL12 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U20 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U20 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   Z-ADD     *ALL'9'       B40
     C                   EVAL      MSG = 'Z-ADD B40 ALL9 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD B40 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD B40 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   Z-ADD     *ALL'12'      B40
     C                   EVAL      MSG = 'Z-ADD B40 ALL12 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD B40 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD B40 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   Z-ADD     *ALL'9'       B90
     C                   EVAL      MSG = 'Z-ADD B90 ALL9 ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD B90 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD B90 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   Z-ADD     *ALL'12'      B90
     C                   EVAL      MSG = 'Z-ADD B90 ALL12 ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD B90 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD B90 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   Z-ADD     *ALL'9'       B42
     C                   EVAL      MSG = 'Z-ADD B42 ALL9 ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD B42 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD B42 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   Z-ADD     *ALL'12'      B42
     C                   EVAL      MSG = 'Z-ADD B42 ALL12 ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD B42 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD B42 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVE      *ALL'9'       P50
     C                   EVAL      MSG = 'MOVE P50 ALL9 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P50 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P50 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVE      *ALL'12'      P50
     C                   EVAL      MSG = 'MOVE P50 ALL12 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P50 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P50 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   MOVE      *ALL'9'       P40
     C                   EVAL      MSG = 'MOVE P40 ALL9 ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P40 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P40 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   MOVE      *ALL'12'      P40
     C                   EVAL      MSG = 'MOVE P40 ALL12 ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P40 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P40 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVE      *ALL'9'       P72
     C                   EVAL      MSG = 'MOVE P72 ALL9 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P72 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P72 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVE      *ALL'12'      P72
     C                   EVAL      MSG = 'MOVE P72 ALL12 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P72 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P72 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVE      *ALL'9'       Z50
     C                   EVAL      MSG = 'MOVE Z50 ALL9 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z50 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z50 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVE      *ALL'12'      Z50
     C                   EVAL      MSG = 'MOVE Z50 ALL12 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z50 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z50 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   MOVE      *ALL'9'       Z52
     C                   EVAL      MSG = 'MOVE Z52 ALL9 ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z52 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z52 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   MOVE      *ALL'12'      Z52
     C                   EVAL      MSG = 'MOVE Z52 ALL12 ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z52 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z52 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVE      *ALL'9'       I3
     C                   EVAL      MSG = 'MOVE I3 ALL9 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I3 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I3 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVE      *ALL'12'      I3
     C                   EVAL      MSG = 'MOVE I3 ALL12 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I3 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I3 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   MOVE      *ALL'9'       I5
     C                   EVAL      MSG = 'MOVE I5 ALL9 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I5 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I5 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   MOVE      *ALL'12'      I5
     C                   EVAL      MSG = 'MOVE I5 ALL12 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I5 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I5 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVE      *ALL'9'       I10
     C                   EVAL      MSG = 'MOVE I10 ALL9 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I10 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I10 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVE      *ALL'12'      I10
     C                   EVAL      MSG = 'MOVE I10 ALL12 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I10 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I10 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   MOVE      *ALL'9'       I20
     C                   EVAL      MSG = 'MOVE I20 ALL9 ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I20 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I20 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   MOVE      *ALL'12'      I20
     C                   EVAL      MSG = 'MOVE I20 ALL12 ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I20 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I20 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   MOVE      *ALL'9'       U3
     C                   EVAL      MSG = 'MOVE U3 ALL9 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U3 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U3 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   MOVE      *ALL'12'      U3
     C                   EVAL      MSG = 'MOVE U3 ALL12 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U3 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U3 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   MOVE      *ALL'9'       U5
     C                   EVAL      MSG = 'MOVE U5 ALL9 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U5 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U5 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   MOVE      *ALL'12'      U5
     C                   EVAL      MSG = 'MOVE U5 ALL12 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U5 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U5 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVE      *ALL'9'       U10
     C                   EVAL      MSG = 'MOVE U10 ALL9 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U10 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U10 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVE      *ALL'12'      U10
     C                   EVAL      MSG = 'MOVE U10 ALL12 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U10 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U10 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVE      *ALL'9'       U20
     C                   EVAL      MSG = 'MOVE U20 ALL9 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U20 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U20 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVE      *ALL'12'      U20
     C                   EVAL      MSG = 'MOVE U20 ALL12 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U20 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U20 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVE      *ALL'9'       B40
     C                   EVAL      MSG = 'MOVE B40 ALL9 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B40 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B40 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVE      *ALL'12'      B40
     C                   EVAL      MSG = 'MOVE B40 ALL12 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B40 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B40 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   MOVE      *ALL'9'       B90
     C                   EVAL      MSG = 'MOVE B90 ALL9 ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B90 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B90 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   MOVE      *ALL'12'      B90
     C                   EVAL      MSG = 'MOVE B90 ALL12 ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B90 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B90 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   MOVE      *ALL'9'       B42
     C                   EVAL      MSG = 'MOVE B42 ALL9 ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B42 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B42 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   MOVE      *ALL'12'      B42
     C                   EVAL      MSG = 'MOVE B42 ALL12 ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B42 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B42 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVEL     *ALL'9'       P50
     C                   EVAL      MSG = 'MOVEL P50 ALL9 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P50 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P50 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVEL     *ALL'12'      P50
     C                   EVAL      MSG = 'MOVEL P50 ALL12 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P50 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P50 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   MOVEL     *ALL'9'       P40
     C                   EVAL      MSG = 'MOVEL P40 ALL9 ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P40 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P40 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   MOVEL     *ALL'12'      P40
     C                   EVAL      MSG = 'MOVEL P40 ALL12 ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P40 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P40 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVEL     *ALL'9'       P72
     C                   EVAL      MSG = 'MOVEL P72 ALL9 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P72 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P72 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVEL     *ALL'12'      P72
     C                   EVAL      MSG = 'MOVEL P72 ALL12 ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P72 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P72 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVEL     *ALL'9'       Z50
     C                   EVAL      MSG = 'MOVEL Z50 ALL9 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z50 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z50 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVEL     *ALL'12'      Z50
     C                   EVAL      MSG = 'MOVEL Z50 ALL12 ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z50 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z50 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   MOVEL     *ALL'9'       Z52
     C                   EVAL      MSG = 'MOVEL Z52 ALL9 ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z52 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z52 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   MOVEL     *ALL'12'      Z52
     C                   EVAL      MSG = 'MOVEL Z52 ALL12 ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z52 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z52 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVEL     *ALL'9'       I3
     C                   EVAL      MSG = 'MOVEL I3 ALL9 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I3 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I3 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVEL     *ALL'12'      I3
     C                   EVAL      MSG = 'MOVEL I3 ALL12 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I3 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I3 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   MOVEL     *ALL'9'       I5
     C                   EVAL      MSG = 'MOVEL I5 ALL9 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I5 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I5 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   MOVEL     *ALL'12'      I5
     C                   EVAL      MSG = 'MOVEL I5 ALL12 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I5 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I5 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVEL     *ALL'9'       I10
     C                   EVAL      MSG = 'MOVEL I10 ALL9 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I10 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I10 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVEL     *ALL'12'      I10
     C                   EVAL      MSG = 'MOVEL I10 ALL12 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I10 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I10 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   MOVEL     *ALL'9'       I20
     C                   EVAL      MSG = 'MOVEL I20 ALL9 ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I20 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I20 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   MOVEL     *ALL'12'      I20
     C                   EVAL      MSG = 'MOVEL I20 ALL12 ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I20 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I20 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   MOVEL     *ALL'9'       U3
     C                   EVAL      MSG = 'MOVEL U3 ALL9 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U3 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U3 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   MOVEL     *ALL'12'      U3
     C                   EVAL      MSG = 'MOVEL U3 ALL12 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U3 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U3 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   MOVEL     *ALL'9'       U5
     C                   EVAL      MSG = 'MOVEL U5 ALL9 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U5 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U5 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   MOVEL     *ALL'12'      U5
     C                   EVAL      MSG = 'MOVEL U5 ALL12 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U5 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U5 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVEL     *ALL'9'       U10
     C                   EVAL      MSG = 'MOVEL U10 ALL9 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U10 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U10 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVEL     *ALL'12'      U10
     C                   EVAL      MSG = 'MOVEL U10 ALL12 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U10 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U10 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVEL     *ALL'9'       U20
     C                   EVAL      MSG = 'MOVEL U20 ALL9 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U20 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U20 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVEL     *ALL'12'      U20
     C                   EVAL      MSG = 'MOVEL U20 ALL12 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U20 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U20 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVEL     *ALL'9'       B40
     C                   EVAL      MSG = 'MOVEL B40 ALL9 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B40 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B40 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVEL     *ALL'12'      B40
     C                   EVAL      MSG = 'MOVEL B40 ALL12 ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B40 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B40 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   MOVEL     *ALL'9'       B90
     C                   EVAL      MSG = 'MOVEL B90 ALL9 ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B90 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B90 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   MOVEL     *ALL'12'      B90
     C                   EVAL      MSG = 'MOVEL B90 ALL12 ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B90 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B90 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   MOVEL     *ALL'9'       B42
     C                   EVAL      MSG = 'MOVEL B42 ALL9 ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B42 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B42 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   MOVEL     *ALL'12'      B42
     C                   EVAL      MSG = 'MOVEL B42 ALL12 ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B42 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B42 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
