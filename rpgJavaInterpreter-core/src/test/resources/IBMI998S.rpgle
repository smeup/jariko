      * jariko #998: an occurrence into a whole VARYING array.
      * Run by Ibmi998Test. RPG notes: see IBMI998M. VARYING = the length of
      * each element follows its content, %LEN gives it.
     DDSO              DS                  OCCURS(2)
     D  O1                            4
     DDSL              DS                  OCCURS(2)
     D  L1                            8
     DArr              S              6    DIM(3) VARYING
     DN                S              3  0
     DV                S             40    VARYING
     DTxt              S             52
     C     2             OCCUR     DSO
     C                   EVAL      O1 = 'two'
     C                   EVAL      Arr = DSO
     C                   EVAL      N = %LEN(Arr(1))
     C                   EVAL      V = %CHAR(N)
     C                   EVAL      Txt = '01 ' + V + ' [' + Arr(1) + ']'
     C     Txt           DSPLY
     C                   EVAL      N = %LEN(Arr(3))
     C                   EVAL      V = %CHAR(N)
     C                   EVAL      Txt = '02 ' + V + ' [' + Arr(3) + ']'
     C     Txt           DSPLY
     C     2             OCCUR     DSL
     C                   EVAL      L1 = 'abcdefgh'
     C                   EVAL      Arr = DSL
     C                   EVAL      N = %LEN(Arr(2))
     C                   EVAL      V = %CHAR(N)
     C                   EVAL      Txt = '03 ' + V + ' [' + Arr(2) + ']'
     C     Txt           DSPLY
     C                   SETON                                        LR
