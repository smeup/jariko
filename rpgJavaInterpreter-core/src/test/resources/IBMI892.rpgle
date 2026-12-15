     DD1               S               D   INZ(D'2024-12-31')
     DD2               S               D   INZ(D'2025-12-29')
     DD3               S               D   INZ(D'2023-01-01')
     DD4               S               D   INZ(D'2026-12-31')
     DD5               S               D   INZ(D'2021-01-02')
     DC                S             10
     DN                S              8  0
     DR                S             30
     C                   EVAL      N = %DEC(D1)
     C                   EVAL      R = 'dec 1 ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DEC(D2)
     C                   EVAL      R = 'dec 2 ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DEC(D3)
     C                   EVAL      R = 'dec 3 ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DEC(D4)
     C                   EVAL      R = 'dec 4 ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DEC(D5)
     C                   EVAL      R = 'dec 5 ' + %CHAR(N)
     C     R             DSPLY
     C                   SETON                                        LR
