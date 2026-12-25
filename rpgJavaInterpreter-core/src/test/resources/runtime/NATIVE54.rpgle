      * %XLATE, %REPLACE and %CHECK, natively. Run by NativeRuntimeTest,
      * with the native runtime off and on: the output must be the same
      * (expected values in the comments). RPG notes: fixed format, D =
      * declarations (VARYING = a string with its own current length; a
      * fixed string keeps its trailing blanks), C = code. %XLATE(F:T:S:P)
      * = S with each character of F turned into the one of T at the same
      * place, from position P; %REPLACE(R:S:P:N) = S with N characters
      * from P replaced by R (without N, as many as R has; without P, from
      * the start); %CHECK(C:S:P) = the first position of S, from P, of a
      * character not in C, 0 if none. EVAL = assignment, %CHAR = number
      * as text, + of strings joins them, FOR = loop, DSPLY = displayed
      * output (what the test checks), SETON LR = end of program.
     DS                S              6    INZ('aabbcc')
     DF                S              4    INZ('ab')
     DV                S              9    VARYING INZ('ABCDE')
     DN                S              5  0
     DP                S              3  0 INZ(2)
     DK                S              3  0
     DR                S             60    VARYING
     C                   FOR       K = 1 TO 2
      * %XLATE: AABBCC, from 3 aaBBCC, chained a->b then b->c: ccc, on
      * a fixed string with blanks [bb  ]
     C                   EVAL      R = %XLATE('abc':'ABC':S)
     C                   EVAL      R = R + '-' + %XLATE('abc':'ABC':S:3)
     C                   EVAL      R = R + '-' + %XLATE('ab':'bc':'aab')
     C                   EVAL      R = R + '-[' + %XLATE('a':'b':F) + ']'
     C     R             DSPLY
      * %REPLACE: XYbbcc, from 3 aaXYcc, insert at 3 cut to 6 aaXYbb,
      * delete 2 from P (2) of ABCDE: ADE
     C                   EVAL      R = %REPLACE('XY':S)
     C                   EVAL      R = R + '-' + %REPLACE('XY':S:3)
     C                   EVAL      R = R + '-' + %REPLACE('XY':S:3:0)
     C                   EVAL      R = R + '-' + %REPLACE('':V:P:2)
     C     R             DSPLY
      * %CHECK: 5, 0 (blanks in the set), from 3: 3, blanks of F: 3
     C                   EVAL      N = %CHECK('ab':S)
     C                   EVAL      R = %CHAR(N)
     C                   EVAL      N = %CHECK('abc ':S)
     C                   EVAL      R = R + '-' + %CHAR(N)
     C                   EVAL      N = %CHECK('a':S:3)
     C                   EVAL      R = R + '-' + %CHAR(N)
     C                   EVAL      N = %CHECK('ab':F)
     C                   EVAL      R = R + '-' + %CHAR(N)
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
