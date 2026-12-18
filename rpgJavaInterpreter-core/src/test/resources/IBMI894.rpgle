      * %LOOKUP (exact match) on ASCEND / DESCEND arrays (jariko #894)
     DA                S              3  0 DIM(5) ASCEND
     DD                S              3  0 DIM(5) DESCEND
     DAD               S              3  0 DIM(5) ASCEND
     DDS1              DS
     DSA                              3  0 DIM(5) ASCEND
     DSD                              3  0 DIM(5) DESCEND
     DZ                S              3  0
     DI                S              3  0
     DR                S             40    VARYING
     C                   EVAL      A(1) = 10
     C                   EVAL      D(1) = 50
     C                   EVAL      SA(1) = 10
     C                   EVAL      SD(1) = 50
     C                   EVAL      A(2) = 20
     C                   EVAL      D(2) = 40
     C                   EVAL      SA(2) = 20
     C                   EVAL      SD(2) = 40
     C                   EVAL      A(3) = 30
     C                   EVAL      D(3) = 30
     C                   EVAL      SA(3) = 30
     C                   EVAL      SD(3) = 30
     C                   EVAL      A(4) = 40
     C                   EVAL      D(4) = 20
     C                   EVAL      SA(4) = 40
     C                   EVAL      SD(4) = 20
     C                   EVAL      A(5) = 50
     C                   EVAL      D(5) = 10
     C                   EVAL      SA(5) = 50
     C                   EVAL      SD(5) = 10
     C                   EVAL      AD(1) = 10
     C                   EVAL      AD(2) = 20
     C                   EVAL      AD(3) = 20
     C                   EVAL      AD(4) = 20
     C                   EVAL      AD(5) = 30
     C                   EVAL      R = 'E01'
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(10:A))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(30:A))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(50:A))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(40:A))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(5:A))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(25:A))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(55:A))
     C     R             DSPLY
     C                   EVAL      R = 'E02'
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(10:D))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(30:D))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(50:D))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(40:D))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(5:D))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(25:D))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(55:D))
     C     R             DSPLY
     C                   EVAL      R = 'E03'
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(10:SA))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(30:SA))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(50:SA))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(40:SA))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(5:SA))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(25:SA))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(55:SA))
     C     R             DSPLY
     C                   EVAL      R = 'E04'
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(10:SD))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(30:SD))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(50:SD))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(40:SD))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(5:SD))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(25:SD))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(55:SD))
     C     R             DSPLY
     C                   EVAL      R = 'E05'
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(20:AD))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(10:AD))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(30:AD))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(15:AD))
     C     R             DSPLY
     C                   EVAL      R = 'E06-' + %CHAR(%LOOKUP(20:A:3))
     C                   EVAL      R = R + '-' + %CHAR(%LOOKUP(40:A:3))
     C     R             DSPLY
     C                   EVAL      Z = 40
     C                   EVAL      I = 1
     C     Z             LOOKUP    A(I)                                   50
     C                   EVAL      R = 'E07-' + %CHAR(I) + '-' + %CHAR(*IN50)
     C     R             DSPLY
     C                   EVAL      Z = 20
     C                   EVAL      I = 1
     C     Z             LOOKUP    AD(I)                                  50
     C                   EVAL      R = 'E08-' + %CHAR(I) + '-' + %CHAR(*IN50)
     C     R             DSPLY
     C                   SETON                                        LR
