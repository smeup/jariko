      * CLEAR of arrays of numbers, natively: the old runtime holds arrays, and
      * its own assignment of blanks gives each element the blank value of its
      * type, zero. Arrays of varying strings take the same path, but are left
      * out: the old runtime fills their elements with blanks instead of
      * emptying them (issue #892). Run by NativeRuntimeTest, with the native
      * runtime off and on: the output must be the same. RPG notes: fixed
      * format, D = declarations (P: array of 3 numbers with 2 decimals; I:
      * array of 2 integers; DIM = number of elements; K: number; R: varying
      * string), C = code. CLEAR = set to blanks or zero; A(K) = element K of A;
      * %CHAR = a value as text; + of strings joins them; EVAL = assignment; DO
      * = counted loop; DSPLY = displayed output (what the test checks); SETON
      * LR = end of program.
     DP                S              7  2 DIM(3)
     DI                S              9  0 DIM(2)
     DK                S              9  0
     DR                S             80    VARYING
      * Twice: values set, shown, cleared, shown
     C     1             DO        2             K
     C                   EVAL      P(1) = 1.25 * K
     C                   EVAL      P(3) = -2.5
     C                   EVAL      I(2) = 7 * K
     C                   EVAL      R = %CHAR(P(1)) + ' ' + %CHAR(P(3)) +
     C                             ' ' + %CHAR(I(2))
     C     R             DSPLY
     C                   CLEAR                   P
     C                   CLEAR                   I
     C                   EVAL      R = %CHAR(P(1)) + ' ' + %CHAR(P(3)) +
     C                             ' ' + %CHAR(I(2))
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
