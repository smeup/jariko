     H DFTACTGRP(*NO) ACTGRP(*CALLER)
      * Proof (jariko): adds 1 to the parameter it receives. Called by STCALLA; compile it first.
     D V               S              5  0
     D M0              S             30
     C     *ENTRY        PLIST
     C                   PARM                    V
     C                   IF        %PARMS>0
     C                   EVAL      V=V+1
     C                   ELSE
     C                   EVAL      M0='B0 run alone'
     C     M0            DSPLY
     C                   ENDIF
     C                   SETON                                        LR
