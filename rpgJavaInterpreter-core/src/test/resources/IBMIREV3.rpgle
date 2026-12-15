     DN62              S              6  2
     DN64              S              6  4
     DN52              S              5  2
     DR                S             40
     C                   EVAL      N62 = 0
     C                   EVAL      R = 'a1 [' + %EDITW(N62 : '    ,  -') + ']'
     C     R             DSPLY
     C                   EVAL      N62 = 0.05
     C                   EVAL      R = 'a2 [' + %EDITW(N62 : '    ,  -') + ']'
     C     R             DSPLY
     C                   EVAL      N62 = 1.5
     C                   EVAL      R = 'a3 [' + %EDITW(N62 : '    ,  -') + ']'
     C     R             DSPLY
     C                   EVAL      N62 = 123.45
     C                   EVAL      R = 'a4 [' + %EDITW(N62 : '    ,  -') + ']'
     C     R             DSPLY
     C                   EVAL      N62 = -7.25
     C                   EVAL      R = 'a5 [' + %EDITW(N62 : '    ,  -') + ']'
     C     R             DSPLY
     C                   EVAL      N62 = 9999.99
     C                   EVAL      R = 'a6 [' + %EDITW(N62 : '    ,  -') + ']'
     C     R             DSPLY
     C                   EVAL      N62 = -9999.99
     C                   EVAL      R = 'a7 [' + %EDITW(N62 : '    ,  -') + ']'
     C     R             DSPLY
     C                   EVAL      N62 = 0.01
     C                   EVAL      R = 'a8 [' + %EDITW(N62 : '    ,  -') + ']'
     C     R             DSPLY
     C                   EVAL      N64 = 0
     C                   EVAL      R = 'b1 [' + %EDITW(N64 : '  ,    -') + ']'
     C     R             DSPLY
     C                   EVAL      N64 = 0.0005
     C                   EVAL      R = 'b2 [' + %EDITW(N64 : '  ,    -') + ']'
     C     R             DSPLY
     C                   EVAL      N64 = 12.3456
     C                   EVAL      R = 'b3 [' + %EDITW(N64 : '  ,    -') + ']'
     C     R             DSPLY
     C                   EVAL      N64 = -0.5
     C                   EVAL      R = 'b4 [' + %EDITW(N64 : '  ,    -') + ']'
     C     R             DSPLY
     C                   EVAL      N64 = 99.9999
     C                   EVAL      R = 'b5 [' + %EDITW(N64 : '  ,    -') + ']'
     C     R             DSPLY
     C                   EVAL      N52 = 0
     C                   EVAL      R = 'c1 [' + %EDITW(N52 : '   0, -%') + ']'
     C     R             DSPLY
     C                   EVAL      N52 = 1.5
     C                   EVAL      R = 'c2 [' + %EDITW(N52 : '   0, -%') + ']'
     C     R             DSPLY
     C                   EVAL      N52 = -123.45
     C                   EVAL      R = 'c3 [' + %EDITW(N52 : '   0, -%') + ']'
     C     R             DSPLY
     C                   EVAL      N52 = 0.05
     C                   EVAL      R = 'c4 [' + %EDITW(N52 : '   0, -%') + ']'
     C     R             DSPLY
     C                   SETON                                        LR
