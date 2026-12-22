      * jariko #1009: *INZSR of a program that stays active (RT).
     DPgm              S             21    INZ('IBMI1009P')
     DMsg              S             30
     DTxt              S             40
     DMode             S              2
     C                   EVAL      Mode = 'PR'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '01 PR ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RT'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '02 RT ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'LR'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '03 LR ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RT'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '04 RT ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RT'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '05 RT ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'PR'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '06 PR ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'PR'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '07 PR ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RT'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '08 RT ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'BO'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '09 BO ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RT'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '10 RT ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'PR'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '11 PR ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'LR'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '12 LR ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'PR'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '13 PR ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RT'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '14 RT ' + Msg
     C     Txt           DSPLY
     C                   SETON                                        LR
