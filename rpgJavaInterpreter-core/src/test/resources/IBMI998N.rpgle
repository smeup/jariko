      * jariko #998: what the caller keeps when the parameter is shorter.
      * Run by Ibmi998Test. RPG notes: see IBMI998M. CALLP calls a procedure,
      * declared by PR, P = its start and end. Parameters go by reference:
      * the callee changes the bytes of the caller.
     DPgm              S             21    INZ('IBMI998F')
     DUpd              PR
     D  Arg                           4
     DLook             PR
     D  Arg                           4
     DMode             S              1
     DS1               S             30
     DS2               S             10
     DDSC              DS
     D  K                            20
     DV                S             40    VARYING
     DTxt              S             52
     C                   EVAL      S1 = 'abcdefghijklmnopqrstuvwxyz0123'
     C                   EVAL      S2 = '0123456789'
     C                   EVAL      DSC = 'ABCDEFGHIJKLMNOPQRST'
      * 01-02, 05: only read, nothing changes
     C                   EVAL      Mode = 'R'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    S1
     C                   PARM                    S2
     C                   EVAL      V = S1
     C                   EVAL      Txt = '01 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      V = S2
     C                   EVAL      Txt = '02 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      S1 = 'abcdefghijklmnopqrstuvwxyz0123'
     C                   EVAL      S2 = '0123456789'
     C                   EVAL      DSC = 'ABCDEFGHIJKLMNOPQRST'
      * 03-04, 06: changed, the bytes after the parameter stay
     C                   EVAL      Mode = 'W'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    S1
     C                   PARM                    S2
     C                   EVAL      V = S1
     C                   EVAL      Txt = '03 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      V = S2
     C                   EVAL      Txt = '04 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      S1 = 'abcdefghijklmnopqrstuvwxyz0123'
     C                   EVAL      S2 = '0123456789'
     C                   EVAL      DSC = 'ABCDEFGHIJKLMNOPQRST'
     C                   EVAL      Mode = 'R'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    DSC
     C                   PARM                    S2
     C                   EVAL      V = DSC
     C                   EVAL      Txt = '05 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      S1 = 'abcdefghijklmnopqrstuvwxyz0123'
     C                   EVAL      S2 = '0123456789'
     C                   EVAL      DSC = 'ABCDEFGHIJKLMNOPQRST'
     C                   EVAL      Mode = 'W'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    DSC
     C                   PARM                    S2
     C                   EVAL      V = DSC
     C                   EVAL      Txt = '06 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      S1 = 'abcdefghijklmnopqrstuvwxyz0123'
     C                   EVAL      S2 = '0123456789'
     C                   EVAL      DSC = 'ABCDEFGHIJKLMNOPQRST'
      * 07: the callee sees a structure of its own length
     C                   EVAL      Mode = 'I'
     C                   CALL      Pgm
     C                   PARM                    Mode
     C                   PARM                    DSC
     C                   PARM                    S2
     C                   EVAL      V = S2
     C                   EVAL      Txt = '07 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
      * A procedure parameter passed by reference, shorter than the variable.
     C                   EVAL      S1 = 'abcdefghijklmnopqrstuvwxyz0123'
     C                   EVAL      S2 = '0123456789'
     C                   EVAL      DSC = 'ABCDEFGHIJKLMNOPQRST'
      * 08-09: the same for a procedure
     C                   CALLP     Upd(S2)
     C                   EVAL      V = S2
     C                   EVAL      Txt = '08 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      S1 = 'abcdefghijklmnopqrstuvwxyz0123'
     C                   EVAL      S2 = '0123456789'
     C                   EVAL      DSC = 'ABCDEFGHIJKLMNOPQRST'
     C                   CALLP     Look(S2)
     C                   EVAL      V = S2
     C                   EVAL      Txt = '09 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   SETON                                        LR
     PUpd              B
     DUpd              PI
     D  Arg                           4
     C                   EVAL      Arg = 'zz'
     PUpd              E
     PLook             B
     DLook             PI
     D  Arg                           4
     C                   EVAL      Mode = %SUBST(Arg : 1 : 1)
     PLook             E
