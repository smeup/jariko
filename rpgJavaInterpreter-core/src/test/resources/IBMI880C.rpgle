     DA                S              3S 0 DIM(3)
     DB                S              5S 0 DIM(3) INZ(12345)
     DC                S              5S 0 DIM(3) INZ(-12345)
     DD                S              5    DIM(3) INZ('abcde')
     DE                S              5S 0 DIM(2) INZ(12345)
     DF                S              5S 0 DIM(4) INZ(11111)
     DR                S             30
     C                   EVAL      A(1) = -45
     C                   EVAL      A(2) = 7
     C                   EVAL      A(3) = -123
     C                   MOVE      A             B
     C                   EVAL      R = 'B1 ' + %CHAR(B(1))
     C     R             DSPLY
     C                   EVAL      R = 'B2 ' + %CHAR(B(2))
     C     R             DSPLY
     C                   EVAL      R = 'B3 ' + %CHAR(B(3))
     C     R             DSPLY
     C                   MOVE      A             C
     C                   EVAL      R = 'C1 ' + %CHAR(C(1))
     C     R             DSPLY
     C                   EVAL      R = 'C3 ' + %CHAR(C(3))
     C     R             DSPLY
     C                   MOVE      A             D
     C                   EVAL      R = 'D1 ' + D(1)
     C     R             DSPLY
     C                   EVAL      R = 'D3 ' + D(3)
     C     R             DSPLY
     C                   MOVE      A             E
     C                   EVAL      R = 'E1 ' + %CHAR(E(1))
     C     R             DSPLY
     C                   EVAL      R = 'E2 ' + %CHAR(E(2))
     C     R             DSPLY
     C                   MOVE      A             F
     C                   EVAL      R = 'F3 ' + %CHAR(F(3))
     C     R             DSPLY
     C                   EVAL      R = 'F4 ' + %CHAR(F(4))
     C     R             DSPLY
     C                   SETON                                        LR
