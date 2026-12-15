     DD1               S               D   INZ(D'2024-12-31')
     DDJ               S               D   DATFMT(*JUL) INZ(D'2024-12-31')
     DD2               S               D   INZ(D'2025-12-29')
     DD3               S               D   INZ(D'2025-12-29')
     DN5               S              5  0
     DN8               S              8  0
     DTS               S               Z
     DT0               S               Z   INZ(Z'2024-03-05-10.30.00.000000')
     DR                S             40
     C                   Z-ADD     5001          N5
     C     *JUL          MOVE      N5            D2
     C                   EVAL      R = 'jul 5001 ' + %CHAR(%DEC(D2))
     C     R             DSPLY
     C                   Z-ADD     1020304       N8
     C     *ISO          MOVE      N8            D2
     C                   EVAL      R = 'iso 1020304 ' + %CHAR(%DEC(D2))
     C     R             DSPLY
     C                   SETON                                        LR
