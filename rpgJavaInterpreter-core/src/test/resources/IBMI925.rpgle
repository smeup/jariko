      * ASCEND / DESCEND on array subfields of a data structure (jariko #925)
     DDS1              DS
     DQTY                             5  2 DIM(4) ASCEND
     DQTD                             5  2 DIM(4) DESCEND
     DCA                              2    DIM(4) ASCEND
     DDSQ              DS                  QUALIFIED
     DQQ                              5  2 DIM(4) ASCEND
     DZ                S              5  2
     DI                S              3  0
     DR                S             40    VARYING
     C                   EVAL      QTY(1) = 1
     C                   EVAL      QTD(1) = 4
     C                   EVAL      DSQ.QQ(1) = 1
     C                   EVAL      QTY(2) = 2
     C                   EVAL      QTD(2) = 3
     C                   EVAL      DSQ.QQ(2) = 2
     C                   EVAL      QTY(3) = 3
     C                   EVAL      QTD(3) = 2
     C                   EVAL      DSQ.QQ(3) = 3
     C                   EVAL      QTY(4) = 4
     C                   EVAL      QTD(4) = 1
     C                   EVAL      DSQ.QQ(4) = 4
     C                   EVAL      CA(1) = 'AA'
     C                   EVAL      CA(2) = 'BB'
     C                   EVAL      CA(3) = 'CC'
     C                   EVAL      CA(4) = 'DD'
     C                   EVAL      R = 'L01-' + %CHAR(%LOOKUPGT(2:QTY))
     C     R             DSPLY
     C                   EVAL      R = 'L02-' + %CHAR(%LOOKUPGE(2.5:QTY))
     C     R             DSPLY
     C                   EVAL      R = 'L03-' + %CHAR(%LOOKUPLT(2:QTY))
     C     R             DSPLY
     C                   EVAL      R = 'L04-' + %CHAR(%LOOKUPLE(2.5:QTY))
     C     R             DSPLY
     C                   EVAL      R = 'L05-' + %CHAR(%LOOKUPGT(4:QTY))
     C     R             DSPLY
     C                   EVAL      R = 'L06-' + %CHAR(%LOOKUPGT(2:QTD))
     C     R             DSPLY
     C                   EVAL      R = 'L07-' + %CHAR(%LOOKUPLT(2:QTD))
     C     R             DSPLY
     C                   EVAL      R = 'L08-' + %CHAR(%LOOKUPGE(3:QTD))
     C     R             DSPLY
     C                   EVAL      R = 'L09-' + %CHAR(%LOOKUPLE(3:QTD))
     C     R             DSPLY
     C                   EVAL      R = 'L10-' + %CHAR(%LOOKUPGT('BB':CA))
     C     R             DSPLY
     C                   EVAL      R = 'L11-' + %CHAR(%LOOKUPGT(2:QTY:4))
     C     R             DSPLY
     C                   EVAL      R = 'L12-' + %CHAR(%LOOKUPGT(2:DSQ.QQ))
     C     R             DSPLY
     C                   EVAL      R = 'L13-' + %CHAR(%LOOKUP(3:QTY))
     C     R             DSPLY
     C                   EVAL      R = 'L14-' + %CHAR(%LOOKUP(3:QTD))
     C     R             DSPLY
     C                   EVAL      Z = 2
     C                   EVAL      I = 1
     C     Z             LOOKUP    QTY(I)                             50
     C                   EVAL      R = 'L15-' + %CHAR(I) + '-' + %CHAR(*IN50)
     C     R             DSPLY
     C                   EVAL      Z = 2
     C                   EVAL      I = 1
     C     Z             LOOKUP    QTD(I)                             50
     C                   EVAL      R = 'L16-' + %CHAR(I) + '-' + %CHAR(*IN50)
     C     R             DSPLY
     C                   SETON                                        LR
