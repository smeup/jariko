      * jariko #1085: Z-ADD(H), Z-SUB(H) into every numeric type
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
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             Z50
     C                   Z-ADD(H)  V             Z50
     C                   EVAL      MSG = '001 Z-ADD(H) 2.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '001 Z-ADD(H) 2.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             Z50
     C                   Z-ADD(H)  V             Z50
     C                   EVAL      MSG = '002 Z-ADD(H) -2.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '002 Z-ADD(H) -2.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             Z50
     C                   Z-ADD(H)  V             Z50
     C                   EVAL      MSG = '003 Z-ADD(H) 2.499 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '003 Z-ADD(H) 2.499 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             Z50
     C                   Z-ADD(H)  V             Z50
     C                   EVAL      MSG = '004 Z-ADD(H) -2.499 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '004 Z-ADD(H) -2.499 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             Z50
     C                   Z-ADD(H)  V             Z50
     C                   EVAL      MSG = '005 Z-ADD(H) 0.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '005 Z-ADD(H) 0.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             Z50
     C                   Z-ADD(H)  V             Z50
     C                   EVAL      MSG = '006 Z-ADD(H) -0.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '006 Z-ADD(H) -0.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             P50
     C                   Z-ADD(H)  V             P50
     C                   EVAL      MSG = '007 Z-ADD(H) 2.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '007 Z-ADD(H) 2.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             P50
     C                   Z-ADD(H)  V             P50
     C                   EVAL      MSG = '008 Z-ADD(H) -2.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '008 Z-ADD(H) -2.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             P50
     C                   Z-ADD(H)  V             P50
     C                   EVAL      MSG = '009 Z-ADD(H) 2.499 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '009 Z-ADD(H) 2.499 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             P50
     C                   Z-ADD(H)  V             P50
     C                   EVAL      MSG = '010 Z-ADD(H) -2.499 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '010 Z-ADD(H) -2.499 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             P50
     C                   Z-ADD(H)  V             P50
     C                   EVAL      MSG = '011 Z-ADD(H) 0.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '011 Z-ADD(H) 0.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             P50
     C                   Z-ADD(H)  V             P50
     C                   EVAL      MSG = '012 Z-ADD(H) -0.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '012 Z-ADD(H) -0.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             I3
     C                   Z-ADD(H)  V             I3
     C                   EVAL      MSG = '013 Z-ADD(H) 2.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '013 Z-ADD(H) 2.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             I3
     C                   Z-ADD(H)  V             I3
     C                   EVAL      MSG = '014 Z-ADD(H) -2.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '014 Z-ADD(H) -2.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             I3
     C                   Z-ADD(H)  V             I3
     C                   EVAL      MSG = '015 Z-ADD(H) 2.499 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '015 Z-ADD(H) 2.499 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             I3
     C                   Z-ADD(H)  V             I3
     C                   EVAL      MSG = '016 Z-ADD(H) -2.499 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '016 Z-ADD(H) -2.499 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             I3
     C                   Z-ADD(H)  V             I3
     C                   EVAL      MSG = '017 Z-ADD(H) 0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '017 Z-ADD(H) 0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             I3
     C                   Z-ADD(H)  V             I3
     C                   EVAL      MSG = '018 Z-ADD(H) -0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '018 Z-ADD(H) -0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             I5
     C                   Z-ADD(H)  V             I5
     C                   EVAL      MSG = '019 Z-ADD(H) 2.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '019 Z-ADD(H) 2.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             I5
     C                   Z-ADD(H)  V             I5
     C                   EVAL      MSG = '020 Z-ADD(H) -2.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '020 Z-ADD(H) -2.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             I5
     C                   Z-ADD(H)  V             I5
     C                   EVAL      MSG = '021 Z-ADD(H) 2.499 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '021 Z-ADD(H) 2.499 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             I5
     C                   Z-ADD(H)  V             I5
     C                   EVAL      MSG = '022 Z-ADD(H) -2.499 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '022 Z-ADD(H) -2.499 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             I5
     C                   Z-ADD(H)  V             I5
     C                   EVAL      MSG = '023 Z-ADD(H) 0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '023 Z-ADD(H) 0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             I5
     C                   Z-ADD(H)  V             I5
     C                   EVAL      MSG = '024 Z-ADD(H) -0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '024 Z-ADD(H) -0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             I10
     C                   Z-ADD(H)  V             I10
     C                   EVAL      MSG = '025 Z-ADD(H) 2.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '025 Z-ADD(H) 2.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             I10
     C                   Z-ADD(H)  V             I10
     C                   EVAL      MSG = '026 Z-ADD(H) -2.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '026 Z-ADD(H) -2.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             I10
     C                   Z-ADD(H)  V             I10
     C                   EVAL      MSG = '027 Z-ADD(H) 2.499 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '027 Z-ADD(H) 2.499 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             I10
     C                   Z-ADD(H)  V             I10
     C                   EVAL      MSG = '028 Z-ADD(H) -2.499 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '028 Z-ADD(H) -2.499 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             I10
     C                   Z-ADD(H)  V             I10
     C                   EVAL      MSG = '029 Z-ADD(H) 0.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '029 Z-ADD(H) 0.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             I10
     C                   Z-ADD(H)  V             I10
     C                   EVAL      MSG = '030 Z-ADD(H) -0.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '030 Z-ADD(H) -0.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             I20
     C                   Z-ADD(H)  V             I20
     C                   EVAL      MSG = '031 Z-ADD(H) 2.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '031 Z-ADD(H) 2.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             I20
     C                   Z-ADD(H)  V             I20
     C                   EVAL      MSG = '032 Z-ADD(H) -2.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '032 Z-ADD(H) -2.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             I20
     C                   Z-ADD(H)  V             I20
     C                   EVAL      MSG = '033 Z-ADD(H) 2.499 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '033 Z-ADD(H) 2.499 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             I20
     C                   Z-ADD(H)  V             I20
     C                   EVAL      MSG = '034 Z-ADD(H) -2.499 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '034 Z-ADD(H) -2.499 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             I20
     C                   Z-ADD(H)  V             I20
     C                   EVAL      MSG = '035 Z-ADD(H) 0.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '035 Z-ADD(H) 0.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             I20
     C                   Z-ADD(H)  V             I20
     C                   EVAL      MSG = '036 Z-ADD(H) -0.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '036 Z-ADD(H) -0.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             U3
     C                   Z-ADD(H)  V             U3
     C                   EVAL      MSG = '037 Z-ADD(H) 2.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '037 Z-ADD(H) 2.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             U3
     C                   Z-ADD(H)  V             U3
     C                   EVAL      MSG = '038 Z-ADD(H) -2.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '038 Z-ADD(H) -2.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             U3
     C                   Z-ADD(H)  V             U3
     C                   EVAL      MSG = '039 Z-ADD(H) 2.499 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '039 Z-ADD(H) 2.499 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             U3
     C                   Z-ADD(H)  V             U3
     C                   EVAL      MSG = '040 Z-ADD(H) -2.499 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '040 Z-ADD(H) -2.499 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             U3
     C                   Z-ADD(H)  V             U3
     C                   EVAL      MSG = '041 Z-ADD(H) 0.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '041 Z-ADD(H) 0.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             U3
     C                   Z-ADD(H)  V             U3
     C                   EVAL      MSG = '042 Z-ADD(H) -0.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '042 Z-ADD(H) -0.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             U5
     C                   Z-ADD(H)  V             U5
     C                   EVAL      MSG = '043 Z-ADD(H) 2.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '043 Z-ADD(H) 2.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             U5
     C                   Z-ADD(H)  V             U5
     C                   EVAL      MSG = '044 Z-ADD(H) -2.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '044 Z-ADD(H) -2.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             U5
     C                   Z-ADD(H)  V             U5
     C                   EVAL      MSG = '045 Z-ADD(H) 2.499 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '045 Z-ADD(H) 2.499 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             U5
     C                   Z-ADD(H)  V             U5
     C                   EVAL      MSG = '046 Z-ADD(H) -2.499 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '046 Z-ADD(H) -2.499 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             U5
     C                   Z-ADD(H)  V             U5
     C                   EVAL      MSG = '047 Z-ADD(H) 0.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '047 Z-ADD(H) 0.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             U5
     C                   Z-ADD(H)  V             U5
     C                   EVAL      MSG = '048 Z-ADD(H) -0.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '048 Z-ADD(H) -0.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             U10
     C                   Z-ADD(H)  V             U10
     C                   EVAL      MSG = '049 Z-ADD(H) 2.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '049 Z-ADD(H) 2.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             U10
     C                   Z-ADD(H)  V             U10
     C                   EVAL      MSG = '050 Z-ADD(H) -2.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '050 Z-ADD(H) -2.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             U10
     C                   Z-ADD(H)  V             U10
     C                   EVAL      MSG = '051 Z-ADD(H) 2.499 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '051 Z-ADD(H) 2.499 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             U10
     C                   Z-ADD(H)  V             U10
     C                   EVAL      MSG = '052 Z-ADD(H) -2.499 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '052 Z-ADD(H) -2.499 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             U10
     C                   Z-ADD(H)  V             U10
     C                   EVAL      MSG = '053 Z-ADD(H) 0.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '053 Z-ADD(H) 0.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             U10
     C                   Z-ADD(H)  V             U10
     C                   EVAL      MSG = '054 Z-ADD(H) -0.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '054 Z-ADD(H) -0.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             U20
     C                   Z-ADD(H)  V             U20
     C                   EVAL      MSG = '055 Z-ADD(H) 2.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '055 Z-ADD(H) 2.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             U20
     C                   Z-ADD(H)  V             U20
     C                   EVAL      MSG = '056 Z-ADD(H) -2.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '056 Z-ADD(H) -2.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             U20
     C                   Z-ADD(H)  V             U20
     C                   EVAL      MSG = '057 Z-ADD(H) 2.499 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '057 Z-ADD(H) 2.499 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             U20
     C                   Z-ADD(H)  V             U20
     C                   EVAL      MSG = '058 Z-ADD(H) -2.499 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '058 Z-ADD(H) -2.499 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             U20
     C                   Z-ADD(H)  V             U20
     C                   EVAL      MSG = '059 Z-ADD(H) 0.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '059 Z-ADD(H) 0.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             U20
     C                   Z-ADD(H)  V             U20
     C                   EVAL      MSG = '060 Z-ADD(H) -0.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '060 Z-ADD(H) -0.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             B40
     C                   Z-ADD(H)  V             B40
     C                   EVAL      MSG = '061 Z-ADD(H) 2.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '061 Z-ADD(H) 2.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             B40
     C                   Z-ADD(H)  V             B40
     C                   EVAL      MSG = '062 Z-ADD(H) -2.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '062 Z-ADD(H) -2.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             B40
     C                   Z-ADD(H)  V             B40
     C                   EVAL      MSG = '063 Z-ADD(H) 2.499 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '063 Z-ADD(H) 2.499 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             B40
     C                   Z-ADD(H)  V             B40
     C                   EVAL      MSG = '064 Z-ADD(H) -2.499 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '064 Z-ADD(H) -2.499 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             B40
     C                   Z-ADD(H)  V             B40
     C                   EVAL      MSG = '065 Z-ADD(H) 0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '065 Z-ADD(H) 0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             B40
     C                   Z-ADD(H)  V             B40
     C                   EVAL      MSG = '066 Z-ADD(H) -0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '066 Z-ADD(H) -0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             B90
     C                   Z-ADD(H)  V             B90
     C                   EVAL      MSG = '067 Z-ADD(H) 2.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '067 Z-ADD(H) 2.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             B90
     C                   Z-ADD(H)  V             B90
     C                   EVAL      MSG = '068 Z-ADD(H) -2.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '068 Z-ADD(H) -2.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             B90
     C                   Z-ADD(H)  V             B90
     C                   EVAL      MSG = '069 Z-ADD(H) 2.499 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '069 Z-ADD(H) 2.499 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             B90
     C                   Z-ADD(H)  V             B90
     C                   EVAL      MSG = '070 Z-ADD(H) -2.499 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '070 Z-ADD(H) -2.499 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             B90
     C                   Z-ADD(H)  V             B90
     C                   EVAL      MSG = '071 Z-ADD(H) 0.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '071 Z-ADD(H) 0.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             B90
     C                   Z-ADD(H)  V             B90
     C                   EVAL      MSG = '072 Z-ADD(H) -0.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '072 Z-ADD(H) -0.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.25
     C                   Z-ADD     7             P51
     C                   Z-ADD(H)  V             P51
     C                   EVAL      MSG = '073 Z-ADD(H) 2.25 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '073 Z-ADD(H) 2.25 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.25
     C                   Z-ADD     7             P51
     C                   Z-ADD(H)  V             P51
     C                   EVAL      MSG = '074 Z-ADD(H) -2.25 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '074 Z-ADD(H) -2.25 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.249
     C                   Z-ADD     7             P51
     C                   Z-ADD(H)  V             P51
     C                   EVAL      MSG = '075 Z-ADD(H) 2.249 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '075 Z-ADD(H) 2.249 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.05
     C                   Z-ADD     7             P51
     C                   Z-ADD(H)  V             P51
     C                   EVAL      MSG = '076 Z-ADD(H) -0.05 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '076 Z-ADD(H) -0.05 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.049
     C                   Z-ADD     7             P51
     C                   Z-ADD(H)  V             P51
     C                   EVAL      MSG = '077 Z-ADD(H) -0.049 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '077 Z-ADD(H) -0.049 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.125
     C                   Z-ADD     7             B42
     C                   Z-ADD(H)  V             B42
     C                   EVAL      MSG = '078 Z-ADD(H) 2.125 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '078 Z-ADD(H) 2.125 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.125
     C                   Z-ADD     7             B42
     C                   Z-ADD(H)  V             B42
     C                   EVAL      MSG = '079 Z-ADD(H) -2.125 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '079 Z-ADD(H) -2.125 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.124
     C                   Z-ADD     7             B42
     C                   Z-ADD(H)  V             B42
     C                   EVAL      MSG = '080 Z-ADD(H) 2.124 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '080 Z-ADD(H) 2.124 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.005
     C                   Z-ADD     7             B42
     C                   Z-ADD(H)  V             B42
     C                   EVAL      MSG = '081 Z-ADD(H) -0.005 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '081 Z-ADD(H) -0.005 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.004
     C                   Z-ADD     7             B42
     C                   Z-ADD(H)  V             B42
     C                   EVAL      MSG = '082 Z-ADD(H) -0.004 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '082 Z-ADD(H) -0.004 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             Z50
     C                   Z-SUB(H)  V             Z50
     C                   EVAL      MSG = '083 Z-SUB(H) 2.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '083 Z-SUB(H) 2.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             Z50
     C                   Z-SUB(H)  V             Z50
     C                   EVAL      MSG = '084 Z-SUB(H) -2.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '084 Z-SUB(H) -2.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             Z50
     C                   Z-SUB(H)  V             Z50
     C                   EVAL      MSG = '085 Z-SUB(H) 2.499 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '085 Z-SUB(H) 2.499 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             Z50
     C                   Z-SUB(H)  V             Z50
     C                   EVAL      MSG = '086 Z-SUB(H) -2.499 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '086 Z-SUB(H) -2.499 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             Z50
     C                   Z-SUB(H)  V             Z50
     C                   EVAL      MSG = '087 Z-SUB(H) 0.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '087 Z-SUB(H) 0.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             Z50
     C                   Z-SUB(H)  V             Z50
     C                   EVAL      MSG = '088 Z-SUB(H) -0.5 Z50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '088 Z-SUB(H) -0.5 Z50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             P50
     C                   Z-SUB(H)  V             P50
     C                   EVAL      MSG = '089 Z-SUB(H) 2.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '089 Z-SUB(H) 2.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             P50
     C                   Z-SUB(H)  V             P50
     C                   EVAL      MSG = '090 Z-SUB(H) -2.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '090 Z-SUB(H) -2.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             P50
     C                   Z-SUB(H)  V             P50
     C                   EVAL      MSG = '091 Z-SUB(H) 2.499 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '091 Z-SUB(H) 2.499 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             P50
     C                   Z-SUB(H)  V             P50
     C                   EVAL      MSG = '092 Z-SUB(H) -2.499 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '092 Z-SUB(H) -2.499 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             P50
     C                   Z-SUB(H)  V             P50
     C                   EVAL      MSG = '093 Z-SUB(H) 0.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '093 Z-SUB(H) 0.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             P50
     C                   Z-SUB(H)  V             P50
     C                   EVAL      MSG = '094 Z-SUB(H) -0.5 P50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '094 Z-SUB(H) -0.5 P50 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             I3
     C                   Z-SUB(H)  V             I3
     C                   EVAL      MSG = '095 Z-SUB(H) 2.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '095 Z-SUB(H) 2.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             I3
     C                   Z-SUB(H)  V             I3
     C                   EVAL      MSG = '096 Z-SUB(H) -2.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '096 Z-SUB(H) -2.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             I3
     C                   Z-SUB(H)  V             I3
     C                   EVAL      MSG = '097 Z-SUB(H) 2.499 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '097 Z-SUB(H) 2.499 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             I3
     C                   Z-SUB(H)  V             I3
     C                   EVAL      MSG = '098 Z-SUB(H) -2.499 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '098 Z-SUB(H) -2.499 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             I3
     C                   Z-SUB(H)  V             I3
     C                   EVAL      MSG = '099 Z-SUB(H) 0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '099 Z-SUB(H) 0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             I3
     C                   Z-SUB(H)  V             I3
     C                   EVAL      MSG = '100 Z-SUB(H) -0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '100 Z-SUB(H) -0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             I5
     C                   Z-SUB(H)  V             I5
     C                   EVAL      MSG = '101 Z-SUB(H) 2.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '101 Z-SUB(H) 2.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             I5
     C                   Z-SUB(H)  V             I5
     C                   EVAL      MSG = '102 Z-SUB(H) -2.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '102 Z-SUB(H) -2.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             I5
     C                   Z-SUB(H)  V             I5
     C                   EVAL      MSG = '103 Z-SUB(H) 2.499 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '103 Z-SUB(H) 2.499 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             I5
     C                   Z-SUB(H)  V             I5
     C                   EVAL      MSG = '104 Z-SUB(H) -2.499 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '104 Z-SUB(H) -2.499 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             I5
     C                   Z-SUB(H)  V             I5
     C                   EVAL      MSG = '105 Z-SUB(H) 0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '105 Z-SUB(H) 0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             I5
     C                   Z-SUB(H)  V             I5
     C                   EVAL      MSG = '106 Z-SUB(H) -0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '106 Z-SUB(H) -0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             I10
     C                   Z-SUB(H)  V             I10
     C                   EVAL      MSG = '107 Z-SUB(H) 2.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '107 Z-SUB(H) 2.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             I10
     C                   Z-SUB(H)  V             I10
     C                   EVAL      MSG = '108 Z-SUB(H) -2.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '108 Z-SUB(H) -2.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             I10
     C                   Z-SUB(H)  V             I10
     C                   EVAL      MSG = '109 Z-SUB(H) 2.499 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '109 Z-SUB(H) 2.499 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             I10
     C                   Z-SUB(H)  V             I10
     C                   EVAL      MSG = '110 Z-SUB(H) -2.499 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '110 Z-SUB(H) -2.499 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             I10
     C                   Z-SUB(H)  V             I10
     C                   EVAL      MSG = '111 Z-SUB(H) 0.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '111 Z-SUB(H) 0.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             I10
     C                   Z-SUB(H)  V             I10
     C                   EVAL      MSG = '112 Z-SUB(H) -0.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '112 Z-SUB(H) -0.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             I20
     C                   Z-SUB(H)  V             I20
     C                   EVAL      MSG = '113 Z-SUB(H) 2.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '113 Z-SUB(H) 2.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             I20
     C                   Z-SUB(H)  V             I20
     C                   EVAL      MSG = '114 Z-SUB(H) -2.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '114 Z-SUB(H) -2.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             I20
     C                   Z-SUB(H)  V             I20
     C                   EVAL      MSG = '115 Z-SUB(H) 2.499 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '115 Z-SUB(H) 2.499 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             I20
     C                   Z-SUB(H)  V             I20
     C                   EVAL      MSG = '116 Z-SUB(H) -2.499 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '116 Z-SUB(H) -2.499 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             I20
     C                   Z-SUB(H)  V             I20
     C                   EVAL      MSG = '117 Z-SUB(H) 0.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '117 Z-SUB(H) 0.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             I20
     C                   Z-SUB(H)  V             I20
     C                   EVAL      MSG = '118 Z-SUB(H) -0.5 I20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '118 Z-SUB(H) -0.5 I20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             U3
     C                   Z-SUB(H)  V             U3
     C                   EVAL      MSG = '119 Z-SUB(H) 2.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '119 Z-SUB(H) 2.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             U3
     C                   Z-SUB(H)  V             U3
     C                   EVAL      MSG = '120 Z-SUB(H) -2.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '120 Z-SUB(H) -2.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             U3
     C                   Z-SUB(H)  V             U3
     C                   EVAL      MSG = '121 Z-SUB(H) 2.499 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '121 Z-SUB(H) 2.499 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             U3
     C                   Z-SUB(H)  V             U3
     C                   EVAL      MSG = '122 Z-SUB(H) -2.499 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '122 Z-SUB(H) -2.499 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             U3
     C                   Z-SUB(H)  V             U3
     C                   EVAL      MSG = '123 Z-SUB(H) 0.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '123 Z-SUB(H) 0.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             U3
     C                   Z-SUB(H)  V             U3
     C                   EVAL      MSG = '124 Z-SUB(H) -0.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '124 Z-SUB(H) -0.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             U5
     C                   Z-SUB(H)  V             U5
     C                   EVAL      MSG = '125 Z-SUB(H) 2.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '125 Z-SUB(H) 2.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             U5
     C                   Z-SUB(H)  V             U5
     C                   EVAL      MSG = '126 Z-SUB(H) -2.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '126 Z-SUB(H) -2.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             U5
     C                   Z-SUB(H)  V             U5
     C                   EVAL      MSG = '127 Z-SUB(H) 2.499 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '127 Z-SUB(H) 2.499 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             U5
     C                   Z-SUB(H)  V             U5
     C                   EVAL      MSG = '128 Z-SUB(H) -2.499 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '128 Z-SUB(H) -2.499 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             U5
     C                   Z-SUB(H)  V             U5
     C                   EVAL      MSG = '129 Z-SUB(H) 0.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '129 Z-SUB(H) 0.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             U5
     C                   Z-SUB(H)  V             U5
     C                   EVAL      MSG = '130 Z-SUB(H) -0.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '130 Z-SUB(H) -0.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             U10
     C                   Z-SUB(H)  V             U10
     C                   EVAL      MSG = '131 Z-SUB(H) 2.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '131 Z-SUB(H) 2.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             U10
     C                   Z-SUB(H)  V             U10
     C                   EVAL      MSG = '132 Z-SUB(H) -2.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '132 Z-SUB(H) -2.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             U10
     C                   Z-SUB(H)  V             U10
     C                   EVAL      MSG = '133 Z-SUB(H) 2.499 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '133 Z-SUB(H) 2.499 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             U10
     C                   Z-SUB(H)  V             U10
     C                   EVAL      MSG = '134 Z-SUB(H) -2.499 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '134 Z-SUB(H) -2.499 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             U10
     C                   Z-SUB(H)  V             U10
     C                   EVAL      MSG = '135 Z-SUB(H) 0.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '135 Z-SUB(H) 0.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             U10
     C                   Z-SUB(H)  V             U10
     C                   EVAL      MSG = '136 Z-SUB(H) -0.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '136 Z-SUB(H) -0.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             U20
     C                   Z-SUB(H)  V             U20
     C                   EVAL      MSG = '137 Z-SUB(H) 2.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '137 Z-SUB(H) 2.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             U20
     C                   Z-SUB(H)  V             U20
     C                   EVAL      MSG = '138 Z-SUB(H) -2.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '138 Z-SUB(H) -2.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             U20
     C                   Z-SUB(H)  V             U20
     C                   EVAL      MSG = '139 Z-SUB(H) 2.499 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '139 Z-SUB(H) 2.499 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             U20
     C                   Z-SUB(H)  V             U20
     C                   EVAL      MSG = '140 Z-SUB(H) -2.499 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '140 Z-SUB(H) -2.499 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             U20
     C                   Z-SUB(H)  V             U20
     C                   EVAL      MSG = '141 Z-SUB(H) 0.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '141 Z-SUB(H) 0.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             U20
     C                   Z-SUB(H)  V             U20
     C                   EVAL      MSG = '142 Z-SUB(H) -0.5 U20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '142 Z-SUB(H) -0.5 U20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             B40
     C                   Z-SUB(H)  V             B40
     C                   EVAL      MSG = '143 Z-SUB(H) 2.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '143 Z-SUB(H) 2.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             B40
     C                   Z-SUB(H)  V             B40
     C                   EVAL      MSG = '144 Z-SUB(H) -2.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '144 Z-SUB(H) -2.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             B40
     C                   Z-SUB(H)  V             B40
     C                   EVAL      MSG = '145 Z-SUB(H) 2.499 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '145 Z-SUB(H) 2.499 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             B40
     C                   Z-SUB(H)  V             B40
     C                   EVAL      MSG = '146 Z-SUB(H) -2.499 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '146 Z-SUB(H) -2.499 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             B40
     C                   Z-SUB(H)  V             B40
     C                   EVAL      MSG = '147 Z-SUB(H) 0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '147 Z-SUB(H) 0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             B40
     C                   Z-SUB(H)  V             B40
     C                   EVAL      MSG = '148 Z-SUB(H) -0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '148 Z-SUB(H) -0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C                   Z-ADD     7             B90
     C                   Z-SUB(H)  V             B90
     C                   EVAL      MSG = '149 Z-SUB(H) 2.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '149 Z-SUB(H) 2.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.5
     C                   Z-ADD     7             B90
     C                   Z-SUB(H)  V             B90
     C                   EVAL      MSG = '150 Z-SUB(H) -2.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '150 Z-SUB(H) -2.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.499
     C                   Z-ADD     7             B90
     C                   Z-SUB(H)  V             B90
     C                   EVAL      MSG = '151 Z-SUB(H) 2.499 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '151 Z-SUB(H) 2.499 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.499
     C                   Z-ADD     7             B90
     C                   Z-SUB(H)  V             B90
     C                   EVAL      MSG = '152 Z-SUB(H) -2.499 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '152 Z-SUB(H) -2.499 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             B90
     C                   Z-SUB(H)  V             B90
     C                   EVAL      MSG = '153 Z-SUB(H) 0.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '153 Z-SUB(H) 0.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             B90
     C                   Z-SUB(H)  V             B90
     C                   EVAL      MSG = '154 Z-SUB(H) -0.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '154 Z-SUB(H) -0.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.25
     C                   Z-ADD     7             P51
     C                   Z-SUB(H)  V             P51
     C                   EVAL      MSG = '155 Z-SUB(H) 2.25 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '155 Z-SUB(H) 2.25 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.25
     C                   Z-ADD     7             P51
     C                   Z-SUB(H)  V             P51
     C                   EVAL      MSG = '156 Z-SUB(H) -2.25 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '156 Z-SUB(H) -2.25 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.249
     C                   Z-ADD     7             P51
     C                   Z-SUB(H)  V             P51
     C                   EVAL      MSG = '157 Z-SUB(H) 2.249 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '157 Z-SUB(H) 2.249 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.05
     C                   Z-ADD     7             P51
     C                   Z-SUB(H)  V             P51
     C                   EVAL      MSG = '158 Z-SUB(H) -0.05 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '158 Z-SUB(H) -0.05 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.049
     C                   Z-ADD     7             P51
     C                   Z-SUB(H)  V             P51
     C                   EVAL      MSG = '159 Z-SUB(H) -0.049 P51 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P51)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '159 Z-SUB(H) -0.049 P51 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.125
     C                   Z-ADD     7             B42
     C                   Z-SUB(H)  V             B42
     C                   EVAL      MSG = '160 Z-SUB(H) 2.125 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '160 Z-SUB(H) 2.125 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.125
     C                   Z-ADD     7             B42
     C                   Z-SUB(H)  V             B42
     C                   EVAL      MSG = '161 Z-SUB(H) -2.125 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '161 Z-SUB(H) -2.125 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.124
     C                   Z-ADD     7             B42
     C                   Z-SUB(H)  V             B42
     C                   EVAL      MSG = '162 Z-SUB(H) 2.124 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '162 Z-SUB(H) 2.124 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.005
     C                   Z-ADD     7             B42
     C                   Z-SUB(H)  V             B42
     C                   EVAL      MSG = '163 Z-SUB(H) -0.005 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '163 Z-SUB(H) -0.005 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.004
     C                   Z-ADD     7             B42
     C                   Z-SUB(H)  V             B42
     C                   EVAL      MSG = '164 Z-SUB(H) -0.004 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '164 Z-SUB(H) -0.004 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
