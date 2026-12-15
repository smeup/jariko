     DD1               S               D   INZ(D'2024-01-31')
     DD2               S               D   INZ(D'2025-03-01')
     DD3               S               D   INZ(D'2024-02-29')
     DD4               S               D   INZ(D'2025-02-28')
     DD5               S               D   INZ(D'2023-02-28')
     DT1               S               Z   INZ(Z'2024-01-31-12.00.00.000000')
     DN                S             15  0
     DR                S             30
     C                   EVAL      N = %DIFF(D2 : D1 : *DAYS)
     C                   EVAL      R = 'days ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DIFF(D1 : D2 : *DAYS)
     C                   EVAL      R = 'days back ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DIFF(D2 : D1 : *MONTHS)
     C                   EVAL      R = 'months ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DIFF(D1 : D2 : *MONTHS)
     C                   EVAL      R = 'months back ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DIFF(D2 : D1 : *YEARS)
     C                   EVAL      R = 'years ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DIFF(D1 : D2 : *YEARS)
     C                   EVAL      R = 'years back ' + %CHAR(N)
     C     R             DSPLY
     C     D2            SUBDUR    D1            N:*D
     C                   EVAL      R = 'subdur d ' + %CHAR(N)
     C     R             DSPLY
     C     D2            SUBDUR    D1            N:*M
     C                   EVAL      R = 'subdur m ' + %CHAR(N)
     C     R             DSPLY
     C     D2            SUBDUR    D1            N:*Y
     C                   EVAL      R = 'subdur y ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DIFF(D4 : D3 : *DAYS)
     C                   EVAL      R = 'leap days ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DIFF(D4 : D3 : *MONTHS)
     C                   EVAL      R = 'leap months ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DIFF(D4 : D3 : *YEARS)
     C                   EVAL      R = 'leap years ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DIFF(D3 : D5 : *DAYS)
     C                   EVAL      R = 'over leap day ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DIFF(D1 : D1 : *DAYS)
     C                   EVAL      R = 'same ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %DIFF(T1 : D1 : *DAYS)
     C                   EVAL      R = 'ts-date ' + %CHAR(N)
     C     R             DSPLY
     C                   SETON                                        LR
