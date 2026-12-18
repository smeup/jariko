      * NATIVE145: LOOKUP in arrays that are fields of a data structure,
      * natively, as the old runtime does it. Run by
      * NativeRuntimeTest.dataStructureLookups, which expects the same
      * output on both runtimes (expected values in the comments) and
      * checks that no statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * DS = data structure: its fields follow it and share its bytes,
      * like a byte buffer read through views; 3 = 3 characters; 5 2 =
      * number of 5 digits with 2 decimals, stored as text digits (zoned);
      * 7P 2 = the same packed (two digits per byte); DIM(n) = array of n
      * elements); C = code. V LOOKUP ARR searches ARR for V; ARR(I)
      * starts from element I and sets I to the element found (1 when
      * none). Its indicators (columns 71-76): HI (20) = the first element
      * greater than V, LO (21) = smaller (searched backwards), EQ (22) =
      * equal. %FOUND = whether the last LOOKUP found one. SETOFF =
      * indicators off, EXSR/BEGSR = subroutine call/definition, DO n K
      * ... ENDDO = loop with K from 1 to n, %SUBST(S:P:N) = N characters
      * of S from P, %CHAR = a number as text, DSPLY = displayed output
      * (what the test checks), SETON LR = end of program.
     DADS              DS
     DNAM                             3    DIM(4)
     DQTY                             5  2 DIM(4)
     DPK                              7P 2 DIM(3)
     DI                S              3  0
     DK                S              3  0
     DQ                S              5  2
     DSTR              S              3
     DW                S              1
     DR                S             30    VARYING
      * NAM is 'AA', 'BB', 'CC', 'BB'; QTY is 1.50, 2.25, 3.00, 2.25;
      * PK is 10.00, 20.50, 30.00
     C                   EVAL      NAM(1) = 'AA'
     C                   EVAL      NAM(2) = 'BB'
     C                   EVAL      NAM(3) = 'CC'
     C                   EVAL      NAM(4) = 'BB'
     C                   EVAL      QTY(1) = 1.5
     C                   EVAL      QTY(2) = 2.25
     C                   EVAL      QTY(3) = 3
     C                   EVAL      QTY(4) = 2.25
     C                   EVAL      PK(1) = 10
     C                   EVAL      PK(2) = 20.5
     C                   EVAL      PK(3) = 30
      * STR = 'BB' (3 characters, like the elements) from the 1st: E2
     C                   SETOFF                                       202122
     C                   EVAL      STR = 'BB'
     C                   EVAL      I = 1
     C     STR           LOOKUP    NAM(I)                                 22
     C                   EXSR      SHOW
      * STR = 'BB' from the 3rd: E4
     C                   SETOFF                                       202122
     C                   EVAL      I = 3
     C     STR           LOOKUP    NAM(I)                                 22
     C                   EXSR      SHOW
      * STR = 'AA' from the last: none after it, searched before it
      * too: E1
     C                   SETOFF                                       202122
     C                   EVAL      STR = 'AA'
     C                   EVAL      I = 4
     C     STR           LOOKUP    NAM(I)                                 22
     C                   EXSR      SHOW
      * the first greater than STR = 'BB' from the 1st: 'CC': H3
     C                   SETOFF                                       202122
     C                   EVAL      STR = 'BB'
     C                   EVAL      I = 1
     C     STR           LOOKUP    NAM(I)                             20
     C                   EXSR      SHOW
      * STR = 'XX' is not there: I becomes 1: -1
     C                   SETOFF                                       202122
     C                   EVAL      STR = 'XX'
     C                   EVAL      I = 2
     C     STR           LOOKUP    NAM(I)                                 22
     C                   EXSR      SHOW
      * Q = 2.25 from the 1st: E2
     C                   SETOFF                                       202122
     C                   EVAL      Q = 2.25
     C                   EVAL      I = 1
     C     Q             LOOKUP    QTY(I)                                 22
     C                   EXSR      SHOW
      * the integer 3 equals 3.00 by value: E3 (a literal is compared as
      * it is: 'BB' would not equal the element 'BB ', in the old runtime)
     C                   SETOFF                                       202122
     C                   EVAL      I = 1
     C     3             LOOKUP    QTY(I)                                 22
     C                   EXSR      SHOW
      * 1.5 from the 2nd: none after it, searched before it too: E1
     C                   SETOFF                                       202122
     C                   EVAL      Q = 1.5
     C                   EVAL      I = 2
     C     Q             LOOKUP    QTY(I)                                 22
     C                   EXSR      SHOW
      * backwards from the 4th, smaller than 2.5: 2.25 at the 4th: L4
     C                   SETOFF                                       202122
     C                   EVAL      Q = 2.5
     C                   EVAL      I = 4
     C     Q             LOOKUP    QTY(I)                               21
     C                   EXSR      SHOW
      * greater than 20 in the packed PK, from the 1st: 20.50: H2
     C                   SETOFF                                       202122
     C                   EVAL      I = 1
     C     20            LOOKUP    PK(I)                              20
     C                   EXSR      SHOW
      * In a loop: 10, 20, 30 searched in PK, then the 2-character
      * pieces 'AA', 'BB', 'XX', 'CC' in NAM; %FOUND gives Y or N:
      * YNYYYNY
     C                   EVAL      R = ''
     C                   DO        3             K
     C                   EVAL      Q = K * 10
     C     Q             LOOKUP    PK                                     22
     C                   EXSR      FOUND
     C                   ENDDO
     C                   DO        4             K
     C                   EVAL      STR = %SUBST('AABBXXCC':K * 2 - 1:2)
     C     STR           LOOKUP    NAM                                    22
     C                   EXSR      FOUND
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
      * Appends Y to R when the last LOOKUP found the value, else N
     C     FOUND         BEGSR
     C                   IF        %FOUND
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   ENDSR
