     DD1               S               D   INZ(D'2024-12-31')
     DDJ               S               D   DATFMT(*JUL)
     DD2               S               D   INZ(D'2025-12-29')
     DC10              S             10
     DC8               S              8
     DC12              S             12
     DN8               S              8  0
     DN6               S              6  0
     DP8               S              8P 0
     DT                S               Z
     DR                S             40
     C                   EVAL      DJ = D1
     C                   CLEAR                   C10
     C                   MOVE      D1            C10
     C                   EVAL      R = 'move d1 c10 ' + '[' + C10 + ']'
     C     R             DSPLY
     C                   CLEAR                   C12
     C                   MOVE      D1            C12
     C                   EVAL      R = 'move d1 c12 ' + '[' + C12 + ']'
     C     R             DSPLY
     C                   CLEAR                   C8
     C                   MOVE      DJ            C8
     C                   EVAL      R = 'move dj c8 ' + '[' + C8 + ']'
     C     R             DSPLY
     C                   CLEAR                   C10
     C                   MOVE      DJ            C10
     C                   EVAL      R = 'move dj c10 ' + '[' + C10 + ']'
     C     R             DSPLY
     C                   CLEAR                   C10
     C     *ISO          MOVE      D1            C10
     C                   EVAL      R = 'move iso d1 c10 ' + '[' + C10 + ']'
     C     R             DSPLY
     C                   CLEAR                   C10
     C     *JUL          MOVE      D1            C10
     C                   EVAL      R = 'move jul d1 c10 ' + '[' + C10 + ']'
     C     R             DSPLY
     C                   Z-ADD     0             N8
     C                   MOVE      D1            N8
     C                   EVAL      R = 'move d1 n8 ' + %CHAR(N8)
     C     R             DSPLY
     C                   Z-ADD     0             P8
     C                   MOVE      D1            P8
     C                   EVAL      R = 'move d1 p8 ' + %CHAR(P8)
     C     R             DSPLY
     C                   Z-ADD     0             N6
     C                   MOVE      DJ            N6
     C                   EVAL      R = 'move dj n6 ' + %CHAR(N6)
     C     R             DSPLY
     C                   Z-ADD     0             N8
     C                   MOVE      DJ            N8
     C                   EVAL      R = 'move dj n8 ' + %CHAR(N8)
     C     R             DSPLY
     C                   SETON                                        LR
