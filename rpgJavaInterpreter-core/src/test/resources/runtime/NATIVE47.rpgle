      * SORTA, XFOOT and RESET, natively. Run by NativeRuntimeTest, with the
      * native runtime off and on: the output must be the same (expected
      * values in the comments). RPG notes: fixed format, D = declarations
      * (DIM(n) = array of n elements, DESCEND = kept in descending order,
      * INZ = initial value, VARYING = only its current characters), C =
      * code. SORTA A = sort A; XFOOT A S = sum of the elements of A in S;
      * RESET X = X back to its initial value. Z-ADD 5 T, with a length in
      * columns 64-68, defines T. EVAL = assignment, + of strings joins
      * them, %CHAR = number as text, FOR = loop, DSPLY = displayed output
      * (what the test checks), SETON LR = end of program.
     DA                S              3  0 DIM(4)
     DZ                S              3  0 DIM(4) DESCEND
     DP                S              5  2 DIM(3)
     DS                S              7  1
     DN                S              5  0 INZ(42)
     DC                S              4    INZ('INIT')
     DV                S              8    VARYING INZ('VAR')
     DK                S              3  0
     DR                S             40    VARYING
     C                   FOR       K = 1 TO 2
      * SORTA of 30 10 40 20: 10 20 30 40; DESCEND: 40 30 20 10 (twice)
     C                   EVAL      A(1) = 30
     C                   EVAL      A(2) = 10
     C                   EVAL      A(3) = 40
     C                   EVAL      A(4) = 20
     C                   EVAL      Z(1) = 30
     C                   EVAL      Z(2) = 10
     C                   EVAL      Z(3) = 40
     C                   EVAL      Z(4) = 20
     C                   SORTA     A
     C                   SORTA     Z
     C                   EVAL      R = %CHAR(A(1)) + %CHAR(A(2))
     C                   EVAL      R = R + %CHAR(A(3)) + %CHAR(A(4))
     C                   EVAL      R = R + ' ' + %CHAR(Z(1)) + %CHAR(Z(2))
     C                   EVAL      R = R + %CHAR(Z(3)) + %CHAR(Z(4))
     C     R             DSPLY
      * XFOOT of 1.25 2.50 3.75 into one decimal: 7.5 (twice)
     C                   EVAL      P(1) = 1.25
     C                   EVAL      P(2) = 2.50
     C                   EVAL      P(3) = 3.75
     C                   XFOOT     P             S
     C                   EVAL      R = %CHAR(S)
     C     R             DSPLY
      * RESET after changing them: 42 INIT [VAR]; T (defined by Z-ADD)
      * goes back to 0 (twice)
     C                   EVAL      N = 7
     C                   EVAL      C = 'XXXX'
     C                   EVAL      V = 'CHANGED'
     C                   Z-ADD     5             T                 3 0
     C                   RESET                   N
     C                   RESET                   C
     C                   RESET                   V
     C                   RESET                   T
     C                   EVAL      R = %CHAR(N) + ' ' + C + ' [' + V + ']'
     C                   EVAL      R = R + ' ' + %CHAR(T)
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
