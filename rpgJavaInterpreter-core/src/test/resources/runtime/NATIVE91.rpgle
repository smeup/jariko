      * %XFOOT (sum of the elements of an array), natively. The sum has the
      * decimals of the elements. Arrays without decimals are left out: the old
      * runtime fails on them (issue #886), and the elements get only decimal
      * values: a whole number assigned to an element keeps no decimals and
      * XFOOT reads it wrong (issue #887). Run by NativeRuntimeTest, with the
      * native runtime off and on: the output must be the same. RPG notes: fixed
      * format, D = declarations (A: array of 3 numbers with 2 decimals; I:
      * array of 4 numbers with 1 decimal; DIM = number of elements; other
      * numbers: digits and decimals; R: varying string), C = code. %XFOOT = sum
      * of the elements; %CHAR = a number as text; + of strings joins them; EVAL
      * = assignment; A(K) = element K of A; IF = condition; DO = counted loop;
      * DSPLY = displayed output (what the test checks); SETON LR = end of
      * program.
     DA                S              7  2 DIM(3)
     DI                S              9  1 DIM(4)
     DK                S              9  0
     DS                S             11  2
     DT                S             11  2
     DN                S             11  1
     DR                S             80    VARYING
      * Three passes: each one changes the elements, then sums them
     C     1             DO        3             K
     C                   EVAL      A(1) = A(1) + 1.25
     C                   EVAL      A(2) = A(2) - 0.50
     C                   EVAL      A(3) = A(3) + 3
     C                   EVAL      I(K) = 10.5 * K
     C                   EVAL      I(4) = - (10.5 * K)
     C                   EVAL      I(1) = I(1) + 0.5
     C                   EVAL      S = %XFOOT(A)
     C                   EVAL      T = %XFOOT(A) + 2
     C                   EVAL      N = %XFOOT(I) - 5
     C                   EVAL      R = %CHAR(S) + ' ' + %CHAR(T) + ' ' +
     C                             %CHAR(N)
     C                   IF        %XFOOT(A) > 0
     C                   EVAL      R = R + ' Y'
     C                   ENDIF
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
