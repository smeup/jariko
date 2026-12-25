      * NATIVE216: EVAL into a numeric field of a data structure of sums,
      * differences, products and negations of numbers of the program that
      * the old runtime holds, natively. Run by
      * NativeRuntimeTest.fieldEvalOfNumbersTheOldRuntimeHolds. N, I and M
      * are named by a statement left to the old runtime in the loop of the
      * main program (the one with %SQRT, which the test keeps there), so
      * the native runtime keeps no copy of them. The fields of DS are zoned
      * (ZF, ZD: digits as characters) and packed (PF): an EVAL into one
      * cuts the decimals it has no room for; +=, -= and *= add to, subtract
      * from and multiply it. The main program calls P1, which declares
      * locals N and I and calls P2: P2 must read the program's N and I, not
      * the locals of P1 (the old runtime resolves some names in the caller
      * first: issue #923). It then calls P3, which does the same through
      * CALLP: P3 is native; the test also keeps CALLP inside procedures on
      * the old runtime (its test hook), where P3 runs on the old runtime,
      * which compiles it alone, with P2 inside. Values are negative with
      * decimals at the first pass, positive at the second; the test checks
      * the same output on both runtimes and that no statement is handed to
      * the old runtime but the one with %SQRT (and the CALLP of P3 with the
      * hook).
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE207. DS ... DS
      * declares a data structure whose fields (the indented D lines)
      * share its storage: S is zoned, P packed. %CHAR(x): the text of
      * a number, without leading zeros (0.50 gives .50) and with a
      * leading '-' when negative.
     DN                S              7  2 INZ(-12.34)
     DI                S              5  0 INZ(-17)
     DM                S              9  3 INZ(1.5)
     DK                S              9  0
     DR                S            200    VARYING
     DDS               DS
     D ZF                             5S 0
     D ZD                             7S 2
     D PF                             9P 3
     DP1               PR
     DP2               PR             5  0
     DP3               PR
     C     1             DO        2             K
      * EVAL into the fields of DS of the program's N, I and M
     C                   EVAL      ZF = I + 1
     C                   EVAL      ZD = N * M - I
     C                   EVAL      PF = -N * M
     C                   EVAL      R = %CHAR(ZF) + ' ' + %CHAR(ZD)
     C                             + ' ' + %CHAR(PF)
     C                   EVAL      ZF = N
     C                   EVAL      ZD += N * 2
     C                   EVAL      PF -= I
     C                   EVAL      R = R + ' ' + %CHAR(ZF) + ' '
     C                             + %CHAR(ZD) + ' ' + %CHAR(PF)
     C                   EVAL      ZD *= M
     C                   EVAL      PF *= -M
     C                   EVAL      R = R + ' ' + %CHAR(ZD) + ' '
     C                             + %CHAR(PF)
     C     R             DSPLY
     C                   CALLP     P1()
     C                   CALLP     P3()
      * N and M changed natively (EVAL into them is native)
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
      * P2: EVAL into the fields of DS of the program's N, I and M,
      * shown, then returns ZF (I - 1)
     PP2               B
     DP2               PI             5  0
     DL                S            200    VARYING
     C                   EVAL      ZF = I - 1
     C                   EVAL      ZD = N * M + I
     C                   EVAL      PF += -N
     C                   EVAL      L = %CHAR(ZF) + ' ' + %CHAR(ZD)
     C                             + ' ' + %CHAR(PF)
     C                   EVAL      ZD *= M - 1
     C                   EVAL      L = L + ' ' + %CHAR(ZD)
     C     L             DSPLY
     C                   RETURN    ZF
     PP2               E
