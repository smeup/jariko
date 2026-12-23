      * jariko #1014: calls IBMI1014P once for each case, catching its
      * errors, and displays the call number, the case and the result: the
      * lines Ibmi1014Test expects.
      * RPG notes: fixed format; D = declarations, C = code; CALL(E) calls a
      * program and catches its error, then %ERROR is on; DSPLY = a line the
      * test asserts on; SETON LR = end of program.
     DPgm              S             21    INZ('IBMI1014P')
     DMsg              S             50
     DTxt              S             52
     DMode             S              2
     C                   EVAL      Mode = 'WR'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '01 RD ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '02 RD ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'F'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '03 F ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '04 RD ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '05 RD ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'PF'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '06 PF ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '07 RD ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'MN'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '08 MN ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '09 RD ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'QS'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '10 QS ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'QS'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '11 QS ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'QF'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '12 QF ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'QS'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '13 QS ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'QU'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '14 QU ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'QS'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '15 QS ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '16 RD ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'LR'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '17 LR ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RD'
     C                   EVAL      Msg = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   IF        %ERROR
     C                   EVAL      Msg = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '18 RD ' + Msg
     C     Txt           DSPLY
     C                   SETON                                        LR
