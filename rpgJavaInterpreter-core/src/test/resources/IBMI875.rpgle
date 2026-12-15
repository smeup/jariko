     DS                S              5    INZ('X1')
     DN                S              5  0
     C                   MONITOR
     C                   EVAL      N = %DEC(S:5:0)
     C                   ON-ERROR  00105
     C     'CAUGHT'      DSPLY
     C                   ENDMON
     C                   SETON                                        LR
