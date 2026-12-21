     DR                S             50    VARYING
     DU                S             50    VARYING
     DU5               S              5    VARYING
     DT                S             60    VARYING
     DF5               S              5
     DS                S             70    VARYING
     D DS1             DS
     D  DF                            4    INZ('abcd')
     C                   EVAL      R = DS1
     C                   EVAL      T = R + '<'
     C                   EVAL      S = 'A01 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      F5 = 'ab'
     C                   EVAL      R = F5
     C                   EVAL      T = R + '<'
     C                   EVAL      S = 'A02 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      F5 = 'ab'
     C                   EVAL      R = %TRIM(F5)
     C                   EVAL      T = R + '<'
     C                   EVAL      S = 'A03 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      F5 = 'ab'
     C                   EVAL      R = %SUBST(F5:1:3)
     C                   EVAL      T = R + '<'
     C                   EVAL      S = 'A04 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      U = 'y '
     C                   EVAL      R = U
     C                   EVAL      T = R + '<'
     C                   EVAL      S = 'A05 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      U5 = *BLANKS
     C                   EVAL      T = U5 + '<'
     C                   EVAL      S = 'A06 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      F5 = 'ab'
     C                   EVAL      R = F5 + 'c'
     C                   EVAL      T = R + '<'
     C                   EVAL      S = 'A07 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      R = %TRIMR('x  ')
     C                   EVAL      T = R + '<'
     C                   EVAL      S = 'A08 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      R = %CHAR(12)
     C                   EVAL      T = R + '<'
     C                   EVAL      S = 'A09 [' + T + ']'
     C     S             DSPLY
     C                   EVAL      R = 'x ' + 'y '
     C                   EVAL      T = R + '<'
     C                   EVAL      S = 'A10 [' + T + ']'
     C     S             DSPLY
     C                   SETON                                        LR
