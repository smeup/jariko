      * jariko #1007: what a procedure call leaves of the program's
      * indicators. Run by Ibmi1007Test, which calls this program through
      * IBMI1007M (one request) and directly (one request per call).
      * RPG notes: fixed format; D = declarations, C = code, P = start/end
      * of a procedure; *INLR on ends the program at its return, *INRT on
      * returns and keeps it active (LR wins); SETON/SETOFF set them;
      * RETURN in the main code returns from the program.
      * Parameters: Mode (in) picks the case, Out (out) is its result;
      * RUN counts the calls since the program started.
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
      * Each case starts with LR and RT off.
      * A: LR set before a call of a procedure is still on.
     C                   IF        Mode = 'A'
     C                   SETON                                        LR
     C                   CALLP     NoRet()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETOFF                                       LR
     C                   SETON                                        RT
     C                   ENDIF
      * B: RT set before a call of a procedure is still on.
     C                   IF        Mode = 'B'
     C                   SETON                                        RT
     C                   CALLP     NoRet()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   ENDIF
      * C: RETURN with a value in a procedure does not set RT.
     C                   IF        Mode = 'C'
     C                   EVAL      Val = WithVal()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
      * D: RETURN alone in a procedure does not set RT.
     C                   IF        Mode = 'D'
     C                   CALLP     BareRet()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
      * E: a procedure sets LR for the program: it ends.
     C                   IF        Mode = 'E'
     C                   CALLP     SetLr()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
      * F: a procedure sets LR off: the program stays active.
     C                   IF        Mode = 'F'
     C                   SETON                                        LR
     C                   CALLP     OffLr()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
      * G: a procedure sets RT for the program.
     C                   IF        Mode = 'G'
     C                   CALLP     SetRt()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   ENDIF
      * H: LR stays on after RETURN in a procedure.
     C                   IF        Mode = 'H'
     C                   SETON                                        LR
     C                   EVAL      Val = WithVal()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   ENDIF
      * I: a procedure which calls other procedures sets nothing.
     C                   IF        Mode = 'I'
     C                   CALLP     Nested()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
      * L: LR wins over RT set after the call.
     C                   IF        Mode = 'L'
     C                   SETON                                        LR
     C                   CALLP     NoRet()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
      * N: a plain call, to see whether the program stayed active.
     C                   IF        Mode = 'N'
     C                   CALLP     NoRet()
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun) +
     C                                   ' LR=' + *INLR + ' RT=' + *INRT
     C                   SETON                                        RT
     C                   ENDIF
      * K: a function key indicator stays on.
     C                   IF        Mode = 'K'
     C                   EVAL      *INKC = *ON
     C                   CALLP     NoRet()
     C                   EVAL      Out = 'KC=' + *INKC
     C                   EVAL      *INKC = *OFF
     C                   SETON                                        RT
     C                   ENDIF
      * O: an overflow indicator stays on.
     C                   IF        Mode = 'O'
     C                   EVAL      *INOF = *ON
     C                   CALLP     NoRet()
     C                   EVAL      Out = 'OF=' + *INOF
     C                   EVAL      *INOF = *OFF
     C                   SETON                                        RT
     C                   ENDIF
      * The procedures, each named after what it does.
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
