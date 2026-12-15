     DZ1               S              5S 0
     DN                S              3  0 INZ(-45)
     DM                S              3  0 INZ(7)
     DK                S              3  0
     DC                S              5    INZ('abcde')
     DP                S              7P 2
     DR                S             30
     C                   EVAL      Z1 = 12345
     C                   MOVEL     N             Z1
     C                   EVAL      R = 'movel short ' + %CHAR(Z1)
     C     R             DSPLY
     C                   EVAL      Z1 = -12345
     C                   MOVEL     N             Z1
     C                   EVAL      R = 'movel short to neg ' + %CHAR(Z1)
     C     R             DSPLY
     C                   EVAL      Z1 = -12345
     C                   MOVE      M             Z1
     C                   EVAL      R = 'move pos to neg ' + %CHAR(Z1)
     C     R             DSPLY
     C                   EVAL      K = 9
     C                   MOVEL     N             K
     C                   EVAL      R = 'movel full ' + %CHAR(K)
     C     R             DSPLY
     C                   MOVE      N             C
     C                   EVAL      R = 'move to char ' + C
     C     R             DSPLY
     C                   EVAL      C = 'abcde'
     C                   MOVEL     N             C
     C                   EVAL      R = 'movel to char ' + C
     C     R             DSPLY
     C                   EVAL      P = 1.23
     C                   MOVE      N             P
     C                   EVAL      R = 'move to packed ' + %CHAR(P)
     C     R             DSPLY
     C                   SETON                                        LR
