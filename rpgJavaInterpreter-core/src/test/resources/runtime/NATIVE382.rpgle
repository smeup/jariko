      * NATIVE382: the program called by NATIVE381 (see there) and, one
      * request per call, by NativeRuntimeTest.programActivationFromJava.
      * It gets Mode (RT or LR: how it ends) and gives back in Msg how
      * many times its *INZSR ran (INZ) and its main body ran (RUN) since
      * it started, and indicators 50 and 60 (1 = on, 0 = off). *INZSR
      * sets 50 on; the second run of the body sets 50 off and 60 on. The
      * runs are counted by a procedure, at whose end the old runtime
      * counted *INZSR as not run before issue 1009 (INZ=2 at the second
      * call).
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 3 0 = 3 digits, 0 decimals; 2 = a string of 2); C =
      * code. *ENTRY PLIST = the parameters of the program (by
      * reference). *INZSR = the subroutine run when the program starts
      * (BEGSR ... ENDSR). P ... B and P ... E = start and end of a
      * procedure (PR = its prototype, PI = its interface, a parameter
      * line below them: by reference). *INnn = indicator nn; EVAL =
      * assignment, + joins strings, %CHAR = a number as text; CALLP =
      * call of a procedure; SETON/SETOFF = indicators on/off; SETON RT =
      * return, the program staying active; SETON LR = end of program.
     DMode             S              2
     DMsg              S             30
     DInz              S              3  0
     DRuns             S              3  0
     DI50              S              1
     DI60              S              1
     DPINC             PR
     DpN                              3  0
     C     *ENTRY        PLIST
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   CALLP     PINC(Runs)
     C                   IF        Runs = 2
     C                   SETOFF                                       50
     C                   SETON                                        60
     C                   ENDIF
     C                   EVAL      I50 = '0'
     C                   IF        *IN50
     C                   EVAL      I50 = '1'
     C                   ENDIF
     C                   EVAL      I60 = '0'
     C                   IF        *IN60
     C                   EVAL      I60 = '1'
     C                   ENDIF
     C                   EVAL      Msg = 'INZ=' + %CHAR(Inz) + ' RUN=' +
     C                             %CHAR(Runs) + ' IN50=' + I50 +
     C                             ' IN60=' + I60
     C                   IF        Mode = 'LR'
     C                   SETON                                        LR
     C                   ELSE
     C                   SETON                                        RT
     C                   ENDIF
      * *INZSR: INZ + 1, indicator 50 on
     C     *INZSR        BEGSR
     C                   EVAL      Inz = Inz + 1
     C                   SETON                                        50
     C                   ENDSR
      * PINC: pN + 1
     PPINC             B
     DPINC             PI
     DpN                              3  0
     C                   EVAL      pN = pN + 1
     PPINC             E
