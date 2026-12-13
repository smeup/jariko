      * %LEN and %SIZE of variables, natively. Run by NativeRuntimeTest,
      * with the native runtime off and on: the output must be the same.
      * RPG notes: fixed format, D = declarations (VARYING = a string with
      * its own current length, P = packed decimal, S = zoned decimal,
      * DIM = array, DS = data structure), C = code. %LEN(X) = the length
      * of X, %SIZE(X) = its size in bytes. EVAL = assignment, EXSR/BEGSR
      * = subroutine call, %CHAR = number as text, + of strings joins
      * them, FOR = loop, DSPLY = displayed output (what the test checks),
      * SETON LR = end of program.
     DS                S              7
     DV                S              9    VARYING
     DP                S              7P 2
     DZ                S              5S 0
     DA                S              4  0 DIM(3)
     DDS1              DS
     D F1                             3
     D F2                             4P 0
     DN                S              5  0
     DK                S              3  0
     DR                S             60    VARYING
     C                   FOR       K = 1 TO 2
      * V grows from empty to AB then to ABCDE: -7-0-2-5
     C                   EVAL      R = ''
     C                   EVAL      V = ''
     C                   EVAL      N = %LEN(S)
     C                   EXSR      APPEND
     C                   EVAL      N = %LEN(V)
     C                   EXSR      APPEND
     C                   EVAL      V = 'AB'
     C                   EVAL      N = %LEN(V)
     C                   EXSR      APPEND
     C                   EVAL      V = V + 'CDE'
     C                   EVAL      N = %LEN(V)
     C                   EXSR      APPEND
     C     R             DSPLY
      * %LEN of numbers gives their bytes, as jariko does (on IBM i, their
      * digits: 7 for P); %SIZE: S 7, V 9 + 2 for its length, P 4, Z 5,
      * A 3 x 4, DS1 3 + 3: -4-5-7-11-4-5-12-6
     C                   EVAL      R = ''
     C                   EVAL      N = %LEN(P)
     C                   EXSR      APPEND
     C                   EVAL      N = %LEN(Z)
     C                   EXSR      APPEND
     C                   EVAL      N = %SIZE(S)
     C                   EXSR      APPEND
     C                   EVAL      N = %SIZE(V)
     C                   EXSR      APPEND
     C                   EVAL      N = %SIZE(P)
     C                   EXSR      APPEND
     C                   EVAL      N = %SIZE(Z)
     C                   EXSR      APPEND
     C                   EVAL      N = %SIZE(A)
     C                   EXSR      APPEND
     C                   EVAL      N = %SIZE(DS1)
     C                   EXSR      APPEND
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
      * APPEND: adds - and N to R
     C     APPEND        BEGSR
     C                   EVAL      R = R + '-' + %CHAR(N)
     C                   ENDSR
