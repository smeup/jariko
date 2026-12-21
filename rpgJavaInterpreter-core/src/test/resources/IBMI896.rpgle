     DR                S             50    VARYING
     DU                S             50    VARYING
     DT                S             50    VARYING
     DW                S             50    VARYING(4)
     DF3               S              3
     DF5               S              5
     DS                S             60    VARYING
     D DS1             DS
     D  DF                            4    INZ('abcd')
     DI                S              5  0
     C                   EVAL      R = 'x '
     C                   EVAL      T = R + '<'
     C                   EVAL      S = 'V01 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      R = 'x  '
     C                   EVAL      T = R + '<'
     C                   EVAL      S = 'V02 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      R = '   '
     C                   EVAL      T = R + '<'
     C                   EVAL      S = 'V03 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      R = ''
     C                   EVAL      T = R + '<'
     C                   EVAL      S = 'V04 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      R = 'x '
     C                   EVAL      U = 'y '
     C                   EVAL      T = R + U
     C                   EVAL      S = 'V05 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      R = 'x '
     C                   EVAL      F3 = 'ab '
     C                   EVAL      T = R + F3
     C                   EVAL      S = 'V06 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      F5 = 'ab'
     C                   EVAL      T = F5 + '<'
     C                   EVAL      S = 'V07 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      T = ''
     C                   EVAL      T = T + 'item '
     C                   EVAL      T = T + 'item '
     C                   EVAL      T = T + 'item '
     C                   EVAL      S = 'V08 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      R = 'x '
     C                   EVAL      T = R + DS1
     C                   EVAL      S = 'V09 [' + T + ']'
     C     S             DSPLY
     C                   SETON                                        71
     C                   EVAL      R = 'x '
     C                   EVAL      T = R + *IN71
     C                   EVAL      S = 'V10 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      W = 'x '
     C                   EVAL      T = W + '<'
     C                   EVAL      S = 'V11 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      T = 'x '
     C                   EVAL      T += '<'
     C                   EVAL      S = 'V12 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      R = 'x '
     C                   EVAL      I = %LEN(R + '<')
     C                   EVAL      S = 'V13 ' + %CHAR(I)
     C     S             DSPLY
     C                   EVAL      R = 'x '
     C                   EVAL      S = 'V14 N'
     C                   IF        R + '<' = 'x <'
     C                   EVAL      S = 'V14 Y'
     C                   ENDIF
     C     S             DSPLY
     C                   EVAL      R = 'x '
     C                   EVAL      T = R + '<' + R + '>'
     C                   EVAL      S = 'V16 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      R = 'x '
     C                   EVAL      R = R + R
     C                   EVAL      S = 'V17 [' + R + ']'
     C     S             DSPLY
     C                   SETON                                        LR
