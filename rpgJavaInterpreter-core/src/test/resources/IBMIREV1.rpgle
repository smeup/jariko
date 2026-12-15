     DA                S             15  0 INZ(5000000000)
     DB                S             15  0 INZ(5000000000)
     DC                S             15  0 INZ(3000000000)
     DI                S             20I 0
     DU                S             10U 0
     DQ                S              5P 0
     DP                S             30P 0
     DS                S             10I 0
     DR                S             40
     C                   EVAL      P = A * B
     C                   EVAL      R = 'p big ' + %CHAR(P)
     C     R             DSPLY
     C                   EVAL      I = C * C
     C                   EVAL      R = 'i fits ' + %CHAR(I)
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      I = A * B
     C                   EVAL      R = 'i big ' + %CHAR(I)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'i big err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'i big err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      U = A * B
     C                   EVAL      R = 'u big ' + %CHAR(U)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'u big err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'u big err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      Q = 123456
     C                   EVAL      R = 'q big ' + %CHAR(Q)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'q big err 103'
     C                   ON-ERROR
     C                   EVAL      R = 'q big err other'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      S = 3000000000
     C                   EVAL      R = 's big ' + %CHAR(S)
     C                   ON-ERROR  00103
     C                   EVAL      R = 's big err 103'
     C                   ON-ERROR
     C                   EVAL      R = 's big err other'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      I = A * B / 10000000000
     C                   EVAL      R = 'i via div ' + %CHAR(I)
     C     R             DSPLY
     C                   SETON                                        LR
