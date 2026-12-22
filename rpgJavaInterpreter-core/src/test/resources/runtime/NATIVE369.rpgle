      * NATIVE369: arrays passed to procedures and returned by them in
      * calls made INSIDE procedures, run by NativeRuntimeTest.
      * arraysInProcedures, which expects the same output on both runtimes
      * and checks which statements run on the old runtime. As in the main
      * program (see NATIVE347 and NATIVE366), the procedure called gets a
      * copy of the array, given back at the end of the call when it
      * changed, converted to the array passed: here an array of the
      * calling procedure (a local or a parameter) or of the program. EVAL
      * ARR = P() into an array of the procedure converts the array
      * returned to ARR, the elements past the end of a shorter result
      * left as they were.
      *
      * RPG notes: see NATIVE347 (DIM = array of that many elements,
      * PR/PI, by reference, VALUE, EVAL, RETURN; DIM on the PR/PI line =
      * the procedure returns an array); 5 2 = 5 digits, 2 of them
      * decimals; IF/ENDIF; %CHAR = number as text; DSPLY = the output the
      * test asserts on; SETON LR = end of program.
     DA                S              5  2 DIM(3)
     DY                S              5  2
     DR                S            100    VARYING
     DPDBL             PR             5  2
     DpA                              5  2 DIM(3)
     DPMK              PR             5  2 DIM(3)
     DpN                              5  0 VALUE
     DPLOC             PR           100    VARYING
     DPPAR             PR             5  2
     DpA                              5  2 DIM(3)
     DPGLB             PR             5  2
     DPREC             PR             5  2
     DpN                              5  0 VALUE
     DPSELF            PR             5  2
     DpA                              5  2 DIM(3)
     DpN                              5  0 VALUE
     DPORD             PR             5  2
      * PLOC (local arrays, see PLOC). Output:
      * 2.00 4.00 6.00 12.00|5.00 6.00|5.00 6.00 7.00 9.00
     C                   EVAL      R = PLOC()
     C     R             DSPLY
      * PPAR passes its array parameter to PDBL, which gives it back
      * doubled; A gets it back from PPAR: 2.00 4.00 6.00, PPAR gives
      * PDBL's sum 12.00. Output: 12.00 2.00 4.00 6.00
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      Y = PPAR(A)
     C                   EXSR      SHOWA
      * PGLB passes the array A of the program to PDBL: 4.00 8.00 12.00,
      * PGLB gives 24.00. Output: 24.00 4.00 8.00 12.00
     C                   EVAL      Y = PGLB()
     C                   EXSR      SHOWA
      * PREC (recursive, see PREC): 6.00 for 2. Output: 6.00
     C                   EVAL      Y = PREC(2)
     C                   EVAL      R = %CHAR(Y)
     C     R             DSPLY
      * PSELF (recursive, passes its local array to itself, see PSELF):
      * A(1) = 1.00 then 31.00, PSELF gives 2.00.
      * Output: 2.00 31.00 8.00 12.00
     C                   EVAL      A(1) = 1
     C                   EVAL      Y = PSELF(A: 2)
     C                   EXSR      SHOWA
      * PORD reads an element of its local array after the call that
      * gives the array back: on the old runtime. Output: 4.00
     C                   EVAL      Y = PORD()
     C                   EVAL      R = %CHAR(Y)
     C     R             DSPLY
     C                   SETON                                        LR
      * SHOWA: Y, then the elements of A
     C     SHOWA         BEGSR
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(A(1)) + ' '
     C                   EVAL      R = R + %CHAR(A(2)) + ' ' + %CHAR(A(3))
     C     R             DSPLY
     C                   ENDSR
      * PDBL: each element of pA doubled, their sum returned
     PPDBL             B
     DPDBL             PI             5  2
     DpA                              5  2 DIM(3)
     C                   EVAL      pA(1) = pA(1) * 2
     C                   EVAL      pA(2) = pA(2) * 2
     C                   EVAL      pA(3) = pA(3) * 2
     C                   RETURN    pA(1) + pA(2) + pA(3)
     PPDBL             E
      * PMK: a local array with pN, pN + 1, pN + 2
     PPMK              B
     DPMK              PI             5  2 DIM(3)
     DpN                              5  0 VALUE
     DL                S              5  2 DIM(3)
     C                   EVAL      L(1) = pN
     C                   EVAL      L(2) = pN + 1
     C                   EVAL      L(3) = pN + 2
     C                   RETURN    L
     PPMK              E
      * PLOC: L = 1 2 3 passed to PDBL: 2.00 4.00 6.00 and 12.00. S (2
      * elements) = PMK(5): 5.00 6.00 (the third dropped). B (4 elements,
      * all 9) = PMK(5): 5.00 6.00 7.00, the fourth kept: 9.00
     PPLOC             B
     DPLOC             PI           100    VARYING
     DL                S              5  2 DIM(3)
     DS                S              5  2 DIM(2)
     DB                S              5  2 DIM(4)
     DN                S              5  2
     DT                S            100    VARYING
     C                   EVAL      L(1) = 1
     C                   EVAL      L(2) = 2
     C                   EVAL      L(3) = 3
     C                   EVAL      N = PDBL(L)
     C                   EVAL      T = %CHAR(L(1)) + ' ' + %CHAR(L(2)) + ' '
     C                   EVAL      T = T + %CHAR(L(3)) + ' ' + %CHAR(N)
     C                   EVAL      S = PMK(5)
     C                   EVAL      T = T + '|' + %CHAR(S(1)) + ' '
     C                   EVAL      T = T + %CHAR(S(2))
     C                   EVAL      B(4) = 9
     C                   EVAL      B = PMK(5)
     C                   EVAL      T = T + '|' + %CHAR(B(1)) + ' '
     C                   EVAL      T = T + %CHAR(B(2)) + ' ' + %CHAR(B(3))
     C                   EVAL      T = T + ' ' + %CHAR(B(4))
     C                   RETURN    T
     PPLOC             E
      * PPAR: PDBL of its parameter pA
     PPPAR             B
     DPPAR             PI             5  2
     DpA                              5  2 DIM(3)
     C                   RETURN    PDBL(pA)
     PPPAR             E
      * PGLB: PDBL of the array A of the program
     PPGLB             B
     DPGLB             PI             5  2
     C                   RETURN    PDBL(A)
     PPGLB             E
      * PREC: S (0, of 2 decimals as the other RETURN) for pN <= 0. Else
      * L(1) = pN, S = PREC(pN - 1) (which has its own L), L doubled by
      * PDBL, S + L(1) returned. PREC(2): L(1) = 2, PREC(1) = 0 + 2, then
      * L(1) = 4: 2 + 4 = 6.00
     PPREC             B
     DPREC             PI             5  2
     DpN                              5  0 VALUE
     DL                S              5  2 DIM(3)
     DS                S              5  2
     DN                S              5  2
     C                   IF        pN <= 0
     C                   RETURN    S
     C                   ENDIF
     C                   EVAL      L(1) = pN
     C                   EVAL      S = PREC(pN - 1)
     C                   EVAL      N = PDBL(L)
     C                   RETURN    S + L(1)
     PPREC             E
      * PSELF: S (0) for pN <= 0. Else L(1) = pN * 10, S = PSELF(L: pN - 1),
      * which adds to the first element of its parameter (L, given back),
      * then pA(1) = pA(1) + L(1), S + 1 returned. PSELF(A: 2): L(1) =
      * 20; PSELF(L: 1) sets its own L(1) = 10, PSELF(L: 0) is 0, its
      * pA(1) = 20 + 10 = 30, gives 1 and L = 30 back; pA(1) = 1 + 30 =
      * 31, 2 returned
     PPSELF            B
     DPSELF            PI             5  2
     DpA                              5  2 DIM(3)
     DpN                              5  0 VALUE
     DL                S              5  2 DIM(3)
     DS                S              5  2
     C                   IF        pN <= 0
     C                   RETURN    S
     C                   ENDIF
     C                   EVAL      L(1) = pN * 10
     C                   EVAL      S = PSELF(L: pN - 1)
     C                   EVAL      pA(1) = pA(1) + L(1)
     C                   RETURN    S + 1
     PPSELF            E
      * PORD: L(1) = 1, PDBL(L) + L(1): 2.00 + 2.00
     PPORD             B
     DPORD             PI             5  2
     DL                S              5  2 DIM(3)
     C                   EVAL      L(1) = 1
     C                   RETURN    PDBL(L) + L(1)
     PPORD             E
