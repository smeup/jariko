      * NATIVE176: %CHAR of sums, differences, products and negations
      * with array elements among their operands, in a loop. Run by
      * NativeRuntimeTest.charOfExpressionsWithElements, which expects
      * the same output on both runtimes (values in the comments) and
      * no statement left to the old runtime.
      *
      * RPG notes: see NATIVE175 (D = declarations, 5 2 = 5 digits, 2
      * of them decimals; DS = data structure, its fields follow it;
      * DO n K ... ENDDO = loop with K from 1 to n; DSPLY = the output
      * the test asserts on; SETON LR = end of program). DIM(n) = an
      * array of n elements, X(I) = element I;
      * 9P 3 = packed with 3 decimals, 4S 1 = zoned with 1 decimal.
      * %CHAR(N) = the number as text, with as many decimals as the
      * value the old runtime computes: an element counts with the
      * decimals of its value, and a blank zoned element (FZ(2), never
      * set in the data structure) is a 0 without decimals.
     DP                S              9P 3 DIM(3)
     DN                S              5  0 DIM(3)
     DA                S              5  2 INZ(2.5)
     DDS1              DS
     D FZ                             4S 1 DIM(2)
     DK                S              3  0
     DR                S             80    VARYING
     C                   EVAL      P(1) = 1.5
     C                   EVAL      P(2) = -0.125
     C                   EVAL      N(1) = -7
     C                   EVAL      N(3) = 40
     C                   EVAL      FZ(1) = 9.5
      * One line per K, each value in brackets: P(K) + A, N(K) * P(1),
      * minus P(K), P(1) - N(1) * K, N(1) + N(3), N(K) * K + 1,
      * FZ(2) + 1, FZ(2) + FZ(1) * K:
      * [4.000][-10.500][-1.500][8.500][33][-6][1][9.5]
      * [2.375][.000][.125][15.500][33][1][1][19.0]
      * [2.500][60.000][.000][22.500][33][121][1][28.5]
     C                   DO        3             K
     C                   EVAL      R = '[' + %CHAR(P(K) + A) +
     C                             '][' + %CHAR(N(K) * P(1)) +
     C                             '][' + %CHAR(- P(K)) +
     C                             '][' + %CHAR(P(1) - N(1) * K) +
     C                             '][' + %CHAR(N(1) + N(3)) +
     C                             '][' + %CHAR(N(K) * K + 1) +
     C                             '][' + %CHAR(FZ(2) + 1) +
     C                             '][' + %CHAR(FZ(2) + FZ(1) * K) + ']'
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
