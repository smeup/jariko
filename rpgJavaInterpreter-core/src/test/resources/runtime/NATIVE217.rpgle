      * NATIVE217: %CHAR of the value of a call of a procedure that runs
      * natively. Run by NativeRuntimeTest.charOfCalls, which expects the same
      * output on both runtimes and no statement left to the old runtime but the
      * EVAL with ABSV(C) (and the CALLP of P3 when its hook keeps CALLP inside
      * procedures there). The old runtime gives the value a RETURN computes as
      * it is (not coerced to the type of the procedure): %CHAR shows its
      * decimals. ABSV returns %ABS, which the old runtime computes on the
      * decimal value (issue #956, 12.30): %CHAR of it stays on the old runtime.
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
     DT                S             10    INZ('AB')
     DR                S            100    VARYING
     DK                S              5  0
     DDEC              PR             9  2
     DpX                              7  2 VALUE
     DINT              PR             5  0
     DpY                              5  0 VALUE
     DSTR              PR            12
     DpS                             10    VALUE
     DABSV             PR             9  2
     DpX                              7  2 VALUE
     DTWICE            PR             9  2
     DP1               PR
     DP3               PR
     C     1             DO        2             K
      * DEC: A * 2 + 0.5 (-24.18 then 25.18), INT: B + 1 (-2 then 4),
      * STR: 'AB!', DEC of 0.25: 0.5 * 2 + .5 (1.00 shows 1.00)
     C                   EVAL      R = %CHAR(DEC(A)) + ' ' + %CHAR(INT(B))
     C                             + ' ' + %CHAR(STR(T)) + ' '
     C                             + %CHAR(DEC(0.25))
     C     R             DSPLY
     C                   CALLP     P1()
     C                   CALLP     P3()
     C                   EVAL      A = A * -1 + 0.25
     C                   EVAL      B = B * -1 + 1
     C                   ENDDO
      * Left to the old runtime: %CHAR of a call returning %ABS
      * (12.30). Out of the loop: a statement left to the old runtime in
      * a loop would leave C to the old runtime there too.
     C                   EVAL      R = %CHAR(ABSV(C))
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
      * STR(s): s without trailing blanks, then '!'
     PSTR              B
     DSTR              PI            12
     DpS                             10    VALUE
     C                   RETURN    %TRIM(pS) + '!'
     PSTR              E
      * ABSV(x): %ABS(x), the absolute value of x
     PABSV             B
     DABSV             PI             9  2
     DpX                              7  2 VALUE
     C                   RETURN    %ABS(pX)
     PABSV             E
      * TWICE: the program's A times 2 (-24.68 then 25.18)
     PTWICE            B
     DTWICE            PI             9  2
     C                   RETURN    A * 2
     PTWICE            E
      * P1: its own A (5.55), then TWICE of the program's A
     PP1               B
     DP1               PI
     DA                S              7  2 INZ(5.55)
     DL                S             50    VARYING
     C                   EVAL      L = %CHAR(A) + ' ' + %CHAR(TWICE())
     C     L             DSPLY
     PP1               E
      * P3: P1 by CALLP, then as P1 (its A is -6.66); old runtime with the hook
     PP3               B
     DP3               PI
     DA                S              7  2 INZ(-6.66)
     DL                S             50    VARYING
     C                   CALLP     P1()
     C                   EVAL      L = %CHAR(A) + ' ' + %CHAR(TWICE())
     C     L             DSPLY
     PP3               E
