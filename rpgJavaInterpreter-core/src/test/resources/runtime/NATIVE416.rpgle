      * NATIVE416: MOVE and MOVEL of *ON, *OFF and of decimal literals
      * into strings and numbers. Run by NativeRuntimeTest.movesOfIndi
      * catorsAndDecimalLiterals, which expects the same output on both
      * runtimes and no statement left to the old runtime. The old
      * runtime assigns *ON and *OFF to a string as EVAL does: 1 or 0
      * followed by blanks, a varying string gets 1s over its current
      * length, which it keeps (jariko issue 1001); it does not move
      * them over what the target holds; *ON into a number fails
      * there: not here. A decimal literal is moved as its digits
      * without the point (784.25 gives 78425), from the left (MOVEL)
      * or from the right (MOVE) of the target.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; VARYING = string of varying length; INZ = initial
      * value; DS = data structure, its fields below it); C = code.
      * MOVEL = copy from the left, MOVE = copy from the right, over
      * what the target holds; (P) = the rest of the target is cleared
      * (blanks or zeros); a length in the last columns of a MOVEL
      * declares its target there (A6 of 6 characters). EVAL =
      * assignment; %CHAR = the number as a string; DSPLY = the output
      * the test asserts on; SETON LR = end of program.
     DS4               S              4    INZ('abcd')
     DS5               S              5    INZ('vwxyz')
     DV                S             10    VARYING INZ('pq')
     DN5               S              5  0 INZ(99999)
     DN7               S              7  2 INZ(11111.11)
     DDS               DS
     D  F3                            3    INZ('rst')
     DR                S             80    VARYING
      * *ON and *OFF. Expected: '1    0     11 [0  ]'
     C                   MOVEL     *ON           S4
     C                   MOVE      *OFF          S5
     C                   MOVEL(P)  *ON           V
     C                   MOVEL     *OFF          F3
     C                   EVAL      R = S4 + ' ' + S5 + ' ' + V + ' '
     C                             + '[' + F3 + ']'
     C     R             DSPLY
      * Decimal literals (V holds 2 characters, MOVEL(P) keeps that
      * length). Expected: '78425  65 [78425.11] 425 78425'
     C                   MOVEL     784.25        A6                6
     C                   MOVEL(P)  6.50          V
     C                   MOVE      4.25          F3
     C                   MOVEL     784.25        N7
     C                   MOVE      784.25        N5
     C                   EVAL      R = A6 + ' ' + V + ' [' + %CHAR(N7)
     C                             + '] ' + F3 + ' ' + %CHAR(N5)
     C     R             DSPLY
     C                   SETON                                        LR
