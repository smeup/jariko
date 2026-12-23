      * jariko #1014: related cases, one DSPLY per call.
      * Run by Ibmi1014Test. RPG notes: see IBMI1014M.
     DPgmP             S             21    INZ('IBMI1014P')
     DPgmQ             S             21    INZ('IBMI1014Q')
     DPgmR             S             21    INZ('IBMI1014R')
     DPgmW             S             21    INZ('IBMI1014W')
     DPgmX             S             21    INZ('IBMI1014X')
     DMode             S              2
     DOut              S             30
     DP1               S              5  0 INZ(1)
     DP2               S              5  0
     DTxt              S             52
     C                   EVAL      Mode = 'WR'
     C                   CALL      PgmP
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   EVAL      Mode = 'OK'
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   PgmQ
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '01 Q OK ' + Out
     C     Txt           DSPLY
     C                   EVAL      Mode = 'OK'
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   PgmW
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '02 W OK ' + Out
     C     Txt           DSPLY
     C                   EVAL      Mode = 'OK'
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   PgmQ
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '03 Q OK ' + Out
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   PgmR
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '04 R RD ' + Out
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RC'
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   PgmR
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '05 R RC ' + Out
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   PgmR
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '06 R RD ' + Out
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   PgmX
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   PARM                    P1
     C                   PARM                    P2
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '07 X RD ' + Out
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   PgmX
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   PARM                    P1
     C                   PARM                    P2
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '08 X RD ' + Out
     C     Txt           DSPLY
     C                   EVAL      Mode = 'J0'
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   PgmX
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   PARM                    P1
     C                   PARM                    P2
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '09 X J0 ' + Out
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   PgmX
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   PARM                    P1
     C                   PARM                    P2
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '10 X RD ' + Out
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   PgmX
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   PARM                    P1
     C                   PARM                    P2
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '11 X RD ' + Out
     C     Txt           DSPLY
     C                   EVAL      Mode = 'CF'
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   PgmX
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   PARM                    P1
     C                   PARM                    P2
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '12 X CF ' + Out
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   PgmX
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   PARM                    P1
     C                   PARM                    P2
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '13 X RD ' + Out
     C     Txt           DSPLY
     C                   SETON                                        LR
