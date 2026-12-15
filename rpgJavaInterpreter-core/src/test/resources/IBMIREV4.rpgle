     DI3               S              3I 0
     DI5               S              5I 0
     DI10              S             10I 0
     DI20              S             20I 0
     DU3               S              3U 0
     DU5               S              5U 0
     DU10              S             10U 0
     DU20              S             20U 0
     DR                S             40
     C                   MONITOR
     C                   EVAL      I3 = 127
     C                   EVAL      R = 'c1 ok ' + %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c1 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c1 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 128
     C                   EVAL      R = 'c2 ok ' + %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c2 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c2 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -128
     C                   EVAL      R = 'c3 ok ' + %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c3 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c3 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -129
     C                   EVAL      R = 'c4 ok ' + %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c4 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c4 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 32767
     C                   EVAL      R = 'c5 ok ' + %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c5 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c5 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 32768
     C                   EVAL      R = 'c6 ok ' + %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c6 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c6 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -32768
     C                   EVAL      R = 'c7 ok ' + %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c7 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c7 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -32769
     C                   EVAL      R = 'c8 ok ' + %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c8 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c8 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 2147483647
     C                   EVAL      R = 'c9 ok ' + %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c9 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c9 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 2147483648
     C                   EVAL      R = 'c10 ok ' + %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c10 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c10 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -2147483648
     C                   EVAL      R = 'c11 ok ' + %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c11 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c11 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -2147483649
     C                   EVAL      R = 'c12 ok ' + %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c12 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c12 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 9223372036854775807
     C                   EVAL      R = 'c13 ok ' + %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c13 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c13 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 9223372036854775808
     C                   EVAL      R = 'c14 ok ' + %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c14 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c14 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -9223372036854775807
     C                   EVAL      R = 'c15 ok ' + %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c15 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c15 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -9223372036854775809
     C                   EVAL      R = 'c16 ok ' + %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c16 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c16 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 255
     C                   EVAL      R = 'c17 ok ' + %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c17 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c17 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 256
     C                   EVAL      R = 'c18 ok ' + %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c18 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c18 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      U3 = -1
     C                   EVAL      R = 'c19 ok ' + %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c19 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c19 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 65535
     C                   EVAL      R = 'c20 ok ' + %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c20 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c20 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 65536
     C                   EVAL      R = 'c21 ok ' + %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c21 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c21 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      U5 = -1
     C                   EVAL      R = 'c22 ok ' + %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c22 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c22 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 4294967295
     C                   EVAL      R = 'c23 ok ' + %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c23 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c23 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 4294967296
     C                   EVAL      R = 'c24 ok ' + %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c24 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c24 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      U10 = -1
     C                   EVAL      R = 'c25 ok ' + %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c25 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c25 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 18446744073709551615
     C                   EVAL      R = 'c26 ok ' + %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c26 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c26 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 18446744073709551616
     C                   EVAL      R = 'c27 ok ' + %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c27 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c27 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      U20 = -1
     C                   EVAL      R = 'c28 ok ' + %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'c28 err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'c28 err other'
     C                   ENDMON
     C     R             DSPLY
     C                   SETON                                        LR
