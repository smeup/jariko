     D AC              S              3    DIM(5)
     D DS1             DS
     D  FLD
     D  FL2                           2
     D MSG             S             50
     C     *LIKE         DEFINE    AC            FLD
     C                   EVAL      FLD='abc'
     C                   EVAL      FL2='zz'
     C                   EVAL      MSG='1 ['+FLD+'] '+%CHAR(%SIZE(FLD))
     C     MSG           DSPLY
     C                   EVAL      MSG='2 ['+DS1+'] '+%CHAR(%SIZE(DS1))
     C     MSG           DSPLY
     C                   SETON                                        LR
