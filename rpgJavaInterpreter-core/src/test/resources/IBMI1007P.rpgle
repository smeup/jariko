      * jariko #1007: LR and RT across procedure calls.
      * Not covered: SETON KA does not compile (RNF5047).
     H DFTACTGRP(*NO)
     DNoRet            PR
     DBareRet          PR
     DSetLr            PR
     DOffLr            PR
     DSetRt            PR
     DNested           PR
     DWithVal          PR             5  0
     DNRun             S              5  0
     DVal              S              5  0
     DMode             S              1
     DOut              S             30
     C     *ENTRY        PLIST
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %PARMS < 2
     C                   SETON                                        LR
     C                   RETURN
     C                   ENDIF
     C                   EVAL      NRun = NRun + 1
     C                   SETOFF                                       LRRT
     C                   IF        Mode = 'A'
     C                   SETON                                        LR
     C                   CALLP     NoRet()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETOFF                                       LR
     C                   SETON                                        RT
     C                   ENDIF
     C                   IF        Mode = 'B'
     C                   SETON                                        RT
     C                   CALLP     NoRet()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   ENDIF
     C                   IF        Mode = 'C'
     C                   EVAL      Val = WithVal()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
     C                   IF        Mode = 'D'
     C                   CALLP     BareRet()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
     C                   IF        Mode = 'E'
     C                   CALLP     SetLr()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
     C                   IF        Mode = 'F'
     C                   SETON                                        LR
     C                   CALLP     OffLr()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
     C                   IF        Mode = 'G'
     C                   CALLP     SetRt()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   ENDIF
     C                   IF        Mode = 'H'
     C                   SETON                                        LR
     C                   EVAL      Val = WithVal()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   ENDIF
     C                   IF        Mode = 'I'
     C                   CALLP     Nested()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
     C                   IF        Mode = 'L'
     C                   SETON                                        LR
     C                   CALLP     NoRet()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
     C                   IF        Mode = 'N'
     C                   CALLP     NoRet()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
     PNoRet            B
     DNoRet            PI
     C                   EVAL      Val = Val + 1
     PNoRet            E
     PBareRet          B
     DBareRet          PI
     C                   RETURN
     PBareRet          E
     PSetLr            B
     DSetLr            PI
     C                   SETON                                        LR
     PSetLr            E
     POffLr            B
     DOffLr            PI
     C                   SETOFF                                       LR
     POffLr            E
     PSetRt            B
     DSetRt            PI
     C                   SETON                                        RT
     PSetRt            E
     PNested           B
     DNested           PI
     C                   EVAL      Val = WithVal()
     C                   CALLP     BareRet()
     PNested           E
     PWithVal          B
     DWithVal          PI             5  0
     C                   RETURN    2
     PWithVal          E
