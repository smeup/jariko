      * %EDITW (a number formatted with an edit word), natively. The edit word
      * gives the place of each digit (blank), the characters put between them
      * (here . , - and :) and where zero suppression stops (0). Each value has
      * its first significant digit to the left of every constant, or a 0 stop
      * before them: the old runtime keeps constants to the left of the first
      * significant digit (issue #888). P is assigned a whole number, which the
      * old runtime holds without decimals: the result must not depend on that.
      * Q is named by a statement left to the old runtime in the loop (the one
      * with %SQRT, which the test keeps there), so the old runtime holds it.
      * Run by NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same. RPG notes: fixed format, D = declarations (numbers:
      * digits and decimals; R: varying string), C = code. %EDITW = edit with an
      * edit word; %SQRT = square root; + of strings joins them; EVAL =
      * assignment; DO = counted loop; DSPLY = displayed output (what the test
      * checks); SETON LR = end of program.
     DN                S              7  2
     DI                S              6  0
     DP                S              7  2
     DQ                S              7  2 INZ(2)
     DK                S              9  0
     DR                S             80    VARYING
      * Three passes: N = 1234.56, -1234.56, 98765.43 and I = 123456, -45,
      * 0
     C                   EVAL      N = 1234.56
     C                   EVAL      I = 123456
     C                   EVAL      P = 5
     C     1             DO        3             K
     C                   EVAL      R = '[' + %EDITW(N : '    .   ,  -') +
     C                             '][' + %EDITW(N : ' 0   ,  ') + '][' +
     C                             %EDITW(I : '0  :  :  ') + '][' +
     C                             %EDITW(I : '0     -') + '][' +
     C                             %EDITW(P : '    0,  ') + ']'
     C     R             DSPLY
     C                   IF        K = 1
     C                   EVAL      N = - N
     C                   EVAL      I = -45
     C                   ELSE
     C                   EVAL      N = 98765.43
     C                   EVAL      I = 0
     C                   ENDIF
     C                   ENDDO
      * Q, held by the old runtime: 3.00, 4.00
     C                   DO        2
     C                   EVAL      Q = %SQRT(Q * Q) + 1
     C                   EVAL      R = '[' + %EDITW(Q : '    0,  ') + ']'
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
