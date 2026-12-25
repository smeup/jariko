      * NATIVE215: RETURN, in a procedure, of numbers of the program that the
      * old runtime holds (a variable, a sum, a product, a negation), natively.
      * Run by NativeRuntimeTest. returnOfNumbersTheOldRuntimeHolds. N, I and M
      * are named by a statement left to the old runtime in the loop of the main
      * program (the one with %SQRT, which the test keeps there), so the native
      * runtime keeps no copy of them.
      * P2 returns I + 1, P4 returns N * M * -1 when N is negative, else N * M -
      * I (two RETURN with the same decimals), P5 returns I. The main program
      * calls them in EVAL; it then calls P1, which declares locals N and I and
      * calls P2, P4 and P5: they must read the program's N and I, not the
      * locals of P1 (the old runtime resolves some names in the caller first:
      * issue #923).
      * It then calls P3, which does the same through CALLP and an EVAL: P3 is
      * native; the test also keeps CALLP inside procedures on the old runtime
      * (its test hook), where P3 runs on the old runtime, which compiles it
      * alone, with the procedures it calls.
      * Values are negative with decimals at the first pass, positive at the
      * second; the test checks the same output on both runtimes and that no
      * statement is handed to the old runtime but the one with %SQRT (and the
      * CALLP of P3 with the hook).
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE207. PR/PI:
      * the prototype and the interface of a procedure, with the type
      * of its value; RETURN x ends it giving x. %CHAR(x): the text of
      * a number, without leading zeros (0.50 gives .50) and with a
      * leading '-' when negative.
     DN                S              7  2 INZ(-12.34)
     DI                S              5  0 INZ(-17)
     DM                S              9  3 INZ(1.5)
     DK                S              9  0
     DJ                S              5  0
     DZ                S             15  5
     DR                S            200    VARYING
     DP1               PR
     DP2               PR             5  0
     DP3               PR
     DP4               PR            15  5
     DP5               PR             5  0
     C     1             DO        2             K
      * The values of P2, P4 and P5 (native procedures)
     C                   EVAL      J = P2()
     C                   EVAL      Z = P4()
     C                   EVAL      R = %CHAR(J) + ' ' + %CHAR(Z)
     C                   EVAL      J = P5()
     C                   EVAL      R = R + ' ' + %CHAR(J)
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
      * P1: locals N and I, then P2, P4 and P5 called in expressions
     PP1               B
     DP1               PI
     DN                S              7  2 INZ(5.55)
     DI                S              5  0 INZ(7)
     DJ                S              5  0
     DZ                S             15  5
     C                   EVAL      J = P2()
     C                   EVAL      Z = P4()
      * Its own N and I, unchanged (5.55 7), and the values
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(I)
     C                             + ' ' + %CHAR(J) + ' ' + %CHAR(Z)
     C                   EVAL      J = P5()
     C                   EVAL      R = R + ' ' + %CHAR(J)
     C     R             DSPLY
     PP1               E
      * P3: as P1, but P2 called by CALLP (locals -6.66 -8)
     PP3               B
     DP3               PI
     DN                S              7  2 INZ(-6.66)
     DI                S              5  0 INZ(-8)
     DZ                S             15  5
     C                   CALLP     P2()
     C                   EVAL      Z = P4()
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(I)
     C                             + ' ' + %CHAR(Z)
     C     R             DSPLY
     PP3               E
      * P2: returns the program's I + 1
     PP2               B
     DP2               PI             5  0
     C                   RETURN    I + 1
     PP2               E
      * P4: returns N * M negated when N is negative, else N * M - I
     PP4               B
     DP4               PI            15  5
     C                   IF        N < 0
     C                   RETURN    N * M * -1
     C                   ENDIF
     C                   RETURN    N * M - I
     PP4               E
      * P5: returns the program's I
     PP5               B
     DP5               PI             5  0
     C                   RETURN    I
     PP5               E
