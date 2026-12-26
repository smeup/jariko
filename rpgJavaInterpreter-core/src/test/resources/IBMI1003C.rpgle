      * jariko #1003: *HIVAL and *LOVAL into every numeric type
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
     C                   EVAL      P50 = *HIVAL
     C                   EVAL      MSG = 'EVAL P50 HIVAL ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P50 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P50 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      P50 = *LOVAL
     C                   EVAL      MSG = 'EVAL P50 LOVAL ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P50 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P50 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   EVAL      P40 = *HIVAL
     C                   EVAL      MSG = 'EVAL P40 HIVAL ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P40 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P40 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   EVAL      P40 = *LOVAL
     C                   EVAL      MSG = 'EVAL P40 LOVAL ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P40 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P40 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   EVAL      P72 = *HIVAL
     C                   EVAL      MSG = 'EVAL P72 HIVAL ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P72 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P72 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   EVAL      P72 = *LOVAL
     C                   EVAL      MSG = 'EVAL P72 LOVAL ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL P72 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL P72 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   EVAL      Z50 = *HIVAL
     C                   EVAL      MSG = 'EVAL Z50 HIVAL ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL Z50 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL Z50 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   EVAL      Z50 = *LOVAL
     C                   EVAL      MSG = 'EVAL Z50 LOVAL ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL Z50 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL Z50 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   EVAL      Z52 = *HIVAL
     C                   EVAL      MSG = 'EVAL Z52 HIVAL ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL Z52 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL Z52 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   EVAL      Z52 = *LOVAL
     C                   EVAL      MSG = 'EVAL Z52 LOVAL ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL Z52 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL Z52 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   EVAL      I3 = *HIVAL
     C                   EVAL      MSG = 'EVAL I3 HIVAL ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I3 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I3 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   EVAL      I3 = *LOVAL
     C                   EVAL      MSG = 'EVAL I3 LOVAL ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I3 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I3 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   EVAL      I5 = *HIVAL
     C                   EVAL      MSG = 'EVAL I5 HIVAL ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I5 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I5 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   EVAL      I5 = *LOVAL
     C                   EVAL      MSG = 'EVAL I5 LOVAL ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I5 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I5 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   EVAL      I10 = *HIVAL
     C                   EVAL      MSG = 'EVAL I10 HIVAL ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I10 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I10 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   EVAL      I10 = *LOVAL
     C                   EVAL      MSG = 'EVAL I10 LOVAL ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I10 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I10 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   EVAL      I20 = *HIVAL
     C                   EVAL      MSG = 'EVAL I20 HIVAL ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   EVAL      I20 = *LOVAL
     C                   EVAL      MSG = 'EVAL I20 LOVAL ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL I20 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL I20 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   EVAL      U3 = *HIVAL
     C                   EVAL      MSG = 'EVAL U3 HIVAL ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U3 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U3 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   EVAL      U3 = *LOVAL
     C                   EVAL      MSG = 'EVAL U3 LOVAL ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U3 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U3 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   EVAL      U5 = *HIVAL
     C                   EVAL      MSG = 'EVAL U5 HIVAL ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U5 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U5 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   EVAL      U5 = *LOVAL
     C                   EVAL      MSG = 'EVAL U5 LOVAL ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U5 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U5 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   EVAL      U10 = *HIVAL
     C                   EVAL      MSG = 'EVAL U10 HIVAL ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U10 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U10 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   EVAL      U10 = *LOVAL
     C                   EVAL      MSG = 'EVAL U10 LOVAL ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U10 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U10 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   EVAL      U20 = *HIVAL
     C                   EVAL      MSG = 'EVAL U20 HIVAL ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   EVAL      U20 = *LOVAL
     C                   EVAL      MSG = 'EVAL U20 LOVAL ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL U20 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL U20 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   EVAL      B40 = *HIVAL
     C                   EVAL      MSG = 'EVAL B40 HIVAL ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B40 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B40 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   EVAL      B40 = *LOVAL
     C                   EVAL      MSG = 'EVAL B40 LOVAL ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B40 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B40 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   EVAL      B90 = *HIVAL
     C                   EVAL      MSG = 'EVAL B90 HIVAL ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B90 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B90 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   EVAL      B90 = *LOVAL
     C                   EVAL      MSG = 'EVAL B90 LOVAL ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B90 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B90 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   EVAL      B42 = *HIVAL
     C                   EVAL      MSG = 'EVAL B42 HIVAL ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B42 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B42 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   EVAL      B42 = *LOVAL
     C                   EVAL      MSG = 'EVAL B42 LOVAL ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'EVAL B42 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'EVAL B42 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   Z-ADD     *HIVAL        P50
     C                   EVAL      MSG = 'Z-ADD P50 HIVAL ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD P50 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD P50 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   Z-ADD     *LOVAL        P50
     C                   EVAL      MSG = 'Z-ADD P50 LOVAL ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD P50 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD P50 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   Z-ADD     *HIVAL        P40
     C                   EVAL      MSG = 'Z-ADD P40 HIVAL ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD P40 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD P40 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   Z-ADD     *LOVAL        P40
     C                   EVAL      MSG = 'Z-ADD P40 LOVAL ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD P40 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD P40 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   Z-ADD     *HIVAL        P72
     C                   EVAL      MSG = 'Z-ADD P72 HIVAL ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD P72 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD P72 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   Z-ADD     *LOVAL        P72
     C                   EVAL      MSG = 'Z-ADD P72 LOVAL ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD P72 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD P72 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   Z-ADD     *HIVAL        Z50
     C                   EVAL      MSG = 'Z-ADD Z50 HIVAL ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD Z50 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD Z50 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   Z-ADD     *LOVAL        Z50
     C                   EVAL      MSG = 'Z-ADD Z50 LOVAL ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD Z50 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD Z50 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   Z-ADD     *HIVAL        Z52
     C                   EVAL      MSG = 'Z-ADD Z52 HIVAL ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD Z52 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD Z52 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   Z-ADD     *LOVAL        Z52
     C                   EVAL      MSG = 'Z-ADD Z52 LOVAL ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD Z52 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD Z52 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   Z-ADD     *HIVAL        I3
     C                   EVAL      MSG = 'Z-ADD I3 HIVAL ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I3 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I3 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   Z-ADD     *LOVAL        I3
     C                   EVAL      MSG = 'Z-ADD I3 LOVAL ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I3 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I3 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   Z-ADD     *HIVAL        I5
     C                   EVAL      MSG = 'Z-ADD I5 HIVAL ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I5 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I5 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   Z-ADD     *LOVAL        I5
     C                   EVAL      MSG = 'Z-ADD I5 LOVAL ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I5 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I5 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   Z-ADD     *HIVAL        I10
     C                   EVAL      MSG = 'Z-ADD I10 HIVAL ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I10 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I10 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   Z-ADD     *LOVAL        I10
     C                   EVAL      MSG = 'Z-ADD I10 LOVAL ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I10 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I10 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   Z-ADD     *HIVAL        I20
     C                   EVAL      MSG = 'Z-ADD I20 HIVAL ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   Z-ADD     *LOVAL        I20
     C                   EVAL      MSG = 'Z-ADD I20 LOVAL ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD I20 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD I20 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   Z-ADD     *HIVAL        U3
     C                   EVAL      MSG = 'Z-ADD U3 HIVAL ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U3 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U3 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   Z-ADD     *LOVAL        U3
     C                   EVAL      MSG = 'Z-ADD U3 LOVAL ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U3 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U3 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   Z-ADD     *HIVAL        U5
     C                   EVAL      MSG = 'Z-ADD U5 HIVAL ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U5 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U5 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   Z-ADD     *LOVAL        U5
     C                   EVAL      MSG = 'Z-ADD U5 LOVAL ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U5 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U5 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   Z-ADD     *HIVAL        U10
     C                   EVAL      MSG = 'Z-ADD U10 HIVAL ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U10 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U10 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   Z-ADD     *LOVAL        U10
     C                   EVAL      MSG = 'Z-ADD U10 LOVAL ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U10 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U10 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   Z-ADD     *HIVAL        U20
     C                   EVAL      MSG = 'Z-ADD U20 HIVAL ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   Z-ADD     *LOVAL        U20
     C                   EVAL      MSG = 'Z-ADD U20 LOVAL ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD U20 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD U20 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   Z-ADD     *HIVAL        B40
     C                   EVAL      MSG = 'Z-ADD B40 HIVAL ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD B40 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD B40 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   Z-ADD     *LOVAL        B40
     C                   EVAL      MSG = 'Z-ADD B40 LOVAL ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD B40 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD B40 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   Z-ADD     *HIVAL        B90
     C                   EVAL      MSG = 'Z-ADD B90 HIVAL ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD B90 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD B90 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   Z-ADD     *LOVAL        B90
     C                   EVAL      MSG = 'Z-ADD B90 LOVAL ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD B90 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD B90 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   Z-ADD     *HIVAL        B42
     C                   EVAL      MSG = 'Z-ADD B42 HIVAL ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD B42 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD B42 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   Z-ADD     *LOVAL        B42
     C                   EVAL      MSG = 'Z-ADD B42 LOVAL ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z-ADD B42 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z-ADD B42 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVE      *HIVAL        P50
     C                   EVAL      MSG = 'MOVE P50 HIVAL ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P50 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P50 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVE      *LOVAL        P50
     C                   EVAL      MSG = 'MOVE P50 LOVAL ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P50 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P50 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   MOVE      *HIVAL        P40
     C                   EVAL      MSG = 'MOVE P40 HIVAL ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P40 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P40 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   MOVE      *LOVAL        P40
     C                   EVAL      MSG = 'MOVE P40 LOVAL ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P40 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P40 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVE      *HIVAL        P72
     C                   EVAL      MSG = 'MOVE P72 HIVAL ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P72 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P72 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVE      *LOVAL        P72
     C                   EVAL      MSG = 'MOVE P72 LOVAL ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE P72 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE P72 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVE      *HIVAL        Z50
     C                   EVAL      MSG = 'MOVE Z50 HIVAL ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z50 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z50 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVE      *LOVAL        Z50
     C                   EVAL      MSG = 'MOVE Z50 LOVAL ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z50 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z50 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   MOVE      *HIVAL        Z52
     C                   EVAL      MSG = 'MOVE Z52 HIVAL ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z52 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z52 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   MOVE      *LOVAL        Z52
     C                   EVAL      MSG = 'MOVE Z52 LOVAL ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE Z52 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE Z52 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVE      *HIVAL        I3
     C                   EVAL      MSG = 'MOVE I3 HIVAL ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I3 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I3 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVE      *LOVAL        I3
     C                   EVAL      MSG = 'MOVE I3 LOVAL ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I3 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I3 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   MOVE      *HIVAL        I5
     C                   EVAL      MSG = 'MOVE I5 HIVAL ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I5 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I5 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   MOVE      *LOVAL        I5
     C                   EVAL      MSG = 'MOVE I5 LOVAL ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I5 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I5 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVE      *HIVAL        I10
     C                   EVAL      MSG = 'MOVE I10 HIVAL ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I10 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I10 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVE      *LOVAL        I10
     C                   EVAL      MSG = 'MOVE I10 LOVAL ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I10 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I10 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   MOVE      *HIVAL        I20
     C                   EVAL      MSG = 'MOVE I20 HIVAL ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   MOVE      *LOVAL        I20
     C                   EVAL      MSG = 'MOVE I20 LOVAL ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE I20 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE I20 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   MOVE      *HIVAL        U3
     C                   EVAL      MSG = 'MOVE U3 HIVAL ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U3 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U3 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   MOVE      *LOVAL        U3
     C                   EVAL      MSG = 'MOVE U3 LOVAL ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U3 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U3 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   MOVE      *HIVAL        U5
     C                   EVAL      MSG = 'MOVE U5 HIVAL ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U5 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U5 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   MOVE      *LOVAL        U5
     C                   EVAL      MSG = 'MOVE U5 LOVAL ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U5 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U5 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVE      *HIVAL        U10
     C                   EVAL      MSG = 'MOVE U10 HIVAL ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U10 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U10 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVE      *LOVAL        U10
     C                   EVAL      MSG = 'MOVE U10 LOVAL ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U10 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U10 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVE      *HIVAL        U20
     C                   EVAL      MSG = 'MOVE U20 HIVAL ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVE      *LOVAL        U20
     C                   EVAL      MSG = 'MOVE U20 LOVAL ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE U20 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE U20 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVE      *HIVAL        B40
     C                   EVAL      MSG = 'MOVE B40 HIVAL ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B40 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B40 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVE      *LOVAL        B40
     C                   EVAL      MSG = 'MOVE B40 LOVAL ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B40 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B40 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   MOVE      *HIVAL        B90
     C                   EVAL      MSG = 'MOVE B90 HIVAL ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B90 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B90 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   MOVE      *LOVAL        B90
     C                   EVAL      MSG = 'MOVE B90 LOVAL ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B90 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B90 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   MOVE      *HIVAL        B42
     C                   EVAL      MSG = 'MOVE B42 HIVAL ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B42 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B42 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   MOVE      *LOVAL        B42
     C                   EVAL      MSG = 'MOVE B42 LOVAL ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVE B42 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVE B42 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVEL     *HIVAL        P50
     C                   EVAL      MSG = 'MOVEL P50 HIVAL ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P50 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P50 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   MOVEL     *LOVAL        P50
     C                   EVAL      MSG = 'MOVEL P50 LOVAL ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P50 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P50 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   MOVEL     *HIVAL        P40
     C                   EVAL      MSG = 'MOVEL P40 HIVAL ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P40 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P40 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 0
     C                   MOVEL     *LOVAL        P40
     C                   EVAL      MSG = 'MOVEL P40 LOVAL ' +
     C                             %CHAR(P40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P40 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P40 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVEL     *HIVAL        P72
     C                   EVAL      MSG = 'MOVEL P72 HIVAL ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P72 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P72 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   MOVEL     *LOVAL        P72
     C                   EVAL      MSG = 'MOVEL P72 LOVAL ' +
     C                             %CHAR(P72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL P72 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL P72 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVEL     *HIVAL        Z50
     C                   EVAL      MSG = 'MOVEL Z50 HIVAL ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z50 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z50 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z50 = 0
     C                   MOVEL     *LOVAL        Z50
     C                   EVAL      MSG = 'MOVEL Z50 LOVAL ' +
     C                             %CHAR(Z50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z50 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z50 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   MOVEL     *HIVAL        Z52
     C                   EVAL      MSG = 'MOVEL Z52 HIVAL ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z52 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z52 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 0
     C                   MOVEL     *LOVAL        Z52
     C                   EVAL      MSG = 'MOVEL Z52 LOVAL ' +
     C                             %CHAR(Z52)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL Z52 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL Z52 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVEL     *HIVAL        I3
     C                   EVAL      MSG = 'MOVEL I3 HIVAL ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I3 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I3 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   MOVEL     *LOVAL        I3
     C                   EVAL      MSG = 'MOVEL I3 LOVAL ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I3 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I3 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   MOVEL     *HIVAL        I5
     C                   EVAL      MSG = 'MOVEL I5 HIVAL ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I5 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I5 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   MOVEL     *LOVAL        I5
     C                   EVAL      MSG = 'MOVEL I5 LOVAL ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I5 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I5 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVEL     *HIVAL        I10
     C                   EVAL      MSG = 'MOVEL I10 HIVAL ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I10 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I10 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   MOVEL     *LOVAL        I10
     C                   EVAL      MSG = 'MOVEL I10 LOVAL ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I10 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I10 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   MOVEL     *HIVAL        I20
     C                   EVAL      MSG = 'MOVEL I20 HIVAL ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   MOVEL     *LOVAL        I20
     C                   EVAL      MSG = 'MOVEL I20 LOVAL ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL I20 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL I20 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   MOVEL     *HIVAL        U3
     C                   EVAL      MSG = 'MOVEL U3 HIVAL ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U3 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U3 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   MOVEL     *LOVAL        U3
     C                   EVAL      MSG = 'MOVEL U3 LOVAL ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U3 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U3 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   MOVEL     *HIVAL        U5
     C                   EVAL      MSG = 'MOVEL U5 HIVAL ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U5 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U5 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   MOVEL     *LOVAL        U5
     C                   EVAL      MSG = 'MOVEL U5 LOVAL ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U5 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U5 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVEL     *HIVAL        U10
     C                   EVAL      MSG = 'MOVEL U10 HIVAL ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U10 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U10 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   MOVEL     *LOVAL        U10
     C                   EVAL      MSG = 'MOVEL U10 LOVAL ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U10 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U10 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVEL     *HIVAL        U20
     C                   EVAL      MSG = 'MOVEL U20 HIVAL ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   MOVEL     *LOVAL        U20
     C                   EVAL      MSG = 'MOVEL U20 LOVAL ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL U20 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL U20 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVEL     *HIVAL        B40
     C                   EVAL      MSG = 'MOVEL B40 HIVAL ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B40 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B40 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 0
     C                   MOVEL     *LOVAL        B40
     C                   EVAL      MSG = 'MOVEL B40 LOVAL ' +
     C                             %CHAR(B40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B40 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B40 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   MOVEL     *HIVAL        B90
     C                   EVAL      MSG = 'MOVEL B90 HIVAL ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B90 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B90 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 0
     C                   MOVEL     *LOVAL        B90
     C                   EVAL      MSG = 'MOVEL B90 LOVAL ' +
     C                             %CHAR(B90)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B90 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B90 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   MOVEL     *HIVAL        B42
     C                   EVAL      MSG = 'MOVEL B42 HIVAL ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B42 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B42 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 0
     C                   MOVEL     *LOVAL        B42
     C                   EVAL      MSG = 'MOVEL B42 LOVAL ' +
     C                             %CHAR(B42)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'MOVEL B42 LOVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'MOVEL B42 LOVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
