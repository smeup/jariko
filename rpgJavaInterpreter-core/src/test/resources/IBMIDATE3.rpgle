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
     C                   MOVEL     D1            C10
     C                   EVAL      R = 'movel d1 c10 ' + '[' + C10 + ']'
     C     R             DSPLY
     C                   CLEAR                   C12
     C                   MOVEL     D1            C12
     C                   EVAL      R = 'movel d1 c12 ' + '[' + C12 + ']'
     C     R             DSPLY
     C                   CLEAR                   C8
     C                   MOVEL     DJ            C8
     C                   EVAL      R = 'movel dj c8 ' + '[' + C8 + ']'
     C     R             DSPLY
     C                   CLEAR                   C10
     C                   MOVEL     DJ            C10
     C                   EVAL      R = 'movel dj c10 ' + '[' + C10 + ']'
     C     R             DSPLY
     C                   CLEAR                   C10
     C     *ISO          MOVEL     D1            C10
     C                   EVAL      R = 'movel iso d1 c10 ' + '[' + C10 + ']'
     C     R             DSPLY
     C                   CLEAR                   C10
     C     *JUL          MOVEL     D1            C10
     C                   EVAL      R = 'movel jul d1 c10 ' + '[' + C10 + ']'
     C     R             DSPLY
     C                   Z-ADD     0             N8
     C                   MOVEL     D1            N8
     C                   EVAL      R = 'movel d1 n8 ' + %CHAR(N8)
     C     R             DSPLY
     C                   Z-ADD     0             P8
     C                   MOVEL     D1            P8
     C                   EVAL      R = 'movel d1 p8 ' + %CHAR(P8)
     C     R             DSPLY
     C                   Z-ADD     0             N6
     C                   MOVEL     DJ            N6
     C                   EVAL      R = 'movel dj n6 ' + %CHAR(N6)
     C     R             DSPLY
     C                   Z-ADD     0             N8
     C                   MOVEL     DJ            N8
     C                   EVAL      R = 'movel dj n8 ' + %CHAR(N8)
     C     R             DSPLY
     C                   SETON                                        LR
