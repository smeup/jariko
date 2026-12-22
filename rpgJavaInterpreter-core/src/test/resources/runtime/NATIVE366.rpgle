      * NATIVE366: procedures returning an array, run by
      * NativeRuntimeTest.arrayReturns, which expects the same output on
      * both runtimes and checks which statements run on the old runtime.
      * The old RETURN gives the array itself (a local array or an array
      * parameter of the procedure), and EVAL ARR = P(...) converts it to
      * ARR as an assignment of an array does: each element converted to
      * the type of ARR, the elements past the end of a shorter result
      * left as they were in ARR, the ones past the end of ARR dropped. A
      * local array is a new array (zeros or blanks) at every call. An
      * array returned assigned in a procedure stays on the old runtime.
      *
      * RPG notes: see NATIVE347 (DIM, PR/PI, by reference, VALUE, EVAL,
      * RETURN; DIM on the PR/PI line = the procedure returns an array);
      * FOR ... ENDFOR = loop; += adds to each element; EXSR = call of a subroutine (BEGSR ... ENDSR); DSPLY =
      * the output the test asserts on; SETON LR = end of program.
     DNA               S              5  2 DIM(3)
     DNB               S              7  3 DIM(5)
     DNC               S              3  0 DIM(2)
     DSA               S              4    DIM(2)
     DK                S              5  0
     DR                S            100    VARYING
     DPSQ              PR             5  2 DIM(3)
     DpN                              5  0 VALUE
     DPREV             PR             5  2 DIM(3)
     DpA                              5  2 DIM(3)
     DPSTR             PR             4    DIM(2)
     DpN                              5  0 VALUE
     DPEARLY           PR             5  2 DIM(3)
     DpN                              5  0 VALUE
     DPACC             PR             5  2 DIM(3)
     DpN                              5  0 VALUE
     DPWRAP            PR             5  2 DIM(3)
     DpN                              5  0 VALUE
      * PSQ(2) into an array of its type: .50 1.00 1.50
     C                   EVAL      NA = PSQ(2)
     C                   EXSR      SHOWNA
      * PSQ(4) into NB (7 3, 5 elements, all 9 before): the first 3
      * converted, the last 2 kept: 1.000 2.000 3.000 9.000 9.000
     C                   FOR       K = 1 TO 5
     C                   EVAL      NB(K) = 9
     C                   ENDFOR
     C                   EVAL      NB = PSQ(4)
     C                   EVAL      R = ''
     C                   FOR       K = 1 TO 5
     C                   EVAL      R = R + %CHAR(NB(K)) + ' '
     C                   ENDFOR
     C     R             DSPLY
      * PSQ(8) into NC (3 0, 2 elements): 2 4
     C                   EVAL      NC = PSQ(8)
     C                   EVAL      R = %CHAR(NC(1)) + ' ' + %CHAR(NC(2))
     C     R             DSPLY
      * PREV returns its parameter after setting its first element to 0:
      * given back to NA and assigned to it: .00 1.00 1.50
     C                   EVAL      NA = PREV(NA)
     C                   EXSR      SHOWNA
      * A string array: |AB  |CDEF|
     C                   EVAL      SA = PSTR(1)
     C                   EVAL      R = '|' + SA(1) + '|' + SA(2) + '|'
     C     R             DSPLY
      * PEARLY(0) returns its new local array early (zeros), PEARLY(5)
      * after setting the first element: .00 .00 .00 then 5.00 .00 .00
     C                   EVAL      NA = PEARLY(0)
     C                   EXSR      SHOWNA
     C                   EVAL      NA = PEARLY(5)
     C                   EXSR      SHOWNA
      * PACC adds pN to the first element of its local array: a new array
      * at every call, so the second call gives 4, not 7: 4.00 .00 .00
     C                   EVAL      NA = PACC(3)
     C                   EVAL      NA = PACC(4)
     C                   EXSR      SHOWNA
      * += of an array returned: (4.00 .00 .00) + (.50 1.00 1.50):
      * 4.50 1.00 1.50
     C                   EVAL      NA += PSQ(2)
     C                   EXSR      SHOWNA
      * PWRAP assigns PSQ(4) to its local array, which only the old
      * runtime does in a procedure: PWRAP and this EVAL stay on the old
      * runtime: 1.00 2.00 3.00
     C                   EVAL      NA = PWRAP(4)
     C                   EXSR      SHOWNA
     C                   SETON                                        LR
      * SHOWNA: the elements of NA
     C     SHOWNA        BEGSR
     C                   EVAL      R = %CHAR(NA(1)) + ' ' + %CHAR(NA(2)) + ' '
     C                   EVAL      R = R + %CHAR(NA(3))
     C     R             DSPLY
     C                   ENDSR
      * PSQ: a local array with pN * K / 4 in element K
     PPSQ              B
     DPSQ              PI             5  2 DIM(3)
     DpN                              5  0 VALUE
     DL                S              5  2 DIM(3)
     DI                S              5  0
     C                   FOR       I = 1 TO 3
     C                   EVAL      L(I) = pN * I / 4
     C                   ENDFOR
     C                   RETURN    L
     PPSQ              E
      * PREV: its parameter, the first element set to 0
     PPREV             B
     DPREV             PI             5  2 DIM(3)
     DpA                              5  2 DIM(3)
     C                   EVAL      pA(1) = 0
     C                   RETURN    pA
     PPREV             E
      * PSTR: a local string array, 'AB' and 'CDEF'
     PPSTR             B
     DPSTR             PI             4    DIM(2)
     DpN                              5  0 VALUE
     DL                S              4    DIM(2)
     C                   EVAL      L(pN) = 'AB'
     C                   EVAL      L(pN + 1) = 'CDEF'
     C                   RETURN    L
     PPSTR             E
      * PEARLY: the new local array at once for 0, else pN in element 1
     PPEARLY           B
     DPEARLY           PI             5  2 DIM(3)
     DpN                              5  0 VALUE
     DL                S              5  2 DIM(3)
     C                   IF        pN = 0
     C                   RETURN    L
     C                   ENDIF
     C                   EVAL      L(1) = pN
     C                   RETURN    L
     PPEARLY           E
      * PACC: pN added to element 1 of its local array
     PPACC             B
     DPACC             PI             5  2 DIM(3)
     DpN                              5  0 VALUE
     DL                S              5  2 DIM(3)
     C                   EVAL      L(1) = L(1) + pN
     C                   RETURN    L
     PPACC             E
      * PWRAP: PSQ(pN) assigned to its local array, returned
     PPWRAP            B
     DPWRAP            PI             5  2 DIM(3)
     DpN                              5  0 VALUE
     DL                S              5  2 DIM(3)
     C                   EVAL      L = PSQ(pN)
     C                   RETURN    L
     PPWRAP            E
