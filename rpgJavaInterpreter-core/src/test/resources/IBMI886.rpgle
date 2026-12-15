     DI                S              9  0 DIM(3) INZ(5)
     DP                S              7P 0 DIM(3) INZ(4)
     DJ                S             10I 0 DIM(3) INZ(3)
     DU                S              5U 0 DIM(3) INZ(2)
     DQ                S              7P 2 DIM(3) INZ(1.25)
     DE                S              9  0 DIM(3)
     DG                S              9  0 DIM(3)
     DN                S             11  0
     DM                S             11  2
     DR                S             30
     C                   XFOOT     I             N
     C                   EVAL      R = 'xfoot zoned ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %XFOOT(I)
     C                   EVAL      R = '%xfoot zoned ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %XFOOT(P)
     C                   EVAL      R = '%xfoot packed ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %XFOOT(J)
     C                   EVAL      R = '%xfoot int ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %XFOOT(U)
     C                   EVAL      R = '%xfoot uns ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      M = %XFOOT(Q)
     C                   EVAL      R = '%xfoot dec ' + %CHAR(M)
     C     R             DSPLY
     C                   EVAL      N = %XFOOT(E)
     C                   EVAL      R = '%xfoot empty ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      G(1) = -5
     C                   EVAL      G(2) = 5
     C                   EVAL      G(3) = -3
     C                   XFOOT     G             N
     C                   EVAL      R = 'xfoot neg ' + %CHAR(N)
     C     R             DSPLY
     C                   SETON                                        LR
