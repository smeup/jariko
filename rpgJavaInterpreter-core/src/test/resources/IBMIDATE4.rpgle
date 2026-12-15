     DD2               S               D   INZ(D'2025-12-29')
     DD3               S               D   INZ(D'2025-12-29')
     DC10              S             10
     DN8               S              8  0
     DTS               S               Z
     DT0               S               Z   INZ(Z'2024-03-05-10.30.00.000000')
     DR                S             40
     C                   Z-ADD     20240131      N8
     C     *ISO          MOVE      N8            D2
     C                   EVAL      R = 'iso num to d ' + %CHAR(%DEC(D2))
     C     R             DSPLY
     C                   MOVE      '2023-06-15'  C10
     C     *ISO          MOVE      C10           D2
     C                   EVAL      R = 'iso chr to d ' + %CHAR(%DEC(D2))
     C     R             DSPLY
     C                   EVAL      D2 = D3
     C                   EVAL      TS = T0
     C                   MOVE      D2            TS
     C                   EVAL      R = 'move d to ts ' + %CHAR(TS)
     C     R             DSPLY
     C                   EVAL      D2 = D3
     C                   EVAL      TS = T0
     C                   MOVE      TS            D2
     C                   EVAL      R = 'move ts to d ' + %CHAR(%DEC(D2))
     C     R             DSPLY
     C                   SETON                                        LR
