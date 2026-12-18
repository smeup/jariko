      * NATIVE190: MULT and DIV into and from numbers the old runtime
      * holds, natively. P, N, Q, I, M and D are named by a statement left
      * to the old runtime in the loop (the one with %SQRT, which
      * NativeRuntimeTest.multAndDivOfNumbersTheOldRuntimeHolds keeps
      * there), so the native runtime keeps no copy of them; V, W and E
      * are numbers the native runtime holds and F a field of a data
      * structure. As the old runtime does, MULT cuts the product to the
      * decimals of the target (rounds it half up with (H)) and drops the
      * integer digits the target does not have (I has 3); DIV cuts the
      * quotient to the decimals of the target (rounds it with (H)). The
      * test checks the same output on both runtimes and that no
      * statement is handed to the old runtime but the one with %SQRT
      * (values in the test).
      *
      * RPG notes: see NATIVE168; DS: a data structure, F its field. MULT:
      * result = factor 1 * factor 2 (result * factor 2 when factor 1 is
      * empty); DIV: result = factor 1 / factor 2 (result / factor 2 when
      * factor 1 is empty); MVR, right after a DIV: its remainder.
     DP                S              7  2 INZ(3.75)
     DN                S             10I 0 INZ(-3)
     DQ                S              5  3 INZ(-1.5)
     DI                S              3  0 INZ(995)
     DM                S              5  2
     DD                S              7  3 INZ(20)
     DV                S              9  2
     DW                S              9  3
     DE                S              9  2
     DK                S              9  0
     DR                S             80    VARYING
     DDS               DS
     D F                              7  2
      * Q set to -1.5 in each pass (Z-ADD: result = factor 2)
     C     1             DO        2             K
      * M = P * N: 3.75 * -3 = -11.25, then -5.63 * -3 = 16.89
     C     P             MULT      N             M
      * P = P * Q, rounded: 3.75 * -1.5 = -5.625, which is -5.63; then
      * -5.63 * -1.5 = 8.445, which is 8.45
     C                   MULT(H)   Q             P
      * I = I * 3: 2985 loses its 2: 985; then 2955 is 955
     C                   MULT      3             I
      * D = D / N, rounded: 20 / -3 = -6.6666..., which is -6.667; then
      * -6.667 / -3 = 2.2223..., which is 2.222
     C                   DIV(H)    N             D
      * M = M / Q, rounded: -11.25 / -1.5 = 7.50; then 16.89 / -1.5 is
      * -11.26
     C                   DIV(H)    Q             M
      * V (held natively) = P * Q, W = P / N with its remainder in E,
      * F (the data structure) = N * Q
     C     P             MULT      Q             V
     C     P             DIV       N             W
     C                   MVR                     E
     C     N             MULT      Q             F
     C                   EVAL      R = %CHAR(K) + ':' + %CHAR(P) + ' '
     C                             + %CHAR(M) + ' ' + %CHAR(I) + ' '
     C                             + %CHAR(D) + ' ' + %CHAR(V) + ' '
     C                             + %CHAR(W) + ' ' + %CHAR(E) + ' '
     C                             + %CHAR(F)
     C     R             DSPLY
     C                   Z-ADD     -1.5          Q
      * Left to the old runtime by the test: it names P, N, Q, I, M, D
     C                   EVAL      I = %SQRT(I*I) + N*0 + Q*0 + P*0 + M*0
     C                             + D*0
     C                   ENDDO
     C                   SETON                                        LR
