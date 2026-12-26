      * jariko #1003: *ALL'x' at the limits of the integer types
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
     C                   EVAL      I3 = 0
     C                   EVAL      I3 =
     C                             *ALL'127'
     C                   EVAL      MSG = 'I3 127 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I3 127 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I3 127 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   EVAL      I3 =
     C                             *ALL'128'
     C                   EVAL      MSG = 'I3 128 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I3 128 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I3 128 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   EVAL      I3 =
     C                             *ALL'13'
     C                   EVAL      MSG = 'I3 13 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I3 13 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I3 13 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 0
     C                   EVAL      I3 =
     C                             *ALL'3'
     C                   EVAL      MSG = 'I3 3 ' +
     C                             %CHAR(I3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I3 3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I3 3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   EVAL      U3 =
     C                             *ALL'255'
     C                   EVAL      MSG = 'U3 255 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U3 255 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U3 255 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   EVAL      U3 =
     C                             *ALL'256'
     C                   EVAL      MSG = 'U3 256 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U3 256 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U3 256 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   EVAL      U3 =
     C                             *ALL'26'
     C                   EVAL      MSG = 'U3 26 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U3 26 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U3 26 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 0
     C                   EVAL      U3 =
     C                             *ALL'3'
     C                   EVAL      MSG = 'U3 3 ' +
     C                             %CHAR(U3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U3 3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U3 3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   EVAL      I5 =
     C                             *ALL'32767'
     C                   EVAL      MSG = 'I5 32767 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I5 32767 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I5 32767 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   EVAL      I5 =
     C                             *ALL'32768'
     C                   EVAL      MSG = 'I5 32768 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I5 32768 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I5 32768 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   EVAL      I5 =
     C                             *ALL'33'
     C                   EVAL      MSG = 'I5 33 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I5 33 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I5 33 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 0
     C                   EVAL      I5 =
     C                             *ALL'4'
     C                   EVAL      MSG = 'I5 4 ' +
     C                             %CHAR(I5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I5 4 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I5 4 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   EVAL      U5 =
     C                             *ALL'65535'
     C                   EVAL      MSG = 'U5 65535 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U5 65535 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U5 65535 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   EVAL      U5 =
     C                             *ALL'65536'
     C                   EVAL      MSG = 'U5 65536 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U5 65536 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U5 65536 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   EVAL      U5 =
     C                             *ALL'66'
     C                   EVAL      MSG = 'U5 66 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U5 66 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U5 66 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 0
     C                   EVAL      U5 =
     C                             *ALL'7'
     C                   EVAL      MSG = 'U5 7 ' +
     C                             %CHAR(U5)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U5 7 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U5 7 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   EVAL      I10 =
     C                             *ALL'2147483647'
     C                   EVAL      MSG = 'I10 2147483647 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I10 2147483647 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I10 2147483647 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   EVAL      I10 =
     C                             *ALL'2147483648'
     C                   EVAL      MSG = 'I10 2147483648 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I10 2147483648 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I10 2147483648 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   EVAL      I10 =
     C                             *ALL'22'
     C                   EVAL      MSG = 'I10 22 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I10 22 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I10 22 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   EVAL      I10 =
     C                             *ALL'3'
     C                   EVAL      MSG = 'I10 3 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I10 3 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I10 3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   EVAL      U10 =
     C                             *ALL'4294967295'
     C                   EVAL      MSG = 'U10 4294967295 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U10 4294967295 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U10 4294967295 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   EVAL      U10 =
     C                             *ALL'4294967296'
     C                   EVAL      MSG = 'U10 4294967296 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U10 4294967296 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U10 4294967296 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   EVAL      U10 =
     C                             *ALL'43'
     C                   EVAL      MSG = 'U10 43 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U10 43 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U10 43 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 0
     C                   EVAL      U10 =
     C                             *ALL'5'
     C                   EVAL      MSG = 'U10 5 ' +
     C                             %CHAR(U10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U10 5 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U10 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   EVAL      I20 =
     C                             *ALL'9223372036854775807'
     C                   EVAL      MSG = 'I20 9223372036854775807 ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I20 9223372036854775807 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I20 9223372036854775807 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   EVAL      I20 =
     C                             *ALL'9223372036854775808'
     C                   EVAL      MSG = 'I20 9223372036854775808 ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I20 9223372036854775808 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I20 9223372036854775808 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 0
     C                   EVAL      I20 =
     C                             *ALL'93'
     C                   EVAL      MSG = 'I20 93 ' +
     C                             %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I20 93 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I20 93 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   EVAL      U20 =
     C                             *ALL'18446744073709551615'
     C                   EVAL      MSG = 'U20 18446744073709551615 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U20 18446744073709551615 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U20 18446744073709551615 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   EVAL      U20 =
     C                             *ALL'18446744073709551616'
     C                   EVAL      MSG = 'U20 18446744073709551616 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U20 18446744073709551616 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U20 18446744073709551616 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   EVAL      U20 =
     C                             *ALL'19'
     C                   EVAL      MSG = 'U20 19 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U20 19 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U20 19 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 0
     C                   EVAL      U20 =
     C                             *ALL'2'
     C                   EVAL      MSG = 'U20 2 ' +
     C                             %CHAR(U20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'U20 2 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'U20 2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      P50 =
     C                             *ALL'1234567'
     C                   EVAL      MSG = 'P50 1234567 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P50 1234567 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P50 1234567 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      P50 =
     C                             *ALL'0'
     C                   EVAL      MSG = 'P50 0 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P50 0 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P50 0 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      P50 =
     C                             *ALL'01'
     C                   EVAL      MSG = 'P50 01 ' +
     C                             %CHAR(P50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P50 01 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P50 01 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   EVAL      I10 =
     C                             *ALL'0'
     C                   EVAL      MSG = 'I10 0 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I10 0 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I10 0 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 0
     C                   EVAL      I10 =
     C                             *ALL'01'
     C                   EVAL      MSG = 'I10 01 ' +
     C                             %CHAR(I10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'I10 01 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'I10 01 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
