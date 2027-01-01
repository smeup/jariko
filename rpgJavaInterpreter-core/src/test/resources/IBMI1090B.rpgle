      * jariko #1090: %UPPER and %LOWER with array elements as start, length
      * and string, and inside %REPLACE, which needs the type of the result.
      * Every line run on IBM i (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi1090Test
      * RPG notes: fixed format; D lines declare, C lines are code. DSPLY is
      * the output the test asserts on, SETON LR ends the program.
     D R               S             52    VARYING
     D V               S             30    VARYING
     D W               S             30    VARYING
     D A               S              5
     D POS             S              3P 0 DIM(2)
     D AR              S              3    DIM(2)
      * Common data: POS = 3 2, W = 'hello world', A = 'abcde'
     C                   EVAL      POS(1) = 3
     C                   EVAL      POS(2) = 2
     C                   EVAL      W = 'hello world'
     C                   EVAL      A = 'abcde'
     C                   EVAL      AR(1) = 'xyz'
      * P1: V = %UPPER('abcdef' : POS(1))
      *   gives [abCDEF]
     C                   EVAL      V = %UPPER('abcdef' : POS(1))
     C                   EVAL      R = 'P1 [' + V + ']'
     C     R             DSPLY
      * P2: V = %LOWER('ABCDEF' : POS(1) : POS(2))
      *   gives [ABcdEF]
     C                   EVAL      V = %LOWER('ABCDEF' : POS(1) : POS(2))
     C                   EVAL      R = 'P2 [' + V + ']'
     C     R             DSPLY
      * P3: V = %UPPER(AR(1))
      *   gives [XYZ]
     C                   EVAL      V = %UPPER(AR(1))
     C                   EVAL      R = 'P3 [' + V + ']'
     C     R             DSPLY
      * P4: V = %REPLACE('x' : %UPPER(W) : 1 : 1)
      *   gives [xELLO WORLD]
     C                   EVAL      V = %REPLACE('x' : %UPPER(W) : 1 : 1)
     C                   EVAL      R = 'P4 [' + V + ']'
     C     R             DSPLY
      * P5: V = %REPLACE(%UPPER('ab') : W : 1 : 1)
      *   gives [ABello world]
     C                   EVAL      V = %REPLACE(%UPPER('ab') : W : 1 : 1)
     C                   EVAL      R = 'P5 [' + V + ']'
     C     R             DSPLY
      * P6: V = %REPLACE('x' : %LOWER(W) : 1 : 1)
      *   gives [xello world]
     C                   EVAL      V = %REPLACE('x' : %LOWER(W) : 1 : 1)
     C                   EVAL      R = 'P6 [' + V + ']'
     C     R             DSPLY
      * PA: V = %SUBST(%UPPER(W) : 1 : 5) + '|'
      *   gives [HELLO|]
     C                   EVAL      V = %SUBST(%UPPER(W) : 1 : 5) + '|'
     C                   EVAL      R = 'PA [' + V + ']'
     C     R             DSPLY
      * PB: V = %TRIM(%UPPER(A + ' '))
      *   gives [ABCDE]
     C                   EVAL      V = %TRIM(%UPPER(A + ' '))
     C                   EVAL      R = 'PB [' + V + ']'
     C     R             DSPLY
     C                   SETON                                        LR
