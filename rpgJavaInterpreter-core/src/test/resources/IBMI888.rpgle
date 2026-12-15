     DT                S              6  0
     DN                S              7  0
     DP                S             11  2
     DQ                S              6  0
     DS                S              6  0
     DR                S             40    VARYING
     C                   EVAL      T = 45
     C                   EVAL      R = %EDITW(T : '  :  :  ')
     C                   EVAL      R = 'a [' + R + ']'
     C     R             DSPLY
     C                   EVAL      N = 45
     C                   EVAL      R = %EDITW(N : '    .   ')
     C                   EVAL      R = 'b [' + R + ']'
     C     R             DSPLY
     C                   EVAL      P = 123.45
     C                   EVAL      R = %EDITW(P : '    .   .   ,  ')
     C                   EVAL      R = 'c [' + R + ']'
     C     R             DSPLY
     C                   EVAL      T = 123456
     C                   EVAL      R = %EDITW(T : '  :  :  ')
     C                   EVAL      R = 'd [' + R + ']'
     C     R             DSPLY
     C                   EVAL      T = 3456
     C                   EVAL      R = %EDITW(T : '  :  :  ')
     C                   EVAL      R = 'e [' + R + ']'
     C     R             DSPLY
     C                   EVAL      T = 45
     C                   EVAL      R = %EDITW(T : '  :  :0 ')
     C                   EVAL      R = 'f [' + R + ']'
     C     R             DSPLY
     C                   EVAL      T = 0
     C                   EVAL      R = %EDITW(T : '  :  :  ')
     C                   EVAL      R = 'g [' + R + ']'
     C     R             DSPLY
     C                   EVAL      P = 0
     C                   EVAL      R = %EDITW(P : '    .   .   ,  ')
     C                   EVAL      R = 'h [' + R + ']'
     C     R             DSPLY
     C                   EVAL      N = 45000
     C                   EVAL      R = %EDITW(N : '    .   ')
     C                   EVAL      R = 'i [' + R + ']'
     C     R             DSPLY
     C                   EVAL      Q = 45
     C                   EVAL      R = %EDITW(Q : '  .  .  ')
     C                   EVAL      R = 'j [' + R + ']'
     C     R             DSPLY
     C                   EVAL      S = 45
     C                   EVAL      R = %EDITW(S : '  .0 .  ')
     C                   EVAL      R = 'k [' + R + ']'
     C     R             DSPLY
     C                   EVAL      T = 5
     C                   EVAL      R = %EDITW(T : '  :  :0 ')
     C                   EVAL      R = 'l [' + R + ']'
     C     R             DSPLY
     C                   EVAL      S = 0
     C                   EVAL      R = %EDITW(S : '  .0 .  ')
     C                   EVAL      R = 'm [' + R + ']'
     C     R             DSPLY
     C                   EVAL      S = 123
     C                   EVAL      R = %EDITW(S : ' 0.  .  ')
     C                   EVAL      R = 'n [' + R + ']'
     C     R             DSPLY
     C                   SETON                                        LR
