      * NATIVE433: numbers that a statement of the program declares (the
      * length and decimals in its C line) and that the old runtime holds,
      * as in JCODFISD: the result of XFOOT, then DIV and MVR into it, ADD
      * into it and its use as an array index. Run by NativeRuntimeTest.
      * definedNumbersTheOldRuntimeHolds, which keeps the statements with
      * KEPT on the old runtime (they name IND, so the old runtime holds
      * it) and expects the same output on both runtimes and only the KEPT
      * statement left to the old one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length, decimals; DIM = array); C = code. XFOOT A R =
      * R gets the sum of the elements of A; X DIV n R = R gets X / n, the
      * MVR after it, if any, the remainder; ADD n R = R + n; DO n ... ENDDO =
      * loop of n passes; X CABNE Y TAG = go to TAG when X differs from Y;
      * TAG = a label; EVAL = assignment; %CHAR = a number as text; + joins
      * strings; DSPLY = the output the test asserts on; SETON LR = end of
      * program.
     DNU               S              2  0 DIM(3)
     DCH               S              1    DIM(20)
     DN                S              3  0
     DKEPT1            S              5  0
     DRES              S             60    VARYING
      * The sum 7 + 12 + 20 = 39 into IND, declared by the XFOOT
     C                   EVAL      NU(1) = 7
     C                   EVAL      NU(2) = 12
     C                   EVAL      NU(3) = 20
     C                   XFOOT     NU            IND               5 0
      * Kept on the old runtime: it names IND
     C                   DO        1
     C                   EVAL      KEPT1 = IND
     C                   ENDDO
      * 39 / 26: the old runtime assigns the remainder 13 (MVR) first,
      * then the quotient 1 into IND, which keeps it (IBM i: 13, the MVR
      * after the DIV); then IND + 1 = 2, N = 2
     C     IND           DIV       26            IND
     C                   MVR                     IND
     C                   ADD       1             IND
     C                   ADD       IND           N
      * DIV without MVR into IND: 2 / 2 = 1
     C     IND           DIV       2             IND
     C                   EVAL      RES = %CHAR(IND) + ' ' + %CHAR(N)
      * CH(1) is 'X': no jump, then 'Y' into it; CH(IND) is 'Y' now
     C                   EVAL      CH(1) = 'X'
     C     CH(IND)       CABNE     'X'           SKIP
     C                   EVAL      CH(IND) = 'Y'
     C     SKIP          TAG
     C                   EVAL      RES = RES + ' ' + CH(IND)
      * Expected: 1 2 Y
     C     RES           DSPLY
     C                   SETON                                        LR
