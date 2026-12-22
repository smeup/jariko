      * NATIVE381: activation of a called program (jariko issue 1009).
      * Calls NATIVE382 five times, each time with the way it must end
      * (RT, RT, LR, RT, RT), and shows what it gives back. Run by
      * NativeRuntimeTest.programActivationFromAProgram, which expects
      * the same output on both runtimes (the old runtime gives it).
      * A program ended with RT stays active: at the next call its
      * *INZSR does not run again and its variables and indicators are
      * as it left them; a program ended with LR starts again from
      * scratch at the next call.
      * Expected: 01 RT INZ=1 RUN=1 IN50=1 IN60=0
      *           02 RT INZ=1 RUN=2 IN50=0 IN60=1
      *           03 LR INZ=1 RUN=3 IN50=0 IN60=1
      *           04 RT INZ=1 RUN=1 IN50=1 IN60=0
      *           05 RT INZ=1 RUN=2 IN50=0 IN60=1
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable, 2 = a string of 2 characters, INZ = initial value);
      * C = code; CALL = call of a program, PARM = its parameters (by
      * reference: the program changes Msg); EVAL = assignment, + joins
      * strings; DSPLY = the output the test asserts on; SETON LR = end
      * of program.
     DPGM              S             17    INZ('runtime/NATIVE382')
     DMode             S              2
     DMsg              S             30
     DTxt              S             40
     C                   EVAL      Mode = 'RT'
     C                   EXSR      CALLIT
     C                   EVAL      Txt = '01 RT ' + Msg
     C     Txt           DSPLY
     C                   EXSR      CALLIT
     C                   EVAL      Txt = '02 RT ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'LR'
     C                   EXSR      CALLIT
     C                   EVAL      Txt = '03 LR ' + Msg
     C     Txt           DSPLY
     C                   EVAL      Mode = 'RT'
     C                   EXSR      CALLIT
     C                   EVAL      Txt = '04 RT ' + Msg
     C     Txt           DSPLY
     C                   EXSR      CALLIT
     C                   EVAL      Txt = '05 RT ' + Msg
     C     Txt           DSPLY
     C                   SETON                                        LR
      * CALLIT: one call of NATIVE382, Msg = what it gives back
     C     CALLIT        BEGSR
     C                   CALL      PGM
     C                   PARM                    Mode
     C                   PARM                    Msg
     C                   ENDSR
