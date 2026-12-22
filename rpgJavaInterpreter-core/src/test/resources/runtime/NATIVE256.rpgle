      * NATIVE256: EVAL with -=, *=, /= and += of a value with array operands
      * into whole numeric arrays of the program (issue #928): ND -= NA * 2, ND
      * *= NB + K, ND /= NA / Z ... The old runtime computes ND op= v as ND = ND
      * op (v): an array operand is combined element by element with a number,
      * two arrays up to the smaller of the two (the other elements of the
      * target stay as they are); each result is cut to the decimals of the
      * element (EVAL(H) does not round an array; a division inside the value is
      * computed with all its decimals). Run by
      * NativeRuntimeTest.arrayExpressionOperatorAssign, which expects the same
      * output on both runtimes and no statement left to the old runtime (but
      * CALLP RP when the test keeps CALLP inside procedures there). GROW
      * changes NA from a procedure; Q and RP have a local NA: Q calls GROW in
      * an expression, RP (native, or on the old runtime with that test hook)
      * too; GROW must change the NA of the program, not the NA of its caller.
      *
      * RPG notes: fixed format, D = declarations (S =
      * standalone variable; 7 2 = a number of 7 digits, 2 of
      * them decimals; DIM(n) = an array of n elements, NA(1)
      * its first; INZ = initial value), C = code. DO n K ...
      * ENDDO = loop with K from 1 to n; EVAL = assignment (X
      * -= v is X = X - v), EVAL(H) = assignment rounded;
      * %SUBARR(A:s) = the elements of A from element s;
      * EXSR/BEGSR = subroutine call/start; %CHAR = number as
      * text; DSPLY = displayed output (what the test
      * checks); SETON LR = end. P ... B and P ... E = start
      * and end of a procedure (PR = its prototype, PI = its
      * interface, RETURN = its value, CALLP = call of a
      * procedure).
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
      * ND -= NA * 2 changes all of ND; ND *= NB + K changes ND(1)
      * and ND(2) only (NB has 2 elements); ND /= NA / Z divides by
      * a quotient with all its decimals, then cuts; EVAL(H) ND -=
      * NA / 3 is cut, not rounded; NA *= Z - NB is cut to integers;
      * ND += NA * 2 sums the arrays; ND -= NB - %SUBARR(NA:2) uses
      * NA(2) and NA(3) for ND(1) and ND(2)
     C                   DO        2             K
     C                   EVAL      ND -= NA * 2
     C                   EXSR      SHOW
     C                   EVAL      ND *= NB + K
     C                   EXSR      SHOW
     C                   EVAL      ND /= NA / Z
     C                   EXSR      SHOW
     C                   EVAL(H)   ND -= NA / 3
     C                   EXSR      SHOW
     C                   EVAL      NA *= Z - NB
     C                   EXSR      SHOW
     C                   EVAL      ND += NA * 2
     C                   EXSR      SHOW
     C                   EVAL      ND -= NB - %SUBARR(NA:2)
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
      * GROW: NA -= NB * 2 of the program (NA(3) stays), and
      * ND /= NA - Z; returns 0
     PGROW             B
     DGROW             PI             5  0
     C                   EVAL      NA -= NB * 2
     C                   EVAL      ND /= NA - Z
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
