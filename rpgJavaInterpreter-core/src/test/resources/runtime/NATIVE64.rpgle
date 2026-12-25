      * %CHAR of array elements, natively. Run by NativeRuntimeTest, with
      * the native runtime off and on: the output must be the same. RPG
      * notes: fixed format, D = declarations: A, P and Z are arrays (DIM =
      * number of elements; P packed and Z zoned, with decimals); DS = data
      * structure, with the arrays FZ and FP and the number FY as fields.
      * C = code. EVAL = assignment; X(I) = element I of the array X;
      * %CHAR = a number as a string; + of strings joins them; FOR = loop;
      * DSPLY = displayed output (what the test checks); SETON LR = end of
      * program. A blank zoned element gives 0, a blank zoned field .0.
     DA                S              5  0 DIM(3)
     DP                S              9P 3 DIM(3)
     DZ                S              7S 2 DIM(3)
     DDS1              DS
     D FZ                             4S 1 DIM(2)
     D FP                             6P 2 DIM(2)
     D FY                             4S 1
     DI                S              3  0
     DK                S              3  0
     DR                S             80    VARYING
     C                   FOR       K = 1 TO 2
      * Elements set, one left at its initial value, then displayed
      * (jariko stores some negative values ending in 0 wrongly in a
      * packed field of a data structure, issue #882: -3.25 is not one)
     C                   EVAL      A(2) = -42 * K
     C                   EVAL      P(1) = 1.5
     C                   EVAL      P(3) = -0.125
     C                   EVAL      Z(2) = 12345.6
     C                   EVAL      FZ(1) = 9.5
     C                   EVAL      FP(2) = -3.25
     C                   EVAL      R = %CHAR(A(1)) + '/' + %CHAR(A(2))
     C                   FOR       I = 1 TO 3
     C                   EVAL      R = R + '/' + %CHAR(P(I)) + '/' + %CHAR(Z(I))
     C                   ENDFOR
     C     R             DSPLY
     C                   EVAL      R = %CHAR(FZ(1)) + '/' + %CHAR(FZ(2))
     C                   EVAL      R = R + '/' + %CHAR(FP(2)) + '/' + %CHAR(FY)
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
