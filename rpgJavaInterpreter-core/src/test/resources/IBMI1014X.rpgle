      * J receives 1; P2 is set from Arr(J) on return
      * jariko #1014: failures while *ENTRY parameters are moved, and after
      * a CLOSE. J0: factor 2 fails at return. CF: closes and fails.
      * Run by Ibmi1014Test through IBMI1014N. RPG notes: see IBMI1014M and P;
      * an *ENTRY PARM moves its factor 2 to the result on return.
     H DFTACTGRP(*NO)
     FP5FILE    UF A E           K DISK
     DNRun             S              5  0
     DZero             S              5  0
     DMode             S              2
     DOut              S             30
     DJ                S              5  0 INZ(1)
     DArr              S              5  0 DIM(2)
     DP1               S              5  0
     DP2               S              5  0
     DKey              S              3
     C     *ENTRY        PLIST
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   PARM                    P1
     C                   PARM      Arr(J)        P2
     C                   IF        %PARMS < 2
     C                   SETON                                        LR
     C                   RETURN
     C                   ENDIF
      * Counts the call: RUN=1 means the program started again
     C                   EVAL      NRun = NRun + 1
      * J0: the return fails, Arr(0) does not exist
     C                   IF        Mode = 'J0'
     C                   EVAL      J = 0
     C                   ENDIF
      * CF: closes the file, then fails
     C                   IF        Mode = 'CF'
     C                   CLOSE     P5FILE
     C                   EVAL      NRun = NRun / Zero
     C                   ENDIF
      * Key read: K01 after a new start, CLO if left closed
     C                   IF        NOT %OPEN(P5FILE)
     C                   EVAL      Key = 'CLO'
     C                   ELSE
     C                   READ      P5REC
     C                   EVAL      Key = KK
     C                   ENDIF
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) + ' K=' + Key
     C                   SETON                                        RT
