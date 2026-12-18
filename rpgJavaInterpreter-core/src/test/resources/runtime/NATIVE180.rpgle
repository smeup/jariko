      * NATIVE180: %CHAR of divisions, in a loop. Run by
      * NativeRuntimeTest.charOfDivisions, which expects the same
      * output on both runtimes (values in the comments) and no
      * statement left to the old runtime.
      *
      * RPG notes: see NATIVE175 and NATIVE176 (D = declarations,
      * 5 2 = 5 digits, 2 of them decimals; DIM(n) = an array of n
      * elements, X(I) = element I; DO n K ... ENDDO = loop with K from
      * 1 to n; DSPLY = the output the test asserts on; SETON LR = end
      * of program). A / B is computed with up to 34 significant
      * digits (the rest dropped when written), keeping the decimals of
      * A when it is exact (7.50 / 1 = 7.50). %CHAR(A / B) writes it
      * with at least 10 decimals (zeros added); %CHAR(1 + A / B)
      * writes the sum as it is.
     DP                S              9P 3 DIM(3)
     DA                S              5  2 INZ(7.5)
     DN                S              5  0 INZ(-10)
     DK                S              3  0
     DR                S            200    VARYING
     C                   EVAL      P(1) = 0.5
     C                   EVAL      P(2) = -4.25
     C                   EVAL      P(3) = 3
      * One line per K, each value in brackets: A / K, N / K,
      * P(K) / 4, N / A, 1 + A / K, (N / K) / 2:
      * [7.5000000000][-10.0000000000][.1250000000]
      *   [-1.333333333333333333333333333333333][8.50]
      *   [-5.0000000000]
      * [3.7500000000][-5.0000000000][-1.0625000000]
      *   [-1.333333333333333333333333333333333][4.75]
      *   [-2.5000000000]
      * [2.5000000000][-3.333333333333333333333333333333333]
      *   [.7500000000][-1.333333333333333333333333333333333]
      *   [3.50][-1.666666666666666666666666666666666]
     C                   DO        3             K
     C                   EVAL      R = '[' + %CHAR(A / K) +
     C                             '][' + %CHAR(N / K) +
     C                             '][' + %CHAR(P(K) / 4) +
     C                             '][' + %CHAR(N / A) +
     C                             '][' + %CHAR(1 + A / K) +
     C                             '][' + %CHAR((N / K) / 2) + ']'
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
