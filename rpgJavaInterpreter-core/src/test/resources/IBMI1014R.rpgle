      * jariko #1014: mode RC calls itself, catching the error.
      * Run by Ibmi1014Test through IBMI1014N. RPG notes: see IBMI1014M.
     H DFTACTGRP(*NO)
     DPgmR             S             21    INZ('IBMI1014R')
     DNRun             S              5  0
     DZero             S              5  0
     DMode             S              2
     DOut              S             30
     DMe               S              2
     DMeOut            S             30
     DRes              S             30
     C     *ENTRY        PLIST
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %PARMS < 2
     C                   SETON                                        LR
     C                   RETURN
     C                   ENDIF
     C                   IF        Mode = 'IN'
     C                   EVAL      NRun = NRun / Zero
     C                   ENDIF
     C                   EVAL      NRun = NRun + 1
     C                   IF        Mode = 'RC'
     C                   EVAL      Me = 'IN'
     C                   EVAL      Res = 'inner ran'
     C                   CALL(E)   PgmR
     C                   PARM                    Me
     C                   PARM                    MeOut
     C                   IF        %ERROR
     C                   EVAL      Res = 'inner refused'
     C                   ENDIF
     C                   ENDIF
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) + ' ' + Res
     C                   SETON                                        RT
