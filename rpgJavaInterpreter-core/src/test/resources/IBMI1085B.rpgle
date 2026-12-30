      * jariko #1085: ADD(H), SUB(H), factor 1 present and absent
     D MSG             S             52
     D Z50             S              5S 0
     D P50             S              5P 0
     D P51             S              5P 1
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
     D V               S              9P 3
     D W               S              9P 3
     D ZV              S              9S 3
     D ZW              S              7S 2
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            Z50
     C                   ADD(H)    V             Z50
     C                   EVAL      MSG = '001 10 ADD(H) 2.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '001 10 ADD(H) 2.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            Z50
     C                   ADD(H)    V             Z50
     C                   EVAL      MSG = '002 10 ADD(H) 2.499 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '002 10 ADD(H) 2.499 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            Z50
     C                   ADD(H)    V             Z50
     C                   EVAL      MSG = '003 10 ADD(H) -2.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '003 10 ADD(H) -2.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             Z50
     C                   ADD(H)    V             Z50
     C                   EVAL      MSG = '004 0 ADD(H) -0.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '004 0 ADD(H) -0.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             Z50
     C                   ADD(H)    V             Z50
     C                   EVAL      MSG = '005 0 ADD(H) 0.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '005 0 ADD(H) 0.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            Z50
     C                   ADD(H)    V             Z50
     C                   EVAL      MSG = '006 -3 ADD(H) 0.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '006 -3 ADD(H) 0.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            Z50
     C                   ADD(H)    V             Z50
     C                   EVAL      MSG = '007 -3 ADD(H) -0.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '007 -3 ADD(H) -0.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            P50
     C                   ADD(H)    V             P50
     C                   EVAL      MSG = '008 10 ADD(H) 2.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '008 10 ADD(H) 2.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            P50
     C                   ADD(H)    V             P50
     C                   EVAL      MSG = '009 10 ADD(H) 2.499 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '009 10 ADD(H) 2.499 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            P50
     C                   ADD(H)    V             P50
     C                   EVAL      MSG = '010 10 ADD(H) -2.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '010 10 ADD(H) -2.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             P50
     C                   ADD(H)    V             P50
     C                   EVAL      MSG = '011 0 ADD(H) -0.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '011 0 ADD(H) -0.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             P50
     C                   ADD(H)    V             P50
     C                   EVAL      MSG = '012 0 ADD(H) 0.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '012 0 ADD(H) 0.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            P50
     C                   ADD(H)    V             P50
     C                   EVAL      MSG = '013 -3 ADD(H) 0.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '013 -3 ADD(H) 0.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            P50
     C                   ADD(H)    V             P50
     C                   EVAL      MSG = '014 -3 ADD(H) -0.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '014 -3 ADD(H) -0.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            I3
     C                   ADD(H)    V             I3
     C                   EVAL      MSG = '015 10 ADD(H) 2.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '015 10 ADD(H) 2.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            I3
     C                   ADD(H)    V             I3
     C                   EVAL      MSG = '016 10 ADD(H) 2.499 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '016 10 ADD(H) 2.499 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            I3
     C                   ADD(H)    V             I3
     C                   EVAL      MSG = '017 10 ADD(H) -2.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '017 10 ADD(H) -2.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             I3
     C                   ADD(H)    V             I3
     C                   EVAL      MSG = '018 0 ADD(H) -0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '018 0 ADD(H) -0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             I3
     C                   ADD(H)    V             I3
     C                   EVAL      MSG = '019 0 ADD(H) 0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '019 0 ADD(H) 0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            I3
     C                   ADD(H)    V             I3
     C                   EVAL      MSG = '020 -3 ADD(H) 0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '020 -3 ADD(H) 0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            I3
     C                   ADD(H)    V             I3
     C                   EVAL      MSG = '021 -3 ADD(H) -0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '021 -3 ADD(H) -0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            I5
     C                   ADD(H)    V             I5
     C                   EVAL      MSG = '022 10 ADD(H) 2.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '022 10 ADD(H) 2.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            I5
     C                   ADD(H)    V             I5
     C                   EVAL      MSG = '023 10 ADD(H) 2.499 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '023 10 ADD(H) 2.499 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            I5
     C                   ADD(H)    V             I5
     C                   EVAL      MSG = '024 10 ADD(H) -2.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '024 10 ADD(H) -2.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             I5
     C                   ADD(H)    V             I5
     C                   EVAL      MSG = '025 0 ADD(H) -0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '025 0 ADD(H) -0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             I5
     C                   ADD(H)    V             I5
     C                   EVAL      MSG = '026 0 ADD(H) 0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '026 0 ADD(H) 0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            I5
     C                   ADD(H)    V             I5
     C                   EVAL      MSG = '027 -3 ADD(H) 0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '027 -3 ADD(H) 0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            I5
     C                   ADD(H)    V             I5
     C                   EVAL      MSG = '028 -3 ADD(H) -0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '028 -3 ADD(H) -0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            I10
     C                   ADD(H)    V             I10
     C                   EVAL      MSG = '029 10 ADD(H) 2.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '029 10 ADD(H) 2.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            I10
     C                   ADD(H)    V             I10
     C                   EVAL      MSG = '030 10 ADD(H) 2.499 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '030 10 ADD(H) 2.499 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            I10
     C                   ADD(H)    V             I10
     C                   EVAL      MSG = '031 10 ADD(H) -2.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '031 10 ADD(H) -2.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             I10
     C                   ADD(H)    V             I10
     C                   EVAL      MSG = '032 0 ADD(H) -0.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '032 0 ADD(H) -0.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             I10
     C                   ADD(H)    V             I10
     C                   EVAL      MSG = '033 0 ADD(H) 0.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '033 0 ADD(H) 0.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            I10
     C                   ADD(H)    V             I10
     C                   EVAL      MSG = '034 -3 ADD(H) 0.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '034 -3 ADD(H) 0.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            I10
     C                   ADD(H)    V             I10
     C                   EVAL      MSG = '035 -3 ADD(H) -0.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '035 -3 ADD(H) -0.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            I20
     C                   ADD(H)    V             I20
     C                   EVAL      MSG = '036 10 ADD(H) 2.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '036 10 ADD(H) 2.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            I20
     C                   ADD(H)    V             I20
     C                   EVAL      MSG = '037 10 ADD(H) 2.499 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '037 10 ADD(H) 2.499 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            I20
     C                   ADD(H)    V             I20
     C                   EVAL      MSG = '038 10 ADD(H) -2.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '038 10 ADD(H) -2.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             I20
     C                   ADD(H)    V             I20
     C                   EVAL      MSG = '039 0 ADD(H) -0.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '039 0 ADD(H) -0.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             I20
     C                   ADD(H)    V             I20
     C                   EVAL      MSG = '040 0 ADD(H) 0.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '040 0 ADD(H) 0.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            I20
     C                   ADD(H)    V             I20
     C                   EVAL      MSG = '041 -3 ADD(H) 0.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '041 -3 ADD(H) 0.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            I20
     C                   ADD(H)    V             I20
     C                   EVAL      MSG = '042 -3 ADD(H) -0.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '042 -3 ADD(H) -0.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            U3
     C                   ADD(H)    V             U3
     C                   EVAL      MSG = '043 10 ADD(H) 2.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '043 10 ADD(H) 2.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            U3
     C                   ADD(H)    V             U3
     C                   EVAL      MSG = '044 10 ADD(H) 2.499 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '044 10 ADD(H) 2.499 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            U3
     C                   ADD(H)    V             U3
     C                   EVAL      MSG = '045 10 ADD(H) -2.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '045 10 ADD(H) -2.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             U3
     C                   ADD(H)    V             U3
     C                   EVAL      MSG = '046 0 ADD(H) -0.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '046 0 ADD(H) -0.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             U3
     C                   ADD(H)    V             U3
     C                   EVAL      MSG = '047 0 ADD(H) 0.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '047 0 ADD(H) 0.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            U5
     C                   ADD(H)    V             U5
     C                   EVAL      MSG = '048 10 ADD(H) 2.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '048 10 ADD(H) 2.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            U5
     C                   ADD(H)    V             U5
     C                   EVAL      MSG = '049 10 ADD(H) 2.499 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '049 10 ADD(H) 2.499 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            U5
     C                   ADD(H)    V             U5
     C                   EVAL      MSG = '050 10 ADD(H) -2.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '050 10 ADD(H) -2.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             U5
     C                   ADD(H)    V             U5
     C                   EVAL      MSG = '051 0 ADD(H) -0.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '051 0 ADD(H) -0.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             U5
     C                   ADD(H)    V             U5
     C                   EVAL      MSG = '052 0 ADD(H) 0.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '052 0 ADD(H) 0.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            U10
     C                   ADD(H)    V             U10
     C                   EVAL      MSG = '053 10 ADD(H) 2.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '053 10 ADD(H) 2.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            U10
     C                   ADD(H)    V             U10
     C                   EVAL      MSG = '054 10 ADD(H) 2.499 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '054 10 ADD(H) 2.499 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            U10
     C                   ADD(H)    V             U10
     C                   EVAL      MSG = '055 10 ADD(H) -2.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '055 10 ADD(H) -2.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             U10
     C                   ADD(H)    V             U10
     C                   EVAL      MSG = '056 0 ADD(H) -0.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '056 0 ADD(H) -0.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             U10
     C                   ADD(H)    V             U10
     C                   EVAL      MSG = '057 0 ADD(H) 0.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '057 0 ADD(H) 0.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            U20
     C                   ADD(H)    V             U20
     C                   EVAL      MSG = '058 10 ADD(H) 2.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '058 10 ADD(H) 2.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            U20
     C                   ADD(H)    V             U20
     C                   EVAL      MSG = '059 10 ADD(H) 2.499 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '059 10 ADD(H) 2.499 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            U20
     C                   ADD(H)    V             U20
     C                   EVAL      MSG = '060 10 ADD(H) -2.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '060 10 ADD(H) -2.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             U20
     C                   ADD(H)    V             U20
     C                   EVAL      MSG = '061 0 ADD(H) -0.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '061 0 ADD(H) -0.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             U20
     C                   ADD(H)    V             U20
     C                   EVAL      MSG = '062 0 ADD(H) 0.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '062 0 ADD(H) 0.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            B40
     C                   ADD(H)    V             B40
     C                   EVAL      MSG = '063 10 ADD(H) 2.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '063 10 ADD(H) 2.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            B40
     C                   ADD(H)    V             B40
     C                   EVAL      MSG = '064 10 ADD(H) 2.499 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '064 10 ADD(H) 2.499 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            B40
     C                   ADD(H)    V             B40
     C                   EVAL      MSG = '065 10 ADD(H) -2.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '065 10 ADD(H) -2.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             B40
     C                   ADD(H)    V             B40
     C                   EVAL      MSG = '066 0 ADD(H) -0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '066 0 ADD(H) -0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             B40
     C                   ADD(H)    V             B40
     C                   EVAL      MSG = '067 0 ADD(H) 0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '067 0 ADD(H) 0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            B40
     C                   ADD(H)    V             B40
     C                   EVAL      MSG = '068 -3 ADD(H) 0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '068 -3 ADD(H) 0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            B40
     C                   ADD(H)    V             B40
     C                   EVAL      MSG = '069 -3 ADD(H) -0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '069 -3 ADD(H) -0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            B90
     C                   ADD(H)    V             B90
     C                   EVAL      MSG = '070 10 ADD(H) 2.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '070 10 ADD(H) 2.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            B90
     C                   ADD(H)    V             B90
     C                   EVAL      MSG = '071 10 ADD(H) 2.499 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '071 10 ADD(H) 2.499 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            B90
     C                   ADD(H)    V             B90
     C                   EVAL      MSG = '072 10 ADD(H) -2.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '072 10 ADD(H) -2.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             B90
     C                   ADD(H)    V             B90
     C                   EVAL      MSG = '073 0 ADD(H) -0.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '073 0 ADD(H) -0.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             B90
     C                   ADD(H)    V             B90
     C                   EVAL      MSG = '074 0 ADD(H) 0.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '074 0 ADD(H) 0.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            B90
     C                   ADD(H)    V             B90
     C                   EVAL      MSG = '075 -3 ADD(H) 0.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '075 -3 ADD(H) 0.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            B90
     C                   ADD(H)    V             B90
     C                   EVAL      MSG = '076 -3 ADD(H) -0.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '076 -3 ADD(H) -0.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             Z50
     C     W             ADD(H)    V             Z50
     C                   EVAL      MSG = '077 1.25 ADD(H) 1.25 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '077 1.25 ADD(H) 1.25 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             Z50
     C     W             ADD(H)    V             Z50
     C                   EVAL      MSG = '078 7.5 ADD(H) 1 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '078 7.5 ADD(H) 1 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             Z50
     C     W             ADD(H)    V             Z50
     C                   EVAL      MSG = '079 1.249 ADD(H) 1.25 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '079 1.249 ADD(H) 1.25 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             Z50
     C     W             ADD(H)    V             Z50
     C                   EVAL      MSG = '080 -1.25 ADD(H) -1.25 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '080 -1.25 ADD(H) -1.25 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             Z50
     C     W             ADD(H)    V             Z50
     C                   EVAL      MSG = '081 1.25 ADD(H) -1.25 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '081 1.25 ADD(H) -1.25 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             Z50
     C     W             ADD(H)    V             Z50
     C                   EVAL      MSG = '082 10.005 ADD(H) 2.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '082 10.005 ADD(H) 2.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             P50
     C     W             ADD(H)    V             P50
     C                   EVAL      MSG = '083 1.25 ADD(H) 1.25 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '083 1.25 ADD(H) 1.25 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             P50
     C     W             ADD(H)    V             P50
     C                   EVAL      MSG = '084 7.5 ADD(H) 1 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '084 7.5 ADD(H) 1 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             P50
     C     W             ADD(H)    V             P50
     C                   EVAL      MSG = '085 1.249 ADD(H) 1.25 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '085 1.249 ADD(H) 1.25 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             P50
     C     W             ADD(H)    V             P50
     C                   EVAL      MSG = '086 -1.25 ADD(H) -1.25 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '086 -1.25 ADD(H) -1.25 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             P50
     C     W             ADD(H)    V             P50
     C                   EVAL      MSG = '087 1.25 ADD(H) -1.25 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '087 1.25 ADD(H) -1.25 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             P50
     C     W             ADD(H)    V             P50
     C                   EVAL      MSG = '088 10.005 ADD(H) 2.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '088 10.005 ADD(H) 2.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             I10
     C     W             ADD(H)    V             I10
     C                   EVAL      MSG = '089 1.25 ADD(H) 1.25 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '089 1.25 ADD(H) 1.25 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             I10
     C     W             ADD(H)    V             I10
     C                   EVAL      MSG = '090 7.5 ADD(H) 1 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '090 7.5 ADD(H) 1 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             I10
     C     W             ADD(H)    V             I10
     C                   EVAL      MSG = '091 1.249 ADD(H) 1.25 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '091 1.249 ADD(H) 1.25 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             I10
     C     W             ADD(H)    V             I10
     C                   EVAL      MSG = '092 -1.25 ADD(H) -1.25 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '092 -1.25 ADD(H) -1.25 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             I10
     C     W             ADD(H)    V             I10
     C                   EVAL      MSG = '093 1.25 ADD(H) -1.25 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '093 1.25 ADD(H) -1.25 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             I10
     C     W             ADD(H)    V             I10
     C                   EVAL      MSG = '094 10.005 ADD(H) 2.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '094 10.005 ADD(H) 2.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             U5
     C     W             ADD(H)    V             U5
     C                   EVAL      MSG = '095 1.25 ADD(H) 1.25 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '095 1.25 ADD(H) 1.25 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             U5
     C     W             ADD(H)    V             U5
     C                   EVAL      MSG = '096 7.5 ADD(H) 1 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '096 7.5 ADD(H) 1 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             U5
     C     W             ADD(H)    V             U5
     C                   EVAL      MSG = '097 1.249 ADD(H) 1.25 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '097 1.249 ADD(H) 1.25 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             U5
     C     W             ADD(H)    V             U5
     C                   EVAL      MSG = '098 -1.25 ADD(H) -1.25 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '098 -1.25 ADD(H) -1.25 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             U5
     C     W             ADD(H)    V             U5
     C                   EVAL      MSG = '099 1.25 ADD(H) -1.25 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '099 1.25 ADD(H) -1.25 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             U5
     C     W             ADD(H)    V             U5
     C                   EVAL      MSG = '100 10.005 ADD(H) 2.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '100 10.005 ADD(H) 2.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             B40
     C     W             ADD(H)    V             B40
     C                   EVAL      MSG = '101 1.25 ADD(H) 1.25 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '101 1.25 ADD(H) 1.25 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             B40
     C     W             ADD(H)    V             B40
     C                   EVAL      MSG = '102 7.5 ADD(H) 1 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '102 7.5 ADD(H) 1 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             B40
     C     W             ADD(H)    V             B40
     C                   EVAL      MSG = '103 1.249 ADD(H) 1.25 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '103 1.249 ADD(H) 1.25 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             B40
     C     W             ADD(H)    V             B40
     C                   EVAL      MSG = '104 -1.25 ADD(H) -1.25 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '104 -1.25 ADD(H) -1.25 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             B40
     C     W             ADD(H)    V             B40
     C                   EVAL      MSG = '105 1.25 ADD(H) -1.25 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '105 1.25 ADD(H) -1.25 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             B40
     C     W             ADD(H)    V             B40
     C                   EVAL      MSG = '106 10.005 ADD(H) 2.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '106 10.005 ADD(H) 2.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             P51
     C     W             ADD(H)    V             P51
     C                   EVAL      MSG = '107 1.25 ADD(H) 1.25 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '107 1.25 ADD(H) 1.25 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             P51
     C     W             ADD(H)    V             P51
     C                   EVAL      MSG = '108 7.5 ADD(H) 1 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '108 7.5 ADD(H) 1 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             P51
     C     W             ADD(H)    V             P51
     C                   EVAL      MSG = '109 1.249 ADD(H) 1.25 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '109 1.249 ADD(H) 1.25 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             P51
     C     W             ADD(H)    V             P51
     C                   EVAL      MSG = '110 -1.25 ADD(H) -1.25 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '110 -1.25 ADD(H) -1.25 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             P51
     C     W             ADD(H)    V             P51
     C                   EVAL      MSG = '111 1.25 ADD(H) -1.25 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '111 1.25 ADD(H) -1.25 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             P51
     C     W             ADD(H)    V             P51
     C                   EVAL      MSG = '112 10.005 ADD(H) 2.5 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '112 10.005 ADD(H) 2.5 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             B42
     C     W             ADD(H)    V             B42
     C                   EVAL      MSG = '113 1.25 ADD(H) 1.25 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '113 1.25 ADD(H) 1.25 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             B42
     C     W             ADD(H)    V             B42
     C                   EVAL      MSG = '114 7.5 ADD(H) 1 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '114 7.5 ADD(H) 1 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             B42
     C     W             ADD(H)    V             B42
     C                   EVAL      MSG = '115 1.249 ADD(H) 1.25 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '115 1.249 ADD(H) 1.25 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             B42
     C     W             ADD(H)    V             B42
     C                   EVAL      MSG = '116 -1.25 ADD(H) -1.25 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '116 -1.25 ADD(H) -1.25 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             B42
     C     W             ADD(H)    V             B42
     C                   EVAL      MSG = '117 1.25 ADD(H) -1.25 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '117 1.25 ADD(H) -1.25 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             B42
     C     W             ADD(H)    V             B42
     C                   EVAL      MSG = '118 10.005 ADD(H) 2.5 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '118 10.005 ADD(H) 2.5 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      ZV = 3.255
     C                   EVAL      ZW = 1.25
     C     ZV            ADD(H)    ZW            P51
     C                   EVAL      MSG = '119 ADD(H) zoned f1 f2 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '119 ADD(H) zoned f1 f2 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C     2.25          ADD(H)    1.25          P50
     C                   EVAL      MSG = '120 ADD(H) literals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '120 ADD(H) literals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 7
     C                   EVAL      I5 = 3
     C     I10           ADD(H)    I5            P50
     C                   EVAL      MSG = '121 ADD(H) int factors ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '121 ADD(H) int factors *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   EVAL      P50 = 3
     C     V             ADD(H)    P50           P50
     C                   EVAL      MSG = '122 ADD(H) f2 is the result ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '122 ADD(H) f2 is the result *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 1.25
     C     V             ADD(H)    V             P50
     C                   EVAL      MSG = '123 ADD(H) f1 f2 same field ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '123 ADD(H) f1 f2 same field *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            Z50
     C                   SUB(H)    V             Z50
     C                   EVAL      MSG = '124 10 SUB(H) 2.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '124 10 SUB(H) 2.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            Z50
     C                   SUB(H)    V             Z50
     C                   EVAL      MSG = '125 10 SUB(H) 2.499 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '125 10 SUB(H) 2.499 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            Z50
     C                   SUB(H)    V             Z50
     C                   EVAL      MSG = '126 10 SUB(H) -2.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '126 10 SUB(H) -2.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             Z50
     C                   SUB(H)    V             Z50
     C                   EVAL      MSG = '127 0 SUB(H) -0.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '127 0 SUB(H) -0.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             Z50
     C                   SUB(H)    V             Z50
     C                   EVAL      MSG = '128 0 SUB(H) 0.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '128 0 SUB(H) 0.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            Z50
     C                   SUB(H)    V             Z50
     C                   EVAL      MSG = '129 -3 SUB(H) 0.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '129 -3 SUB(H) 0.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            Z50
     C                   SUB(H)    V             Z50
     C                   EVAL      MSG = '130 -3 SUB(H) -0.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '130 -3 SUB(H) -0.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            P50
     C                   SUB(H)    V             P50
     C                   EVAL      MSG = '131 10 SUB(H) 2.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '131 10 SUB(H) 2.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            P50
     C                   SUB(H)    V             P50
     C                   EVAL      MSG = '132 10 SUB(H) 2.499 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '132 10 SUB(H) 2.499 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            P50
     C                   SUB(H)    V             P50
     C                   EVAL      MSG = '133 10 SUB(H) -2.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '133 10 SUB(H) -2.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             P50
     C                   SUB(H)    V             P50
     C                   EVAL      MSG = '134 0 SUB(H) -0.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '134 0 SUB(H) -0.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             P50
     C                   SUB(H)    V             P50
     C                   EVAL      MSG = '135 0 SUB(H) 0.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '135 0 SUB(H) 0.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            P50
     C                   SUB(H)    V             P50
     C                   EVAL      MSG = '136 -3 SUB(H) 0.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '136 -3 SUB(H) 0.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            P50
     C                   SUB(H)    V             P50
     C                   EVAL      MSG = '137 -3 SUB(H) -0.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '137 -3 SUB(H) -0.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            I3
     C                   SUB(H)    V             I3
     C                   EVAL      MSG = '138 10 SUB(H) 2.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '138 10 SUB(H) 2.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            I3
     C                   SUB(H)    V             I3
     C                   EVAL      MSG = '139 10 SUB(H) 2.499 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '139 10 SUB(H) 2.499 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            I3
     C                   SUB(H)    V             I3
     C                   EVAL      MSG = '140 10 SUB(H) -2.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '140 10 SUB(H) -2.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             I3
     C                   SUB(H)    V             I3
     C                   EVAL      MSG = '141 0 SUB(H) -0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '141 0 SUB(H) -0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             I3
     C                   SUB(H)    V             I3
     C                   EVAL      MSG = '142 0 SUB(H) 0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '142 0 SUB(H) 0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            I3
     C                   SUB(H)    V             I3
     C                   EVAL      MSG = '143 -3 SUB(H) 0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '143 -3 SUB(H) 0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            I3
     C                   SUB(H)    V             I3
     C                   EVAL      MSG = '144 -3 SUB(H) -0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '144 -3 SUB(H) -0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            I5
     C                   SUB(H)    V             I5
     C                   EVAL      MSG = '145 10 SUB(H) 2.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '145 10 SUB(H) 2.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            I5
     C                   SUB(H)    V             I5
     C                   EVAL      MSG = '146 10 SUB(H) 2.499 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '146 10 SUB(H) 2.499 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            I5
     C                   SUB(H)    V             I5
     C                   EVAL      MSG = '147 10 SUB(H) -2.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '147 10 SUB(H) -2.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             I5
     C                   SUB(H)    V             I5
     C                   EVAL      MSG = '148 0 SUB(H) -0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '148 0 SUB(H) -0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             I5
     C                   SUB(H)    V             I5
     C                   EVAL      MSG = '149 0 SUB(H) 0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '149 0 SUB(H) 0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            I5
     C                   SUB(H)    V             I5
     C                   EVAL      MSG = '150 -3 SUB(H) 0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '150 -3 SUB(H) 0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            I5
     C                   SUB(H)    V             I5
     C                   EVAL      MSG = '151 -3 SUB(H) -0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '151 -3 SUB(H) -0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            I10
     C                   SUB(H)    V             I10
     C                   EVAL      MSG = '152 10 SUB(H) 2.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '152 10 SUB(H) 2.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            I10
     C                   SUB(H)    V             I10
     C                   EVAL      MSG = '153 10 SUB(H) 2.499 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '153 10 SUB(H) 2.499 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            I10
     C                   SUB(H)    V             I10
     C                   EVAL      MSG = '154 10 SUB(H) -2.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '154 10 SUB(H) -2.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             I10
     C                   SUB(H)    V             I10
     C                   EVAL      MSG = '155 0 SUB(H) -0.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '155 0 SUB(H) -0.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             I10
     C                   SUB(H)    V             I10
     C                   EVAL      MSG = '156 0 SUB(H) 0.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '156 0 SUB(H) 0.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            I10
     C                   SUB(H)    V             I10
     C                   EVAL      MSG = '157 -3 SUB(H) 0.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '157 -3 SUB(H) 0.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            I10
     C                   SUB(H)    V             I10
     C                   EVAL      MSG = '158 -3 SUB(H) -0.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '158 -3 SUB(H) -0.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            I20
     C                   SUB(H)    V             I20
     C                   EVAL      MSG = '159 10 SUB(H) 2.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '159 10 SUB(H) 2.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            I20
     C                   SUB(H)    V             I20
     C                   EVAL      MSG = '160 10 SUB(H) 2.499 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '160 10 SUB(H) 2.499 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            I20
     C                   SUB(H)    V             I20
     C                   EVAL      MSG = '161 10 SUB(H) -2.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '161 10 SUB(H) -2.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             I20
     C                   SUB(H)    V             I20
     C                   EVAL      MSG = '162 0 SUB(H) -0.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '162 0 SUB(H) -0.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             I20
     C                   SUB(H)    V             I20
     C                   EVAL      MSG = '163 0 SUB(H) 0.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '163 0 SUB(H) 0.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            I20
     C                   SUB(H)    V             I20
     C                   EVAL      MSG = '164 -3 SUB(H) 0.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '164 -3 SUB(H) 0.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            I20
     C                   SUB(H)    V             I20
     C                   EVAL      MSG = '165 -3 SUB(H) -0.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '165 -3 SUB(H) -0.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            U3
     C                   SUB(H)    V             U3
     C                   EVAL      MSG = '166 10 SUB(H) 2.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '166 10 SUB(H) 2.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            U3
     C                   SUB(H)    V             U3
     C                   EVAL      MSG = '167 10 SUB(H) 2.499 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '167 10 SUB(H) 2.499 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            U3
     C                   SUB(H)    V             U3
     C                   EVAL      MSG = '168 10 SUB(H) -2.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '168 10 SUB(H) -2.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             U3
     C                   SUB(H)    V             U3
     C                   EVAL      MSG = '169 0 SUB(H) -0.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '169 0 SUB(H) -0.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             U3
     C                   SUB(H)    V             U3
     C                   EVAL      MSG = '170 0 SUB(H) 0.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '170 0 SUB(H) 0.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            U5
     C                   SUB(H)    V             U5
     C                   EVAL      MSG = '171 10 SUB(H) 2.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '171 10 SUB(H) 2.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            U5
     C                   SUB(H)    V             U5
     C                   EVAL      MSG = '172 10 SUB(H) 2.499 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '172 10 SUB(H) 2.499 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            U5
     C                   SUB(H)    V             U5
     C                   EVAL      MSG = '173 10 SUB(H) -2.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '173 10 SUB(H) -2.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             U5
     C                   SUB(H)    V             U5
     C                   EVAL      MSG = '174 0 SUB(H) -0.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '174 0 SUB(H) -0.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             U5
     C                   SUB(H)    V             U5
     C                   EVAL      MSG = '175 0 SUB(H) 0.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '175 0 SUB(H) 0.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            U10
     C                   SUB(H)    V             U10
     C                   EVAL      MSG = '176 10 SUB(H) 2.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '176 10 SUB(H) 2.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            U10
     C                   SUB(H)    V             U10
     C                   EVAL      MSG = '177 10 SUB(H) 2.499 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '177 10 SUB(H) 2.499 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            U10
     C                   SUB(H)    V             U10
     C                   EVAL      MSG = '178 10 SUB(H) -2.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '178 10 SUB(H) -2.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             U10
     C                   SUB(H)    V             U10
     C                   EVAL      MSG = '179 0 SUB(H) -0.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '179 0 SUB(H) -0.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             U10
     C                   SUB(H)    V             U10
     C                   EVAL      MSG = '180 0 SUB(H) 0.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '180 0 SUB(H) 0.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            U20
     C                   SUB(H)    V             U20
     C                   EVAL      MSG = '181 10 SUB(H) 2.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '181 10 SUB(H) 2.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            U20
     C                   SUB(H)    V             U20
     C                   EVAL      MSG = '182 10 SUB(H) 2.499 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '182 10 SUB(H) 2.499 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            U20
     C                   SUB(H)    V             U20
     C                   EVAL      MSG = '183 10 SUB(H) -2.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '183 10 SUB(H) -2.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             U20
     C                   SUB(H)    V             U20
     C                   EVAL      MSG = '184 0 SUB(H) -0.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '184 0 SUB(H) -0.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             U20
     C                   SUB(H)    V             U20
     C                   EVAL      MSG = '185 0 SUB(H) 0.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '185 0 SUB(H) 0.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            B40
     C                   SUB(H)    V             B40
     C                   EVAL      MSG = '186 10 SUB(H) 2.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '186 10 SUB(H) 2.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            B40
     C                   SUB(H)    V             B40
     C                   EVAL      MSG = '187 10 SUB(H) 2.499 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '187 10 SUB(H) 2.499 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            B40
     C                   SUB(H)    V             B40
     C                   EVAL      MSG = '188 10 SUB(H) -2.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '188 10 SUB(H) -2.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             B40
     C                   SUB(H)    V             B40
     C                   EVAL      MSG = '189 0 SUB(H) -0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '189 0 SUB(H) -0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             B40
     C                   SUB(H)    V             B40
     C                   EVAL      MSG = '190 0 SUB(H) 0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '190 0 SUB(H) 0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            B40
     C                   SUB(H)    V             B40
     C                   EVAL      MSG = '191 -3 SUB(H) 0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '191 -3 SUB(H) 0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            B40
     C                   SUB(H)    V             B40
     C                   EVAL      MSG = '192 -3 SUB(H) -0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '192 -3 SUB(H) -0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     10            B90
     C                   SUB(H)    V             B90
     C                   EVAL      MSG = '193 10 SUB(H) 2.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '193 10 SUB(H) 2.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     10            B90
     C                   SUB(H)    V             B90
     C                   EVAL      MSG = '194 10 SUB(H) 2.499 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '194 10 SUB(H) 2.499 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     10            B90
     C                   SUB(H)    V             B90
     C                   EVAL      MSG = '195 10 SUB(H) -2.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '195 10 SUB(H) -2.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     0             B90
     C                   SUB(H)    V             B90
     C                   EVAL      MSG = '196 0 SUB(H) -0.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '196 0 SUB(H) -0.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             B90
     C                   SUB(H)    V             B90
     C                   EVAL      MSG = '197 0 SUB(H) 0.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '197 0 SUB(H) 0.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -3            B90
     C                   SUB(H)    V             B90
     C                   EVAL      MSG = '198 -3 SUB(H) 0.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '198 -3 SUB(H) 0.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -3            B90
     C                   SUB(H)    V             B90
     C                   EVAL      MSG = '199 -3 SUB(H) -0.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '199 -3 SUB(H) -0.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             Z50
     C     W             SUB(H)    V             Z50
     C                   EVAL      MSG = '200 1.25 SUB(H) 1.25 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '200 1.25 SUB(H) 1.25 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             Z50
     C     W             SUB(H)    V             Z50
     C                   EVAL      MSG = '201 7.5 SUB(H) 1 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '201 7.5 SUB(H) 1 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             Z50
     C     W             SUB(H)    V             Z50
     C                   EVAL      MSG = '202 1.249 SUB(H) 1.25 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '202 1.249 SUB(H) 1.25 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             Z50
     C     W             SUB(H)    V             Z50
     C                   EVAL      MSG = '203 -1.25 SUB(H) -1.25 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '203 -1.25 SUB(H) -1.25 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             Z50
     C     W             SUB(H)    V             Z50
     C                   EVAL      MSG = '204 1.25 SUB(H) -1.25 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '204 1.25 SUB(H) -1.25 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             Z50
     C     W             SUB(H)    V             Z50
     C                   EVAL      MSG = '205 10.005 SUB(H) 2.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '205 10.005 SUB(H) 2.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             P50
     C     W             SUB(H)    V             P50
     C                   EVAL      MSG = '206 1.25 SUB(H) 1.25 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '206 1.25 SUB(H) 1.25 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             P50
     C     W             SUB(H)    V             P50
     C                   EVAL      MSG = '207 7.5 SUB(H) 1 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '207 7.5 SUB(H) 1 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             P50
     C     W             SUB(H)    V             P50
     C                   EVAL      MSG = '208 1.249 SUB(H) 1.25 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '208 1.249 SUB(H) 1.25 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             P50
     C     W             SUB(H)    V             P50
     C                   EVAL      MSG = '209 -1.25 SUB(H) -1.25 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '209 -1.25 SUB(H) -1.25 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             P50
     C     W             SUB(H)    V             P50
     C                   EVAL      MSG = '210 1.25 SUB(H) -1.25 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '210 1.25 SUB(H) -1.25 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             P50
     C     W             SUB(H)    V             P50
     C                   EVAL      MSG = '211 10.005 SUB(H) 2.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '211 10.005 SUB(H) 2.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             I10
     C     W             SUB(H)    V             I10
     C                   EVAL      MSG = '212 1.25 SUB(H) 1.25 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '212 1.25 SUB(H) 1.25 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             I10
     C     W             SUB(H)    V             I10
     C                   EVAL      MSG = '213 7.5 SUB(H) 1 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '213 7.5 SUB(H) 1 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             I10
     C     W             SUB(H)    V             I10
     C                   EVAL      MSG = '214 1.249 SUB(H) 1.25 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '214 1.249 SUB(H) 1.25 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             I10
     C     W             SUB(H)    V             I10
     C                   EVAL      MSG = '215 -1.25 SUB(H) -1.25 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '215 -1.25 SUB(H) -1.25 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             I10
     C     W             SUB(H)    V             I10
     C                   EVAL      MSG = '216 1.25 SUB(H) -1.25 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '216 1.25 SUB(H) -1.25 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             I10
     C     W             SUB(H)    V             I10
     C                   EVAL      MSG = '217 10.005 SUB(H) 2.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '217 10.005 SUB(H) 2.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             U5
     C     W             SUB(H)    V             U5
     C                   EVAL      MSG = '218 1.25 SUB(H) 1.25 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '218 1.25 SUB(H) 1.25 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             U5
     C     W             SUB(H)    V             U5
     C                   EVAL      MSG = '219 7.5 SUB(H) 1 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '219 7.5 SUB(H) 1 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             U5
     C     W             SUB(H)    V             U5
     C                   EVAL      MSG = '220 1.249 SUB(H) 1.25 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '220 1.249 SUB(H) 1.25 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             U5
     C     W             SUB(H)    V             U5
     C                   EVAL      MSG = '221 -1.25 SUB(H) -1.25 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '221 -1.25 SUB(H) -1.25 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             U5
     C     W             SUB(H)    V             U5
     C                   EVAL      MSG = '222 1.25 SUB(H) -1.25 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '222 1.25 SUB(H) -1.25 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             U5
     C     W             SUB(H)    V             U5
     C                   EVAL      MSG = '223 10.005 SUB(H) 2.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '223 10.005 SUB(H) 2.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             B40
     C     W             SUB(H)    V             B40
     C                   EVAL      MSG = '224 1.25 SUB(H) 1.25 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '224 1.25 SUB(H) 1.25 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             B40
     C     W             SUB(H)    V             B40
     C                   EVAL      MSG = '225 7.5 SUB(H) 1 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '225 7.5 SUB(H) 1 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             B40
     C     W             SUB(H)    V             B40
     C                   EVAL      MSG = '226 1.249 SUB(H) 1.25 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '226 1.249 SUB(H) 1.25 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             B40
     C     W             SUB(H)    V             B40
     C                   EVAL      MSG = '227 -1.25 SUB(H) -1.25 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '227 -1.25 SUB(H) -1.25 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             B40
     C     W             SUB(H)    V             B40
     C                   EVAL      MSG = '228 1.25 SUB(H) -1.25 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '228 1.25 SUB(H) -1.25 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             B40
     C     W             SUB(H)    V             B40
     C                   EVAL      MSG = '229 10.005 SUB(H) 2.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '229 10.005 SUB(H) 2.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             P51
     C     W             SUB(H)    V             P51
     C                   EVAL      MSG = '230 1.25 SUB(H) 1.25 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '230 1.25 SUB(H) 1.25 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             P51
     C     W             SUB(H)    V             P51
     C                   EVAL      MSG = '231 7.5 SUB(H) 1 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '231 7.5 SUB(H) 1 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             P51
     C     W             SUB(H)    V             P51
     C                   EVAL      MSG = '232 1.249 SUB(H) 1.25 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '232 1.249 SUB(H) 1.25 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             P51
     C     W             SUB(H)    V             P51
     C                   EVAL      MSG = '233 -1.25 SUB(H) -1.25 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '233 -1.25 SUB(H) -1.25 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             P51
     C     W             SUB(H)    V             P51
     C                   EVAL      MSG = '234 1.25 SUB(H) -1.25 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '234 1.25 SUB(H) -1.25 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             P51
     C     W             SUB(H)    V             P51
     C                   EVAL      MSG = '235 10.005 SUB(H) 2.5 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '235 10.005 SUB(H) 2.5 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             B42
     C     W             SUB(H)    V             B42
     C                   EVAL      MSG = '236 1.25 SUB(H) 1.25 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '236 1.25 SUB(H) 1.25 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 7.5
     C                   EVAL      V = 1
     C                   Z-ADD     7             B42
     C     W             SUB(H)    V             B42
     C                   EVAL      MSG = '237 7.5 SUB(H) 1 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '237 7.5 SUB(H) 1 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.249
     C                   EVAL      V = 1.25
     C                   Z-ADD     7             B42
     C     W             SUB(H)    V             B42
     C                   EVAL      MSG = '238 1.249 SUB(H) 1.25 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '238 1.249 SUB(H) 1.25 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             B42
     C     W             SUB(H)    V             B42
     C                   EVAL      MSG = '239 -1.25 SUB(H) -1.25 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '239 -1.25 SUB(H) -1.25 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 1.25
     C                   EVAL      V = -1.25
     C                   Z-ADD     7             B42
     C     W             SUB(H)    V             B42
     C                   EVAL      MSG = '240 1.25 SUB(H) -1.25 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '240 1.25 SUB(H) -1.25 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 10.005
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             B42
     C     W             SUB(H)    V             B42
     C                   EVAL      MSG = '241 10.005 SUB(H) 2.5 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '241 10.005 SUB(H) 2.5 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      ZV = 3.255
     C                   EVAL      ZW = 1.25
     C     ZV            SUB(H)    ZW            P51
     C                   EVAL      MSG = '242 SUB(H) zoned f1 f2 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '242 SUB(H) zoned f1 f2 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C     2.25          SUB(H)    1.25          P50
     C                   EVAL      MSG = '243 SUB(H) literals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '243 SUB(H) literals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 7
     C                   EVAL      I5 = 3
     C     I10           SUB(H)    I5            P50
     C                   EVAL      MSG = '244 SUB(H) int factors ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '244 SUB(H) int factors *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   EVAL      P50 = 3
     C     V             SUB(H)    P50           P50
     C                   EVAL      MSG = '245 SUB(H) f2 is the result ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '245 SUB(H) f2 is the result *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 1.25
     C     V             SUB(H)    V             P50
     C                   EVAL      MSG = '246 SUB(H) f1 f2 same field ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '246 SUB(H) f1 f2 same field *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
