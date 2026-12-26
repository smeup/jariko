      * NATIVE486: procedures that call a Java program, NATJ486, which
      * changes the variables of this program through the program stack:
      * the procedure and the main program see the changes, also after a
      * call that fails. Called by NATIVE487, so that it is on the stack.
      * Run by NativeRuntimeTest.callsInProceduresChangingTheProgram,
      * where NATJ486 is written: its parameter MODE says what it does.
      *  1 = adds 1000 to G;            2 = changes S in place;
      *  3 = gives T a new value;       4 = changes the field F2 of DS;
      *  5 = changes S in place, then fails;
      *  6 = sets G to 7, then fails;
      *  8 = adds 500 to G, then ends with an error MONITOR catches.
      * NATJ478 changes its parameters in place and gives nothing back:
      * the caller sees it for a data structure, not for a string.
      * RPG notes: see NATIVE485.
     D CHANGE          PR             7  0
     D  M                             1  0 VALUE
     D OUTER           PR             7  0
     D  M                             1  0 VALUE
     D QUIET           PR             7  0
     D  M                             1  0 VALUE
     D SHARING         PR             7  0
     D FAILING         PR
     D  M                             1  0 VALUE
     D CAUGHT          PR
     D BYREF           PR             7  0
     D  P                            10
     D  M                             1  0 VALUE
     D UNNAMED         PR
     D  P                            10
     D  M                             1  0 VALUE
     D BYVALUE         PR            10
     D  P                            10    VALUE
     D  M                             1  0 VALUE
     D INPLACE         PR
     D LOOPS           PR             7  0
     D  TIMES                         3  0 VALUE
     D SHOW            PR
     D  TITLE                         8    CONST
     D G               S              7  0 INZ(1)
     D N               S              7  0
     D S               S             10    INZ('START')
     D T               S             10    INZ('TSTART')
     D DS              DS
     D  F1                           10    INZ('FIELD')
     D  F2                            7  0 INZ(3)
     D KEPT            S              7  0
     D Msg             S             52
      * 1. Each change seen by the procedure (SHOW is called there), then
      * by the main program
     C                   EVAL      N = CHANGE(1)
     C                   EVAL      N = CHANGE(2)
     C                   EVAL      N = CHANGE(3)
     C                   EVAL      N = CHANGE(4)
     C                   CALLP     SHOW('MAIN 1')
      * 2. G read after the call and before it: the old runtime reads from
      * left to right. Expected 2 2002 twice, G being 3001 (the second one runs
      * on the old runtime)
     C                   EVAL      N = CHANGE(1) + G
     C                   EVAL      Msg = '2 ' + %CHAR(N)
     C     Msg           DSPLY
     C                   EVAL      N = G + CHANGE(1)
     C                   EVAL      Msg = '2 ' + %CHAR(N)
     C     Msg           DSPLY
      * The same with a procedure that calls the one with the CALL, and
      * with a field of a local structure that is the same as DS (see
      * SHARING). Expected 2 3002 and 2 4
     C                   EVAL      N = G + OUTER(1)
     C                   EVAL      Msg = '2 ' + %CHAR(N)
     C     Msg           DSPLY
     C                   EVAL      F2 = 3
     C                   EVAL      N = SHARING()
     C                   EVAL      Msg = '2 ' + %CHAR(N)
     C     Msg           DSPLY
      * 3. Failing calls with an error indicator
     C                   EVAL      S = 'AGAIN'
     C                   CALLP     FAILING(5)
     C                   CALLP     SHOW('MAIN 3')
     C                   CALLP     FAILING(6)
     C                   CALLP     SHOW('MAIN 3')
     C                   CALLP     CAUGHT()
     C                   CALLP     SHOW('MAIN 3')
      * 4. S passed by reference and changed in place meanwhile: the
      * parameter, not changed, is given back to S, as it differs from it
      * now. Expected REF
     C                   EVAL      S = 'REF'
     C                   EVAL      N = BYREF(S:2)
     C                   CALLP     SHOW('MAIN 4')
     C                   CALLP     BYREF(S:2)
     C                   CALLP     SHOW('MAIN 4')
     C                   CALLP     UNNAMED(S:2)
     C                   CALLP     SHOW('MAIN 4')
      * Nothing is given back when S does not change
     C                   CALLP     BYREF(S:1)
     C                   CALLP     SHOW('MAIN 4')
      * Passed by value: S keeps the change, the parameter has a copy
     C                   EVAL      T = BYVALUE(S:2)
     C                   CALLP     SHOW('MAIN 4')
      * 5. Local variables changed in place by the program
     C                   CALLP     INPLACE()
      * 6. A procedure with a loop, run also on the old runtime
     C                   EVAL      N = LOOPS(3)
     C                   CALLP     SHOW('MAIN 6')
     C                   SETON                                        LR
      *
     P CHANGE          B
     D CHANGE          PI             7  0
     D  M                             1  0 VALUE
     D L               S              7  0 INZ(1)
     C                   CALL      'NATJ486'
     C                   PARM                    M
     C                   CALLP     SHOW('CHANGE')
     C                   RETURN    L
     P CHANGE          E
     P OUTER           B
     D OUTER           PI             7  0
     D  M                             1  0 VALUE
     C                   RETURN    QUIET(M)
     P OUTER           E
      * QUIET names no variable of the program: only the program it calls
      * reaches them
     P QUIET           B
     D QUIET           PI             7  0
     D  M                             1  0 VALUE
     C                   CALL      'NATJ486'
     C                   PARM                    M
     C                   RETURN    1
     P QUIET           E
      * SHARING: factor 2 makes LDS the same structure as DS (issue
      * 1049); D2 is read before the call changes F2 to 44
     P SHARING         B
     D SHARING         PI             7  0
     D LDS             DS
     D  D1                           10
     D  D2                            7  0
     D L               S              7  0
     C                   CALL      'NATC484A'
     C                   PARM      DS            LDS
     C                   PARM                    DS
     C                   EVAL      F2 = 3
     C                   EVAL      L = D2 + QUIET(4)
     C                   RETURN    L
     P SHARING         E
     P FAILING         B
     D FAILING         PI
     D  M                             1  0 VALUE
     C                   CALL      'NATJ486'                            99
     C                   PARM                    M
     C                   IF        *IN99
     C                   CALLP     SHOW('FAILING')
     C                   ENDIF
     P FAILING         E
     P CAUGHT          B
     D CAUGHT          PI
     D L               S              1  0
     C                   MONITOR
     C                   CALL      'NATJ486'
     C                   PARM      8             L
     C                   ON-ERROR
     C                   EVAL      N = L
     C                   CALLP     SHOW('CAUGHT')
     C                   ENDMON
     P CAUGHT          E
      * BYREF does not name S: a procedure that does gets it by reference
      * only on the old runtime
     P BYREF           B
     D BYREF           PI             7  0
     D  P                            10
     D  M                             1  0 VALUE
     D LMSG            S             52
     C                   CALL      'NATJ486'
     C                   PARM                    M
     C                   EVAL      LMSG = 'BYREF ' + P
     C     LMSG          DSPLY
     C                   RETURN    1
     P BYREF           E
     P UNNAMED         B
     D UNNAMED         PI
     D  P                            10
     D  M                             1  0 VALUE
     C                   CALL      'NATJ486'
     C                   PARM                    M
     P UNNAMED         E
     P BYVALUE         B
     D BYVALUE         PI            10
     D  P                            10    VALUE
     D  M                             1  0 VALUE
     C                   CALL      'NATJ486'
     C                   PARM                    M
     C                   RETURN    P
     P BYVALUE         E
     P INPLACE         B
     D INPLACE         PI
     D LDS             DS            10
     D  LF                           10    INZ('LOCAL')
     D LS              S             10    INZ('LOCAL')
     D LMSG            S             52
     C                   CALL      'NATJ478'
     C                   PARM                    LDS
     C                   PARM                    LS
     C                   EVAL      LMSG = '5 ' + LF + LS
     C     LMSG          DSPLY
     P INPLACE         E
     P LOOPS           B
     D LOOPS           PI             7  0
     D  TIMES                         3  0 VALUE
     D I               S              3  0
     D L               S              7  0 INZ(5)
     D M               S              1  0 INZ(1)
     C                   FOR       I = 1 TO TIMES
     C                   EVAL      L = L + I
     C                   CALL      'NATC481A'
     C                   PARM                    L
     C                   CALL      'NATJ486'
     C                   PARM                    M
     C                   ENDFOR
     C                   EVAL      KEPT = L
     C                   RETURN    L
     P LOOPS           E
     P SHOW            B
     D SHOW            PI
     D  TITLE                         8    CONST
     D LMSG            S             52
     C                   EVAL      LMSG = TITLE + ' ' + %CHAR(G) + ' ' + S +
     C                                    T + %CHAR(F2) + ' ' + %CHAR(N)
     C     LMSG          DSPLY
     P SHOW            E
