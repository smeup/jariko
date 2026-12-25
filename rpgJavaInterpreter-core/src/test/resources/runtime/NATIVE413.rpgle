      * NATIVE413: MOVE and MOVEL into data a statement defines. Run by
      * NativeRuntimeTest.movesIntoDataAStatementDefines, which expects
      * the same output on both runtimes and no statement left to the
      * old one. The target is defined by a length in the result column
      * (N 5 0 = a number of 5 digits, A 4 = a string of 4 characters),
      * by the statement itself or by an earlier one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable, INZ = initial value); C = code. Z-ADD = assign a
      * number; MOVE/MOVEL = copy to the right / to the left, (P) = pad
      * the rest; EVAL = assignment; %CHAR = number as text; DSPLY = the
      * output the test asserts on; SETON LR = end of program.
     DK                S              3  0 INZ(-78)
     DR                S             80    VARYING
     C                   Z-ADD     12345         N                 5 0
     C                   MOVEL(P)  '4'           N
     C                   MOVE      K             M                 4 0
     C                   MOVEL     N             A                 4
     C                   MOVE      M             N
     C                   MOVEL(P)  'xy'          A
     C                   MOVE      N             B                 6
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(M) + ' [' +
     C                                 A + '] [' + B + ']'
     C     R             DSPLY
     C                   SETON                                        LR
