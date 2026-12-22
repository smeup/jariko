      * NATIVE375: EVAL ARR += P() into an array of a procedure (a local or
      * a parameter), P returning an array, run by NativeRuntimeTest.
      * plusArrayCallInProcedures, which expects the same output on both
      * runtimes and checks which statements run on the old runtime. The
      * old runtime reads the array, then makes the call, sums the two
      * arrays element by element (as many elements as the array: those
      * past the end of the value stay as they are) and assigns the sum as
      * EVAL ARR = value does.
      *
      * RPG notes: see NATIVE369. ARR += V = ARR = ARR + V.
     DA                S              5  2 DIM(3)
     DR                S            100    VARYING
     DPMK              PR             5  2 DIM(3)
     DpN                              5  0 VALUE
     DPDBL             PR             5  2 DIM(3)
     DpA                              5  2 DIM(3)
     DPLOC             PR           100    VARYING
     DPPAR             PR
     DpA                              5  2 DIM(3)
     DPORD             PR           100    VARYING
      * PLOC: sums into its local arrays (see PLOC).
      * Output: 6.00 8.00 10.00|2.00 4.00|3.00 5.00 7.00 9.00
     C                   EVAL      R = PLOC()
     C     R             DSPLY
      * PPAR adds PMK(10) to its parameter, given back to A:
      * Output: 11.00 13.00 15.00
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   CALLP     PPAR(A)
     C                   EVAL      R = %CHAR(A(1)) + ' ' + %CHAR(A(2)) + ' '
     C                   EVAL      R = R + %CHAR(A(3))
     C     R             DSPLY
      * PORD passes its array to the call that is added to it: on the old
      * runtime (the order would be seen). Output: 3.00 6.00 9.00
     C                   EVAL      R = PORD()
     C     R             DSPLY
     C                   SETON                                        LR
      * PMK: pN, pN + 1, pN + 2
     PPMK              B
     DPMK              PI             5  2 DIM(3)
     DpN                              5  0 VALUE
     DL                S              5  2 DIM(3)
     C                   EVAL      L(1) = pN
     C                   EVAL      L(2) = pN + 1
     C                   EVAL      L(3) = pN + 2
     C                   RETURN    L
     PPMK              E
      * PDBL: each element of pA doubled, pA returned
     PPDBL             B
     DPDBL             PI             5  2 DIM(3)
     DpA                              5  2 DIM(3)
     C                   EVAL      pA(1) = pA(1) * 2
     C                   EVAL      pA(2) = pA(2) * 2
     C                   EVAL      pA(3) = pA(3) * 2
     C                   RETURN    pA
     PPDBL             E
      * PLOC: L = 1 2 3, L += PMK(5): 6 8 10. S (2 elements) = 1 2,
      * S += PMK(1): the sum has 2 elements, 2 4. B (4 elements)
      * = 0 0 0 9, B += PMK(3): 3 4 5 9 (B(4) as it is), then
      * B += PMK(0): 3 5 7 9. Returns L|S|B
     PPLOC             B
     DPLOC             PI           100    VARYING
     DL                S              5  2 DIM(3)
     DS                S              5  2 DIM(2)
     DB                S              5  2 DIM(4)
     DT                S            100    VARYING
     C                   EVAL      L(1) = 1
     C                   EVAL      L(2) = 2
     C                   EVAL      L(3) = 3
     C                   EVAL      L += PMK(5)
     C                   EVAL      S(1) = 1
     C                   EVAL      S(2) = 2
     C                   EVAL      S += PMK(1)
     C                   EVAL      B(4) = 9
     C                   EVAL      B += PMK(3)
     C                   EVAL      B += PMK(0)
     C                   EVAL      T = %CHAR(L(1)) + ' ' + %CHAR(L(2)) + ' '
     C                   EVAL      T = T + %CHAR(L(3)) + '|' + %CHAR(S(1))
     C                   EVAL      T = T + ' ' + %CHAR(S(2)) + '|'
     C                   EVAL      T = T + %CHAR(B(1)) + ' ' + %CHAR(B(2))
     C                   EVAL      T = T + ' ' + %CHAR(B(3)) + ' '
     C                   EVAL      T = T + %CHAR(B(4))
     C                   RETURN    T
     PPLOC             E
      * PPAR: pA += PMK(10)
     PPPAR             B
     DPPAR             PI
     DpA                              5  2 DIM(3)
     C                   EVAL      pA += PMK(10)
     PPPAR             E
      * PORD: L = 1 2 3, L += PDBL(L): L is read (1 2 3) before PDBL
      * doubles it (2 4 6, given back to L) and returns 2 4 6: 3 6 9
     PPORD             B
     DPORD             PI           100    VARYING
     DL                S              5  2 DIM(3)
     C                   EVAL      L(1) = 1
     C                   EVAL      L(2) = 2
     C                   EVAL      L(3) = 3
     C                   EVAL      L += PDBL(L)
     C                   RETURN    %CHAR(L(1)) + ' ' + %CHAR(L(2)) + ' ' +
     C                             %CHAR(L(3))
     PPORD             E
