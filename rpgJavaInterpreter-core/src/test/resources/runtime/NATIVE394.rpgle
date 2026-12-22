      * NATIVE394: CLEAR of arrays of a procedure: arrays it declares
      * (numbers, fixed-length strings, varying strings) and an array
      * passed to it by reference, in a loop. Run by
      * NativeRuntimeTest.localArrayClear, which expects the same output
      * on both runtimes (the old runtime's) and no statement left to the
      * old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 5 0 = number of 5 digits with 0 decimals; DIM(n) =
      * array of n elements; VARYING = string of varying length); C =
      * code. P ... B and P ... E = start and end of a procedure, whose D
      * lines are its own (local) data (PR = its prototype, PI = its
      * interface, a parameter line below them: VALUE = passed by value,
      * none = passed by reference, the procedure changes the caller's
      * array). CLEAR X = X back to blanks (zeros for numbers, length 0
      * for a varying string), each element for an array. EVAL =
      * assignment; A(I) = element I of array A; 'A' + B = text A
      * followed by B; %CHAR = number as text; %LEN = length; DO n I ...
      * ENDDO = loop with I from 1 to n; RETURN = the value of the
      * procedure; DSPLY = the output the test asserts on; SETON LR = end
      * of program.
     DR                S             60    VARYING
     DPA               S              3    DIM(2)
     DCLR              PR            60    VARYING
     DpN                             10I 0 VALUE
     DpA                              3    DIM(2)
      * CLR(2, PA): its arrays filled, then cleared, twice (the output
      * of the 2nd time); PA cleared by CLR too.
      * Expected: 6.0 7.0|xy|ab 3 .0|.0 [  ] 0 [   ]
     C                   EVAL      PA(1) = 'abc'
     C                   EVAL      PA(2) = 'def'
     C                   EVAL      R = CLR(2 : PA)
     C     R             DSPLY
      * PA after the call: blanks. Expected: [   |   ]
     C                   EVAL      R = '[' + PA(1) + '|' + PA(2) + ']'
     C     R             DSPLY
     C                   SETON                                        LR
      * CLR(pN, pA): pN times, NA, SA, VA and pA filled and shown, then
      * cleared and shown.
     PCLR              B
     DCLR              PI            60    VARYING
     DpN                             10I 0 VALUE
     DpA                              3    DIM(2)
     DNA               S              5  1 DIM(3)
     DSA               S              2    DIM(2)
     DVA               S              4    VARYING DIM(2)
     DI                S             10I 0
     DOUT              S             60    VARYING
     C                   DO        pN            I
     C                   EVAL      NA(1) = 5 + I - 1
     C                   EVAL      NA(3) = 7
     C                   EVAL      SA(2) = 'xy'
     C                   EVAL      VA(1) = 'ab'
     C                   EVAL      OUT = %CHAR(NA(1)) + ' ' + %CHAR(NA(3))
     C                   EVAL      OUT = OUT + '|' + SA(2) + '|' + VA(1)
     C                   EVAL      OUT = OUT + ' ' + %CHAR(%LEN(pA(1)))
     C                   CLEAR                   NA
     C                   CLEAR                   SA
     C                   CLEAR                   VA
     C                   CLEAR                   pA
     C                   EVAL      OUT = OUT + ' ' + %CHAR(NA(1) + NA(3))
     C                   EVAL      OUT = OUT + '|' + %CHAR(NA(2))
     C                   EVAL      OUT = OUT + ' [' + SA(2) + '] '
     C                   EVAL      OUT = OUT + %CHAR(%LEN(VA(1)))
     C                   EVAL      OUT = OUT + ' [' + pA(2) + ']'
     C                   ENDDO
     C                   RETURN    OUT
     PCLR              E
