      * jariko #1016: factor 1 of the *ENTRY parameters. Run by Ibmi1016Test
      * through IBMI1016M. A factor 1 is moved in parameter order, before
      * *INZSR. A call which omits such a parameter fails on IBM i (MCH3601).
     H DFTACTGRP(*NO)
      * RPG notes: see IBMI1016M. *INZSR runs when the program starts.
     DArr              S              5  0 DIM(3)
     DNames            S              3    DIM(3)
     DI                S              3  0 INZ(1)
     DK                S              3  0
     DDs               DS                  INZ
     D  Sarr                          5  0 DIM(3)
     DSeen             S              5  0
     DOut              S             50
     DP1               S              5  0
     DP2               S              3  0
     DP3               S              5  0
     DP4               S              3
     DP5               S              5  0
      * Out, then one factor 1 for each parameter: fixed and variable indexes
     C     *ENTRY        PLIST
     C                   PARM                    Out
     C     Arr(2)        PARM                    P1
     C     K             PARM                    P2
     C     Arr(K)        PARM                    P3
     C     Names(I)      PARM                    P4
     C     Sarr(I)       PARM                    P5
     C                   IF        %PARMS < 1
     C                   SETON                                        LR
     C                   RETURN
     C                   ENDIF
      * Shows the arrays, and what *INZSR saw in Arr(2)
     C                   EVAL      Out = 'A=' + %CHAR(Arr(1))
     C                   EVAL      Out = %TRIMR(Out) + '/' + %CHAR(Arr(2))
     C                   EVAL      Out = %TRIMR(Out) + '/' + %CHAR(Arr(3))
     C                   EVAL      Out = %TRIMR(Out)
     C                   EVAL      Out = %TRIMR(Out) + ' N=' + Names(1)
     C                   EVAL      Out = %TRIMR(Out) + '/' + Names(2)
     C                   EVAL      Out = %TRIMR(Out) + '/' + Names(3)
     C                   EVAL      Out = %TRIMR(Out) + ' S=' + %CHAR(Sarr(2))
     C                   EVAL      Out = %TRIMR(Out) + '/' + %CHAR(Sarr(3))
     C                   EVAL      Out = %TRIMR(Out) + ' Z=' + %CHAR(Seen)
      * The next call uses the next element; RT keeps the program active
     C                   EVAL      I = I + 1
     C                   SETON                                        RT
     C     *INZSR        BEGSR
     C                   EVAL      Seen = Arr(2)
     C                   ENDSR
