     DN                S              7  2 INZ(-4)
     DM                S              7  2 INZ(0)
     DP                S              7  2 INZ(4)
     DI                S              5  0 INZ(-9)
     DK                S              7  2 INZ(-0.01)
     DB                S             10I 0 INZ(-16)
     DR                S              7  2 INZ(7)
     DMSG              S             40    VARYING
      * S07 removed: %SQRT(-4) is RNF0574 at compile time
     C                   EVAL      R = 7
     C                   MONITOR
     C                   EVAL      R = %SQRT(N)
     C                   EVAL      MSG = 'S01 ok R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR  00101
     C                   EVAL      MSG = 'S01 00101 R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'S01 other R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ENDMON
     C                   EVAL      R = 7
     C                   MONITOR
     C                   EVAL      R = %SQRT(M)
     C                   EVAL      MSG = 'S02 ok R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR  00101
     C                   EVAL      MSG = 'S02 00101 R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'S02 other R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ENDMON
     C                   EVAL      R = 7
     C                   MONITOR
     C                   EVAL      R = %SQRT(P)
     C                   EVAL      MSG = 'S03 ok R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR  00101
     C                   EVAL      MSG = 'S03 00101 R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'S03 other R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ENDMON
     C                   EVAL      R = 7
     C                   MONITOR
     C                   EVAL      R = %SQRT(I)
     C                   EVAL      MSG = 'S04 ok R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR  00101
     C                   EVAL      MSG = 'S04 00101 R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'S04 other R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ENDMON
     C                   EVAL      R = 7
     C                   MONITOR
     C                   EVAL      R = %SQRT(K)
     C                   EVAL      MSG = 'S05 ok R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR  00101
     C                   EVAL      MSG = 'S05 00101 R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'S05 other R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ENDMON
     C                   EVAL      R = 7
     C                   MONITOR
     C                   EVAL      R = %SQRT(B)
     C                   EVAL      MSG = 'S06 ok R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR  00101
     C                   EVAL      MSG = 'S06 00101 R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'S06 other R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ENDMON
     C                   EVAL      R = 7
     C                   MONITOR
     C                   EVAL      R = %SQRT(P - 10)
     C                   EVAL      MSG = 'S08 ok R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR  00101
     C                   EVAL      MSG = 'S08 00101 R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'S08 other R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ENDMON
     C                   EVAL      R = 7
     C                   MONITOR
     C                   EVAL      R = %SQRT(P) - %SQRT(N)
     C                   EVAL      MSG = 'S09 ok R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR  00101
     C                   EVAL      MSG = 'S09 00101 R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'S09 other R=' + %CHAR(R)
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   IF        %SQRT(N) > 1
     C     'S10 gt'      DSPLY
     C                   ELSE
     C     'S10 le'      DSPLY
     C                   ENDIF
     C                   ON-ERROR  00101
     C     'S10 00101'   DSPLY
     C                   ON-ERROR
     C     'S10 other'   DSPLY
     C                   ENDMON
     C                   SETON                                        LR
