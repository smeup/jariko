     DN                S              5  2
     DR                S             30    VARYING
     C                   EVAL      N = 1
     C                   Z-ADD     *ZEROS        N
     C                   EVAL      R = 'zadd ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = 1
     C                   EVAL      N = *ZEROS
     C                   EVAL      R = 'eval ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = 1
     C                   MOVE      *ZEROS        N
     C                   EVAL      R = 'move ' + %CHAR(N)
     C     R             DSPLY
     C                   SETON                                        LR
