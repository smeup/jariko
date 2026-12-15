     DDX               S               D
     DDJ               S               D   DATFMT(*JUL)
     DDT               S               Z
     DN8               S              8  0
     DR                S             40
     C                   EVAL      N8 = %DEC(DX)
     C                   EVAL      R = 'dec dx ' + %CHAR(N8)
     C     R             DSPLY
     C                   EVAL      N8 = %DEC(DJ)
     C                   EVAL      R = 'dec dj ' + %CHAR(N8)
     C     R             DSPLY
     C                   EVAL      R = 'dt ' + %CHAR(DT)
     C     R             DSPLY
     C                   SETON                                        LR
