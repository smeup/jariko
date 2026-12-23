      * jariko #1014: calls IBMI1014Q, which stays active, then fails.
      * Run by Ibmi1014Test through IBMI1014N. RPG notes: see IBMI1014M.
     H DFTACTGRP(*NO)
     DPgmQ             S             21    INZ('IBMI1014Q')
     DNRun             S              5  0
     DZero             S              5  0
     DMode             S              2
     DOut              S             30
     DQMode            S              2
     DQOut             S             10
     C     *ENTRY        PLIST
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %PARMS < 2
     C                   SETON                                        LR
     C                   RETURN
     C                   ENDIF
     C                   EVAL      QMode = 'OK'
     C                   CALL      PgmQ
     C                   PARM                    QMode
     C                   PARM                    QOut
     C                   EVAL      NRun = NRun / Zero
     C                   SETON                                        LR
