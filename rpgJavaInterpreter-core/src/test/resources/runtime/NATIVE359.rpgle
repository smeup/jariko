      * NATIVE359: procedures that return an indicator (type N), run by
      * NativeRuntimeTest.indicatorReturns, which expects the same output
      * on both runtimes and checks which statements run on the old
      * runtime. The old RETURN gives the value of its condition as it is.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * N = indicator, *ON or *OFF, '1' or '0' as text; 5 0 = 5 digits, no
      * decimals); C = code. P ... B and P ... E = start and end of a
      * procedure (PR = its prototype, PI = its interface, a parameter line
      * below them: no keyword = by reference, VALUE = by value). EVAL =
      * assignment; RETURN = the value of the procedure; IF/ELSE/ENDIF;
      * NOT = negation; 'A' + I = text A followed by '1' or '0'; DSPLY =
      * the output the test asserts on; SETON LR = end of program.
     DI1               S               N
     DI2               S               N
     DX                S              5  0
     DR                S             20    VARYING
     DPNOT             PR              N
     DpI                               N
     DPEVEN            PR              N
     DpN                              5  0 VALUE
     DPBIG             PR              N
     DpN                              5  0 VALUE
      * PNOT returns NOT pI: I1 *OFF gives I2 *ON, then I1 = NOT I2: R01
     C                   EVAL      I1 = *OFF
     C                   EVAL      I2 = PNOT(I1)
     C                   EVAL      I1 = PNOT(I2)
     C                   EVAL      R = 'R' + I1 + I2
     C     R             DSPLY
      * PEVEN (recursive): 4 is even, 3 is not: E4 O3
     C                   EVAL      R = ''
     C                   EVAL      X = 4
     C                   IF        PEVEN(X)
     C                   EVAL      R = 'E' + %CHAR(X)
     C                   ENDIF
     C                   EVAL      X = 3
     C                   IF        NOT(PEVEN(X))
     C                   EVAL      R = R + ' O' + %CHAR(X)
     C                   ENDIF
     C     R             DSPLY
      * PBIG returns pN > 10 (a comparison) or *OFF. Both on the old
      * runtime: in a condition with AND (a call there may not run) and
      * as the text '1' after A. Output: Y A1
     C                   EVAL      R = 'N'
     C                   IF        PBIG(20) AND X = 3
     C                   EVAL      R = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + ' A' + PBIG(11)
     C     R             DSPLY
     C                   SETON                                        LR
      * PNOT: NOT pI
     PPNOT             B
     DPNOT             PI              N
     DpI                               N
     C                   RETURN    NOT(pI)
     PPNOT             E
      * PEVEN: *ON for 0, else NOT PEVEN(pN - 1)
     PPEVEN            B
     DPEVEN            PI              N
     DpN                              5  0 VALUE
     C                   IF        pN = 0
     C                   RETURN    *ON
     C                   ENDIF
     C                   RETURN    NOT(PEVEN(pN - 1))
     PPEVEN            E
      * PBIG: pN > 10, *OFF for a negative pN
     PPBIG             B
     DPBIG             PI              N
     DpN                              5  0 VALUE
     C                   IF        pN < 0
     C                   RETURN    *OFF
     C                   ENDIF
     C                   RETURN    pN > 10
     PPBIG             E
