      * NATIVE432: MOVE and MOVEL into array elements, of array elements
      * (an element of a data structure array too, and an element into an
      * indicator), and MOVEL(P) of an unlimited string into an unlimited
      * field. Run by NativeRuntimeTest.movesOfAndIntoElements, which
      * expects the same output on both runtimes and no statement left to
      * the old one (the first EVAL, a structure into an element of a
      * structure array, is native since NATIVE455).
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * its fields below it; QUALIFIED DIM(2) = an array of 2 structures,
      * ARR(1) the first; S = standalone variable; DIM = array; INZ =
      * initial value; a 0 in column 40 = unlimited string); C = code.
      * MOVEL A B = A copied over B from the left, MOVE from the right,
      * (P) blanks the rest of B first; X(i) = element i of array X;
      * Z-ADD 2 J 3 0 = J (declared there) gets 2; *IN57 = indicator 57;
      * EVAL = assignment; %CHAR = a number as text; + joins strings;
      * DSPLY = the output the test asserts on; SETON LR = end of program.
     DARR              DS                  QUALIFIED DIM(2)
     D RF                             3
     DA                DS
     D AF                             3    INZ('aaa')
     DX                S              3
     DCD               S              2    DIM(3)
     DNU               S              2  0 DIM(3)
     DSN               S              1    DIM(2)
     DUDS              DS            10
     D UA                              0   INZ('test')
     D UB                              0   INZ('')
     DRES              S             50    VARYING
      * Expected: see NativeRuntimeTest (the old runtime's output)
     C                   EVAL      ARR(1) = A
     C                   MOVEL     ARR(1)        X
     C                   Z-ADD     2             J                 3 0
     C                   MOVEL     'okk'         CD(J)
     C                   MOVE      'abc'         CD(1)
     C                   MOVE      'zz'          CD(3)
     C                   MOVEL(P)  'x'           CD(3)
     C                   MOVE      1234          NU(2)
     C                   MOVEL     NU(2)         NU(1)
     C                   MOVEL     -56           NU(3)
     C                   EVAL      RES = X + ' ' + CD(1) + CD(2) + CD(3) + ' '
     C                   EVAL      RES = RES + %CHAR(NU(1)) + ' ' + %CHAR(NU(2))
     C                   EVAL      RES = RES + ' ' + %CHAR(NU(3))
     C     RES           DSPLY
     C                   EVAL      SN(1) = '1'
     C                   MOVE      SN(1)         *IN57
     C                   MOVE      CD(2)         CD(1)
     C                   EVAL      RES = CD(1)
     C                   IF        *IN57
     C                   EVAL      RES = RES + ' on'
     C                   ENDIF
     C     RES           DSPLY
     C                   MOVEL(P)  UA            UB
     C     UB            DSPLY
     C                   SETON                                        LR
