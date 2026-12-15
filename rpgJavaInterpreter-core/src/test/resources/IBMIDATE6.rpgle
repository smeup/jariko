     DD1               S               D   INZ(D'2024-12-31')
     DDJ               S               D   DATFMT(*JUL) INZ(D'2024-12-31')
     DD2               S               D   INZ(D'2025-12-29')
     DD3               S               D   INZ(D'2025-12-29')
     DN5               S              5  0
     DN8               S              8  0
     DTS               S               Z
     DT0               S               Z   INZ(Z'2024-03-05-10.30.00.000000')
     DR                S             40
     C                   EVAL      D2 = D3
     C                   MOVEL     D1            D2
     C                   EVAL      R = 'movel d to d ' + %CHAR(%DEC(D2))
     C     R             DSPLY
     C                   EVAL      D2 = D3
     C                   MOVEL     DJ            D2
     C                   EVAL      R = 'movel dj to d ' + %CHAR(%DEC(D2))
     C     R             DSPLY
     C                   EVAL      TS = T0
     C                   MOVEL     D1            TS
     C                   EVAL      R = 'movel d to ts ' + %CHAR(TS)
     C     R             DSPLY
     C                   SETON                                        LR
