     DV                S             10    VARYING INZ('ab')
     DF                S             10    INZ('ab')
     DR                S             30
     C                   EVAL      V = *ZEROS
     C                   EVAL      R = '[' + V + ']'
     C     R             DSPLY
     C                   EVAL      R = %CHAR(%LEN(V))
     C     R             DSPLY
     C                   EVAL      V = 'ab'
     C                   MOVE      *ZEROS        V
     C                   EVAL      R = '[' + V + ']'
     C     R             DSPLY
     C                   EVAL      R = %CHAR(%LEN(V))
     C     R             DSPLY
     C                   EVAL      V = 'ab'
     C                   MOVEL     *ZEROS        V
     C                   EVAL      R = '[' + V + ']'
     C     R             DSPLY
     C                   SETON                                        LR
