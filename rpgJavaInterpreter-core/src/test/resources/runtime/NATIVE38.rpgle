      * CLEAR of string and indicator variables, natively: a fixed-length
      * string becomes blanks, a varying one too (its blanks are kept when
      * it is joined), an indicator variable becomes off. FLAG is defined
      * by its CLEAR (result field of length 1, as in MUTE10_08A), in a
      * subroutine: the IF and the SELECT that test it in the loop run
      * natively. Run by NativeRuntimeTest, with the native runtime off and
      * on: the output must be the same (expected values in the comments).
      * RPG notes: fixed format, D = declarations (VARYING = only its
      * current characters; N = indicator variable, *ON/*OFF), C = code.
      * CLEAR X = X back to blanks, zero or off. EVAL = assignment, + of
      * strings joins them, DO n = loop n times, IF/ELSE, SELECT/WHEN/OTHER
      * = switch, EXSR/BEGSR = subroutine, DSPLY = displayed output (what
      * the test checks), SETON LR = end.
     DS                S              5    INZ('ABC')
     DV                S              5    VARYING INZ('XY')
     DB                S              1N   INZ(*ON)
     DR                S             30    VARYING
     DN                S              5  0
      * S is blanks: [     ]
     C                   CLEAR                   S
     C                   EVAL      R = '[' + S + ']'
     C     R             DSPLY
      * V is 5 blanks, which joining keeps: [     ]
     C                   CLEAR                   V
     C                   EVAL      R = '[' + V + ']'
     C     R             DSPLY
      * B is off: OFF
     C                   CLEAR                   B
     C                   IF        B
     C     'ON'          DSPLY
     C                   ELSE
     C     'OFF'         DSPLY
     C                   ENDIF
     C                   EXSR      LOOP
     C                   SETON                                        LR
      * FLAG alternates A and B 5 times: ABABA; N counts the A: 3
     C     LOOP          BEGSR
     C                   CLEAR                   FLAG              1
     C                   EVAL      R = ''
     C                   DO        5
     C                   IF        FLAG = 'A'
     C                   EVAL      FLAG = 'B'
     C                   ELSE
     C                   EVAL      FLAG = 'A'
     C                   ENDIF
     C                   SELECT
     C                   WHEN      FLAG = 'A'
     C                   EVAL      N = N + 1
     C                   ENDSL
     C                   EVAL      R = R + FLAG
     C                   ENDDO
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C     R             DSPLY
     C                   ENDSR
