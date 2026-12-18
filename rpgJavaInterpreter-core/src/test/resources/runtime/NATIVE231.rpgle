      * NATIVE231: EVAL with +=, -= and *= of a division (X += A / B)
      * into numbers the old runtime holds, natively. X and I are named
      * by a statement left to the old runtime in the loop (the one with
      * %SQRT, which NativeRuntimeTest.evalOperatorOfDivisionIntoNumbers-
      * TheOldRuntimeHolds keeps there), so the native runtime keeps no
      * copy of them. As in NATIVE229, the division is computed to the
      * decimals of the target first (truncated, or rounded with
      * EVAL(H)), then added, subtracted or multiplied, and the result
      * truncated to the target. The test checks the same output on
      * both runtimes and that no statement is handed to the old runtime
      * but the one with %SQRT.
      *
      * RPG notes: see NATIVE229 and NATIVE178.
     DX                S              7  2 INZ(1.50)
     DI                S             10I 0 INZ(7)
     DA                S              7  2 INZ(-10.10)
     DB                S              5  0 INZ(3)
     DC                S              5  0 INZ(7)
     DK                S              5  0
     DR                S            200    VARYING
     C     1             DO        2             K
      * X: +=, (H) +=, -=, *=, (H) *=; I: (H) += and -=
     C                   EVAL      X += A / B
     C                   EVAL      R = %CHAR(X)
     C                   EVAL(H)   X += A / B
     C                   EVAL      R = R + ' ' + %CHAR(X)
     C                   EVAL      X -= A / B
     C                   EVAL      R = R + ' ' + %CHAR(X)
     C                   EVAL      X *= A / C
     C                   EVAL      R = R + ' ' + %CHAR(X)
     C                   EVAL(H)   X *= A / C
     C                   EVAL      R = R + ' ' + %CHAR(X)
     C                   EVAL(H)   I += A / B
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C                   EVAL      I -= A / C
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C     R             DSPLY
      * Left to the old runtime by the test: it names X and I
     C                   EVAL      I = %SQRT(I * I) + X * 0
     C                   EVAL      A = A * -1 + 0.01
     C                   ENDDO
     C                   SETON                                        LR
