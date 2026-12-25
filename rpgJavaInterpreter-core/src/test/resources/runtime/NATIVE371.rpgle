      * NATIVE371: %CHAR of a call of a procedure whose RETURN adds a call,
      * run by NativeRuntimeTest.charOfCallsInReturns, which expects the
      * same output on both runtimes and checks which statements run on
      * the old runtime. The old RETURN gives the value its expression
      * computes, not converted to the type of the procedure, and %CHAR
      * writes it with the decimals that value has: a sum has the larger
      * decimals of its operands, a call the decimals of the value its
      * own RETURN gave, a division many (34 digits in all).
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * 5 2 = 5 digits, 2 of them decimals); C = code. P ... B and P ... E
      * = start and end of a procedure (PR = its prototype, PI = its
      * interface, VALUE = a parameter passed as a copy). EVAL =
      * assignment; RETURN = the value of the procedure; IF/ENDIF; %CHAR =
      * number as text; 'A' + B = text A followed by B; DSPLY = the output
      * the test asserts on; SETON LR = end of program.
     DI                S              5  0
     DR                S            100    VARYING
     DPSUM             PR             7  2
     DpN                              5  0 VALUE
     DPONE             PR             3  1
     DPADD             PR             7  2
     DpN                              5  0 VALUE
     DPDIV             PR             7  2
     DPUSE             PR             7  2
     DPEL              PR             7  2
     DPMUL             PR             9  4
      * DA: a data structure without initial value, blank
     DDA               DS
     D  DAE                           5  2 DIM(2)
      * PSUM (recursive): PSUM(3) = 3.75 + 2.50 + 1.25 + .00, with 2
      * decimals; PSUM(I) in one EVAL with I after it, I = 2: 3.75.
      * Output: 7.50 3.75 2
     C                   EVAL      I = 2
     C                   EVAL      R = %CHAR(PSUM(3)) + ' ' + %CHAR(PSUM(I))
     C                             + ' ' + %CHAR(I)
     C     R             DSPLY
      * PADD: 1.00 + PONE() (1.5, 1 decimal): 2.50. Output: 2.50
     C                   EVAL      R = %CHAR(PADD(1))
     C     R             DSPLY
      * PUSE: 1.00 + PDIV(), a division of 34 digits: on the old runtime.
      * Output: 1.3333333333333333333333333333333333
     C                   EVAL      R = %CHAR(PUSE())
     C     R             DSPLY
      * PMUL: 1.00 * PEL(), the element DAE(1) of the data structure DA,
      * blank: the old runtime reads it as 0 without decimals (its
      * scale), so the product has 2 decimals, not 4: on the old runtime.
      * Output: .00
     C                   EVAL      R = %CHAR(PMUL())
     C     R             DSPLY
     C                   SETON                                        LR
      * PSUM: D = pN * 1.25 (2 decimals), .00 for pN <= 0, else D +
      * PSUM(pN - 1)
     PPSUM             B
     DPSUM             PI             7  2
     DpN                              5  0 VALUE
     DD                S              5  2
     C                   EVAL      D = pN * 1.25
     C                   IF        pN <= 0
     C                   RETURN    D
     C                   ENDIF
     C                   RETURN    D + PSUM(pN - 1)
     PPSUM             E
      * PONE: 1.5
     PPONE             B
     DPONE             PI             3  1
     C                   RETURN    1.5
     PPONE             E
      * PADD: D = pN (2 decimals) + PONE()
     PPADD             B
     DPADD             PI             7  2
     DpN                              5  0 VALUE
     DD                S              5  2
     C                   EVAL      D = pN
     C                   RETURN    D + PONE()
     PPADD             E
      * PDIV: 1.00 / 3
     PPDIV             B
     DPDIV             PI             7  2
     DD                S              5  2
     C                   EVAL      D = 1
     C                   RETURN    D / 3
     PPDIV             E
      * PUSE: D = 1.00, D + PDIV()
     PPUSE             B
     DPUSE             PI             7  2
     DD                S              5  2
     C                   EVAL      D = 1
     C                   RETURN    D + PDIV()
     PPUSE             E
      * PEL: the first element of DAE
     PPEL              B
     DPEL              PI             7  2
     C                   RETURN    DAE(1)
     PPEL              E
      * PMUL: D = 1.00, D * PEL()
     PPMUL             B
     DPMUL             PI             9  4
     DD                S              5  2
     C                   EVAL      D = 1
     C                   RETURN    D * PEL()
     PPMUL             E
