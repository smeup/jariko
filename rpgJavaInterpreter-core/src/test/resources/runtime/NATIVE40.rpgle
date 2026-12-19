      * CLEAR of an array of strings, natively: every element becomes
      * blanks, and changing one afterwards leaves the others blank. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same (expected values in the comments). RPG notes:
      * fixed format, D = declarations (4 DIM(3) = array of three
      * 4-character elements), C = code. CLEAR ARR = every element back to
      * blanks. EVAL = assignment, ARR(2) = second element, + of strings
      * joins them, %SUBST(S:P:N) = N characters of S from P, %LOOKUP =
      * index of an element equal to a value, %CHAR = number as text, FOR =
      * loop, DSPLY = displayed output (what the test checks), SETON LR =
      * end of program.
     DARR              S              4    DIM(3)
     DN                S              3  0
     DR                S             40    VARYING
      * Three times: fill ARR, clear it, then set the 2nd element and
      * change part of the 3rd: [    |AB|  CD] each time (jariko keeps
      * the element assigned whole as AB, without its padding), then the
      * blank element is the 1st: 1
     C                   FOR       N = 1 TO 3
     C                   EVAL      ARR(1) = 'WXYZ'
     C                   EVAL      ARR(2) = 'WXYZ'
     C                   EVAL      ARR(3) = 'WXYZ'
     C                   CLEAR                   ARR
     C                   EVAL      ARR(2) = 'AB'
     C                   EVAL      %SUBST(ARR(3):3:2) = 'CD'
     C                   EVAL      R = '[' + ARR(1) + '|' + ARR(2)
     C                   EVAL      R = R + '|' + ARR(3) + ']'
     C     R             DSPLY
     C                   ENDFOR
     C                   EVAL      R = %CHAR(%LOOKUP(' ' : ARR))
     C     R             DSPLY
     C                   SETON                                        LR
