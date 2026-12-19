      * LOOKUP of a character in an array, natively, as jariko does it.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (expected values in the comments). RPG
      * notes: fixed format, D = declarations (1 DIM(10) = array of ten
      * 1-character elements), C = code. V LOOKUP ARR searches ARR for V;
      * ARR(I) starts from element I and sets I to the element found (1
      * when none). Its indicators (columns 71-76): HI (20) = the first
      * element greater than V, LO (21) = smaller (searched backwards),
      * EQ (22) = equal. %FOUND = whether the last LOOKUP found one. A
      * number in columns 10-11 conditions a line. SETOFF = indicators
      * off, EXSR/BEGSR = subroutine, DSPLY = displayed output (what the
      * test checks), SETON LR = end. Comparisons are in EBCDIC order
      * (blank, lowercase, uppercase, digits), the shorter string padded
      * with blanks to the length of the longer one.
     DARR              S              1    DIM(10)
     DI                S              3  0
     DW                S              1
     DR                S             10
     C                   EVAL      ARR(1) = 'Q'
     C                   EVAL      ARR(2) = 'C'
     C                   EVAL      ARR(3) = 'D'
     C                   EVAL      ARR(4) = 'G'
     C                   EVAL      ARR(5) = 'H'
     C                   EVAL      ARR(6) = 'I'
     C                   EVAL      ARR(7) = 'A'
     C                   EVAL      ARR(8) = 'B'
     C                   EVAL      ARR(9) = 'D'
      * ARR is Q C D G H I A B D and a blank
      * A is the 7th element (I is not changed): E0
     C                   SETOFF                                       202122
     C                   EVAL      I = 0
     C     'A'           LOOKUP    ARR                                    22
     C                   EXSR      SHOW
      * no Z: -0
     C                   SETOFF                                       202122
     C                   EVAL      I = 0
     C     'Z'           LOOKUP    ARR                                    22
     C                   EXSR      SHOW
      * no A from the 8th: I becomes 1: -1
     C                   SETOFF                                       202122
     C                   EVAL      I = 8
     C     'A'           LOOKUP    ARR(I)                                 22
     C                   EXSR      SHOW
      * from the 2nd: the 7th: E7
     C                   SETOFF                                       202122
     C                   EVAL      I = 2
     C     'A'           LOOKUP    ARR(I)                                 22
     C                   EXSR      SHOW
      * not after the 2nd: searched before it: E1
     C                   SETOFF                                       202122
     C                   EVAL      I = 2
     C     'Q'           LOOKUP    ARR(I)                                 22
     C                   EXSR      SHOW
      * from the last: searched before it: E1
     C                   SETOFF                                       202122
     C                   EVAL      I = 10
     C     'Q'           LOOKUP    ARR(I)                                 22
     C                   EXSR      SHOW
      * the first greater than J: Q: H1
     C                   SETOFF                                       202122
     C                   EVAL      I = 1
     C     'J'           LOOKUP    ARR(I)                             20
     C                   EXSR      SHOW
      * backwards from the 10th: the blank: L10
     C                   SETOFF                                       202122
     C                   EVAL      I = 10
     C     'E'           LOOKUP    ARR(I)                               21
     C                   EXSR      SHOW
      * no E, Q is greater: HI: H0
     C                   SETOFF                                       202122
     C                   EVAL      I = 0
     C     'E'           LOOKUP    ARR                                20  22
     C                   EXSR      SHOW
      * 'A ' is 'A' padded with blanks: the 7th: E0
     C                   SETOFF                                       202122
     C                   EVAL      I = 0
     C     'A '          LOOKUP    ARR                                    22
     C                   EXSR      SHOW
      * LO from the 1st: only the 1st is searched: -0
     C                   SETOFF                                       202122
     C                   EVAL      I = 0
     C     'a'           LOOKUP    ARR                                  21
     C                   EXSR      SHOW
      * A is found: FOUND
     C     'A'           LOOKUP    ARR                                    22
     C                   IF        %FOUND
     C     'FOUND'       DSPLY
     C                   ENDIF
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
