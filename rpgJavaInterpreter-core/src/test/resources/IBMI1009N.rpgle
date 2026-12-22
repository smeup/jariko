      * jariko #1009: caller of IBMI1009K.
     DPgm              S             21    INZ('IBMI1009K')
     DMsg              S             30
     DTxt              S             40
     DMode             S              2
     C                   EVAL      Mode = 'RT'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '01 RT ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'S6'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '02 S6 ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RT'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '03 RT ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'OF'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '04 OF ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RT'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '05 RT ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'LR'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '06 LR ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RT'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '07 RT ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RT'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '08 RT ' + Msg
     C     Txt           DSPLY
     C                   SETON                                        LR
