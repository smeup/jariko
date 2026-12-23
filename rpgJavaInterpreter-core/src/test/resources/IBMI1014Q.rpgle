      * jariko #1014: called by IBMI1014P. Q counts its calls since it
      * started. Mode FL: fails with a division by zero.
      * Run by Ibmi1014Test. RPG notes: see IBMI1014M and IBMI1014P.
     H DFTACTGRP(*NO)
     DNRun             S              5  0
     DZero             S              5  0
     DMode             S              2
     DOut              S             10
      * Receives the mode, returns Q=n; no parameters: ends the program
     C     *ENTRY        PLIST
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %PARMS < 2
     C                   SETON                                        LR
     C                   RETURN
     C                   ENDIF
      * Counts the call; FL fails, else RT keeps the program active
     C                   EVAL      NRun = NRun + 1
     C                   IF        Mode = 'FL'
     C                   EVAL      NRun = NRun / Zero
     C                   ENDIF
     C                   EVAL      Out = 'Q=' + %CHAR(NRun)
     C                   SETON                                        RT
