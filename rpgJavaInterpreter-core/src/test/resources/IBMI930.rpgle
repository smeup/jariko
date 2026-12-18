      * %EDITC/%EDITW of expressions: digits (length of code Z) and decimals
      * (code 1) of the result (jariko #930)
      * Division (30 digits on IBM i) is not here: not changed, see the PR
     DN                S              7  2 INZ(1234.56)
     DV                S              3  1 INZ(-2.5)
     DR                S             52    VARYING
     DT                S             52    VARYING
     DL                S              5  0
     C                   EVAL      L = %LEN(%EDITC(N * 3:'Z'))
     C                   EVAL      R = 'E1-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(N * 3:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(N * 3:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(- N:'Z'))
     C                   EVAL      R = 'E2-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(- N:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(- N:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(%ABS(V):'Z'))
     C                   EVAL      R = 'E3-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(%ABS(V):'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(%ABS(V):'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(N + 0:'Z'))
     C                   EVAL      R = 'E4-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(N + 0:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(N + 0:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(N * V:'Z'))
     C                   EVAL      R = 'E5-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(N * V:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(N * V:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(- V:'Z'))
     C                   EVAL      R = 'E6-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(- V:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(- V:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(%ABS(N):'Z'))
     C                   EVAL      R = 'E7-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(%ABS(N):'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(%ABS(N):'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(N + V:'Z'))
     C                   EVAL      R = 'E8-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(N + V:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(N + V:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(N - V:'Z'))
     C                   EVAL      R = 'E9-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(N - V:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(N - V:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(V * V:'Z'))
     C                   EVAL      R = 'E10-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(V * V:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(V * V:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(2 * 3:'Z'))
     C                   EVAL      R = 'E11-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(2 * 3:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(2 * 3:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(%ABS(-2.5):'Z'))
     C                   EVAL      R = 'E12-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(%ABS(-2.5):'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(%ABS(-2.5):'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(- 2.5:'Z'))
     C                   EVAL      R = 'E13-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(- 2.5:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(- 2.5:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(N * 3 + V:'Z'))
     C                   EVAL      R = 'E14-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(N * 3 + V:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(N * 3 + V:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(N * 0.5:'Z'))
     C                   EVAL      R = 'E15-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(N * 0.5:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(N * 0.5:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(2.5 * 4:'Z'))
     C                   EVAL      R = 'E16-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(2.5 * 4:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(2.5 * 4:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(N:'Z'))
     C                   EVAL      R = 'E17-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(N:'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(N:'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      L = %LEN(%EDITC(- (N * 3):'Z'))
     C                   EVAL      R = 'E18-L' + %CHAR(L)
     C                   EVAL      T = %TRIM(%EDITC(- (N * 3):'1'))
     C                   EVAL      R = R + '-' + T
     C                   EVAL      T = %TRIM(%EDITC(- (N * 3):'Z'))
     C                   EVAL      R = R + '-' + T
     C     R             DSPLY
     C                   EVAL      R = 'W1-' + %EDITW(2 * 3:' 0 ')
     C     R             DSPLY
     C                   SETON                                        LR
