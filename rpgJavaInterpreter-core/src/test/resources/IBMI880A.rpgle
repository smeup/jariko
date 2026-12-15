     DA                S              5S 0 DIM(3) INZ(12345)
     DB                S              5S 0 DIM(3) INZ(12345)
     DN                S              3  0 INZ(-45)
     DR                S             30
     C                   MOVE      N             A
     C                   EVAL      R = 'move1 ' + %CHAR(A(1))
     C     R             DSPLY
     C                   EVAL      R = 'move3 ' + %CHAR(A(3))
     C     R             DSPLY
     C                   MOVEL     N             B
     C                   EVAL      R = 'movel1 ' + %CHAR(B(1))
     C     R             DSPLY
     C                   EVAL      R = 'movel3 ' + %CHAR(B(3))
     C     R             DSPLY
     C                   SETON                                        LR
