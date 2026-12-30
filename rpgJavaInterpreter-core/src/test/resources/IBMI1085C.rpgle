      * jariko #1085: (H) decimals, overflow, literals, indicators
     D MSG             S             52
     D Z20             S              2S 0
     D P20             S              2P 0
     D P30             S              3P 0
     D P32             S              3P 2
     D Z32             S              3S 2
     D B20             S              2B 0
     D B40             S              4B 0
     D B42             S              4B 2
     D B90             S              9B 0
     D P50             S              5P 0
     D P72             S              7P 2
     D P94             S              9P 4
     D P93             S              9P 3
     D I3              S              3I 0
     D I5              S              5I 0
     D U3              S              3U 0
     D U5              S              5U 0
     D I10             S             10I 0
     D U10             S             10U 0
     D V               S             15P 3
     D W               S             15P 3
     D BV              S             30P 9
     D BW              S             30P 9
     D BR0             S             30P 0
     D BR2             S             30P 2
     D BR6             S             21P 6
     D BZ              S             20S 0
     D S20             S             20P10
     D K25             C                   2.5
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   Z-ADD     7             Z20
     C                   Z-ADD(H)  V             Z20
     C                   EVAL      MSG = '001 Z-ADD(H) 99.5 Z20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '001 Z-ADD(H) 99.5 Z20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   Z-ADD     7             P20
     C                   Z-ADD(H)  V             P20
     C                   EVAL      MSG = '002 Z-ADD(H) 99.5 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '002 Z-ADD(H) 99.5 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -99.5
     C                   Z-ADD     7             P20
     C                   Z-ADD(H)  V             P20
     C                   EVAL      MSG = '003 Z-ADD(H) -99.5 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '003 Z-ADD(H) -99.5 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.499
     C                   Z-ADD     7             P20
     C                   Z-ADD(H)  V             P20
     C                   EVAL      MSG = '004 Z-ADD(H) 99.499 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '004 Z-ADD(H) 99.499 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 199.5
     C                   Z-ADD     7             P20
     C                   Z-ADD(H)  V             P20
     C                   EVAL      MSG = '005 Z-ADD(H) 199.5 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '005 Z-ADD(H) 199.5 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 100.5
     C                   Z-ADD     7             P20
     C                   Z-ADD(H)  V             P20
     C                   EVAL      MSG = '006 Z-ADD(H) 100.5 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '006 Z-ADD(H) 100.5 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 9.995
     C                   Z-ADD     7             P32
     C                   Z-ADD(H)  V             P32
     C                   EVAL      MSG = '007 Z-ADD(H) 9.995 P32 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P32)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '007 Z-ADD(H) 9.995 P32 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -9.995
     C                   Z-ADD     7             Z32
     C                   Z-ADD(H)  V             Z32
     C                   EVAL      MSG = '008 Z-ADD(H) -9.995 Z32 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z32)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '008 Z-ADD(H) -9.995 Z32 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 9.994
     C                   Z-ADD     7             P32
     C                   Z-ADD(H)  V             P32
     C                   EVAL      MSG = '009 Z-ADD(H) 9.994 P32 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P32)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '009 Z-ADD(H) 9.994 P32 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 12.995
     C                   Z-ADD     7             P32
     C                   Z-ADD(H)  V             P32
     C                   EVAL      MSG = '010 Z-ADD(H) 12.995 P32 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P32)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '010 Z-ADD(H) 12.995 P32 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   Z-ADD     7             B20
     C                   Z-ADD(H)  V             B20
     C                   EVAL      MSG = '011 Z-ADD(H) 99.5 B20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '011 Z-ADD(H) 99.5 B20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 9999.5
     C                   Z-ADD     7             B40
     C                   Z-ADD(H)  V             B40
     C                   EVAL      MSG = '012 Z-ADD(H) 9999.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '012 Z-ADD(H) 9999.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -9999.5
     C                   Z-ADD     7             B40
     C                   Z-ADD(H)  V             B40
     C                   EVAL      MSG = '013 Z-ADD(H) -9999.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '013 Z-ADD(H) -9999.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.995
     C                   Z-ADD     7             B42
     C                   Z-ADD(H)  V             B42
     C                   EVAL      MSG = '014 Z-ADD(H) 99.995 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '014 Z-ADD(H) 99.995 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 999999999.5
     C                   Z-ADD     7             B90
     C                   Z-ADD(H)  V             B90
     C                   EVAL      MSG = '015 Z-ADD(H) 999999999.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '015 Z-ADD(H) 999999999.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 127.5
     C                   Z-ADD     7             I3
     C                   Z-ADD(H)  V             I3
     C                   EVAL      MSG = '016 Z-ADD(H) 127.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '016 Z-ADD(H) 127.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 127.499
     C                   Z-ADD     7             I3
     C                   Z-ADD(H)  V             I3
     C                   EVAL      MSG = '017 Z-ADD(H) 127.499 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '017 Z-ADD(H) 127.499 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -128.5
     C                   Z-ADD     7             I3
     C                   Z-ADD(H)  V             I3
     C                   EVAL      MSG = '018 Z-ADD(H) -128.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '018 Z-ADD(H) -128.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -128.499
     C                   Z-ADD     7             I3
     C                   Z-ADD(H)  V             I3
     C                   EVAL      MSG = '019 Z-ADD(H) -128.499 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '019 Z-ADD(H) -128.499 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 32767.5
     C                   Z-ADD     7             I5
     C                   Z-ADD(H)  V             I5
     C                   EVAL      MSG = '020 Z-ADD(H) 32767.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '020 Z-ADD(H) 32767.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 32767.4
     C                   Z-ADD     7             I5
     C                   Z-ADD(H)  V             I5
     C                   EVAL      MSG = '021 Z-ADD(H) 32767.4 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '021 Z-ADD(H) 32767.4 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 255.5
     C                   Z-ADD     7             U3
     C                   Z-ADD(H)  V             U3
     C                   EVAL      MSG = '022 Z-ADD(H) 255.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '022 Z-ADD(H) 255.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 255.4
     C                   Z-ADD     7             U3
     C                   Z-ADD(H)  V             U3
     C                   EVAL      MSG = '023 Z-ADD(H) 255.4 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '023 Z-ADD(H) 255.4 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.4
     C                   Z-ADD     7             U5
     C                   Z-ADD(H)  V             U5
     C                   EVAL      MSG = '024 Z-ADD(H) -0.4 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '024 Z-ADD(H) -0.4 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 65535.5
     C                   Z-ADD     7             U5
     C                   Z-ADD(H)  V             U5
     C                   EVAL      MSG = '025 Z-ADD(H) 65535.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '025 Z-ADD(H) 65535.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2147483647.5
     C                   Z-ADD     7             I10
     C                   Z-ADD(H)  V             I10
     C                   EVAL      MSG = '026 Z-ADD(H) 2147483647.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '026 Z-ADD(H) 2147483647.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 4294967295.5
     C                   Z-ADD     7             U10
     C                   Z-ADD(H)  V             U10
     C                   EVAL      MSG = '027 Z-ADD(H) 4294967295.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '027 Z-ADD(H) 4294967295.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   Z-ADD     7             Z20
     C                   Z-SUB(H)  V             Z20
     C                   EVAL      MSG = '028 Z-SUB(H) 99.5 Z20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '028 Z-SUB(H) 99.5 Z20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   Z-ADD     7             P20
     C                   Z-SUB(H)  V             P20
     C                   EVAL      MSG = '029 Z-SUB(H) 99.5 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '029 Z-SUB(H) 99.5 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -99.5
     C                   Z-ADD     7             P20
     C                   Z-SUB(H)  V             P20
     C                   EVAL      MSG = '030 Z-SUB(H) -99.5 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '030 Z-SUB(H) -99.5 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.499
     C                   Z-ADD     7             P20
     C                   Z-SUB(H)  V             P20
     C                   EVAL      MSG = '031 Z-SUB(H) 99.499 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '031 Z-SUB(H) 99.499 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 199.5
     C                   Z-ADD     7             P20
     C                   Z-SUB(H)  V             P20
     C                   EVAL      MSG = '032 Z-SUB(H) 199.5 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '032 Z-SUB(H) 199.5 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 100.5
     C                   Z-ADD     7             P20
     C                   Z-SUB(H)  V             P20
     C                   EVAL      MSG = '033 Z-SUB(H) 100.5 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '033 Z-SUB(H) 100.5 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 9.995
     C                   Z-ADD     7             P32
     C                   Z-SUB(H)  V             P32
     C                   EVAL      MSG = '034 Z-SUB(H) 9.995 P32 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P32)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '034 Z-SUB(H) 9.995 P32 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -9.995
     C                   Z-ADD     7             Z32
     C                   Z-SUB(H)  V             Z32
     C                   EVAL      MSG = '035 Z-SUB(H) -9.995 Z32 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z32)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '035 Z-SUB(H) -9.995 Z32 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 9.994
     C                   Z-ADD     7             P32
     C                   Z-SUB(H)  V             P32
     C                   EVAL      MSG = '036 Z-SUB(H) 9.994 P32 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P32)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '036 Z-SUB(H) 9.994 P32 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 12.995
     C                   Z-ADD     7             P32
     C                   Z-SUB(H)  V             P32
     C                   EVAL      MSG = '037 Z-SUB(H) 12.995 P32 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P32)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '037 Z-SUB(H) 12.995 P32 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   Z-ADD     7             B20
     C                   Z-SUB(H)  V             B20
     C                   EVAL      MSG = '038 Z-SUB(H) 99.5 B20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '038 Z-SUB(H) 99.5 B20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 9999.5
     C                   Z-ADD     7             B40
     C                   Z-SUB(H)  V             B40
     C                   EVAL      MSG = '039 Z-SUB(H) 9999.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '039 Z-SUB(H) 9999.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -9999.5
     C                   Z-ADD     7             B40
     C                   Z-SUB(H)  V             B40
     C                   EVAL      MSG = '040 Z-SUB(H) -9999.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '040 Z-SUB(H) -9999.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.995
     C                   Z-ADD     7             B42
     C                   Z-SUB(H)  V             B42
     C                   EVAL      MSG = '041 Z-SUB(H) 99.995 B42 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B42)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '041 Z-SUB(H) 99.995 B42 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 999999999.5
     C                   Z-ADD     7             B90
     C                   Z-SUB(H)  V             B90
     C                   EVAL      MSG = '042 Z-SUB(H) 999999999.5 B90 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B90)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '042 Z-SUB(H) 999999999.5 B90 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 127.5
     C                   Z-ADD     7             I3
     C                   Z-SUB(H)  V             I3
     C                   EVAL      MSG = '043 Z-SUB(H) 127.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '043 Z-SUB(H) 127.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 127.499
     C                   Z-ADD     7             I3
     C                   Z-SUB(H)  V             I3
     C                   EVAL      MSG = '044 Z-SUB(H) 127.499 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '044 Z-SUB(H) 127.499 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -128.5
     C                   Z-ADD     7             I3
     C                   Z-SUB(H)  V             I3
     C                   EVAL      MSG = '045 Z-SUB(H) -128.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '045 Z-SUB(H) -128.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -128.499
     C                   Z-ADD     7             I3
     C                   Z-SUB(H)  V             I3
     C                   EVAL      MSG = '046 Z-SUB(H) -128.499 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '046 Z-SUB(H) -128.499 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 32767.5
     C                   Z-ADD     7             I5
     C                   Z-SUB(H)  V             I5
     C                   EVAL      MSG = '047 Z-SUB(H) 32767.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '047 Z-SUB(H) 32767.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 32767.4
     C                   Z-ADD     7             I5
     C                   Z-SUB(H)  V             I5
     C                   EVAL      MSG = '048 Z-SUB(H) 32767.4 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '048 Z-SUB(H) 32767.4 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 255.5
     C                   Z-ADD     7             U3
     C                   Z-SUB(H)  V             U3
     C                   EVAL      MSG = '049 Z-SUB(H) 255.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '049 Z-SUB(H) 255.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 255.4
     C                   Z-ADD     7             U3
     C                   Z-SUB(H)  V             U3
     C                   EVAL      MSG = '050 Z-SUB(H) 255.4 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '050 Z-SUB(H) 255.4 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.4
     C                   Z-ADD     7             U5
     C                   Z-SUB(H)  V             U5
     C                   EVAL      MSG = '051 Z-SUB(H) -0.4 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '051 Z-SUB(H) -0.4 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 65535.5
     C                   Z-ADD     7             U5
     C                   Z-SUB(H)  V             U5
     C                   EVAL      MSG = '052 Z-SUB(H) 65535.5 U5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '052 Z-SUB(H) 65535.5 U5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2147483647.5
     C                   Z-ADD     7             I10
     C                   Z-SUB(H)  V             I10
     C                   EVAL      MSG = '053 Z-SUB(H) 2147483647.5 I10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '053 Z-SUB(H) 2147483647.5 I10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 4294967295.5
     C                   Z-ADD     7             U10
     C                   Z-SUB(H)  V             U10
     C                   EVAL      MSG = '054 Z-SUB(H) 4294967295.5 U10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U10)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '054 Z-SUB(H) 4294967295.5 U10 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     99            P20
     C                   ADD(H)    V             P20
     C                   EVAL      MSG = '055 99 ADD(H) 0.5 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '055 99 ADD(H) 0.5 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 99
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             P20
     C     W             ADD(H)    V             P20
     C                   EVAL      MSG = '056 99 ADD(H) 0.5 P20 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '056 99 ADD(H) 0.5 P20 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     -99           Z20
     C                   ADD(H)    V             Z20
     C                   EVAL      MSG = '057 -99 ADD(H) -0.5 Z20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '057 -99 ADD(H) -0.5 Z20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -99
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             Z20
     C     W             ADD(H)    V             Z20
     C                   EVAL      MSG = '058 -99 ADD(H) -0.5 Z20 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '058 -99 ADD(H) -0.5 Z20 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 1.5
     C                   Z-ADD     99            P20
     C                   ADD(H)    V             P20
     C                   EVAL      MSG = '059 99 ADD(H) 1.5 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '059 99 ADD(H) 1.5 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 99
     C                   EVAL      V = 1.5
     C                   Z-ADD     7             P20
     C     W             ADD(H)    V             P20
     C                   EVAL      MSG = '060 99 ADD(H) 1.5 P20 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '060 99 ADD(H) 1.5 P20 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.499
     C                   Z-ADD     99            P20
     C                   ADD(H)    V             P20
     C                   EVAL      MSG = '061 99 ADD(H) 0.499 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '061 99 ADD(H) 0.499 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 99
     C                   EVAL      V = 0.499
     C                   Z-ADD     7             P20
     C     W             ADD(H)    V             P20
     C                   EVAL      MSG = '062 99 ADD(H) 0.499 P20 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '062 99 ADD(H) 0.499 P20 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     9999          B40
     C                   ADD(H)    V             B40
     C                   EVAL      MSG = '063 9999 ADD(H) 0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '063 9999 ADD(H) 0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 9999
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             B40
     C     W             ADD(H)    V             B40
     C                   EVAL      MSG = '064 9999 ADD(H) 0.5 B40 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '064 9999 ADD(H) 0.5 B40 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     127           I3
     C                   ADD(H)    V             I3
     C                   EVAL      MSG = '065 127 ADD(H) 0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '065 127 ADD(H) 0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 127
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             I3
     C     W             ADD(H)    V             I3
     C                   EVAL      MSG = '066 127 ADD(H) 0.5 I3 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '066 127 ADD(H) 0.5 I3 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.499
     C                   Z-ADD     127           I3
     C                   ADD(H)    V             I3
     C                   EVAL      MSG = '067 127 ADD(H) 0.499 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '067 127 ADD(H) 0.499 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 127
     C                   EVAL      V = 0.499
     C                   Z-ADD     7             I3
     C     W             ADD(H)    V             I3
     C                   EVAL      MSG = '068 127 ADD(H) 0.499 I3 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '068 127 ADD(H) 0.499 I3 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     255           U3
     C                   ADD(H)    V             U3
     C                   EVAL      MSG = '069 255 ADD(H) 0.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '069 255 ADD(H) 0.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 255
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             U3
     C     W             ADD(H)    V             U3
     C                   EVAL      MSG = '070 255 ADD(H) 0.5 U3 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '070 255 ADD(H) 0.5 U3 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     32767         I5
     C                   ADD(H)    V             I5
     C                   EVAL      MSG = '071 32767 ADD(H) 0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '071 32767 ADD(H) 0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 32767
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             I5
     C     W             ADD(H)    V             I5
     C                   EVAL      MSG = '072 32767 ADD(H) 0.5 I5 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '072 32767 ADD(H) 0.5 I5 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.005
     C                   Z-ADD     9.99          P32
     C                   ADD(H)    V             P32
     C                   EVAL      MSG = '073 9.99 ADD(H) 0.005 P32 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P32)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '073 9.99 ADD(H) 0.005 P32 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 9.99
     C                   EVAL      V = 0.005
     C                   Z-ADD     7             P32
     C     W             ADD(H)    V             P32
     C                   EVAL      MSG = '074 9.99 ADD(H) 0.005 P32 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P32)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '074 9.99 ADD(H) 0.005 P32 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -99           P20
     C                   SUB(H)    V             P20
     C                   EVAL      MSG = '075 -99 SUB(H) 0.5 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '075 -99 SUB(H) 0.5 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -99
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             P20
     C     W             SUB(H)    V             P20
     C                   EVAL      MSG = '076 -99 SUB(H) 0.5 P20 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '076 -99 SUB(H) 0.5 P20 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   Z-ADD     99            Z20
     C                   SUB(H)    V             Z20
     C                   EVAL      MSG = '077 99 SUB(H) -0.5 Z20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '077 99 SUB(H) -0.5 Z20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 99
     C                   EVAL      V = -0.5
     C                   Z-ADD     7             Z20
     C     W             SUB(H)    V             Z20
     C                   EVAL      MSG = '078 99 SUB(H) -0.5 Z20 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '078 99 SUB(H) -0.5 Z20 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 1.5
     C                   Z-ADD     -99           P20
     C                   SUB(H)    V             P20
     C                   EVAL      MSG = '079 -99 SUB(H) 1.5 P20 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '079 -99 SUB(H) 1.5 P20 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -99
     C                   EVAL      V = 1.5
     C                   Z-ADD     7             P20
     C     W             SUB(H)    V             P20
     C                   EVAL      MSG = '080 -99 SUB(H) 1.5 P20 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '080 -99 SUB(H) 1.5 P20 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -9999         B40
     C                   SUB(H)    V             B40
     C                   EVAL      MSG = '081 -9999 SUB(H) 0.5 B40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '081 -9999 SUB(H) 0.5 B40 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -9999
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             B40
     C     W             SUB(H)    V             B40
     C                   EVAL      MSG = '082 -9999 SUB(H) 0.5 B40 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(B40)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '082 -9999 SUB(H) 0.5 B40 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -128          I3
     C                   SUB(H)    V             I3
     C                   EVAL      MSG = '083 -128 SUB(H) 0.5 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '083 -128 SUB(H) 0.5 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -128
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             I3
     C     W             SUB(H)    V             I3
     C                   EVAL      MSG = '084 -128 SUB(H) 0.5 I3 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '084 -128 SUB(H) 0.5 I3 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.499
     C                   Z-ADD     -128          I3
     C                   SUB(H)    V             I3
     C                   EVAL      MSG = '085 -128 SUB(H) 0.499 I3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '085 -128 SUB(H) 0.499 I3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -128
     C                   EVAL      V = 0.499
     C                   Z-ADD     7             I3
     C     W             SUB(H)    V             I3
     C                   EVAL      MSG = '086 -128 SUB(H) 0.499 I3 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '086 -128 SUB(H) 0.499 I3 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     0             U3
     C                   SUB(H)    V             U3
     C                   EVAL      MSG = '087 0 SUB(H) 0.5 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '087 0 SUB(H) 0.5 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 0
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             U3
     C     W             SUB(H)    V             U3
     C                   EVAL      MSG = '088 0 SUB(H) 0.5 U3 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '088 0 SUB(H) 0.5 U3 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.499
     C                   Z-ADD     0             U3
     C                   SUB(H)    V             U3
     C                   EVAL      MSG = '089 0 SUB(H) 0.499 U3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '089 0 SUB(H) 0.499 U3 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = 0
     C                   EVAL      V = 0.499
     C                   Z-ADD     7             U3
     C     W             SUB(H)    V             U3
     C                   EVAL      MSG = '090 0 SUB(H) 0.499 U3 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(U3)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '090 0 SUB(H) 0.499 U3 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   Z-ADD     -32768        I5
     C                   SUB(H)    V             I5
     C                   EVAL      MSG = '091 -32768 SUB(H) 0.5 I5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '091 -32768 SUB(H) 0.5 I5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -32768
     C                   EVAL      V = 0.5
     C                   Z-ADD     7             I5
     C     W             SUB(H)    V             I5
     C                   EVAL      MSG = '092 -32768 SUB(H) 0.5 I5 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(I5)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '092 -32768 SUB(H) 0.5 I5 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.005
     C                   Z-ADD     -9.99         P32
     C                   SUB(H)    V             P32
     C                   EVAL      MSG = '093 -9.99 SUB(H) 0.005 P32 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P32)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '093 -9.99 SUB(H) 0.005 P32 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      W = -9.99
     C                   EVAL      V = 0.005
     C                   Z-ADD     7             P32
     C     W             SUB(H)    V             P32
     C                   EVAL      MSG = '094 -9.99 SUB(H) 0.005 P32 f1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P32)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '094 -9.99 SUB(H) 0.005 P32 f1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 1.55
     C                   EVAL      P32 = 1.25
     C                   Z-ADD(H)  P32           P72
     C                   EVAL      MSG = '095 Z-ADD(H) same decimals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '095 Z-ADD(H) same decimals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P94 = 1.5555
     C                   EVAL      P32 = 1.25
     C                   Z-ADD(H)  P32           P94
     C                   EVAL      MSG = '096 Z-ADD(H) more decimals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P94)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '096 Z-ADD(H) more decimals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 1.55
     C                   EVAL      P94 = 1.2350
     C                   Z-ADD(H)  P94           P72
     C                   EVAL      MSG = '097 Z-ADD(H) 4 to 2 decimals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '097 Z-ADD(H) 4 to 2 decimals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 1.55
     C                   EVAL      P94 = 1.2349
     C                   Z-ADD(H)  P94           P72
     C                   EVAL      MSG = '098 Z-ADD(H) 4 to 2 dec 2349 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '098 Z-ADD(H) 4 to 2 dec 2349 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   EVAL      P94 = -1.2350
     C                   Z-ADD(H)  P94           P72
     C                   EVAL      MSG = '099 Z-ADD(H) 4 to 2 dec neg ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '099 Z-ADD(H) 4 to 2 dec neg *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   Z-ADD(H)  2.5           P50
     C                   EVAL      MSG = '100 Z-ADD(H) literal ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '100 Z-ADD(H) literal *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   Z-ADD(H)  -2.5          P50
     C                   EVAL      MSG = '101 Z-ADD(H) neg literal ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '101 Z-ADD(H) neg literal *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   Z-ADD(H)  K25           P50
     C                   EVAL      MSG = '102 Z-ADD(H) named constant ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '102 Z-ADD(H) named constant *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   Z-ADD(H)  *ZEROS        P50
     C                   EVAL      MSG = '103 Z-ADD(H) *ZEROS ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '103 Z-ADD(H) *ZEROS *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   Z-ADD     2.5           P50
     C                   EVAL      MSG = '104 Z-ADD no H ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '104 Z-ADD no H *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BR0 = 0
     C                   EVAL      BV = 123456789012345678901.5
     C                   Z-ADD(H)  BV            BR0
     C                   EVAL      MSG = '105 Z-ADD(H) big to 30 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BR0)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '105 Z-ADD(H) big to 30 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BR2 = 0
     C                   EVAL      BV = -12345678901234567890.125
     C                   Z-ADD(H)  BV            BR2
     C                   EVAL      MSG = '106 Z-ADD(H) big neg 30 2 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BR2)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '106 Z-ADD(H) big neg 30 2 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BR6 = 1
     C                   EVAL      BV = 1234.123456500
     C                   Z-ADD(H)  BV            BR6
     C                   EVAL      MSG = '107 Z-ADD(H) into 21 6 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BR6)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '107 Z-ADD(H) into 21 6 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BZ = 0
     C                   EVAL      BV = 99999999999999999999.5
     C                   Z-ADD(H)  BV            BZ
     C                   EVAL      MSG = '108 Z-ADD(H) big carry 20 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '108 Z-ADD(H) big carry 20 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   Z-ADD(H)  3.75          NZADD             5 1
     C                   EVAL      MSG = '109 Z-ADD(H) inline 5 1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(NZADD)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '109 Z-ADD(H) inline 5 1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 1.55
     C                   EVAL      P32 = 1.25
     C                   Z-SUB(H)  P32           P72
     C                   EVAL      MSG = '110 Z-SUB(H) same decimals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '110 Z-SUB(H) same decimals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P94 = 1.5555
     C                   EVAL      P32 = 1.25
     C                   Z-SUB(H)  P32           P94
     C                   EVAL      MSG = '111 Z-SUB(H) more decimals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P94)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '111 Z-SUB(H) more decimals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 1.55
     C                   EVAL      P94 = 1.2350
     C                   Z-SUB(H)  P94           P72
     C                   EVAL      MSG = '112 Z-SUB(H) 4 to 2 decimals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '112 Z-SUB(H) 4 to 2 decimals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 1.55
     C                   EVAL      P94 = 1.2349
     C                   Z-SUB(H)  P94           P72
     C                   EVAL      MSG = '113 Z-SUB(H) 4 to 2 dec 2349 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '113 Z-SUB(H) 4 to 2 dec 2349 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   EVAL      P94 = -1.2350
     C                   Z-SUB(H)  P94           P72
     C                   EVAL      MSG = '114 Z-SUB(H) 4 to 2 dec neg ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '114 Z-SUB(H) 4 to 2 dec neg *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   Z-SUB(H)  2.5           P50
     C                   EVAL      MSG = '115 Z-SUB(H) literal ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '115 Z-SUB(H) literal *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   Z-SUB(H)  -2.5          P50
     C                   EVAL      MSG = '116 Z-SUB(H) neg literal ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '116 Z-SUB(H) neg literal *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   Z-SUB(H)  K25           P50
     C                   EVAL      MSG = '117 Z-SUB(H) named constant ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '117 Z-SUB(H) named constant *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   Z-SUB     2.5           P50
     C                   EVAL      MSG = '118 Z-SUB no H ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '118 Z-SUB no H *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BR0 = 0
     C                   EVAL      BV = 123456789012345678901.5
     C                   Z-SUB(H)  BV            BR0
     C                   EVAL      MSG = '119 Z-SUB(H) big to 30 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BR0)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '119 Z-SUB(H) big to 30 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BR2 = 0
     C                   EVAL      BV = -12345678901234567890.125
     C                   Z-SUB(H)  BV            BR2
     C                   EVAL      MSG = '120 Z-SUB(H) big neg 30 2 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BR2)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '120 Z-SUB(H) big neg 30 2 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BR6 = 1
     C                   EVAL      BV = 1234.123456500
     C                   Z-SUB(H)  BV            BR6
     C                   EVAL      MSG = '121 Z-SUB(H) into 21 6 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BR6)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '121 Z-SUB(H) into 21 6 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BZ = 0
     C                   EVAL      BV = 99999999999999999999.5
     C                   Z-SUB(H)  BV            BZ
     C                   EVAL      MSG = '122 Z-SUB(H) big carry 20 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '122 Z-SUB(H) big carry 20 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   Z-SUB(H)  3.75          NZSUB             5 1
     C                   EVAL      MSG = '123 Z-SUB(H) inline 5 1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(NZSUB)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '123 Z-SUB(H) inline 5 1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 1.55
     C                   EVAL      P32 = 1.25
     C                   ADD(H)    P32           P72
     C                   EVAL      MSG = '124 ADD(H) same decimals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '124 ADD(H) same decimals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P94 = 1.5555
     C                   EVAL      P32 = 1.25
     C                   ADD(H)    P32           P94
     C                   EVAL      MSG = '125 ADD(H) more decimals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P94)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '125 ADD(H) more decimals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 1.55
     C                   EVAL      P94 = 1.2350
     C                   ADD(H)    P94           P72
     C                   EVAL      MSG = '126 ADD(H) 4 to 2 decimals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '126 ADD(H) 4 to 2 decimals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 1.55
     C                   EVAL      P94 = 1.2349
     C                   ADD(H)    P94           P72
     C                   EVAL      MSG = '127 ADD(H) 4 to 2 dec 2349 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '127 ADD(H) 4 to 2 dec 2349 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   EVAL      P94 = -1.2350
     C                   ADD(H)    P94           P72
     C                   EVAL      MSG = '128 ADD(H) 4 to 2 dec neg ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '128 ADD(H) 4 to 2 dec neg *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   ADD(H)    2.5           P50
     C                   EVAL      MSG = '129 ADD(H) literal ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '129 ADD(H) literal *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   ADD(H)    -2.5          P50
     C                   EVAL      MSG = '130 ADD(H) neg literal ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '130 ADD(H) neg literal *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   ADD(H)    K25           P50
     C                   EVAL      MSG = '131 ADD(H) named constant ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '131 ADD(H) named constant *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   ADD       2.5           P50
     C                   EVAL      MSG = '132 ADD no H ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '132 ADD no H *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BR0 = 0
     C                   EVAL      BV = 123456789012345678901.5
     C                   ADD(H)    BV            BR0
     C                   EVAL      MSG = '133 ADD(H) big to 30 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BR0)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '133 ADD(H) big to 30 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BR2 = 0
     C                   EVAL      BV = -12345678901234567890.125
     C                   ADD(H)    BV            BR2
     C                   EVAL      MSG = '134 ADD(H) big neg 30 2 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BR2)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '134 ADD(H) big neg 30 2 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BR6 = 1
     C                   EVAL      BV = 1234.123456500
     C                   ADD(H)    BV            BR6
     C                   EVAL      MSG = '135 ADD(H) into 21 6 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BR6)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '135 ADD(H) into 21 6 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BZ = 0
     C                   EVAL      BV = 99999999999999999999.5
     C                   ADD(H)    BV            BZ
     C                   EVAL      MSG = '136 ADD(H) big carry 20 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '136 ADD(H) big carry 20 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C     1             ADD(H)    3.75          NADD              5 1
     C                   EVAL      MSG = '137 ADD(H) inline 5 1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(NADD)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '137 ADD(H) inline 5 1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 1.55
     C                   EVAL      P32 = 1.25
     C                   SUB(H)    P32           P72
     C                   EVAL      MSG = '138 SUB(H) same decimals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '138 SUB(H) same decimals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P94 = 1.5555
     C                   EVAL      P32 = 1.25
     C                   SUB(H)    P32           P94
     C                   EVAL      MSG = '139 SUB(H) more decimals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P94)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '139 SUB(H) more decimals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 1.55
     C                   EVAL      P94 = 1.2350
     C                   SUB(H)    P94           P72
     C                   EVAL      MSG = '140 SUB(H) 4 to 2 decimals ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '140 SUB(H) 4 to 2 decimals *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 1.55
     C                   EVAL      P94 = 1.2349
     C                   SUB(H)    P94           P72
     C                   EVAL      MSG = '141 SUB(H) 4 to 2 dec 2349 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '141 SUB(H) 4 to 2 dec 2349 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   EVAL      P94 = -1.2350
     C                   SUB(H)    P94           P72
     C                   EVAL      MSG = '142 SUB(H) 4 to 2 dec neg ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '142 SUB(H) 4 to 2 dec neg *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   SUB(H)    2.5           P50
     C                   EVAL      MSG = '143 SUB(H) literal ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '143 SUB(H) literal *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   SUB(H)    -2.5          P50
     C                   EVAL      MSG = '144 SUB(H) neg literal ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '144 SUB(H) neg literal *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   SUB(H)    K25           P50
     C                   EVAL      MSG = '145 SUB(H) named constant ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '145 SUB(H) named constant *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 10
     C                   SUB       2.5           P50
     C                   EVAL      MSG = '146 SUB no H ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '146 SUB no H *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BR0 = 0
     C                   EVAL      BV = 123456789012345678901.5
     C                   SUB(H)    BV            BR0
     C                   EVAL      MSG = '147 SUB(H) big to 30 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BR0)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '147 SUB(H) big to 30 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BR2 = 0
     C                   EVAL      BV = -12345678901234567890.125
     C                   SUB(H)    BV            BR2
     C                   EVAL      MSG = '148 SUB(H) big neg 30 2 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BR2)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '148 SUB(H) big neg 30 2 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BR6 = 1
     C                   EVAL      BV = 1234.123456500
     C                   SUB(H)    BV            BR6
     C                   EVAL      MSG = '149 SUB(H) into 21 6 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BR6)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '149 SUB(H) into 21 6 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      BZ = 0
     C                   EVAL      BV = 99999999999999999999.5
     C                   SUB(H)    BV            BZ
     C                   EVAL      MSG = '150 SUB(H) big carry 20 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(BZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '150 SUB(H) big carry 20 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C     1             SUB(H)    3.75          NSUB              5 1
     C                   EVAL      MSG = '151 SUB(H) inline 5 1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(NSUB)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '151 SUB(H) inline 5 1 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   Z-ADD(H)  *HIVAL        P72
     C                   EVAL      MSG = '152 Z-ADD(H) *HIVAL ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '152 Z-ADD(H) *HIVAL *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 0
     C                   Z-ADD(H)  *LOVAL        P72
     C                   EVAL      MSG = '153 Z-ADD(H) *LOVAL ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P72)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '153 Z-ADD(H) *LOVAL *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.4
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD(H)  V             P20                  515253
     C                   EVAL      MSG = '154 IND Z-ADD(H) 0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '154 IND Z-ADD(H) 0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.4
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB(H)  V             P20                  515253
     C                   EVAL      MSG = '155 IND Z-SUB(H) 0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '155 IND Z-SUB(H) 0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.4
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD(H)    V             P20                  515253
     C                   EVAL      MSG = '156 IND 0 ADD(H) 0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '156 IND 0 ADD(H) 0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.4
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB(H)    V             P20                  515253
     C                   EVAL      MSG = '157 IND 0 SUB(H) 0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '157 IND 0 SUB(H) 0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.4
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD     V             P20                  515253
     C                   EVAL      MSG = '158 IND Z-ADD 0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '158 IND Z-ADD 0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.4
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB     V             P20                  515253
     C                   EVAL      MSG = '159 IND Z-SUB 0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '159 IND Z-SUB 0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.4
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD       V             P20                  515253
     C                   EVAL      MSG = '160 IND 0 ADD 0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '160 IND 0 ADD 0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.4
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB       V             P20                  515253
     C                   EVAL      MSG = '161 IND 0 SUB 0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '161 IND 0 SUB 0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.4
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD(H)  V             P20                  515253
     C                   EVAL      MSG = '162 IND Z-ADD(H) -0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '162 IND Z-ADD(H) -0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.4
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB(H)  V             P20                  515253
     C                   EVAL      MSG = '163 IND Z-SUB(H) -0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '163 IND Z-SUB(H) -0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.4
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD(H)    V             P20                  515253
     C                   EVAL      MSG = '164 IND 0 ADD(H) -0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '164 IND 0 ADD(H) -0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.4
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB(H)    V             P20                  515253
     C                   EVAL      MSG = '165 IND 0 SUB(H) -0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '165 IND 0 SUB(H) -0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.4
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD     V             P20                  515253
     C                   EVAL      MSG = '166 IND Z-ADD -0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '166 IND Z-ADD -0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.4
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB     V             P20                  515253
     C                   EVAL      MSG = '167 IND Z-SUB -0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '167 IND Z-SUB -0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.4
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD       V             P20                  515253
     C                   EVAL      MSG = '168 IND 0 ADD -0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '168 IND 0 ADD -0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.4
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB       V             P20                  515253
     C                   EVAL      MSG = '169 IND 0 SUB -0.4 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '169 IND 0 SUB -0.4 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD(H)  V             P20                  515253
     C                   EVAL      MSG = '170 IND Z-ADD(H) 0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '170 IND Z-ADD(H) 0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB(H)  V             P20                  515253
     C                   EVAL      MSG = '171 IND Z-SUB(H) 0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '171 IND Z-SUB(H) 0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD(H)    V             P20                  515253
     C                   EVAL      MSG = '172 IND 0 ADD(H) 0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '172 IND 0 ADD(H) 0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB(H)    V             P20                  515253
     C                   EVAL      MSG = '173 IND 0 SUB(H) 0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '173 IND 0 SUB(H) 0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD     V             P20                  515253
     C                   EVAL      MSG = '174 IND Z-ADD 0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '174 IND Z-ADD 0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB     V             P20                  515253
     C                   EVAL      MSG = '175 IND Z-SUB 0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '175 IND Z-SUB 0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD       V             P20                  515253
     C                   EVAL      MSG = '176 IND 0 ADD 0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '176 IND 0 ADD 0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB       V             P20                  515253
     C                   EVAL      MSG = '177 IND 0 SUB 0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '177 IND 0 SUB 0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD(H)  V             P20                  515253
     C                   EVAL      MSG = '178 IND Z-ADD(H) -0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '178 IND Z-ADD(H) -0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB(H)  V             P20                  515253
     C                   EVAL      MSG = '179 IND Z-SUB(H) -0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '179 IND Z-SUB(H) -0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD(H)    V             P20                  515253
     C                   EVAL      MSG = '180 IND 0 ADD(H) -0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '180 IND 0 ADD(H) -0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB(H)    V             P20                  515253
     C                   EVAL      MSG = '181 IND 0 SUB(H) -0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '181 IND 0 SUB(H) -0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD     V             P20                  515253
     C                   EVAL      MSG = '182 IND Z-ADD -0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '182 IND Z-ADD -0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB     V             P20                  515253
     C                   EVAL      MSG = '183 IND Z-SUB -0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '183 IND Z-SUB -0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD       V             P20                  515253
     C                   EVAL      MSG = '184 IND 0 ADD -0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '184 IND 0 ADD -0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -0.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB       V             P20                  515253
     C                   EVAL      MSG = '185 IND 0 SUB -0.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '185 IND 0 SUB -0.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD(H)  V             P20                  515253
     C                   EVAL      MSG = '186 IND Z-ADD(H) 99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '186 IND Z-ADD(H) 99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB(H)  V             P20                  515253
     C                   EVAL      MSG = '187 IND Z-SUB(H) 99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '187 IND Z-SUB(H) 99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD(H)    V             P20                  515253
     C                   EVAL      MSG = '188 IND 0 ADD(H) 99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '188 IND 0 ADD(H) 99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB(H)    V             P20                  515253
     C                   EVAL      MSG = '189 IND 0 SUB(H) 99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '189 IND 0 SUB(H) 99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD     V             P20                  515253
     C                   EVAL      MSG = '190 IND Z-ADD 99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '190 IND Z-ADD 99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB     V             P20                  515253
     C                   EVAL      MSG = '191 IND Z-SUB 99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '191 IND Z-SUB 99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD       V             P20                  515253
     C                   EVAL      MSG = '192 IND 0 ADD 99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '192 IND 0 ADD 99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB       V             P20                  515253
     C                   EVAL      MSG = '193 IND 0 SUB 99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '193 IND 0 SUB 99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -99.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD(H)  V             P20                  515253
     C                   EVAL      MSG = '194 IND Z-ADD(H) -99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '194 IND Z-ADD(H) -99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -99.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB(H)  V             P20                  515253
     C                   EVAL      MSG = '195 IND Z-SUB(H) -99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '195 IND Z-SUB(H) -99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -99.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD(H)    V             P20                  515253
     C                   EVAL      MSG = '196 IND 0 ADD(H) -99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '196 IND 0 ADD(H) -99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -99.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB(H)    V             P20                  515253
     C                   EVAL      MSG = '197 IND 0 SUB(H) -99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '197 IND 0 SUB(H) -99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -99.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD     V             P20                  515253
     C                   EVAL      MSG = '198 IND Z-ADD -99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '198 IND Z-ADD -99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -99.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB     V             P20                  515253
     C                   EVAL      MSG = '199 IND Z-SUB -99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '199 IND Z-SUB -99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -99.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD       V             P20                  515253
     C                   EVAL      MSG = '200 IND 0 ADD -99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '200 IND 0 ADD -99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -99.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB       V             P20                  515253
     C                   EVAL      MSG = '201 IND 0 SUB -99.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '201 IND 0 SUB -99.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 100.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD(H)  V             P20                  515253
     C                   EVAL      MSG = '202 IND Z-ADD(H) 100.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '202 IND Z-ADD(H) 100.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 100.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB(H)  V             P20                  515253
     C                   EVAL      MSG = '203 IND Z-SUB(H) 100.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '203 IND Z-SUB(H) 100.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 100.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD(H)    V             P20                  515253
     C                   EVAL      MSG = '204 IND 0 ADD(H) 100.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '204 IND 0 ADD(H) 100.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 100.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB(H)    V             P20                  515253
     C                   EVAL      MSG = '205 IND 0 SUB(H) 100.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '205 IND 0 SUB(H) 100.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 100.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD     V             P20                  515253
     C                   EVAL      MSG = '206 IND Z-ADD 100.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '206 IND Z-ADD 100.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 100.5
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB     V             P20                  515253
     C                   EVAL      MSG = '207 IND Z-SUB 100.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '207 IND Z-SUB 100.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 100.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD       V             P20                  515253
     C                   EVAL      MSG = '208 IND 0 ADD 100.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '208 IND 0 ADD 100.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 100.5
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB       V             P20                  515253
     C                   EVAL      MSG = '209 IND 0 SUB 100.5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '209 IND 0 SUB 100.5 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD(H)  V             P20                  515253
     C                   EVAL      MSG = '210 IND Z-ADD(H) 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '210 IND Z-ADD(H) 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB(H)  V             P20                  515253
     C                   EVAL      MSG = '211 IND Z-SUB(H) 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '211 IND Z-SUB(H) 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD(H)    V             P20                  515253
     C                   EVAL      MSG = '212 IND 0 ADD(H) 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '212 IND 0 ADD(H) 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB(H)    V             P20                  515253
     C                   EVAL      MSG = '213 IND 0 SUB(H) 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '213 IND 0 SUB(H) 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-ADD     V             P20                  515253
     C                   EVAL      MSG = '214 IND Z-ADD 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '214 IND Z-ADD 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0
     C                   EVAL      P20 = 7
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   Z-SUB     V             P20                  515253
     C                   EVAL      MSG = '215 IND Z-SUB 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '215 IND Z-SUB 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   ADD       V             P20                  515253
     C                   EVAL      MSG = '216 IND 0 ADD 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '216 IND 0 ADD 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 0
     C                   EVAL      P20 = 0
     C                   EVAL      *IN51 = *OFF
     C                   EVAL      *IN52 = *OFF
     C                   EVAL      *IN53 = *OFF
     C                   SUB       V             P20                  515253
     C                   EVAL      MSG = '217 IND 0 SUB 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P20)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN51
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN52
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + *IN53
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '217 IND 0 SUB 0 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
