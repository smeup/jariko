     DA                S              3  0 DIM(3)
     DI                S              3  0 INZ(4)
     DJ                S              3  0 INZ(0)
     C                   MONITOR
     C                   EVAL      A(I) = 1
     C                   ON-ERROR  00121
     C     'CAUGHT W'    DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      A(J) = 1
     C                   ON-ERROR  00121
     C     'CAUGHT 0'    DSPLY
     C                   ENDMON
     C                   SETON                                        LR
