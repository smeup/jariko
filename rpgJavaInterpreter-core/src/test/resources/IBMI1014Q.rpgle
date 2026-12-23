      * jariko #1014: called by IBMI1014P. Q counts its calls since it
      * started. Mode FL: fails with a division by zero.
     H DFTACTGRP(*NO)
     DNRun             S              5  0
     DZero             S              5  0
     DMode             S              2
     DOut              S             10
     C     *ENTRY        PLIST
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %PARMS < 2
     C                   SETON                                        LR
     C                   RETURN
     C                   ENDIF
     C                   EVAL      NRun = NRun + 1
     C                   IF        Mode = 'FL'
     C                   EVAL      NRun = NRun / Zero
     C                   ENDIF
     C                   EVAL      Out = 'Q=' + %CHAR(NRun)
     C                   SETON                                        RT
