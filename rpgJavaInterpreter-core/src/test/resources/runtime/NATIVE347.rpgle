      * NATIVE347: arrays passed by reference to procedures, run by
      * NativeRuntimeTest.arrayParameters, which expects the same output on
      * both runtimes and checks which statements run on the old runtime.
      * The old runtime gives the procedure a COPY of the array, converted
      * to the type of the parameter (its elements and its number of
      * elements), and at the end of the call gives the copy back to the
      * array passed when the two differ (converted back). So a procedure
      * does not see the caller's array change while it runs: writes are
      * visible to the caller only after the call ends.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * 5 2 = 5 digits, 2 decimals; a length alone = a string of that
      * length; DIM(3) = array of 3 elements, A(I) = element I, from 1; DS =
      * data structure, its fields below it; INZ = initial value); C = code.
      * P ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface, a parameter line below them: no
      * keyword = by reference, VALUE = by value). EVAL = assignment; RETURN
      * = the value of the procedure; CALLP = call of a procedure; FOR ...
      * ENDFOR = loop; IF/ENDIF; %CHAR = number as text; %TRIM = without
      * blanks around; DSPLY = the output the test asserts on; SETON LR =
      * end of program.
     DNA               S              5  2 DIM(3)
     DSA               S              4    DIM(2)
     DNB               S              7  3 DIM(4)
     DT                S              9  2
     DN                S              9  2
     DR                S            100    VARYING
     DPSUM             PR
     DpA                              5  2 DIM(3)
     DpT                              9  2
     DPDBL             PR
     DpA                              5  2 DIM(3)
     DPUP              PR
     DpS                              4    DIM(2)
     DPCUT             PR
     DpX                              5  1 DIM(3)
     DPNONE            PR
     DpA                              5  2 DIM(3)
     DpN                              9  2
     DPGLB             PR
     DpA                              5  2 DIM(3)
     DPREC             PR
     DpA                              5  2 DIM(3)
     DpN                              5  0 VALUE
     DPCALLER          PR
     DPF               PR             9  2
     DpA                              5  2 DIM(3)
      * Numbers: PSUM gives the sum of the elements in pT (1.50 + 2.25 +
      * 3.00 = 6.75); PDBL doubles each element, seen by the caller after
      * the call: 6.75 3.00 4.50 6.00
     C                   EVAL      NA(1) = 1.5
     C                   EVAL      NA(2) = 2.25
     C                   EVAL      NA(3) = 3
     C                   CALLP     PSUM(NA: T)
     C                   CALLP     PDBL(NA)
     C                   EVAL      R = %CHAR(T) + ' ' + %CHAR(NA(1))
     C                   EVAL      R = R + ' ' + %CHAR(NA(2))
     C                   EVAL      R = R + ' ' + %CHAR(NA(3))
     C     R             DSPLY
      * Strings: PUP sets the elements to XY and XYZ: |XY  ||XYZ |
     C                   EVAL      SA(1) = 'AB'
     C                   CALLP     PUP(SA)
     C                   EVAL      R = '|' + SA(1) + '||' + SA(2) + '|'
     C     R             DSPLY
      * Other types: NB (7 3, 4 elements) passed to pX (5 1, 3 elements):
      * the copy has 1.2 2.3 3.4 (decimals cut), PCUT adds 1 to the first;
      * given back, NB gets 3 elements and a 4th of zero (the old runtime
      * converts the copy back to NB): 2.200 2.300 3.400 .000
     C                   EVAL      NB(1) = 1.234
     C                   EVAL      NB(2) = 2.345
     C                   EVAL      NB(3) = 3.456
     C                   EVAL      NB(4) = 4.567
     C                   CALLP     PCUT(NB)
     C                   EVAL      R = %CHAR(NB(1)) + ' ' + %CHAR(NB(2))
     C                   EVAL      R = R + ' ' + %CHAR(NB(3))
     C                   EVAL      R = R + ' ' + %CHAR(NB(4))
     C     R             DSPLY
      * PNONE never names its array; PGLB writes NA(1) of the program but not
      * its copy, given back over NA(1) (the old runtime gives the copy back
      * as it differs from NA now): 1.00 3.00. PGLB stays on the old
      * runtime: it names NA, which it is passed too
     C                   CALLP     PNONE(NA: N)
     C                   CALLP     PGLB(NA)
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(NA(1))
     C     R             DSPLY
      * On the old runtime: PREC (recursive: a CALLP in a procedure) adds 1
      * to the first element 3 times (6.00); PCALLER (a CALLP in it) calls
      * PDBL (12.00); NA(1) read in the statement that calls PF (NA(1) * 10,
      * an array passed in an expression): 12.00 132.00
     C                   CALLP     PREC(NA: 3)
     C                   CALLP     PCALLER()
     C                   EVAL      T = NA(1) + PF(NA)
     C                   EVAL      R = %CHAR(NA(1)) + ' ' + %CHAR(T)
     C     R             DSPLY
     C                   SETON                                        LR
      * PSUM: pT = the sum of the elements of pA
     PPSUM             B
     DPSUM             PI
     DpA                              5  2 DIM(3)
     DpT                              9  2
     C                   EVAL      pT = pA(1) + pA(2) + pA(3)
     PPSUM             E
      * PDBL: each element of pA doubled
     PPDBL             B
     DPDBL             PI
     DpA                              5  2 DIM(3)
     DK                S              5  0
     C                   FOR       K = 1 TO 3
     C                   EVAL      pA(K) = pA(K) * 2
     C                   ENDFOR
     PPDBL             E
      * PUP: the first element XY, the second the first followed by Z
     PPUP              B
     DPUP              PI
     DpS                              4    DIM(2)
     C                   EVAL      pS(1) = 'XY'
     C                   EVAL      pS(2) = %TRIM(pS(1)) + 'Z'
     PPUP              E
      * PCUT: 1 added to the first element
     PPCUT             B
     DPCUT             PI
     DpX                              5  1 DIM(3)
     C                   EVAL      pX(1) = pX(1) + 1
     PPCUT             E
      * PNONE: pN = 1, its array not named
     PPNONE            B
     DPNONE            PI
     DpA                              5  2 DIM(3)
     DpN                              9  2
     C                   EVAL      pN = 1
     PPNONE            E
      * PGLB: NA(1) of the program = 99, its copy pA unchanged
     PPGLB             B
     DPGLB             PI
     DpA                              5  2 DIM(3)
     C                   EVAL      NA(1) = 99
     PPGLB             E
      * PREC: pA(1) + 1, then PREC(pA: pN - 1) while pN > 1
     PPREC             B
     DPREC             PI
     DpA                              5  2 DIM(3)
     DpN                              5  0 VALUE
     C                   EVAL      pA(1) = pA(1) + 1
     C                   IF        pN > 1
     C                   CALLP     PREC(pA: pN - 1)
     C                   ENDIF
     PPREC             E
      * PCALLER: PDBL(NA)
     PPCALLER          B
     DPCALLER          PI
     C                   CALLP     PDBL(NA)
     PPCALLER          E
      * PF: the first element * 10
     PPF               B
     DPF               PI             9  2
     DpA                              5  2 DIM(3)
     C                   RETURN    pA(1) * 10
     PPF               E
