      * jariko #1009: program called by IBMI1009F; mode ER fails.
     H DFTACTGRP(*NO)
     DNRun             S              5  0
     DZero             S              5  0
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
     C                   IF        Mode = 'ER'
     C                   EVAL      NRun = NRun / Zero
     C                   ENDIF     
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun)
     C                   IF        Mode = 'LR'
     C                   SETON                                        LR
     C                   ELSE      
     C                   SETON                                        RT
     C                   ENDIF     
