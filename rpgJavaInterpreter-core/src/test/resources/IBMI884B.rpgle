     DP                S              5P 2 INZ(1.5)
     DZ                S              5S 2 INZ(1.5)
     DI                S             10I 0 INZ(7)
     DC                S              5    INZ('abcde')
     DR                S             40
     C                   EVAL      P = *ZEROS
     C                   EVAL      R = 'packed ' + %CHAR(P)
     C     R             DSPLY
     C                   Z-ADD     *ZEROS        Z
     C                   EVAL      R = 'zoned ' + %CHAR(Z)
     C     R             DSPLY
     C                   Z-ADD     *ZEROS        I
     C                   EVAL      R = 'int ' + %CHAR(I)
     C     R             DSPLY
     C                   MOVE      *ZEROS        C
     C                   EVAL      R = 'char ' + C
     C     R             DSPLY
     C                   EVAL      C = 'abcde'
     C                   MOVEL     *ZEROS        C
     C                   EVAL      R = 'charl ' + C
     C     R             DSPLY
     C                   SETON                                        LR
