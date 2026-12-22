      * NATIVE252: EVAL with +=, -=, *= and /= into whole numeric arrays of the
      * program (issue #928): a number is combined with each element, an array
      * element by element up to the smaller of the two arrays (the other
      * elements of the target stay as they are), each result cut to the
      * decimals of the element (EVAL(H) does not round an array). Run by
      * NativeRuntimeTest. arrayArithmeticAssign, which expects the same output
      * on both runtimes and no statement left to the old runtime (but CALLP RP
      * when the test keeps CALLP inside procedures there). SHRINK changes the
      * arrays from a procedure; Q and RP have a local NA: Q calls SHRINK in an
      * expression, RP (native, or on the old runtime with that test hook) too;
      * SHRINK must change the NA of the program, not the NA of its caller.
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 7 2 = a number of 7 digits, 2 of them decimals;
      * DIM(n) = an array of n elements, NA(1) its first; INZ =
      * initial value), C = code. DO n K ... ENDDO = loop with K
      * from 1 to n; EVAL = assignment, EVAL A -= 2 = A = A - 2;
      * %SUBARR(A:s:n) = the n elements of A from element s (all
      * from s without n); EXSR/BEGSR = subroutine call/start;
      * %CHAR = number as text; DSPLY = displayed output (what the
      * test checks); SETON LR = end. P ... B and P ... E = start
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
     DSHRINK           PR             5  0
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
      * NA /= 4 truncates (no decimals), ND /= Z divides by -2.50,
      * ND -= NB and ND *= NB change ND(1) and ND(2) only (NB has 2
      * elements), %SUBARR(NA:2) -= K changes NA(2) and NA(3)
     C                   DO        2             K
     C                   EVAL      NA -= 2
     C                   EVAL      NA *= 3
     C                   EVAL      NA /= 4
     C                   EVAL      NA += 1
     C                   EVAL(H)   ND *= 1.5
     C                   EVAL      ND /= Z
     C                   EVAL      ND -= NB
     C                   EVAL      ND *= NB
     C                   EVAL      %SUBARR(NA:2) -= K
     C                   EXSR      SHOW
     C                   ENDDO
      * Q: SHRINK changes the arrays of the program; J = 5 (the local
      * NA of Q, 5, plus the value of SHRINK, 0)
     C                   EVAL      J = Q()
     C                   EXSR      SHOW
     C                   EVAL      R = %CHAR(J)
     C     R             DSPLY
      * RP: SHRINK again, called by RP (on the old runtime with the hook); R
      * gets the local NA of RP, still 6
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
      * SHRINK: NA -= 1, ND /= 2, ND(2) *= -1 (through %SUBARR) and
      * %SUBARR(ND:3) += 0.5; returns 0
     PSHRINK           B
     DSHRINK           PI             5  0
     C                   EVAL      NA -= 1
     C                   EVAL      ND /= 2
     C                   EVAL      %SUBARR(ND:2:1) *= -1
     C                   EVAL      %SUBARR(ND:3) += 0.5
     C                   RETURN    0
     PSHRINK           E
      * Q: a local NA (5), then SHRINK in an expression; returns NA
     PQ                B
     DQ                PI             5  0
     DNA               S              5  0 INZ(5)
     C                   EVAL      NA = NA + SHRINK()
     C                   RETURN    NA
     PQ                E
      * RP: a local NA (5 + 1), then SHRINK in an expression; R of the program
      * gets the NA of RP, 6. NOP, called by CALLP, does nothing (RP runs on the
      * old runtime when the test keeps CALLP in procedures there)
     PRP               B
     DRP               PI
     DNA               S              5  0 INZ(5)
     DJ                S              5  0
     C                   EVAL      NA = NA + 1
     C                   EVAL      J = SHRINK()
     C                   EVAL      R = %CHAR(NA)
     C                   CALLP     NOP()
     PRP               E
     PNOP              B
     DNOP              PI
     PNOP              E
