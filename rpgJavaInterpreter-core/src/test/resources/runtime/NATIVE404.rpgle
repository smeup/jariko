      * NATIVE404: a program ended by RETURN, called twice by NATIVE403
      * (see there). RETURN runs in a subroutine called inside a loop:
      * it ends the whole program at once, with the RT indicator on,
      * so the variables (the counter of the calls) are kept for the
      * next call. The lines after the loop never run.
      *
      * RPG notes: see NATIVE403; *ENTRY PLIST = the parameters of the
      * program; DO = loop with an index; IF = condition; EXSR/BEGSR =
      * call and start of a subroutine; RETURN = end of the program
      * (here without LR); %CHAR = number as text.
     DMsg              S             30
     DCalls            S              3  0
     DI                S              3  0
     C     *ENTRY        PLIST
     C                   PARM                    Msg
     C                   EVAL      Calls = Calls + 1
     C     1             DO        10            I
     C                   IF        I = 3
     C                   EXSR      STOP
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      Msg = 'NOT REACHED'
     C                   SETON                                        LR
      * Gives the message, then RETURN (Msg is passed back to NATIVE403)
     C     STOP          BEGSR
     C                   EVAL      Msg = 'STOP AT ' + %CHAR(I) + ' CALL ' +
     C                             %CHAR(Calls)
     C                   RETURN
     C                   ENDSR
