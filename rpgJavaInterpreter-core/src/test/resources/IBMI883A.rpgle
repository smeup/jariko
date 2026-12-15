     DV                S              5S 2
     DP                S              5P 2
     DDS1              DS
     D FP                             5P 2
     DR                S             40
     C                   Z-ADD     999.99        V
     C                   SUB       2000          V
     C                   EVAL      R = 'sub ' + %CHAR(V)
     C     R             DSPLY
     C                   Z-ADD     12345.67      V
     C                   EVAL      R = 'zadd ' + %CHAR(V)
     C     R             DSPLY
     C                   Z-SUB     1234.5        V
     C                   EVAL      R = 'zsub ' + %CHAR(V)
     C     R             DSPLY
     C                   Z-ADD     999.99        P
     C                   ADD       1             P
     C                   EVAL      R = 'add packed ' + %CHAR(P)
     C     R             DSPLY
     C                   Z-ADD     999.99        FP
     C                   ADD       1             FP
     C                   EVAL      R = 'add dspacked ' + %CHAR(FP)
     C     R             DSPLY
     C                   SETON                                        LR
