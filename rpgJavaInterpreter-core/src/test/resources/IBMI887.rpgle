     DA                S              7  1 DIM(3)
     DB                S              7P 2 DIM(2)
     DK                S              9  0 INZ(2)
     DN                S             11  1
     DM                S             11  2
     DR                S             60    VARYING
     C                   EVAL      A(1) = 20
     C                   EVAL      A(2) = 10 * K
     C                   EVAL      A(3) = 1.5
     C                   EVAL      R = %CHAR(A(1))
     C     R             DSPLY
     C                   EVAL      R = %CHAR(A(2))
     C     R             DSPLY
     C                   EVAL      R = %CHAR(A(3))
     C     R             DSPLY
     C                   XFOOT     A             N
     C                   EVAL      R = 'xfoot ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      N = %XFOOT(A)
     C                   EVAL      R = '%xfoot ' + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      B(1) = 20
     C                   EVAL      B(2) = 3
     C                   EVAL      R = %CHAR(B(1))
     C     R             DSPLY
     C                   EVAL      R = %CHAR(B(2))
     C     R             DSPLY
     C                   EVAL      M = %XFOOT(B)
     C                   EVAL      R = 'xfoot B ' + %CHAR(M)
     C     R             DSPLY
     C                   SETON                                        LR
