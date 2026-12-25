      * NATIVE407: MOVE and MOVEL of variables into indicators *INxx.
      * Run by NativeRuntimeTest.movesIntoIndicators, which expects the
      * same output on both runtimes and no statement left to the old
      * one. jariko takes the source as text: 0 or 1 as an integer is
      * kept as it is ('01' too: MOVEL moves its 0, MOVE its 1), a
      * decimal from 0 to 1 gives 0 (1.00 too, expected here; IBM i
      * would move its leftmost or rightmost digit), a blank gives 0;
      * the indicator is on when the result is 1.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; INZ = initial value; VARYING = string of varying
      * length); C = code. SETON = turn the indicators of the columns
      * on; MOVE/MOVEL = copy to the right / to the left, (P) = pad;
      * *INxx = indicator xx; %CHAR of an indicator = 1 or 0; EVAL =
      * assignment; DSPLY = the output the test asserts on; SETON LR =
      * end of program.
     DS1               S              1    INZ('1')
     DS0               S              1    INZ('0')
     DSB               S              1
     DS2               S              2    INZ('01')
     DN1               S              1  0 INZ(1)
     DD1               S              3  2 INZ(1)
     DD5               S              3  2 INZ(0.5)
     DR                S             30    VARYING
     C                   SETON                                        020304
     C                   SETON                                        0708
     C                   MOVE      S1            *IN01
     C                   MOVEL     S0            *IN02
     C                   MOVE      SB            *IN03
     C                   MOVEL     S2            *IN04
     C                   MOVE      S2            *IN05
     C                   MOVE      N1            *IN06
     C                   MOVEL     D1            *IN07
     C                   MOVE(P)   D5            *IN08
      * Expected: 10001100 (*IN01 to *IN08)
     C                   EVAL      R = %CHAR(*IN01) + %CHAR(*IN02) +
     C                             %CHAR(*IN03) + %CHAR(*IN04) +
     C                             %CHAR(*IN05) + %CHAR(*IN06) +
     C                             %CHAR(*IN07) + %CHAR(*IN08)
     C     R             DSPLY
     C                   SETON                                        LR
