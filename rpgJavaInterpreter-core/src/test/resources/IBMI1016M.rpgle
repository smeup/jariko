      * jariko #1016: calls IBMI1016P and IBMI1016E. Run by Ibmi1016Test.
      * RPG notes: fixed format; D = declarations, C = code; in PARM, factor 1
      * (left) receives the result when the program starts (*ENTRY) or returns
      * (CALL), factor 2 is moved to the result; SETON RT/LR = keep/end.
     DPgm              S             21    INZ('IBMI1016P')
     DEco              S             21    INZ('IBMI1016E')
     DOut              S             50
     DTxt              S             52
     DP1               S              5  0
     DP2               S              3  0
     DP3               S              5  0
     DP4               S              3
     DP5               S              5  0
     DA                S              5  0 DIM(4)
     DB                S              5  0
     DJ                S              5  0 INZ(2)
      * 01: Arr(2)=11, Arr(K)=33 with K=3 just received, Names(1), Sarr(1);
      * *INZSR already sees Arr(2)
     C                   EVAL      P1 = 11
     C                   EVAL      P2 = 3
     C                   EVAL      P3 = 33
     C                   EVAL      P4 = 'abc'
     C                   EVAL      P5 = 55
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Out
     C                   PARM                    P1
     C                   PARM                    P2
     C                   PARM                    P3
     C                   PARM                    P4
     C                   PARM                    P5
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '01 ' + %TRIMR(Out)
     C     Txt           DSPLY
      * 02: Arr(K) with K=1, and Names(2), Sarr(2) with the I kept by RT
     C                   EVAL      P1 = 12
     C                   EVAL      P2 = 1
     C                   EVAL      P3 = 13
     C                   EVAL      P4 = 'def'
     C                   EVAL      P5 = 56
     C                   EVAL      Out = *BLANKS
     C                   CALL(E)   Pgm
     C                   PARM                    Out
     C                   PARM                    P1
     C                   PARM                    P2
     C                   PARM                    P3
     C                   PARM                    P4
     C                   PARM                    P5
     C                   IF        %ERROR
     C                   EVAL      Out = 'failed'
     C                   ENDIF
     C                   EVAL      Txt = '02 ' + %TRIMR(Out)
     C     Txt           DSPLY
      * CALL: factor 2 goes to the result, the result to factor 1.
      * 04: factor 2 A(2) goes to P1, the result comes back into A(1)
     C                   EVAL      A(2) = 20
     C                   EVAL      P1 = 0
     C                   CALL      Eco
     C     A(1)          PARM      A(2)          P1
     C                   EVAL      Txt = '04 ' + %CHAR(A(1))
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(A(2))
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(P1)
     C     Txt           DSPLY
      * 05: the same, with the index in a field
     C                   EVAL      A(2) = 30
     C                   EVAL      P1 = 0
     C                   CALL      Eco
     C     A(J)          PARM      A(J)          P1
     C                   EVAL      Txt = '05 ' + %CHAR(A(2))
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(A(3))
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(P1)
     C     Txt           DSPLY
      * CALL: the result is an array element.
      * 06: the result of the call is an array element
     C                   EVAL      A(3) = 30
     C                   CALL      Eco
     C                   PARM                    A(3)
     C                   EVAL      Txt = '06 ' + %CHAR(A(3))
     C     Txt           DSPLY
      * The callee changes the index, passed before the element.
      * 07: the element is chosen when the call is made, also if J changes
     C                   EVAL      J = 2
     C                   EVAL      A(2) = 40
     C                   EVAL      A(3) = 0
     C                   CALL      Eco
     C                   PARM                    J
     C                   PARM                    A(J)
     C                   EVAL      Txt = '07 ' + %CHAR(J)
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(A(2))
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(A(3))
     C     Txt           DSPLY
      * A named PLIST with an element as result.
      * 08: a named PLIST with an array element
     C     LST           PLIST
     C                   PARM                    A(J)
     C                   EVAL      J = 4
     C                   EVAL      A(4) = 50
     C                   CALL      Eco           LST
     C                   EVAL      Txt = '08 ' + %CHAR(A(4))
     C     Txt           DSPLY
      * 09 and 10: a named PLIST moves factor 2 to the result before the call
     C     L2            PLIST
     C                   PARM      A(J)          P1
     C     L3            PLIST
     C                   PARM      B             P1
     C                   EVAL      A(4) = 60
     C                   EVAL      P1 = 0
     C                   CALL      Eco           L2
     C                   EVAL      Txt = '09 ' + %CHAR(P1)
     C     Txt           DSPLY
     C                   EVAL      B = 70
     C                   EVAL      P1 = 0
     C                   CALL      Eco           L3
     C                   EVAL      Txt = '10 ' + %CHAR(P1)
     C                   EVAL      Txt = %TRIMR(Txt) + '/' + %CHAR(B)
     C     Txt           DSPLY
     C                   SETON                                        LR
