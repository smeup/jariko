      * NATIVE228: %CHAR of an expression with calls of procedures that run
      * natively (P(x) + 1, P(x) * 0.5, -P(x), P(x) / 4...). Run by
      * NativeRuntimeTest.charOfExpressionsWithCalls, which expects the same
      * output on both runtimes and no statement left to the old runtime but the
      * EVAL with ABSV(C); it also keeps CALLP inside procedures on the old
      * runtime (its test hook), and then the CALLP of P3 is left there too. The
      * old runtime computes the expression on the value a RETURN computes as it
      * is (not coerced to the type of the procedure): %CHAR shows the decimals
      * of the result (a sum keeps the larger decimals, a product adds them, a
      * division shows 10 or more). ABSV returns %ABS (on the decimal value,
      * issue #956): %CHAR of ABSV(C) + 1 stays on the old runtime.
      * The loop runs with A and B negative, then positive.
      * P1 declares a local A and calls TWICE, which reads the program's A (the
      * old runtime resolves some names in the caller first: issue #923); P3
      * calls P1 by CALLP and does the same: natively, or on the old runtime
      * with the hook.
      *
      * RPG notes: see NATIVE143 (procedures). %CHAR shows a number with
      * a leading '-' and without leading zeros (0.25 gives .25).
     DA                S              7  2 INZ(-12.34)
     DB                S              5  0 INZ(-3)
     DC                S              7  2 INZ(-12.30)
     DR                S            100    VARYING
     DK                S              5  0
     DDEC              PR             9  2
     DpX                              7  2 VALUE
     DINT              PR             5  0
     DpY                              5  0 VALUE
     DABSV             PR             9  2
     DpX                              7  2 VALUE
     DTWICE            PR             9  2
     DP1               PR
     DP3               PR
     C     1             DO        2             K
      * DEC(A) + 1, INT(B) * 2, -DEC(A), DEC(A) * 0.5
     C                   EVAL      R = %CHAR(DEC(A) + 1) + ' '
     C                             + %CHAR(INT(B) * 2) + ' '
     C                             + %CHAR(-DEC(A)) + ' '
     C                             + %CHAR(DEC(A) * 0.5)
     C     R             DSPLY
      * DEC(A) + INT(B), DEC(A) / 4, 1 - DEC(A) * A
     C                   EVAL      R = %CHAR(DEC(A) + INT(B)) + ' '
     C                             + %CHAR(DEC(A) / 4) + ' '
     C                             + %CHAR(1 - DEC(A) * A)
     C     R             DSPLY
     C                   CALLP     P1()
     C                   CALLP     P3()
     C                   EVAL      A = A * -1 + 0.25
     C                   EVAL      B = B * -1 + 1
     C                   ENDDO
      * Left to the old runtime: %CHAR of a call returning %ABS.
      * Out of the loop: a statement left to the old runtime in a loop
      * would leave C to the old runtime there too.
     C                   EVAL      R = %CHAR(ABSV(C) + 1)
     C     R             DSPLY
     C                   SETON                                        LR
      * DEC(x): x * 2 + 0.5, with the 2 decimals of x
     PDEC              B
     DDEC              PI             9  2
     DpX                              7  2 VALUE
     C                   RETURN    pX * 2 + 0.5
     PDEC              E
      * INT(y): y + 1, an integer
     PINT              B
     DINT              PI             5  0
     DpY                              5  0 VALUE
     C                   RETURN    pY + 1
     PINT              E
      * ABSV(x): %ABS(x), the absolute value of x
     PABSV             B
     DABSV             PI             9  2
     DpX                              7  2 VALUE
     C                   RETURN    %ABS(pX)
     PABSV             E
      * TWICE: the program's A times 2
     PTWICE            B
     DTWICE            PI             9  2
     C                   RETURN    A * 2
     PTWICE            E
      * P1: TWICE of the program's A, plus its own A (5.55)
     PP1               B
     DP1               PI
     DA                S              7  2 INZ(5.55)
     DL                S             50    VARYING
     C                   EVAL      L = %CHAR(TWICE() + A) + ' '
     C                             + %CHAR(TWICE() * 0.1)
     C     L             DSPLY
     PP1               E
      * P3: P1 by CALLP, then as P1 (its A is -6.66); old runtime with the hook
     PP3               B
     DP3               PI
     DA                S              7  2 INZ(-6.66)
     DL                S             50    VARYING
     C                   CALLP     P1()
     C                   EVAL      L = %CHAR(TWICE() + A) + ' '
     C                             + %CHAR(TWICE() * 0.1)
     C     L             DSPLY
     PP3               E
