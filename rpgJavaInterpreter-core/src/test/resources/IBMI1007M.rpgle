      * jariko #1007: calls IBMI1007P once for each case (Mode), and
      * displays (DSPLY) the call number, the case and what it returned:
      * the lines Ibmi1007Test expects. Run by Ibmi1007Test.
      * SETON LR at the end closes this program.
     DPgm              S             21    INZ('IBMI1007P')
     DMsg              S             30
     DTxt              S             40
     DMode             S              1
     C                   EVAL      Mode = 'A'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '01 A ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'B'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '02 B ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'C'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '03 C ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'D'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '04 D ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'N'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '05 N ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'E'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '06 E ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'N'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '07 N ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'F'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '08 F ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'N'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '09 N ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'G'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '10 G ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'N'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '11 N ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'H'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '12 H ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'N'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '13 N ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'I'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '14 I ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'N'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '15 N ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'L'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '16 L ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'N'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '17 N ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'K'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '18 K ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'O'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   EVAL      Txt = '19 O ' + Msg
     C     Txt           DSPLY
     C                   SETON                                        LR
