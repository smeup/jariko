      * NATIVE138: LOOKUP of a string in an array of varying strings,
      * natively, as the old runtime does it. Run by
      * NativeRuntimeTest.varyingLookups, which expects the same output on
      * both runtimes (expected values in the comments) and checks that no
      * statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * 3 0 = number of 3 digits with 0 decimals, 5 = 5 characters; DIM(n)
      * = array of n elements; VARYING = string of varying length; two
      * strings are compared with the shorter padded with blanks, so
      * 'AB' equals 'AB '); C = code. V LOOKUP
      * ARR searches ARR for V; ARR(I) starts from element I and sets I to
      * the element found (1 when none). Its indicators (columns 71-76):
      * HI (20) = the first element greater than V, LO (21) = smaller
      * (searched backwards), EQ (22) = equal. %FOUND = whether the last
      * LOOKUP found one. A number in columns 10-11 conditions a line.
      * SETOFF = indicators off, EXSR/BEGSR = subroutine call/definition,
      * DO n K ... ENDDO = loop with K from 1 to n, %SUBST(S:P:N) = N
      * characters of S from P, %TRIM = without leading and trailing
      * blanks, DSPLY = displayed output (what the test checks), SETON LR
      * = end of program.
     DVAR              S              5    DIM(5) VARYING
     DI                S              3  0
     DK                S              3  0
     DF                S              3
     DV                S              5    VARYING
     DP                S              5
     DALL              S             15    INZ('A    B    ABC  ')
     DW                S              1
     DR                S             30    VARYING
      * VAR is 'AB', 'A', 'ABC', 'B', '' (empty)
     C                   EVAL      VAR(1) = 'AB'
     C                   EVAL      VAR(2) = 'A'
     C                   EVAL      VAR(3) = 'ABC'
     C                   EVAL      VAR(4) = 'B'
     C                   EVAL      VAR(5) = ''
      * 'A' is the 2nd element: E2
     C                   SETOFF                                       202122
     C                   EVAL      I = 1
     C     'A'           LOOKUP    VAR(I)                                 22
     C                   EXSR      SHOW
      * F = 'AB ' (fixed length, with a trailing blank) from the 2nd: no
      * element after it equals it; searched before the 2nd too, 'AB'
      * padded with a blank does: E1
     C                   SETOFF                                       202122
     C                   EVAL      F = 'AB'
     C                   EVAL      I = 2
     C     F             LOOKUP    VAR(I)                                 22
     C                   EXSR      SHOW
      * V = 'AB' (varying) from the 3rd: none after it, searched before
      * the 3rd as well? no (only from the 2nd or the last): -1
     C                   SETOFF                                       202122
     C                   EVAL      V = 'AB'
     C                   EVAL      I = 3
     C     V             LOOKUP    VAR(I)                                 22
     C                   EXSR      SHOW
      * V = 'AB' from the last: searched before it too: E1
     C                   SETOFF                                       202122
     C                   EVAL      I = 5
     C     V             LOOKUP    VAR(I)                                 22
     C                   EXSR      SHOW
      * the first greater than 'AB' from the 1st: 'ABC': H3
     C                   SETOFF                                       202122
     C                   EVAL      I = 1
     C     V             LOOKUP    VAR(I)                             20
     C                   EXSR      SHOW
      * backwards from the 5th, smaller than 'AB': '' (empty): L5
     C                   SETOFF                                       202122
     C                   EVAL      I = 5
     C     V             LOOKUP    VAR(I)                               21
     C                   EXSR      SHOW
      * without index, V = 'B' is found (I is not changed): E5
     C                   SETOFF                                       202122
     C                   EVAL      V = 'B'
     C     V             LOOKUP    VAR                                    22
     C                   EXSR      SHOW
      * In a loop: 'A', 'B', 'ABC' cut from ALL into the fixed P, then
      * trimmed into V; P (with trailing blanks) and V are both found;
      * %FOUND gives Y or N: YYYYYY
     C                   EVAL      R = ''
     C                   DO        3             K
     C                   EVAL      P = %SUBST(ALL:K * 5 - 4:5)
     C     P             LOOKUP    VAR                                    22
     C                   IF        %FOUND
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   EVAL      V = %TRIM(P)
     C     V             LOOKUP    VAR                                    22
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
