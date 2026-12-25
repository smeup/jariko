      * NATIVE218: LOOKUP with HI or LO in arrays declared ASCEND or
      * DESCEND, natively: the search follows the sequence of the array, as
      * the old runtime and IBM i do it. Run by
      * NativeRuntimeTest.sequenceLookups, which expects the same output on
      * both runtimes (expected values in the comments) and checks that no
      * statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * 3 0 = number of 3 digits with 0 decimals, 2 = 2 characters; DIM(n) =
      * array of n elements; ASCEND/DESCEND = kept in ascending/descending
      * order); C = code. V LOOKUP ARR(I) searches ARR for V from element I
      * and sets I to the element found (1 when none). Its indicators
      * (columns 71-76): HI (20) = an element greater than V, LO (21) = an
      * element smaller, EQ (22) = equal. On an ASCEND or DESCEND array HI
      * and LO give the nearest element in the sequence, searched forward
      * from I: HI on ASCEND the first greater, LO on ASCEND the last smaller
      * before the first one not smaller; on DESCEND the other way round. An
      * equal element, when EQ is asked too, wins. A number in columns 10-11
      * conditions a line. SETOFF = indicators off, EXSR/BEGSR = subroutine
      * call/definition, DO n K ... ENDDO = loop with K from 1 to n, EVAL =
      * assignment, %CHAR = number as text, + of strings joins them, DSPLY =
      * the output the test asserts on, SETON LR = end of program.
     DASC              S              3  0 DIM(5) ASCEND
     DDSC              S              3  0 DIM(5) DESCEND
     DSTR              S              2    DIM(4) ASCEND
     DI                S              3  0
     DK                S              3  0
     DV                S              3  0
     DKEY              S              2
     DW                S              1
     DR                S             80    VARYING
      * ASC is 10 20 30 40 50, DSC is 50 40 30 20 10, STR is AA BB DD EE
     C                   EVAL      ASC(1) = 10
     C                   EVAL      ASC(2) = 20
     C                   EVAL      ASC(3) = 30
     C                   EVAL      ASC(4) = 40
     C                   EVAL      ASC(5) = 50
     C                   EVAL      DSC(1) = 50
     C                   EVAL      DSC(2) = 40
     C                   EVAL      DSC(3) = 30
     C                   EVAL      DSC(4) = 20
     C                   EVAL      DSC(5) = 10
     C                   EVAL      STR(1) = 'AA'
     C                   EVAL      STR(2) = 'BB'
     C                   EVAL      STR(3) = 'DD'
     C                   EVAL      STR(4) = 'EE'
      * For V = 15, 25, 35, from the 1st element, one line each: HI and
      * LO in ASC, HI and LO in DSC, HI with EQ of V - 5 in ASC:
      * H2,L1,H4,L5,E1,
      * H3,L2,H3,L4,E2,
      * H4,L3,H2,L3,E3,
     C                   DO        3             K
     C                   EVAL      V = K * 10 + 5
     C                   EVAL      R = ''
     C                   EVAL      I = 1
     C                   SETOFF                                       202122
     C     V             LOOKUP    ASC(I)                             20
     C                   EXSR      SHOW
     C                   EVAL      I = 1
     C                   SETOFF                                       202122
     C     V             LOOKUP    ASC(I)                               21
     C                   EXSR      SHOW
     C                   EVAL      I = 1
     C                   SETOFF                                       202122
     C     V             LOOKUP    DSC(I)                             20
     C                   EXSR      SHOW
     C                   EVAL      I = 1
     C                   SETOFF                                       202122
     C     V             LOOKUP    DSC(I)                               21
     C                   EXSR      SHOW
     C                   EVAL      V = V - 5
     C                   EVAL      I = 1
     C                   SETOFF                                       202122
     C     V             LOOKUP    ASC(I)                             20  22
     C                   EXSR      SHOW
     C     R             DSPLY
     C                   ENDDO
      * From the 3rd element: LO of 15 in ASC finds nothing (30 is not
      * smaller); HI of 15 in DSC is 20, the last of 30 20 greater than
      * it; HI of 35 in ASC is 40. Strings: HI of CC is DD, LO of CC is
      * BB, LO with EQ of BB is BB: -1,H4,H4,H3,L2,E2,
     C                   EVAL      R = ''
     C                   EVAL      I = 3
     C                   SETOFF                                       202122
     C     15            LOOKUP    ASC(I)                               21
     C                   EXSR      SHOW
     C                   EVAL      I = 3
     C                   SETOFF                                       202122
     C     15            LOOKUP    DSC(I)                             20
     C                   EXSR      SHOW
     C                   EVAL      I = 3
     C                   SETOFF                                       202122
     C     35            LOOKUP    ASC(I)                             20
     C                   EXSR      SHOW
     C                   EVAL      KEY = 'CC'
     C                   EVAL      I = 1
     C                   SETOFF                                       202122
     C     KEY           LOOKUP    STR(I)                             20
     C                   EXSR      SHOW
     C                   EVAL      KEY = 'CC'
     C                   EVAL      I = 1
     C                   SETOFF                                       202122
     C     KEY           LOOKUP    STR(I)                               21
     C                   EXSR      SHOW
     C                   EVAL      KEY = 'BB'
     C                   EVAL      I = 1
     C                   SETOFF                                       202122
     C     KEY           LOOKUP    STR(I)                               2122
     C                   EXSR      SHOW
     C     R             DSPLY
     C                   SETON                                        LR
      * Adds the indicator LOOKUP set (H, L, E or - for none), I and a
      * comma to R
     C     SHOW          BEGSR
     C                   EVAL      W = '-'
     C   20              EVAL      W = 'H'
     C   21              EVAL      W = 'L'
     C   22              EVAL      W = 'E'
     C                   EVAL      R = R + W + %CHAR(I) + ','
     C                   ENDSR
