      * NATIVE491: calls the program named by PGM once for each two
      * letters of MODES, and displays what it gives back, or FAILED when
      * the call fails. interpreter/ProgramActivationTest runs it and
      * checks what the host sees of the start and the end of a program.
      * HOW says how this program ends: LR, FB (it fails) or RT.
      * RPG notes: fixed format, D = declarations (S = a variable), C =
      * code; *ENTRY PLIST = the parameters received, by reference; CALL
      * with PARM lines = call of another program; (E) = a failure is not
      * raised but tested with %ERROR; DSPLY = the output the test checks;
      * LR on at the end = the program loses its variables, RETURN without
      * LR (RT) = it keeps them for its next call.
     D PGM             S             10
     D MODES           S             20
     D HOW             S              2
     D MODE            S              2
     D OUT             S             40
     D ZERO            S              3  0
     C     *ENTRY        PLIST
     C                   PARM                    PGM
     C                   PARM                    MODES
     C                   PARM                    HOW
     C                   DOW       MODES <> *BLANKS
     C                   EVAL      MODE = %SUBST(MODES:1:2)
     C                   EVAL      MODES = %SUBST(MODES:3)
     C                   CALL(E)   PGM
     C                   PARM                    MODE
     C                   PARM                    OUT
     C                   IF        %ERROR
     C                   EVAL      OUT = MODE + ' FAILED'
     C                   ENDIF
     C     OUT           DSPLY
     C                   ENDDO
     C                   IF        HOW = 'FB'
     C                   EVAL      ZERO = 1 / ZERO
     C                   ENDIF
     C                   IF        HOW = 'LR'
     C                   SETON                                        LR
     C                   ENDIF
     C                   RETURN
