     H DFTACTGRP(*NO) ACTGRP(*CALLER)
      * Proof (jariko, STATIC of procedures stored by name): CNT has the same name as in STNAMEA.
      * Called by STNAMEA; compile it first.
     D CNT             PR             3  0
     D RES             S              3  0
     D M0              S             30
     C     *ENTRY        PLIST
     C                   PARM                    RES
     C                   IF        %PARMS>0
     C                   EVAL      RES=CNT()
     C                   ELSE
     C                   EVAL      M0='B0 run alone '+%CHAR(CNT())
     C     M0            DSPLY
     C                   ENDIF
     C                   SETON                                        LR
     PCNT              B
     D CNT             PI             3  0
     D N               S              3  0 STATIC
     C                   EVAL      N=N+1
     C                   RETURN    N
     PCNT              E
