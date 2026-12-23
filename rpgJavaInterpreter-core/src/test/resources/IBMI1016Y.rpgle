      * jariko #1016: an index received first, a qualified array. Run by
      * Ibmi1016Test through IBMI1016X.
     H DFTACTGRP(*NO)
      * RPG notes: see IBMI1016M.
     DArr              S              5  0 DIM(3)
     DK                S              5  0 INZ(1)
     DDs               DS                  QUALIFIED INZ
     D  F                             5P 0
     D  Arr                           5P 0 DIM(3)
     D  I                             5P 0
     DP1               S              5  0
     DP2               S              5  0
     DP3               S              5  0
     DTxt              S             52
     C     *ENTRY        PLIST
     C     K             PARM                    P2
     C     Arr(K)        PARM                    P1
     C     Ds.Arr(2)     PARM                    P3
     C                   EVAL      Txt = 'Y ' + %CHAR(Arr(1))
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(Arr(2))
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(Arr(3))
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(K)
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(Ds.Arr(2))
     C     Txt           DSPLY
     C                   SETON                                        LR
