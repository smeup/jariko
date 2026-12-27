     D DSA             DS                  QUALIFIED DIM(3)
     D  F1                            3
     D  F2                            2
     D Y               S                   LIKE(DSA)
     D DS2             DS
     D  SUB                                LIKE(DSA)
     D MSG             S             50
     C     *LIKE         DEFINE    DSA           X
     C                   EVAL      X='abcde'
     C                   EVAL      MSG='1 DEFINE ['+X+'] '+%CHAR(%SIZE(X))
     C     MSG           DSPLY
     C                   MOVEL     'ZZ'          X
     C                   EVAL      MSG='2 MOVEL ['+X+']'
     C     MSG           DSPLY
     C                   EVAL      Y='fghij'
     C                   EVAL      MSG='3 LIKE ['+Y+'] '+%CHAR(%SIZE(Y))
     C     MSG           DSPLY
     C                   EVAL      SUB='klmno'
     C                   EVAL      MSG='4 SUBF ['+SUB+'] '+%CHAR(%SIZE(SUB))
     C     MSG           DSPLY
     C                   SETON                                        LR
