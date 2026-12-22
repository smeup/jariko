      * jariko #1009: indicators and a KLIST set up by *INZSR (RT).
      * Modes: RT; S6 = set *IN60 on; OF = set *IN50 off; LR.
     H DFTACTGRP(*NO)
     FP5FILE    UF A E           K DISK
     DF1               S              3
     DMode             S              2
     DOut              S             30
     C     *ENTRY        PLIST
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %PARMS < 2
     C                   SETON                                        LR
     C                   RETURN
     C                   ENDIF     
     C                   IF        Mode = 'S6'
     C                   SETON                                        60
     C                   ENDIF     
     C                   IF        Mode = 'OF'
     C                   SETOFF                                       50
     C                   ENDIF     
     C                   EVAL      F1 = 'AAA'
     C     K             CHAIN     P5REC
     C                   IF        NOT %FOUND
     C                   EVAL      KK = 'AAA'
     C                   EVAL      VV = 'BBB'
     C                   WRITE     P5REC
     C     K             CHAIN     P5REC
     C                   ENDIF     
     C                   EVAL      Out = 'IN50=' + *IN50 + ' IN60=' + *IN60 +
     C                                   ' VV=' + VV
     C     Out           DSPLY
     C                   IF        Mode = 'LR'
     C                   SETON                                        LR
     C                   ELSE      
     C                   SETON                                        RT
     C                   ENDIF     
     C     *INZSR        BEGSR
     C                   SETON                                        50
     C     K             KLIST
     C                   KFLD                    F1
     C                   ENDSR
