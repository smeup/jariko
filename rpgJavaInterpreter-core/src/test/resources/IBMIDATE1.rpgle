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
     C                   EVAL      R = 'char ' + %CHAR(D1)
     C     R             DSPLY
     C                   EVAL      R = 'char iso ' + %CHAR(D1 : *ISO)
     C     R             DSPLY
     C                   EVAL      R = 'char jul ' + %CHAR(D1 : *JUL)
     C     R             DSPLY
     C                   EVAL      R = 'char dj ' + %CHAR(DJ)
     C     R             DSPLY
     C                   EVAL      R = 'char dj iso ' + %CHAR(DJ : *ISO)
     C     R             DSPLY
     C                   EVAL      N8 = %DEC(D1)
     C                   EVAL      R = 'dec ' + %CHAR(N8)
     C     R             DSPLY
     C                   EVAL      N8 = %DEC(D1 : *ISO)
     C                   EVAL      R = 'dec iso ' + %CHAR(N8)
     C     R             DSPLY
     C                   EVAL      N8 = %DEC(D1 : *JUL)
     C                   EVAL      R = 'dec jul ' + %CHAR(N8)
     C     R             DSPLY
     C                   EVAL      N8 = %DEC(DJ)
     C                   EVAL      R = 'dec dj ' + %CHAR(N8)
     C     R             DSPLY
     C                   EVAL      N8 = %DEC(DJ : *ISO)
     C                   EVAL      R = 'dec dj iso ' + %CHAR(N8)
     C     R             DSPLY
     C                   SETON                                        LR
