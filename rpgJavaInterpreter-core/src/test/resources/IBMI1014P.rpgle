      * jariko #1014: what a program keeps after one of its calls failed.
      * Run by Ibmi1014Test through IBMI1014M. Calls IBMI1014Q.
      * Out: RUN = calls since the start, INZ = runs of *INZSR, ST = calls
      * of the procedure Count (a STATIC variable), 50 = indicator 50 on
      * entry, K = key read from P5FILE by this call, Q = what Q returned.
      * RPG notes: see IBMI1014M. F = file declaration, P = start/end of a
      * procedure; *INZSR runs when the program starts; SETON RT ends the call
      * keeping the program active.
     H DFTACTGRP(*NO)
     FP5FILE    UF A E           K DISK
     DCount            PR             5  0
     DBoom             PR
     DQPgm             S             21    INZ('IBMI1014Q')
     DNRun             S              5  0
     DNInz             S              5  0
     DZero             S              5  0
     DI                S              5  0
     DMode             S              2
     DQMode            S              2
     DQOut             S             10
     DWas50            S              1
     DKey              S              3
     DOut              S             50
     C     *ENTRY        PLIST
     C                   PARM                    Mode
     C                   PARM                    Out
     C                   IF        %PARMS < 2
     C                   SETON                                        LR
     C                   RETURN
     C                   ENDIF
      * WR: adds the records K01-K09 if missing, then ends.
     C                   IF        Mode = 'WR'
     C                   FOR       I = 1 TO 9
     C                   EVAL      Key = 'K0' + %CHAR(I)
     C     Key           CHAIN     P5REC
     C                   IF        NOT %FOUND
     C                   EVAL      KK = Key
     C                   EVAL      VV = 'VAL'
     C                   WRITE     P5REC
     C                   ENDIF
     C                   ENDFOR
     C                   SETON                                        LR
     C                   RETURN
     C                   ENDIF
     C                   EVAL      NRun = NRun + 1
     C                   EVAL      Was50 = *IN50
     C                   SETON                                        50
     C                   EVAL      QOut = *BLANKS
      * Read the next record: shows where the file is positioned.
     C                   READ      P5REC
     C                   IF        %EOF
     C                   EVAL      Key = 'EOF'
     C                   ELSE
     C                   EVAL      Key = KK
     C                   ENDIF
      * F: fails in the main code.
     C                   IF        Mode = 'F'
     C                   EVAL      NRun = NRun / Zero
     C                   ENDIF
      * PF: fails inside a procedure.
     C                   IF        Mode = 'PF'
     C                   CALLP     Boom()
     C                   ENDIF
      * MN: an error the program catches itself.
     C                   IF        Mode = 'MN'
     C                   MONITOR
     C                   EVAL      NRun = NRun / Zero
     C                   ON-ERROR
     C                   ENDMON
     C                   ENDIF
      * QS: a call of Q which succeeds.
     C                   IF        Mode = 'QS'
     C                   EVAL      QMode = 'OK'
     C                   CALL      QPgm
     C                   PARM                    QMode
     C                   PARM                    QOut
     C                   ENDIF
      * QF: Q fails, this program catches it.
     C                   IF        Mode = 'QF'
     C                   EVAL      QMode = 'FL'
     C                   CALL(E)   QPgm
     C                   PARM                    QMode
     C                   PARM                    QOut
     C                   IF        %ERROR
     C                   EVAL      QOut = 'Q failed'
     C                   ENDIF
     C                   ENDIF
      * QU: Q fails and this program does not catch it.
     C                   IF        Mode = 'QU'
     C                   EVAL      QMode = 'FL'
     C                   CALL      QPgm
     C                   PARM                    QMode
     C                   PARM                    QOut
     C                   ENDIF
     C                   EVAL      Out = 'RUN=' + %CHAR(NRun)
     C                   EVAL      Out = %TRIMR(Out) + ' INZ=' + %CHAR(NInz)
     C                   EVAL      Out = %TRIMR(Out) + ' ST=' + %CHAR(Count())
     C                   EVAL      Out = %TRIMR(Out) + ' 50=' + Was50
     C                   EVAL      Out = %TRIMR(Out) + ' K=' + Key
     C                   IF        QOut <> *BLANKS
     C                   EVAL      Out = %TRIMR(Out) + ' ' + QOut
     C                   ENDIF
      * LR ends the program, any other mode keeps it active.
     C                   IF        Mode = 'LR'
     C                   SETON                                        LR
     C                   ELSE
     C                   SETON                                        RT
     C                   ENDIF
      * *INZSR runs when the program starts.
     C     *INZSR        BEGSR
     C                   EVAL      NInz = NInz + 1
     C                   ENDSR
     PCount            B
     DCount            PI             5  0
     DCalls            S              5  0 STATIC
     C                   EVAL      Calls = Calls + 1
     C                   RETURN    Calls
     PCount            E
     PBoom             B
     DBoom             PI
     DN                S              5  0
     DZ                S              5  0
     C                   EVAL      N = 1 / Z
     PBoom             E
