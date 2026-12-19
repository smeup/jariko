      * NATIVE178: EVAL into numbers the old runtime holds, natively, with
      * +=, -= and *= of anything but an integer literal (a decimal
      * literal, a variable, a negative number) and with = of an
      * expression that reads such numbers. P, N, Q and I are named by a
      * statement left to the old runtime in the loop (the one with
      * %SQRT, which NativeRuntimeTest.compoundAssignmentsIntoNumbersThe-
      * OldRuntimeHolds keeps there), so the native runtime keeps no copy
      * of them. The old runtime runs X += v as X = X + v (the same for
      * -= and *=) and truncates the result to the decimals of X; the
      * test checks the same output on both runtimes and that no
      * statement is handed to the old runtime but the one with %SQRT
      * (values in the test).
      *
      * RPG notes: see NATIVE168; 10I 0: integer; negative literals are
      * written with a leading minus sign.
     DP                S              7  2 INZ(10.50)
     DN                S             10I 0 INZ(-4)
     DQ                S              5  3 INZ(0.375)
     DI                S              9  0
     DK                S              9  0
     DR                S             80    VARYING
     C     1             DO        2             K
      * P plus a decimal literal, then minus Q (truncated to 2 decimals)
     C                   EVAL      P += 1.25
     C                   EVAL      P -= Q
      * N times the loop index K, then minus 7
     C                   EVAL      N *= K
     C                   EVAL      N -= 7
      * Q times a negative decimal (truncated to 3 decimals), then
      * plus N
     C                   EVAL      Q *= -1.5
     C                   EVAL      Q += N
      * I computed from P and N, P halved and made negative
     C                   EVAL      I = P * 2 - N
     C                   EVAL      P = P * -0.5
     C                   EVAL      R = %CHAR(P) + ',' + %CHAR(N) + ','
     C                   EVAL      R = R + %CHAR(Q) + ',' + %CHAR(I)
     C     R             DSPLY
      * Left to the old runtime by the test: it names P, N, Q and I
     C                   EVAL      I = %SQRT(I * I) + N * 0 + Q * 0 + P * 0
     C                   ENDDO
     C                   SETON                                        LR
