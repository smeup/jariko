      * NATIVE386: MOVEL and MOVE into data structures local to a
      * procedure. The structure gets new storage: the characters of the
      * value over its left (MOVEL) or its right (MOVE), with (P) over
      * blanks, a longer value cut to the structure. The procedure runs
      * natively; the results are those of the old runtime. Run by
      * NativeRuntimeTest.moveIntoLocalStructures, which expects the
      * same output on both runtimes and no statement left to the old
      * runtime.
      *
      * RPG notes: see NATIVE383; MOVEL = copy a value into the left
      * of a variable, MOVE into its right, (P) = blanks first; a data
      * structure (DS) is a record whose fields share its storage, so a
      * move into it changes its fields; RETURN = value of a procedure.
     DGS               S              6    INZ('progrm')
     DOUT              S             80    VARYING
     DPMV              PR            80    VARYING
     D pS                             6    VALUE
      * PMV twice: its structures start from INZ at every call.
      * Expected: XYc|123|129|Q     |XYc129|ABCDEF|ABogrm
      *           XYc|123|129|Q     |XYc129|ABCDEF|ABogrm
     C                   EVAL      OUT = PMV('hello')
     C     OUT           DSPLY
     C                   EVAL      OUT = PMV('second')
     C     OUT           DSPLY
     C                   SETON                                        LR
      * PMV: LA (abc and 123) and LB (ZZZZZZ), 6 characters each
     PPMV              B
     DPMV              PI            80    VARYING
     D pS                             6    VALUE
     DLA               DS                  QUALIFIED
     D A                              3    INZ('abc')
     D N                              3  0 INZ(123)
     DLB               DS                  QUALIFIED
     D B                              6    INZ('ZZZZZZ')
     DW                S             80    VARYING
      * MOVEL of 2 characters: LA = XYc123, N stays 123
     C                   MOVEL     'XY'          LA
     C                   EVAL      W = LA.A + '|' + %CHAR(LA.N)
      * MOVE of 1 character over the right: N = 129
     C                   MOVE      '9'           LA
     C                   EVAL      W = W + '|' + %CHAR(LA.N)
      * MOVEL(P): Q and blanks
     C                   MOVEL(P)  'Q'           LB
     C                   EVAL      W = W + '|' + LB.B
      * MOVEL of the parameter, then MOVE of the other structure
     C                   MOVEL     pS            LB
     C                   MOVE      LA            LB
     C                   EVAL      W = W + '|' + LB.B
      * A longer value: cut to the 6 characters of LB
     C                   MOVEL     'ABCDEFGH'    LB
     C                   EVAL      W = W + '|' + LB.B
      * MOVE of a string of the program (6 characters) into the
      * right of LB, then MOVEL of 'AB': ABogrm
     C                   MOVE      GS            LB
     C                   MOVEL     'AB'          LB
     C                   EVAL      W = W + '|' + LB.B
     C                   RETURN    W
     PPMV              E
