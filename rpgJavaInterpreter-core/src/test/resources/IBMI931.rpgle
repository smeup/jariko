      * %EDITC with edit codes X and Y (jariko #931)
      * No x'D0' check of the IBM i proof: jariko has no hex literals
     DX5               S              5  0
     DX52              S              5  2
     DR                S             40    VARYING
     DY3               S              3  0
     DY4               S              4  0
     DY5               S              5  0
     DY6               S              6  0
     DY7               S              7  0
     DY8               S              8  0
     DY9               S              9  0
     C                   EVAL      X5 = -123
     C                   EVAL      R = 'X1-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = 0
     C                   EVAL      R = 'X2-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = 123
     C                   EVAL      R = 'X3-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = -1
     C                   EVAL      R = 'X4-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = -12345
     C                   EVAL      R = 'X5-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = 12345
     C                   EVAL      R = 'X6-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = -10
     C                   EVAL      R = 'X7-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = -11
     C                   EVAL      R = 'X8-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = -12
     C                   EVAL      R = 'X9-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = -13
     C                   EVAL      R = 'X10-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = -14
     C                   EVAL      R = 'X11-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = -15
     C                   EVAL      R = 'X12-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = -16
     C                   EVAL      R = 'X13-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = -17
     C                   EVAL      R = 'X14-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = -18
     C                   EVAL      R = 'X15-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X5 = -19
     C                   EVAL      R = 'X16-[' + %EDITC(X5:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X52 = -12.34
     C                   EVAL      R = 'X17-[' + %EDITC(X52:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X52 = 12.34
     C                   EVAL      R = 'X18-[' + %EDITC(X52:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X52 = -0.05
     C                   EVAL      R = 'X19-[' + %EDITC(X52:'X') + ']'
     C     R             DSPLY
     C                   EVAL      X52 = 0
     C                   EVAL      R = 'X20-[' + %EDITC(X52:'X') + ']'
     C     R             DSPLY
     C                   EVAL      Y3 = 1
     C                   EVAL      R = 'Y3=1-[' + %EDITC(Y3:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y3 = 12
     C                   EVAL      R = 'Y3=12-[' + %EDITC(Y3:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y3 = 123
     C                   EVAL      R = 'Y3=123-[' + %EDITC(Y3:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y4 = 1
     C                   EVAL      R = 'Y4=1-[' + %EDITC(Y4:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y4 = 123
     C                   EVAL      R = 'Y4=123-[' + %EDITC(Y4:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y4 = 1234
     C                   EVAL      R = 'Y4=1234-[' + %EDITC(Y4:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y5 = 1
     C                   EVAL      R = 'Y5=1-[' + %EDITC(Y5:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y5 = 123
     C                   EVAL      R = 'Y5=123-[' + %EDITC(Y5:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y5 = 12345
     C                   EVAL      R = 'Y5=12345-[' + %EDITC(Y5:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y6 = 0
     C                   EVAL      R = 'Y6=0-[' + %EDITC(Y6:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y6 = 1
     C                   EVAL      R = 'Y6=1-[' + %EDITC(Y6:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y6 = 11
     C                   EVAL      R = 'Y6=11-[' + %EDITC(Y6:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y6 = 123
     C                   EVAL      R = 'Y6=123-[' + %EDITC(Y6:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y6 = 1234
     C                   EVAL      R = 'Y6=1234-[' + %EDITC(Y6:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y6 = 12345
     C                   EVAL      R = 'Y6=12345-[' + %EDITC(Y6:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y6 = 123456
     C                   EVAL      R = 'Y6=123456-[' + %EDITC(Y6:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y6 = -11
     C                   EVAL      R = 'Y6=-11-[' + %EDITC(Y6:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y7 = 1
     C                   EVAL      R = 'Y7=1-[' + %EDITC(Y7:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y7 = 1234567
     C                   EVAL      R = 'Y7=1234567-[' + %EDITC(Y7:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y8 = 1
     C                   EVAL      R = 'Y8=1-[' + %EDITC(Y8:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y8 = 11
     C                   EVAL      R = 'Y8=11-[' + %EDITC(Y8:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y8 = 12345678
     C                   EVAL      R = 'Y8=12345678-[' + %EDITC(Y8:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y9 = 1
     C                   EVAL      R = 'Y9=1-[' + %EDITC(Y9:'Y') + ']'
     C     R             DSPLY
     C                   EVAL      Y9 = 123456789
     C                   EVAL      R = 'Y9=123456789-[' + %EDITC(Y9:'Y') + ']'
     C     R             DSPLY
     C                   SETON                                        LR
