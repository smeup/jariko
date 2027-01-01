     H DFTACTGRP(*NO) ACTGRP(*CALLER)
      * Proof (jariko): STNAMEA and STNAMEB each define CNT with a STATIC counter.
      * Each module has its own static storage. The second call of STNAMEB also shows if it survives LR.
     D CNT             PR             3  0
     D PGM             S             20    INZ('STNAMEB')
     D RES             S              3  0
     D M1              S             30
     D M2              S             30
     D M3              S             30
     D M4              S             30
     D M5              S             30
     C                   EVAL      M1='A1 '+%CHAR(CNT())
     C     M1            DSPLY
     C                   EVAL      M2='A2 '+%CHAR(CNT())
     C     M2            DSPLY
     C                   CALL      PGM
     C                   PARM                    RES
     C                   EVAL      M3='B1 '+%CHAR(RES)
     C     M3            DSPLY
     C                   EVAL      M4='A3 '+%CHAR(CNT())
     C     M4            DSPLY
     C                   CALL      PGM
     C                   PARM                    RES
     C                   EVAL      M5='B2 '+%CHAR(RES)
     C     M5            DSPLY
     C                   SETON                                        LR
     PCNT              B
     D CNT             PI             3  0
     D N               S              3  0 STATIC
     C                   EVAL      N=N+1
     C                   RETURN    N
     PCNT              E
