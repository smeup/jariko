      * jariko #978: EVAL into a longer parameter, DS array element
     D PGM             S             20    INZ('IBMI978P')
     D SHORT           DS
     D  S1                            5    INZ('abcde')
     D A               DS
     D  AF                            3    INZ('aaa')
     D B               DS
     D  BF                            3    INZ('bbb')
     D ARR             DS                  QUALIFIED DIM(2)
     D  RF                            3
     D X               S              3
     D R               S             20
     C                   CALL      PGM
     C                   PARM                    SHORT
     C                   EVAL      R = 'C1 [' + S1 + ']'
     C     R             DSPLY
     C                   EVAL      ARR(1) = A
     C                   EVAL      A = B
     C                   MOVEL     ARR(1)        X
     C                   EVAL      R = 'A1 [' + X + ']'
     C     R             DSPLY
     C                   SETON                                        LR
