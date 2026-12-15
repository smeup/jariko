     DA                S              3  0 DIM(3)
     DI                S              3  0 INZ(4)
     DN                S              3  0
     C                   MONITOR
     C                   EVAL      N = A(I)
     C                   ON-ERROR  00121
     C     'CAUGHT'      DSPLY
     C                   ENDMON
     C                   SETON                                        LR
