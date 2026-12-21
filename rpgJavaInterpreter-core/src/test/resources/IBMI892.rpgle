     DV                S              5    VARYING INZ('ab')
     DT                S             10    VARYING
     DC1               S              5    INZ('ab')
     DA                S              5    VARYING DIM(2)
     D DS1             DS
     D  VF                            5    VARYING INZ('ab')
     D  CF                            3    INZ('abc')
     D  NF                            5  0 INZ(7)
     DW                S              8    VARYING(4)
     DFA               S              4    DIM(2)
     DR                S             60    VARYING
     C                   EVAL      V = 'ab'
     C                   CLEAR                   V
     C                   EVAL      R = 'K01 ' + %CHAR(%LEN(V)) + '[' + V + ']'
     C     R             DSPLY
     C                   EVAL      V = 'cd'
     C                   CLEAR                   V
     C                   EVAL      R = 'K02 ' + %CHAR(%LEN(V)) + '[' + V + ']'
     C     R             DSPLY
     C                   EVAL      V = 'ab'
     C                   CLEAR                   V
     C                   EVAL      V = V + 'x'
     C                   EVAL      R = 'K03 ' + %CHAR(%LEN(V)) + '[' + V + ']'
     C     R             DSPLY
     C                   EVAL      V = 'ab'
     C                   CLEAR                   V
     C                   EVAL      T = V + 'x'
     C                   EVAL      R = 'K04 ' + %CHAR(%LEN(T)) + '[' + T + ']'
     C     R             DSPLY
     C                   EVAL      C1  = 'ab'
     C                   CLEAR                   C1
     C                   EVAL      R = 'K05 ' + %CHAR(%LEN(C1)) + '[' + C1 + ']'
     C     R             DSPLY
     C                   EVAL      A(1) = 'cd'
     C                   EVAL      A(2) = 'ef'
     C                   CLEAR                   A
     C                   EVAL      T = A(1)
     C                   EVAL      R = 'K06 ' + %CHAR(%LEN(T)) + '[' + T + ']'
     C     R             DSPLY
     C                   EVAL      T = A(2)
     C                   EVAL      R = 'K07 ' + %CHAR(%LEN(T)) + '[' + T + ']'
     C     R             DSPLY
     C                   EVAL      A(1) = 'cd'
     C                   EVAL      A(2) = 'ef'
     C                   CLEAR                   A(1)
     C                   EVAL      T = A(1)
     C                   EVAL      R = 'K08 ' + %CHAR(%LEN(T)) + '[' + T + ']'
     C     R             DSPLY
     C                   EVAL      T = A(2)
     C                   EVAL      R = 'K09 ' + %CHAR(%LEN(T)) + '[' + T + ']'
     C     R             DSPLY
     C                   EVAL      VF = 'ab'
     C                   EVAL      CF = 'abc'
     C                   EVAL      NF = 7
     C                   CLEAR                   DS1
     C                   EVAL      R = 'K11 ' + %CHAR(%LEN(CF)) + '[' + CF + ']'
     C     R             DSPLY
     C                   EVAL      R = 'K12 ' + %CHAR(NF)
     C     R             DSPLY
     C                   EVAL      V = 'ab'
     C                   EVAL      V = *BLANKS
     C                   EVAL      R = 'K16 ' + %CHAR(%LEN(V)) + '[' + V + ']'
     C     R             DSPLY
     C                   EVAL      V = 'zz'
     C                   RESET                   V
     C                   EVAL      R = 'K17 ' + %CHAR(%LEN(V)) + '[' + V + ']'
     C     R             DSPLY
     C                   EVAL      T = 'qq'
     C                   RESET                   T
     C                   EVAL      R = 'K18 ' + %CHAR(%LEN(T)) + '[' + T + ']'
     C     R             DSPLY
     C                   EVAL      W = 'abcdefgh'
     C                   CLEAR                   W
     C                   EVAL      R = 'K19 ' + %CHAR(%LEN(W)) + '[' + W + ']'
     C     R             DSPLY
     C                   EVAL      V = 'abcde'
     C                   CLEAR                   V
     C                   EVAL      R = 'K21 ' + %CHAR(%LEN(V)) + '[' + V + ']'
     C     R             DSPLY
     C                   EVAL      V = 'ab'
     C                   EXSR      SUBR1
     C                   EVAL      R = 'K20 ' + %CHAR(%LEN(V)) + '[' + V + ']'
     C     R             DSPLY
     C                   EVAL      FA(1) = 'ab'
     C                   EVAL      FA(2) = 'cd'
     C                   CLEAR                   FA
     C                   EVAL      R = 'K22 [' + FA(1) + '][' + FA(2) + ']'
     C     R             DSPLY
     C                   EVAL      V = 'ab'
     C                   CLEAR                   V
     C                   EVAL      R = 'K23 ' + %CHAR(%SIZE(V))
     C                   EVAL      R = R + ' ' + %CHAR(%LEN(V))
     C     R             DSPLY
     C                   SETON                                        LR
     C     SUBR1         BEGSR
     C                   CLEAR                   V
     C                   ENDSR
