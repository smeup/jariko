      * NATIVE214: EVAL into a number the native runtime holds (a local of a
      * procedure, or a variable of the main program) of sums, differences,
      * products and negations of numbers of the program that the old runtime
      * holds, natively. Run by NativeRuntimeTest.
      * evalOfNumbersTheOldRuntimeHolds. N, I and M are named by a statement
      * left to the old runtime in the loop of the main program (the one with
      * %SQRT, which the test keeps there), so the native runtime keeps no
      * copy of them; X and Y are held by the native runtime. EVAL(H) rounds
      * the last decimal kept; +=, -= and *= add to, subtract from and
      * multiply the target. The main program calls P1, which declares locals
      * N and I and calls P2: P2 must read the program's N and I, not the
      * locals of P1 (the old runtime resolves some names in the caller
      * first: issue #923). It then calls P3, which does the same through
      * CALLP: P3 is native; the test also keeps CALLP inside procedures on
      * the old runtime (its test hook), where P3 runs on the old runtime,
      * which compiles it alone, with P2 inside. Values are negative with
      * decimals at the first pass, positive at the second; the test checks
      * the same output on both runtimes and that no statement is handed to
      * the old runtime but the one with %SQRT (and the CALLP of P3 with the
      * hook).
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE207. %CHAR(x):
      * the text of a number, without leading zeros (0.50 gives .50)
      * and with a leading '-' when negative.
     DN                S              7  2 INZ(-12.34)
     DI                S              5  0 INZ(-17)
     DM                S              9  3 INZ(1.5)
     DK                S              9  0
     DJ                S              5  0
     DX                S              5  0
     DY                S              7  1
     DR                S            200    VARYING
     DP1               PR
     DP2               PR             5  0
     DP3               PR
     C     1             DO        2             K
      * EVAL into X and Y (native) of the program's N, I and M
     C                   EVAL      X = I + 1
     C                   EVAL(H)   Y = N * M - I
     C                   EVAL      R = %CHAR(X) + ' ' + %CHAR(Y)
     C                   EVAL      Y = -N
     C                   EVAL      R = R + ' ' + %CHAR(Y)
     C                   EVAL      Y += N * 2
     C                   EVAL      R = R + ' ' + %CHAR(Y)
     C                   EVAL      Y -= I
     C                   EVAL      R = R + ' ' + %CHAR(Y)
     C                   EVAL(H)   Y *= M
     C                   EVAL      R = R + ' ' + %CHAR(Y)
     C     R             DSPLY
     C                   CALLP     P1()
     C                   CALLP     P3()
      * N, I and M changed natively (EVAL into them is native)
     C                   EVAL      N = N * -1 + 0.25
     C                   EVAL      M = M - 2
      * Left to the old runtime by the test: it names N, I and M
     C                   EVAL      I = %SQRT(I*I) + N*0 + M*0
     C                   ENDDO
     C                   SETON                                        LR
      * P1: locals N and I, then P2 called in an expression
     PP1               B
     DP1               PI
     DN                S              7  2 INZ(5.55)
     DI                S              5  0 INZ(7)
     DJ                S              5  0
     C                   EVAL      J = P2()
      * Its own N and I, unchanged (5.55 7), and the value of P2
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(I)
     C                             + ' ' + %CHAR(J)
     C     R             DSPLY
     PP1               E
      * P3: as P1, but P2 called by CALLP (locals -6.66 -8)
     PP3               B
     DP3               PI
     DN                S              7  2 INZ(-6.66)
     DI                S              5  0 INZ(-8)
     C                   CALLP     P2()
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(I)
     C     R             DSPLY
     PP3               E
      * P2: EVAL into its locals X and Y of the program's N, I and M,
      * shown, then returns X (I + 1)
     PP2               B
     DP2               PI             5  0
     DL                S            200    VARYING
     DX                S              5  0
     DY                S              7  1
     C                   EVAL      X = I + 1
     C                   EVAL(H)   Y = N * M + I
     C                   EVAL      L = %CHAR(X) + ' ' + %CHAR(Y)
     C                   EVAL      Y += -N
     C                   EVAL      L = L + ' ' + %CHAR(Y)
     C                   EVAL(H)   Y *= M - 1
     C                   EVAL      L = L + ' ' + %CHAR(Y)
     C     L             DSPLY
     C                   RETURN    X
     PP2               E
