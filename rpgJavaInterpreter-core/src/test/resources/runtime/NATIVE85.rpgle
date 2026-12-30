      * %INTH (integer, half rounded) of strings and decimal numbers, natively.
      * Run by NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same. RPG notes: fixed format, D = declarations (S: fixed-
      * length string; V: varying string; P: number with 2 decimals; N: integer
      * of 30 digits; M, K, J: integers; R: varying string), C = code. %INTH =
      * the number rounded to an integer; %CHAR = a number as text; + of strings
      * joins them; EVAL = assignment; DO = counted loop; DSPLY = displayed
      * output (what the test checks); SETON LR = end of program.
     DS                S              8    INZ('12345.67')
     DV                S             10    VARYING INZ(' -2.5 ')
     DP                S              5  2 INZ(2.50)
     DN                S             30  0
     DM                S              5  0
     DK                S              5  0
     DJ                S              5  0
     DR                S             60    VARYING
      * Twice, in a loop: 12346 from S; -3 from V (in a string a half
      * rounds away from zero, as on IBM i, issue 1087); 3 from P, -2
      * from -P
     C                   DO        2
     C                   EVAL      N = %INTH(S)
     C                   EVAL      M = %INTH(V)
     C                   EVAL      K = %INTH(P)
     C                   EVAL      P = -P
     C                   EVAL      J = %INTH(P)
     C                   EVAL      P = -P
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(M) + ' ' +
     C                             %CHAR(K) + ' ' + %CHAR(J)
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
