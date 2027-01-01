      * jariko #1092: the result of %CHECKR is a number of 20 digits: its
      * width with %EDITC and %LEN, and its move to a numeric array. Every
      * line run on IBM i (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi1092Test
      * RPG notes: fixed format; D lines declare, C lines are code. DSPLY is
      * the output the test asserts on, SETON LR ends the program.
     D R               S             52    VARYING
     D C10             S             10
     D AR              S              3P 0 DIM(3)
      * Common data: C10 = 'abc', AR is 3 numbers
     C                   EVAL      C10 = 'abc'
      * T1: %CHECKR(' ' : 'abc ') : 'X') + ']'
      *   gives [00000000000000000003]
     C                   EVAL      R = 'T1 [' +
     C                             %EDITC(%CHECKR(' ' : 'abc ') : 'X') + ']'
     C     R             DSPLY
      * T2: %CHECKR(' ' : C10) : 'X') + ']'
      *   gives [00000000000000000003]
     C                   EVAL      R = 'T2 [' +
     C                             %EDITC(%CHECKR(' ' : C10) : 'X') + ']'
     C     R             DSPLY
      * T3: %CHECKR(' ' : C10) : 'Z') + ']'
      *   gives [                   3]
     C                   EVAL      R = 'T3 [' +
     C                             %EDITC(%CHECKR(' ' : C10) : 'Z') + ']'
     C     R             DSPLY
      * T4: %LEN(%CHECKR(' ' : C10))) + ']'
      *   gives [20]
     C                   EVAL      R = 'T4 [' +
     C                             %CHAR(%LEN(%CHECKR(' ' : C10))) + ']'
     C     R             DSPLY
      * T5: %CHECKR(' ' : C10)
      *   gives [33]
     C                   EVAL      AR = %CHECKR(' ' : C10)
     C                   EVAL      R = 'T5 [' +
     C                             %CHAR(AR(1)) + %CHAR(AR(3)) + ']'
     C     R             DSPLY
      * T6: %CHECKR(' ' : C10) + 1 = 4
      *   gives yes
     C                   EVAL      R = 'T6 no'
     C                   IF        %CHECKR(' ' : C10) + 1 = 4
     C                   EVAL      R = 'T6 yes'
     C                   ENDIF
     C     R             DSPLY
     C                   SETON                                        LR
