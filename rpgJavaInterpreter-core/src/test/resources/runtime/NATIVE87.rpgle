      * %CHAR of built-in functions that give integers, natively. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same. RPG notes: fixed format, D = declarations (S:
      * string of 5; A: array of 3 strings of 1; P: number with 1
      * decimal; R: varying string), C = code. %CHAR = a number as text;
      * %LEN = length; %TRIM = without blanks at both ends; %SCAN(X:S) =
      * position of X in S; %LOOKUP(X:A) = index of X in A; %REM, %DIV =
      * remainder and quotient; %ELEM = number of elements; %SIZE = size
      * in bytes; %CHECK(X:S) = first position of S with a character not
      * in X; %INT = integer part; %INTH = rounded integer; + of strings
      * joins them; EVAL = assignment; DO = counted loop; DSPLY =
      * displayed output (what the test checks); SETON LR = end of
      * program.
     DS                S              5    INZ('abc')
     DA                S              1    DIM(3)
     DP                S              3  1 INZ(7.5)
     DR                S             60    VARYING
     C                   EVAL      A(2) = 'b'
      * Twice: 3 3 2 -1 -3 3 5 3 7 8
     C                   DO        2
     C                   EVAL      R = %CHAR(%LEN(%TRIM(S))) + ' ' +
     C                             %CHAR(%SCAN('c':S)) + ' ' +
     C                             %CHAR(%LOOKUP('b':A)) + ' ' +
     C                             %CHAR(%REM(-10:3)) + ' ' +
     C                             %CHAR(%DIV(-10:3)) + ' ' +
     C                             %CHAR(%ELEM(A)) + ' ' +
     C                             %CHAR(%SIZE(S)) + ' ' +
     C                             %CHAR(%CHECK('ab':S)) + ' ' +
     C                             %CHAR(%INT(P)) + ' ' +
     C                             %CHAR(%INTH(P))
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
