      * NATIVE419: MOVE and MOVEL into a whole data structure of
      * *BLANKS, *HIVAL, *LOVAL, of numbers and of an unlimited string.
      * Run by NativeRuntimeTest.movesIntoWholeStructures, which
      * expects the same output on both runtimes and no statement left
      * to the old one. The old runtime assigns a figurative constant
      * to the structure as EVAL does (all its characters). A number is
      * moved as the characters it has in a structure: a zoned number
      * keeps its sign in its last digit (-12 of 5 digits is 0001K),
      * and the sign of the target is not touched. An unlimited string
      * is moved as its characters.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; DS = data structure, its fields below it; S in the
      * type column of a number = zoned; a 0 in column 40 = an unlimited
      * string, a jariko extension; INZ = initial value); C = code.
      * MOVEL = copy from the left, MOVE = copy from the right, over
      * what the target holds; (P) = the rest of the target is cleared
      * first. EVAL = assignment; IF = condition (*LOVAL and *HIVAL are
      * the lowest and highest characters); %CHAR = the number as a
      * string; DSPLY = the output the test asserts on; SETON LR = end
      * of program.
     DDA               DS
     D  CA                            3
     D  CB                            4
     DDN               DS
     D  NA                            5S 0
     D  NB                            3
     DUD               DS
     D  UX                            1
     D  UF                             0   INZ('unlimited')
     DZ1               S              5S 0 INZ(-12)
     DZ2               S              3S 1 INZ(4.5)
     DR                S             40    VARYING
      * *LOVAL, *HIVAL, *BLANKS. Expected: LHB
     C                   EVAL      R = ''
     C                   MOVEL     *LOVAL        DA
     C                   IF        CA = *LOVAL AND CB = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   MOVE      *HIVAL        DA
     C                   IF        CA = *HIVAL AND CB = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C                   MOVEL     *BLANKS       DA
     C                   IF        CA = *BLANKS AND CB = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C     R             DSPLY
      * Numbers. Expected: 0001Kxyz, -12 xyz, 0001K045, -12 045
     C                   EVAL      DN = '99999xyz'
     C                   MOVEL     Z1            DN
     C     DN            DSPLY
     C                   EVAL      R = %CHAR(NA) + ' ' + NB
     C     R             DSPLY
     C                   MOVE      Z2            DN
     C     DN            DSPLY
     C                   EVAL      R = %CHAR(NA) + ' ' + NB
     C     R             DSPLY
      * An unlimited string, cut to the structure (7 and 8
      * characters). Expected: [unlimit] [unlimite]
     C                   EVAL      UF = 'unlimited'
     C                   MOVEL     UF            DA
     C                   EVAL      R = '[' + DA + ']'
     C     R             DSPLY
     C                   MOVEL(P)  UF            DN
     C                   EVAL      R = '[' + DN + ']'
     C     R             DSPLY
     C                   SETON                                        LR
