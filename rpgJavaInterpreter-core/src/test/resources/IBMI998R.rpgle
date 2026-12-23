      * jariko #998: factor 1 of other length, an occurrence into arrays.
      * Run by Ibmi998Test. RPG notes: see IBMI998M. 01-02: factor 1 keeps its
      * own length. 03-06: an occurrence into a whole array and a part of it.
     DPgmG             S             21    INZ('IBMI998G')
     DMode             S              1
     DDSO              DS                  OCCURS(2)
     D  O1                            4
     DArr              S              6    DIM(3)
     DD1               DS
     D  K1                           20
     DD2               DS
     D  K2                            8
     DD3               DS
     D  K3                            4
     DV                S             40    VARYING
     DTxt              S             52
     C                   EVAL      K1 = 'ABCDEFGHIJKLMNOPQRST'
     C                   EVAL      K2 = 'abcdefgh'
     C                   EVAL      Mode = 'R'
     C                   CALL      PgmG
     C                   PARM                    Mode
     C     D1            PARM                    D2
     C                   EVAL      V = D1
     C                   EVAL      Txt = '01 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      K3 = 'wxyz'
     C                   EVAL      K2 = 'abcdefgh'
     C                   EVAL      Mode = 'R'
     C                   CALL      PgmG
     C                   PARM                    Mode
     C     D3            PARM                    D2
     C                   EVAL      V = D3
     C                   EVAL      Txt = '02 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C     2             OCCUR     DSO
     C                   EVAL      O1 = 'two'
     C                   EVAL      Arr = DSO
     C                   EVAL      V = Arr(1)
     C                   EVAL      Txt = '03 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      V = Arr(3)
     C                   EVAL      Txt = '04 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      Arr = 'x'
     C                   EVAL      %SUBARR(Arr : 2 : 2) = DSO
     C                   EVAL      V = Arr(1)
     C                   EVAL      Txt = '05 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      V = Arr(3)
     C                   EVAL      Txt = '06 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   SETON                                        LR
