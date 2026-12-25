      * NATIVE364: arrays passed by reference to procedures called in
      * expressions, run by NativeRuntimeTest.arrayArgumentsInExpressions,
      * which expects the same output on both runtimes and checks which
      * statements run on the old runtime. As by CALLP (see NATIVE347) the
      * procedure gets a COPY of the array, converted to its parameter, and
      * gives it back when the call ends, right after the call: a call on
      * its right in the same expression sees the new values. An expression
      * that also reads the array passed stays on the old runtime.
      *
      * RPG notes: see NATIVE347 (DIM, PR/PI, by reference, EVAL, RETURN);
      * IF/ELSE/ENDIF; %CHAR = number as text; DSPLY = the output the test
      * asserts on; SETON LR = end of program.
     DNA               S              5  2 DIM(3)
     DNB               S              7  3 DIM(4)
     DT                S              9  2
     DN                S              5  0
     DR                S            100    VARYING
     DPSUM             PR             9  2
     DpA                              5  2 DIM(3)
     DPCNT             PR             5  0
     DpX                              5  1 DIM(3)
     DPFIRST           PR             9  2
     DpA                              5  2 DIM(3)
      * PSUM(NA) gives the sum (6.75) and doubles the elements:
      * 6.75 2.50 5.00 6.00
     C                   EVAL      NA(1) = 1.25
     C                   EVAL      NA(2) = 2.5
     C                   EVAL      NA(3) = 3
     C                   EVAL      T = PSUM(NA)
     C                   EXSR      SHOWNA
      * Two calls: the second sees the array the first gave back (13.50 +
      * 27.00): 40.50 10.00 20.00 24.00
     C                   EVAL      T = PSUM(NA) + PSUM(NA)
     C                   EXSR      SHOWNA
      * NA(1) read after the call, which gave it back (54.00 + 20.00), on
      * the old runtime: 74.00 20.00 40.00 48.00
     C                   EVAL      T = PSUM(NA) + NA(1)
     C                   EXSR      SHOWNA
      * In a condition: 108.00 > 100, then the array doubled: BIG
     C                   IF        PSUM(NA) > 100
     C                   EVAL      R = 'BIG'
     C                   ELSE
     C                   EVAL      R = 'SMALL'
     C                   ENDIF
     C     R             DSPLY
      * PFIRST only reads its copy: nothing given back: 40.00 40.00
     C                   EVAL      T = PFIRST(NA)
     C                   EVAL      R = %CHAR(T) + ' ' + %CHAR(NA(1))
     C     R             DSPLY
      * NB (7 3, 4 elements) to a 5 1 parameter of 3 elements: PCNT counts
      * the elements over 2 and sets the third to 9.9; the copy is given
      * back converted to NB (the 1.25 passed became 1.2, the fourth
      * element is 0: the copy has 3): 20 1.200 2.500 9.900 .000
     C                   EVAL      NB(1) = 1.25
     C                   EVAL      NB(2) = 2.5
     C                   EVAL      NB(3) = 3.75
     C                   EVAL      NB(4) = 4
     C                   EVAL      N = PCNT(NB) * 10
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(NB(1)) + ' '
     C                   EVAL      R = R + %CHAR(NB(2)) + ' '
     C                   EVAL      R = R + %CHAR(NB(3)) + ' ' + %CHAR(NB(4))
     C     R             DSPLY
     C                   SETON                                        LR
      * SHOWNA: T and the elements of NA
     C     SHOWNA        BEGSR
     C                   EVAL      R = %CHAR(T) + ' ' + %CHAR(NA(1)) + ' '
     C                   EVAL      R = R + %CHAR(NA(2)) + ' ' + %CHAR(NA(3))
     C     R             DSPLY
     C                   ENDSR
      * PSUM: the sum of the elements, each element doubled
     PPSUM             B
     DPSUM             PI             9  2
     DpA                              5  2 DIM(3)
     DS                S              9  2
     DK                S              5  0
     C                   EVAL      S = 0
     C                   FOR       K = 1 TO 3
     C                   EVAL      S = S + pA(K)
     C                   EVAL      pA(K) = pA(K) * 2
     C                   ENDFOR
     C                   RETURN    S
     PPSUM             E
      * PCNT: how many elements are over 2; the third set to 9.9
     PPCNT             B
     DPCNT             PI             5  0
     DpX                              5  1 DIM(3)
     DC                S              5  0
     DK                S              5  0
     C                   EVAL      C = 0
     C                   FOR       K = 1 TO 3
     C                   IF        pX(K) > 2
     C                   EVAL      C = C + 1
     C                   ENDIF
     C                   ENDFOR
     C                   EVAL      pX(3) = 9.9
     C                   RETURN    C
     PPCNT             E
      * PFIRST: the first element, the array unchanged
     PPFIRST           B
     DPFIRST           PI             9  2
     DpA                              5  2 DIM(3)
     C                   RETURN    pA(1)
     PPFIRST           E
