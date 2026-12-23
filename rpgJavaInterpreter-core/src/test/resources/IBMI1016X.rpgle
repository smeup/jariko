      * jariko #1016: more CALL parameters. Run by Ibmi1016Test.
     H DFTACTGRP(*NO)
      * RPG notes: see IBMI1016M. P = start/end of a procedure; CALLP calls it.
      * 3 PARM J: factor 2 (3) is moved to the result J before the call, which
      * adds 1 to each parameter.
     DRun              PR
     DEco              S             21    INZ('IBMI1016E')
     DOrd              S             21    INZ('IBMI1016Y')
     DA                S              5  0 DIM(3)
     DJ                S              5  0
     DV                S              5  0
     DTxt              S             52
     DDs               DS                  QUALIFIED INZ
     D  F                             5P 0
     D  Arr                           5P 0 DIM(3)
     D  I                             5P 0
     C                   EVAL      J = 2
      * 12: factor 2 of the element goes to the element at that moment
     C                   EVAL      A(2) = 20
     C                   EVAL      A(3) = 30
      * 11, 12: the element is chosen after all factor 2 moves
     C                   CALL      Eco
     C                   PARM      3             J
     C                   PARM                    A(J)
     C                   EVAL      Txt = '11 ' + %CHAR(J)
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(A(2))
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(A(3))
     C     Txt           DSPLY
     C                   EVAL      J = 2
     C                   EVAL      A(2) = 20
     C                   EVAL      A(3) = 30
     C                   CALL      Eco
     C                   PARM      3             J
     C                   PARM      99            A(J)
     C                   EVAL      Txt = '12 ' + %CHAR(J)
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(A(2))
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(A(3))
     C     Txt           DSPLY
      * 17: the same element, chosen with the J of the next parameter
     C                   EVAL      J = 2
     C                   EVAL      A(2) = 20
     C                   EVAL      A(3) = 30
     C                   CALL      Eco
     C                   PARM      99            A(J)
     C                   PARM      3             J
     C                   EVAL      Txt = '17 ' + %CHAR(J)
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(A(2))
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(A(3))
     C     Txt           DSPLY
      * 13-15: qualified subfields, a qualified array and a qualified index
     C     LQ            PLIST
     C                   PARM                    Ds.F
     C                   EVAL      Ds.F = 40
     C                   CALL      Eco           LQ
     C                   EVAL      Txt = '13 ' + %CHAR(Ds.F)
     C     Txt           DSPLY
     C                   EVAL      Ds.Arr(2) = 50
     C                   CALL      Eco
     C                   PARM                    Ds.Arr(2)
     C                   EVAL      Txt = '14 ' + %CHAR(Ds.Arr(2))
     C     Txt           DSPLY
     C                   EVAL      Ds.I = 3
     C                   EVAL      A(3) = 60
     C                   CALL      Eco
     C                   PARM                    A(Ds.I)
     C                   EVAL      Txt = '15 ' + %CHAR(A(3))
     C     Txt           DSPLY
      * 18: factor 2 moved to a qualified subfield
     C                   EVAL      Ds.F = 0
     C                   CALL      Eco
     C                   PARM      8             Ds.F
     C                   EVAL      Txt = '18 ' + %CHAR(Ds.F)
     C     Txt           DSPLY
      * 16: a PLIST of the main code, used inside a procedure
     C     LM            PLIST
     C                   PARM                    V
     C                   EVAL      V = 70
     C                   CALLP     Run()
     C                   EVAL      Txt = '16 ' + %CHAR(V)
     C     Txt           DSPLY
      * Y: the program which shows what it receives
     C                   EVAL      V = 11
     C                   EVAL      J = 3
     C                   CALL      Ord
     C                   PARM                    J
     C                   PARM                    V
     C                   PARM                    V
     C                   SETON                                        LR
     PRun              B
     DRun              PI
     C                   CALL      Eco           LM
     PRun              E
