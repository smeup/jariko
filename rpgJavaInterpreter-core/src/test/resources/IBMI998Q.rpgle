      * jariko #998: an occurrence into other targets, factor 1 and result.
      * Run by Ibmi998Test. RPG notes: see IBMI998M. PARM with a name on its
      * left (factor 1) gets the result back after the call.
     DPgmG             S             21    INZ('IBMI998G')
     DMode             S              1
     DDSO              DS                  OCCURS(2)
     D  O1                            4
     DArr              S              6    DIM(2)
     DDSQ              DS                  QUALIFIED
     D  F                             6
     DD1               DS
     D  K1                            8
     DD2               DS
     D  K2                            8
     DV                S             40    VARYING
     DTxt              S             52
      * 01-02: the current occurrence into an element and a subfield
     C     2             OCCUR     DSO
     C                   EVAL      O1 = 'two'
     C                   EVAL      Arr(2) = DSO
     C                   EVAL      V = Arr(2)
     C                   EVAL      Txt = '01 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      DSQ.F = DSO
     C                   EVAL      V = DSQ.F
     C                   EVAL      Txt = '02 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
      * 03-04: factor 1 and result are two structures, not one
     C                   EVAL      K2 = 'abcdefgh'
     C                   EVAL      Mode = 'R'
     C                   CALL      PgmG
     C                   PARM                    Mode
     C     D1            PARM                    D2
     C                   EVAL      K1 = 'changed'
     C                   EVAL      V = D1
     C                   EVAL      Txt = '03 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      V = D2
     C                   EVAL      Txt = '04 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   SETON                                        LR
