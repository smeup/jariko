      * NATIVE254: EVAL of a value with array operands into whole numeric arrays
      * of the program (issue #928): ARR = ARR2 * 2, 10 - ARR, ARR2 + ARR3, (ARR
      * - ARR2) / Z ... An array operand is combined element by element with a
      * number, two arrays up to the smaller of the two (the other elements of
      * the target stay as they are); each result is cut to the decimals of the
      * element (EVAL(H) does not round an array, but a division that is the
      * whole value is rounded by (H)). Run by NativeRuntimeTest.
      * arrayExpressionAssign, which expects the same output on both runtimes
      * and no statement left to the old runtime (but CALLP RP when the test
      * keeps CALLP inside procedures there). GROW changes NA from a procedure;
      * Q and RP have a local NA: Q calls GROW in an expression, RP (native, or
      * on the old runtime with that test hook) too; GROW must change the NA of
      * the program, not the NA of its caller.
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 7 2 = a number of 7 digits, 2 of them decimals;
      * DIM(n) = an array of n elements, NA(1) its first; INZ =
      * initial value), C = code. DO n K ... ENDDO = loop with K from
      * 1 to n; EVAL = assignment, EVAL(H) = assignment rounded;
      * %SUBARR(A:s) = the elements of A from element s; EXSR/BEGSR =
      * subroutine call/start; %CHAR = number as text; DSPLY =
      * displayed output (what the test checks); SETON LR = end. P ...
      * B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface, RETURN = its value, CALLP =
      * call of a procedure).
     DNA               S              5  0 DIM(3)
     DND               S              7  2 DIM(3)
     DNB               S              3  0 DIM(2)
     DZ                S              5  2 INZ(-2.5)
     DK                S              5  0
     DJ                S              5  0
     DR                S             80    VARYING
     DGROW             PR             5  0
     DQ                PR             5  0
     DRP               PR
     DNOP              PR
     C                   EVAL      NA(1) = 10
     C                   EVAL      NA(2) = -7
     C                   EVAL      NA(3) = 3
     C                   EVAL      ND(1) = 1.25
     C                   EVAL      ND(2) = -3.75
     C                   EVAL      ND(3) = 10
     C                   EVAL      NB(1) = 2
     C                   EVAL      NB(2) = -3
      * Twice, in a loop: each statement on the arrays of the program.
      * NA = NB * K + 1 changes NA(1) and NA(2) only (NB has 2
      * elements); ND = NA / 4 is cut to 2 decimals, EVAL(H) ND = ND /
      * 3 rounded; ND = ND * 1.5 + Z is cut (not rounded by (H));
      * ND = (ND - NB) / Z divides with all the decimals, then cuts
      * ND(1) and ND(2); NA = 10 - NA; ND = NA + ND sums two arrays;
      * ND = %SUBARR(ND:2) + 1 moves ND(2) and ND(3) to ND(1) and
      * ND(2), each plus 1
     C                   DO        2             K
     C                   EVAL      NA = NB * K + 1
     C                   EXSR      SHOW
     C                   EVAL      ND = NA / 4
     C                   EXSR      SHOW
     C                   EVAL(H)   ND = ND / 3
     C                   EXSR      SHOW
     C                   EVAL(H)   ND = ND * 1.5 + Z
     C                   EXSR      SHOW
     C                   EVAL      ND = (ND - NB) / Z
     C                   EXSR      SHOW
     C                   EVAL      NA = 10 - NA
     C                   EVAL      ND = NA + ND
     C                   EXSR      SHOW
     C                   EVAL      ND = %SUBARR(ND:2) + 1
     C                   EXSR      SHOW
     C                   ENDDO
      * Q: GROW changes NA of the program; J = 5 (the local NA of Q,
      * 5, plus the value of GROW, 0)
     C                   EVAL      J = Q()
     C                   EXSR      SHOW
     C                   EVAL      R = %CHAR(J)
     C     R             DSPLY
      * RP: GROW again, called by RP (on the old runtime with the hook); R gets
      * the local NA of RP, still 6
     C                   CALLP     RP()
     C     R             DSPLY
     C                   EXSR      SHOW
     C                   SETON                                        LR
      * SHOW: the elements of NA and ND, displayed
     C     SHOW          BEGSR
     C                   EVAL      R = %CHAR(NA(1)) + ' ' + %CHAR(NA(2))
     C                             + ' ' + %CHAR(NA(3)) + '|'
     C                             + %CHAR(ND(1)) + ' ' + %CHAR(ND(2))
     C                             + ' ' + %CHAR(ND(3))
     C     R             DSPLY
     C                   ENDSR
      * GROW: NA = NA * 2 - NB of the program (NA(3) stays), and
      * ND = NA / Z; returns 0
     PGROW             B
     DGROW             PI             5  0
     C                   EVAL      NA = NA * 2 - NB
     C                   EVAL      ND = NA / Z
     C                   RETURN    0
     PGROW             E
      * Q: a local NA (5), then GROW in an expression; returns NA
     PQ                B
     DQ                PI             5  0
     DNA               S              5  0 INZ(5)
     C                   EVAL      NA = NA + GROW()
     C                   RETURN    NA
     PQ                E
      * RP: a local NA (5 + 1), then GROW in an expression; R of the program
      * gets the NA of RP, 6. NOP, called by CALLP, does nothing (RP runs on the
      * old runtime when the test keeps CALLP in procedures there)
     PRP               B
     DRP               PI
     DNA               S              5  0 INZ(5)
     DJ                S              5  0
     C                   EVAL      NA = NA + 1
     C                   EVAL      J = GROW()
     C                   EVAL      R = %CHAR(NA)
     C                   CALLP     NOP()
     PRP               E
     PNOP              B
     DNOP              PI
     PNOP              E
