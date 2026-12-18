      * EVAL(H) on any expression (jariko #934), compound operators
      * with a division (jariko #946)
     DA                S              7  3 INZ(-23.295)
     DP                S              7  3 INZ(23.295)
     DB                S              7  2 INZ(7.05)
     DC                S              7  4 INZ(-10.1)
     DE                S              7  4 INZ(10.1)
     DV                S              7  4 INZ(3)
     DR                S              5  1
     DQ                S              5P 1
     DI                S             10I 0
     DX                S              7  2
     DY                S              7  2
     DO                S             40    VARYING
     C                   EVAL(H)   R = A
     C                   EVAL      O = 'H01-' + %CHAR(R)
     C     O             DSPLY
     C                   EVAL(H)   R = B * 1
     C                   EVAL      O = 'H02-' + %CHAR(R)
     C     O             DSPLY
     C                   EVAL(H)   R = B / 1
     C                   EVAL      O = 'H03-' + %CHAR(R)
     C     O             DSPLY
     C                   EVAL(H)   R = P
     C                   EVAL      O = 'H04-' + %CHAR(R)
     C     O             DSPLY
     C                   EVAL(H)   R = A + 0
     C                   EVAL      O = 'H05-' + %CHAR(R)
     C     O             DSPLY
     C                   EVAL(H)   R = B * 3
     C                   EVAL      O = 'H06-' + %CHAR(R)
     C     O             DSPLY
     C                   EVAL(H)   R = -B
     C                   EVAL      O = 'H07-' + %CHAR(R)
     C     O             DSPLY
     C                   EVAL(H)   R = 7.05
     C                   EVAL      O = 'H08-' + %CHAR(R)
     C     O             DSPLY
     C                   EVAL(H)   R = B - 0.01
     C                   EVAL      O = 'H09-' + %CHAR(R)
     C     O             DSPLY
     C                   EVAL(H)   I = B
     C                   EVAL      O = 'H10-' + %CHAR(I)
     C     O             DSPLY
     C                   EVAL(H)   I = B + 0.45
     C                   EVAL      O = 'H11-' + %CHAR(I)
     C     O             DSPLY
     C                   EVAL(H)   I = -B - 0.45
     C                   EVAL      O = 'H12-' + %CHAR(I)
     C     O             DSPLY
     C                   EVAL(H)   Q = A
     C                   EVAL      O = 'H13-' + %CHAR(Q)
     C     O             DSPLY
     C                   EVAL      R = 1
     C                   EVAL(H)   R += 0.05
     C                   EVAL      O = 'H14-' + %CHAR(R)
     C     O             DSPLY
     C                   EVAL      R = A
     C                   EVAL      O = 'H15-' + %CHAR(R)
     C     O             DSPLY
     C                   EVAL      X = 5
     C                   EVAL      X += C / V
     C                   EVAL      O = 'D01-' + %CHAR(X)
     C     O             DSPLY
     C                   EVAL      Y = 5
     C                   EVAL      Y = Y + C / V
     C                   EVAL      O = 'D02-' + %CHAR(Y)
     C     O             DSPLY
     C                   EVAL      X = 5
     C                   EVAL      X -= C / V
     C                   EVAL      O = 'D03-' + %CHAR(X)
     C     O             DSPLY
     C                   EVAL      X = 2
     C                   EVAL      X *= C / V
     C                   EVAL      O = 'D04-' + %CHAR(X)
     C     O             DSPLY
     C                   EVAL      X = 2
     C                   EVAL(H)   X *= E / V
     C                   EVAL      O = 'D05-' + %CHAR(X)
     C     O             DSPLY
     C                   EVAL(H)   X = E / V
     C                   EVAL      O = 'D06-' + %CHAR(X)
     C     O             DSPLY
     C                   EVAL      X = C / V
     C                   EVAL      O = 'D07-' + %CHAR(X)
     C     O             DSPLY
     C                   EVAL(H)   X = 1 + E / V
     C                   EVAL      O = 'D08-' + %CHAR(X)
     C     O             DSPLY
     C                   EVAL      X = 1 + E / V
     C                   EVAL      O = 'D09-' + %CHAR(X)
     C     O             DSPLY
     C                   SETON                                        LR
