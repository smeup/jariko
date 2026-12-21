      * MOVE and MOVEL into fields of a data structure, natively. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same (expected values in the comments). RPG notes:
      * fixed format, D = declarations; DS = data structure, whose fields
      * share its bytes: FROM and TO are their positions; S = zoned, P =
      * packed decimal; VARYING = a string with its own current length.
      * C = code. MOVE F2 R = F2 written over the right end of R (MOVEL:
      * the left end); (P) = R blanked or zeroed first. EVAL = assignment,
      * %CHAR = number as text, + of strings joins them, EXSR/BEGSR =
      * subroutine call, FOR = loop, DSPLY = displayed output (what the
      * test checks), SETON LR = end of program.
     DDS1              DS
     D S1                      1      6
     D Z1                      7     11S 0
     D P1                     12     15P 2
     DV                S              6    VARYING INZ('QQ')
     DK                S              3  0
     DR                S             60    VARYING
     C                   FOR       K = 1 TO 2
     C                   EXSR      RESET1
      * Strings: abcdXY XYcdXY XY____ (its 4 trailing blanks kept when
      * joined to the varying R, issue #896) ____XY (_ = blank), then QQ
      * over the right: ____QQ
     C                   MOVE      'XY'          S1
     C                   EVAL      R = S1
     C                   MOVEL     'XY'          S1
     C                   EVAL      R = R + '-' + S1
     C                   MOVEL(P)  'XY'          S1
     C                   EVAL      R = R + '-' + S1
     C                   MOVE(P)   'XY'          S1
     C                   EVAL      R = R + '-' + S1
     C                   MOVE      V             S1
     C                   EVAL      R = R + '-' + S1
     C     R             DSPLY
      * Numbers: 789 over 12345: 12789; MOVEL 7: 72789; 99 over the right
      * digits of P1 (100.00): 100.99. jariko refuses a negative number.
     C                   MOVE      789           Z1
     C                   EVAL      R = %CHAR(Z1)
     C                   MOVEL     7             Z1
     C                   EVAL      R = R + '-' + %CHAR(Z1)
     C                   MOVE      99            P1
     C                   EVAL      R = R + '-' + %CHAR(P1)
     C     R             DSPLY
      * A numeric field into a string field: 72789 over ____QQ: [_72789]
     C                   MOVE      Z1            S1
     C                   EVAL      R = '[' + S1 + ']'
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
      * RESET1: the initial values of the fields
     C     RESET1        BEGSR
     C                   EVAL      S1 = 'abcdef'
     C                   EVAL      Z1 = 12345
     C                   EVAL      P1 = 100
     C                   ENDSR
