      * NATC491: a program that calls itself, as NATC490 (see there: after
      * the call a variable has a value only once it is assigned again),
      * with GOTO and TAG, called by NATIVE490 with MODE from 51 on. The
      * cases are in the main body, or in the subroutine or the procedure
      * it calls.
      * RPG notes: see NATIVE473 and NATC490; TAG = the label a GOTO goes
      * to (an ENDSR can have one too); P ... B / P ... E = start and end
      * of a procedure, PR = its prototype, PI = its interface.
     D MODE            S              3  0
     D LEV             S              3  0
     D G               S              7  0 INZ(1)
     D I               S              3  0
     D K               S              3  0
     D X               S              3  0 INZ(1)
     D LOOPP           PR
     D PROC            PR
     C     *ENTRY        PLIST
     C                   PARM                    MODE
     C                   PARM                    LEV
      * The inner call only shows that it runs, then ends
     C                   EVAL      LEV = LEV + 1
     C                   IF        LEV > 1
     C     'INNER'       DSPLY
     C                   SETON                                        LR
     C                   RETURN
     C                   ENDIF
      * 51. a GOTO back over the call: AGAIN twice; then G is read: fails
      * at the EVAL
     C                   IF        MODE = 51
     C     AGAIN         TAG
     C     'AGAIN'       DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC491'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   GOTO      AGAIN
     C                   ENDIF
     C     'AFTER'       DSPLY
     C                   EVAL      I = G
     C                   ENDIF
      * 52, 53, 54 and 60: subroutines with a GOTO; after 52 G is read:
      * fails at the EVAL
     C                   IF        MODE = 52
     C                   EXSR      SR52
     C     'AFTER 52'    DSPLY
     C                   EVAL      I = G
     C                   ENDIF
     C                   IF        MODE = 53
     C                   EXSR      SR53
     C     'AFTER 53'    DSPLY
     C                   ENDIF
     C                   IF        MODE = 54
     C                   EXSR      SR54
     C     'AFTER 54'    DSPLY
     C                   ENDIF
      * 55. called again by another program, NATC492: goes on, fails at
      * the EVAL
     C                   IF        MODE = 55
     C                   CALL      'NATC492'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C     'GOES ON'     DSPLY
     C                   EVAL      I = G + 1
     C                   ENDIF
      * 56 and 57. a GOTO into the body of a loop, then the call and a
      * LEAVE or an ITER, which no longer has a loop around: fails
     C                   IF        MODE = 56
     C                   GOTO      IN56
     C                   DO        3
     C     IN56          TAG
     C                   CALL      'NATC491'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C     'IN LOOP'     DSPLY
     C                   LEAVE
     C                   ENDDO
     C                   ENDIF
     C                   IF        MODE = 57
     C                   GOTO      IN57
     C                   DO        3
     C     IN57          TAG
     C                   CALL      'NATC491'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C     'IN LOOP'     DSPLY
     C                   ITER
     C                   ENDDO
     C                   ENDIF
      * 62 and 63. the same, the call and the LEAVE or the ITER in an IF
     C                   IF        MODE = 62
     C                   GOTO      IN62
     C                   DO        3
     C     IN62          TAG
     C                   IF        LEV = 1
     C                   CALL      'NATC491'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C     'IN LOOP'     DSPLY
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   ENDIF
     C                   IF        MODE = 63
     C                   GOTO      IN63
     C                   DO        3
     C     IN63          TAG
     C                   IF        LEV = 1
     C                   CALL      'NATC491'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C     'IN LOOP'     DSPLY
     C                   ITER
     C                   ENDIF
     C                   ENDDO
     C                   ENDIF
      * 58. in a procedure the old runtime runs: its loop goes on with its
      * own variables. PASS, PASS, 3, then I fails at the EVAL
     C                   IF        MODE = 58
     C                   CALLP     LOOPP()
     C     'AFTER LOOPP' DSPLY
     C                   EVAL      I = G
     C                   ENDIF
      * 59. in a procedure
     C                   IF        MODE = 59
     C                   CALLP     PROC()
     C     'AFTER PROC'  DSPLY
     C                   EVAL      I = G
     C                   ENDIF
     C                   IF        MODE = 60
     C                   EXSR      SR60
     C     'AFTER 60'    DSPLY
     C                   ENDIF
      * 61. the call in an IF reached by a GOTO: ONCE is shown once
     C                   IF        MODE = 61
     C                   GOTO      AG61
     C     'NOT HERE'    DSPLY
     C     AG61          TAG
     C                   IF        LEV = 1
     C     'ONCE'        DSPLY
     C                   CALL      'NATC491'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   ENDIF
     C     'AFTER IF'    DSPLY
     C                   ENDIF
     C     'END'         DSPLY
     C                   GOTO      THEEND
     C     'NOT HERE'    DSPLY
     C     THEEND        TAG
     C                   SETON                                        LR
      * SR52: a GOTO to the end of the subroutine
     C     SR52          BEGSR
     C                   CALL      'NATC491'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   GOTO      END52
     C     'NOT HERE'    DSPLY
     C     END52         ENDSR
      * SR53: a GOTO back over the call, in the subroutine: SUBR twice
     C     SR53          BEGSR
     C     BACK53        TAG
     C     'SUBR'        DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC491'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   GOTO      BACK53
     C                   ENDIF
     C     'SUBR ENDS'   DSPLY
     C                   ENDSR
      * SR60: the call in an IF reached by a GOTO: ONCE is shown once
     C     SR60          BEGSR
     C                   GOTO      AG60
     C     'NOT HERE'    DSPLY
     C     AG60          TAG
     C                   IF        LEV = 1
     C     'ONCE'        DSPLY
     C                   CALL      'NATC491'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   ENDIF
     C     'SUBR ENDS'   DSPLY
     C                   ENDSR
      * SR54: a GOTO to the main body, out of the subroutine
     C     SR54          BEGSR
     C                   CALL      'NATC491'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   GOTO      THEEND
     C                   ENDSR
      * LOOPP: a loop that calls the program at its first pass. The field
      * LDS.X given to the CALL keeps the procedure on the old runtime
      * (the X of the program is passed: issue 1047)
     P LOOPP           B
     D LOOPP           PI
     D LDS             DS                  QUALIFIED
     D  X                             3  0
     D J               S              3  0
     C     1             DO        2             J
     C     'PASS'        DSPLY
     C                   IF        J = 1
     C                   CALL      'NATC491'
     C                   PARM                    MODE
     C                   PARM                    LDS.X
     C                   ENDIF
     C                   ENDDO
     C     J             DSPLY
     P LOOPP           E
      * PROC: the call, then a variable of the program, assigned and read
     P PROC            B
     D PROC            PI
     C                   CALL      'NATC491'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C     'IN PROC'     DSPLY
     C                   EVAL      K = 4
     C     K             DSPLY
     P PROC            E
