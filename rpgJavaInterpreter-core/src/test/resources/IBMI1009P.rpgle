      * jariko #1009: program called by IBMI1009M, one mode per call.
      * RT = SETON RT; PR = call a procedure that has no RETURN, then SETON RT;
      * LR = SETON LR; BO = SETON LR and RT.
     H DFTACTGRP(*NO)
     DTouch            PR
     DNInz             S              5  0
     DNRun             S              5  0
     DVal              S              5  0
     DMode             S              2
     DOut              S             30
     C     *ENTRY        PLIST
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %PARMS < 2
     C                   SETON                                        LR
     C                   RETURN
     C                   ENDIF     
     C                   EVAL      NRun = NRun + 1
     C                   IF        Mode = 'PR'
     C                   CALLP     Touch()
     C                   ENDIF     
     C                   IF        %PARMS > 1
     C                   EVAL      Out = 'INZ=' + %CHAR(NInz) +
     C                                   ' RUN=' + %CHAR(NRun)
     C                   ENDIF     
     C                   IF        Mode = 'LR' OR Mode = 'BO'
     C                   SETON                                        LR
     C                   ENDIF     
     C                   IF        Mode <> 'LR'
     C                   SETON                                        RT
     C                   ENDIF     
     C     *INZSR        BEGSR
     C                   EVAL      NInz = NInz + 1
     C                   ENDSR
     PTouch            B
     DTouch            PI
     C                   EVAL      Val = Val + 1
     PTouch            E
