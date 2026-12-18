      * NATIVE229: EVAL with +=, -= and *= of a division (X += A / B),
      * natively. Run by NativeRuntimeTest.evalOperatorOfDivision, which
      * checks the same output on both runtimes and that no statement
      * is handed to the old runtime but the CALLP of P3.
      * In the old runtime X += A / B is X = X + (A / B), where the
      * division is computed to the decimals of X first: truncated, or
      * rounded half away from zero with EVAL(H); the sum (or the
      * difference, or the product) is then truncated to X as any
      * other assignment, also with (H) (issue #934).
      * The targets: a standalone number X, a field F of a data
      * structure D, a qualified field Q.F (packed, zoned with no
      * decimals) and an integer I. Values are negative with decimals at
      * the first pass of the loop, positive at the second.
      * The main program then calls P1, which declares a local X and
      * calls P2 in an expression: P2 adds to the program variable X,
      * not to the local of P1. P3 does the same through CALLP: P3 runs
      * on the old runtime (CALLP inside a procedure is not native),
      * which compiles it alone, with P2 inside.
      *
      * RPG notes: see NATIVE224 and NATIVE120 (QUALIFIED = fields named
      * DS.FIELD, 7 2 = zoned number of 7 digits, 2 of them decimals,
      * 9P 3 = packed, 10I 0 = integer).
     DD                DS
     D  F                             9P 3
     DQ                DS                  QUALIFIED
     D  F1                            9P 3
     D  F2                            5  0
     DX                S              7  2 INZ(1.50)
     DI                S             10I 0 INZ(7)
     DA                S              7  2 INZ(-10.10)
     DB                S              5  0 INZ(3)
     DC                S              5  0 INZ(7)
     DK                S              5  0
     DJ                S              5  0
     DR                S            200    VARYING
     DP1               PR
     DP2               PR             5  0
     DP3               PR
     C     1             DO        2             K
      * A standalone number: +=, (H) +=, -=, *=, (H) *=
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
     C     R             DSPLY
      * A field of a data structure and an integer
     C                   EVAL      F += A / C
     C                   EVAL      R = %CHAR(F)
     C                   EVAL(H)   F -= A / C
     C                   EVAL      R = R + ' ' + %CHAR(F)
     C                   EVAL(H)   F *= A / B
     C                   EVAL      R = R + ' ' + %CHAR(F)
     C                   EVAL(H)   I += A / B
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C                   EVAL      I -= A / C
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C     R             DSPLY
      * Qualified fields: packed with 3 decimals, zoned with none
     C                   EVAL      Q.F1 += A / C
     C                   EVAL      R = %CHAR(Q.F1)
     C                   EVAL(H)   Q.F1 -= A / B
     C                   EVAL      R = R + ' ' + %CHAR(Q.F1)
     C                   EVAL      Q.F1 *= A / B
     C                   EVAL      R = R + ' ' + %CHAR(Q.F1)
     C                   EVAL(H)   Q.F2 += A / B
     C                   EVAL      R = R + ' ' + %CHAR(Q.F2)
     C                   EVAL      Q.F2 -= A / C
     C                   EVAL      R = R + ' ' + %CHAR(Q.F2)
     C     R             DSPLY
      * P1 and P3 show their own X, then the X P2 added to
     C                   CALLP     P1()
     C                   EVAL      R = %CHAR(X)
     C     R             DSPLY
     C                   CALLP     P3()
     C                   EVAL      R = %CHAR(X)
     C     R             DSPLY
     C                   EVAL      A = A * -1 + 0.01
     C                   ENDDO
     C                   SETON                                        LR
      * P1: a local X, then P2 called in an expression
     PP1               B
     DP1               PI
     DX                S              7  2 INZ(9.99)
     C                   EVAL      J = P2()
     C                   EVAL      R = %CHAR(X)
     C     R             DSPLY
     PP1               E
      * P3: as P1, but P2 called by CALLP
     PP3               B
     DP3               PI
     DX                S              7  2 INZ(-9.99)
     C                   CALLP     P2()
     C                   EVAL      R = %CHAR(X)
     C     R             DSPLY
     PP3               E
      * P2: EVAL(H) X += A / B (rounded quotient added), returns 0
     PP2               B
     DP2               PI             5  0
     C                   EVAL(H)   X += A / B
     C                   RETURN    0
     PP2               E
