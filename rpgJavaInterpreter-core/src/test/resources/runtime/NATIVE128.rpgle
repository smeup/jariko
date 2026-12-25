      * NATIVE128: LOOKUP of a number in a numeric array, natively, as the
      * old runtime does it. Run by NativeRuntimeTest.numericLookups, which
      * expects the same output on both runtimes (expected values in the
      * comments) and checks that no statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * 5 0 = number of 5 digits with 0 decimals, 7 2 = 7 digits with 2
      * decimals; DIM(n) = array of n elements; VARYING = string of varying
      * length); C = code. V LOOKUP ARR searches ARR for V; ARR(I) starts
      * from element I and sets I to the element found (1 when none). Its
      * indicators (columns 71-76): HI (20) = the first element greater than
      * V, LO (21) = smaller (searched backwards), EQ (22) = equal. Numbers
      * are compared by value, whatever their decimals. %FOUND = whether the
      * last LOOKUP found one. A number in columns 10-11 conditions a line.
      * SETOFF = indicators off, EXSR/BEGSR = subroutine call/definition,
      * DO n K ... ENDDO = loop with K from 1 to n, DSPLY = displayed output
      * (what the test checks), SETON LR = end of program.
     DNUM              S              5  0 DIM(6)
     DDEC              S              7  2 DIM(4)
     DBIG              S             20  0 DIM(3)
     DI                S              3  0
     DK                S              3  0
     DN                S              5  0
     DX                S              7  2
     DB                S             20  0
     DW                S              1
     DR                S             30    VARYING
      * NUM is 10 30 20 30 50 40, DEC is 1.50 2.25 -3.00 9.99
     C                   EVAL      NUM(1) = 10
     C                   EVAL      NUM(2) = 30
     C                   EVAL      NUM(3) = 20
     C                   EVAL      NUM(4) = 30
     C                   EVAL      NUM(5) = 50
     C                   EVAL      NUM(6) = 40
     C                   EVAL      DEC(1) = 1.50
     C                   EVAL      DEC(2) = 2.25
     C                   EVAL      DEC(3) = -3.00
     C                   EVAL      DEC(4) = 9.99
      * BIG is 1, 12345678901234567890 (more than a long holds), 5
     C                   EVAL      BIG(1) = 1
     C                   EVAL      BIG(2) = 1234567890123456789 * 10
     C                   EVAL      BIG(3) = 5
      * 30 is the 2nd element (I is not changed): E0
     C                   SETOFF                                       202122
     C                   EVAL      I = 0
     C     30            LOOKUP    NUM                                    22
     C                   EXSR      SHOW
      * N = 30 from the 3rd: the 4th: E4
     C                   SETOFF                                       202122
     C                   EVAL      N = 30
     C                   EVAL      I = 3
     C     N             LOOKUP    NUM(I)                                 22
     C                   EXSR      SHOW
      * no 30 from the 5th: I becomes 1: -1
     C                   SETOFF                                       202122
     C                   EVAL      I = 5
     C     30            LOOKUP    NUM(I)                                 22
     C                   EXSR      SHOW
      * no 10 from the last: searched before it: E1
     C                   SETOFF                                       202122
     C                   EVAL      I = 6
     C     10            LOOKUP    NUM(I)                                 22
     C                   EXSR      SHOW
      * the first greater than 35: 50: H5
     C                   SETOFF                                       202122
     C                   EVAL      I = 1
     C     35            LOOKUP    NUM(I)                             20
     C                   EXSR      SHOW
      * backwards from the 6th, smaller than 25: 20: L3
     C                   SETOFF                                       202122
     C                   EVAL      I = 6
     C     25            LOOKUP    NUM(I)                               21
     C                   EXSR      SHOW
      * X = 20.00 equals the integer 20: E3
     C                   SETOFF                                       202122
     C                   EVAL      X = 20
     C                   EVAL      I = 1
     C     X             LOOKUP    NUM(I)                                 22
     C                   EXSR      SHOW
      * X = 20.5: no equal, 30 is greater: H2
     C                   SETOFF                                       202122
     C                   EVAL      X = 20.5
     C                   EVAL      I = 1
     C     X             LOOKUP    NUM(I)                             20  22
     C                   EXSR      SHOW
      * 2.25 in the decimal array: E2
     C                   SETOFF                                       202122
     C                   EVAL      I = 1
     C     2.25          LOOKUP    DEC(I)                                 22
     C                   EXSR      SHOW
      * N = -3 equals -3.00: E3
     C                   SETOFF                                       202122
     C                   EVAL      N = -3
     C                   EVAL      I = 1
     C     N             LOOKUP    DEC(I)                                 22
     C                   EXSR      SHOW
      * B beyond a long found in BIG: E2
     C                   SETOFF                                       202122
     C                   EVAL      B = BIG(2)
     C                   EVAL      I = 1
     C     B             LOOKUP    BIG(I)                                 22
     C                   EXSR      SHOW
      * B is greater than 5, smaller than BIG(2): from the 3rd back: L3
     C                   SETOFF                                       202122
     C                   EVAL      I = 3
     C     B             LOOKUP    BIG(I)                               21
     C                   EXSR      SHOW
      * In a loop: 10, 20 ... 60 searched in NUM; %FOUND gives Y or N:
      * YYYYYN
     C                   EVAL      R = ''
     C                   DO        6             K
     C                   EVAL      N = K * 10
     C     N             LOOKUP    NUM                                    22
     C                   IF        %FOUND
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   ENDDO
     C     R             DSPLY
     C                   SETON                                        LR
      * Displays the indicator LOOKUP set (H, L, E or - for none) and I
     C     SHOW          BEGSR
     C                   EVAL      W = '-'
     C   20              EVAL      W = 'H'
     C   21              EVAL      W = 'L'
     C   22              EVAL      W = 'E'
     C                   EVAL      R = W + %CHAR(I)
     C     R             DSPLY
     C                   ENDSR
