      * jariko #1014: A stays active and counts its calls. Mode CB: it calls
      * IBMI1014B, which fails. Run by Ibmi1014Test.
      * RPG notes: fixed format; D = declarations, C = code; SETON RT ends the
      * call keeping the program active, SETON LR ends the program.
     D NRun            S              5  0
     D Mode            S              2
     D Out             S             10
      * Receives the mode, returns the number of the call
     C     *ENTRY        PLIST
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   EVAL      NRun = NRun + 1
      * CB: the call of B fails and is not caught
     C                   IF        Mode = 'CB'
     C                   CALL      'IBMI1014B'
     C                   ENDIF
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun)
     C                   SETON                                        RT
