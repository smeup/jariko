      * NATIVE485: calls of programs (CALL) made by procedures, which the
      * native runtime runs in the frame of the main program: the PARM
      * lines pass their parameters, their local variables, structures
      * and arrays, and variables of the program.
      * Run by NativeRuntimeTest.callsInProcedures (the same output with
      * the native runtime on and off, and with every CALL kept on the
      * old runtime).
      * RPG notes: see NATIVE473, NATIVE479 (error indicator, CALL(E),
      * MONITOR) and NATIVE481 (the forms of PARM). P name B ... P name E
      * is a procedure, PR its prototype, PI its parameters: VALUE = a
      * copy, CONST = read only, none = by reference. The D lines after
      * PI are its local variables, new at every call; a STATIC one is
      * kept. CALLP calls a procedure that gives nothing back.
     D SCALARS         PR             7  0
     D  A                             7  0 VALUE
     D  S                            10
     D RECURS          PR             9  0
     D  N                             3  0 VALUE
     D STRUCTS         PR
     D ARRAYPAR        PR
     D  AR                            7  0 DIM(3)
     D FACTORS         PR             7  0
     D  K                             7  0 CONST
     D PLISTS          PR
     D ERRORS          PR
     D COUNTED         PR             7  0
     D BYNAME          PR            10
     D  PGM                          10    VALUE
     D NESTED          PR             7  0
     D  B                             7  0
     D FLAGS           PR
     D  F                              N
     D GN              S              7  0 INZ(10)
     D GS              S             10    INZ('GLOBAL')
     D GC              S              5  0
     D GA              S              7  0 DIM(3) INZ(1)
     D GF              S               N   INZ(*OFF)
     D ST              S             10    INZ('START')
     D R               S              9  0
     D I               S              5  0
     D Msg             S             52
     C     PLMAIN        PLIST
     C                   PARM                    GN
     C                   PARM                    GS
     C                   PARM                    GC
      * 1. A parameter passed by value and one by reference: SCALARS gives
      * 21 + the number of runs of NATC473A. Expected 1 22 CHANGED 20
     C                   EVAL      GN = 20
     C                   EVAL      R = SCALARS(GN:ST)
     C                   EVAL      Msg = '1 ' + %CHAR(R) + ' ' + ST +
     C                                   %CHAR(GN)
     C     Msg           DSPLY
      * The same in a loop and in a condition: the runs are 2 to 4, then 5.
      * The program called could change R, read before the call: this
      * statement runs on the old runtime
     C                   FOR       I = 1 TO 3
     C                   EVAL      R = R + SCALARS(I:ST)
     C                   ENDFOR
     C                   IF        SCALARS(0:ST) = 6
     C                   EVAL      Msg = '1 LOOP ' + %CHAR(R)
     C     Msg           DSPLY
     C                   ENDIF
      * 2. A recursive procedure, whose variables CALL changes
     C                   EVAL      R = RECURS(3)
     C                   EVAL      Msg = '2 ' + %CHAR(R)
     C     Msg           DSPLY
      * 3. Local structures and arrays, twice: new at every call
     C                   CALLP     STRUCTS()
     C                   CALLP     STRUCTS()
      * 4. An array passed by reference. Expected 4 2 1 1
     C                   CALLP     ARRAYPAR(GA)
     C                   EVAL      Msg = '4 ' + %CHAR(GA(1)) + ' ' +
     C                                   %CHAR(GA(2)) + ' ' + %CHAR(GA(3))
     C     Msg           DSPLY
      * 5. Factor 1 and factor 2, a CONST parameter, a variable the PARM
      * defines
     C                   EVAL      R = FACTORS(30)
     C                   EVAL      Msg = '5 ' + %CHAR(R) + ' ' + %CHAR(GN)
     C     Msg           DSPLY
      * 6. A PLIST of the main program and one of the procedure
     C                   CALLP     PLISTS()
      * 7. Calls that fail
     C                   CALLP     ERRORS()
     C                   CALLP     ERRORS()
     C                   EVAL      Msg = '7 MAIN ' + %CHAR(GN) + ' ' + GS
     C     Msg           DSPLY
      * %ERROR of the procedures is their own. Expected 7 NO ERROR
     C                   IF        NOT %ERROR
     C                   EVAL      Msg = '7 NO ERROR'
     C     Msg           DSPLY
     C                   ENDIF
      * 8. A STATIC variable moved by factor 2. Expected 8 6 and 8 8
     C                   EVAL      R = COUNTED()
     C                   EVAL      Msg = '8 ' + %CHAR(R)
     C     Msg           DSPLY
     C                   EVAL      R = COUNTED()
     C                   EVAL      Msg = '8 ' + %CHAR(R)
     C     Msg           DSPLY
      * 9. The name of the program in a parameter, which the program
      * called changes. Expected 9 NATC473C
     C                   EVAL      Msg = '9 ' + BYNAME('NATC479B')
     C     Msg           DSPLY
      * 10. A procedure that calls another one and then a program
     C                   EVAL      GN = 5
     C                   EVAL      R = NESTED(GN)
     C                   EVAL      Msg = '10 ' + %CHAR(R) + ' ' + %CHAR(GN)
     C     Msg           DSPLY
      * 11. An indicator passed by reference, given back only when it
      * changed. Expected 11 ON
     C                   CALLP     FLAGS(GF)
     C                   IF        GF
     C                   EVAL      Msg = '11 ON'
     C     Msg           DSPLY
     C                   ENDIF
     C                   SETON                                        LR
      *
      * SCALARS passes its two parameters and a local variable
     P SCALARS         B
     D SCALARS         PI             7  0
     D  A                             7  0 VALUE
     D  S                            10
     D L               S              5  0
     C                   CALL      'NATC473A'
     C                   PARM                    A
     C                   PARM                    S
     C                   PARM                    L
     C                   RETURN    A + L
     P SCALARS         E
      * RECURS calls NATC479B (+1 to the first parameter, +10 to the
      * second one) before and after calling itself
     P RECURS          B
     D RECURS          PI             9  0
     D  N                             3  0 VALUE
     D L1              S              7  0
     D L2              S              7  0
     D LS              S             10    INZ('NEW')
     D LR9             S              9  0
     D LMSG            S             52
     C                   EVAL      L1 = N * 100
     C                   CALL      'NATC479B'
     C                   PARM                    LS
     C                   EVAL      LS = %TRIM(LS) + %CHAR(N)
     C                   CALL      'NATC481A'
     C                   PARM                    L1
     C                   PARM                    L2
     C                   IF        N > 0
     C                   EVAL      LR9 = RECURS(N - 1)
     C                   ENDIF
     C                   CALL      'NATC481A'
     C                   PARM                    L1
     C                   PARM                    L2
     C                   EVAL      LMSG = LS + %CHAR(L1) + ' ' + %CHAR(L2) +
     C                                    ' ' + %CHAR(LR9)
     C     LMSG          DSPLY
     C                   EVAL      LR9 = LR9 + L1 + L2
     C                   RETURN    LR9
     P RECURS          E
      * STRUCTS passes a structure, whole arrays, a field and an element,
      * whose index the program called changes: the element is the one
      * chosen before (the second)
     P STRUCTS         B
     D STRUCTS         PI
     D LDS             DS
     D  LF1                          10    INZ('INZ')
     D  LF2                           7  0 INZ(4)
     D LN              S              7  0 DIM(3) INZ(7)
     D LS              S             10    DIM(3) INZ('E')
     D J               S              7  0 INZ(2)
     D LMSG            S             52
     C                   CALL      'NATC481B'
     C                   PARM                    LDS
     C                   PARM                    LN
     C                   PARM                    LS
     C                   EVAL      LMSG = '3 ' + LF1 + %CHAR(LF2) + ' ' +
     C                                    %CHAR(LN(3)) + ' ' + LS(1) + LS(3)
     C     LMSG          DSPLY
     C                   CALL      'NATC481A'
     C                   PARM                    LN(J)
     C                   PARM                    J
     C                   CALL      'NATC481A'
     C                   PARM                    LF2
     C                   EVAL      LMSG = '3 ' + %CHAR(LN(2)) + ' ' +
     C                                    %CHAR(J) + ' ' + %CHAR(LF2)
     C     LMSG          DSPLY
     P STRUCTS         E
     P ARRAYPAR        B
     D ARRAYPAR        PI
     D  AR                            7  0 DIM(3)
     C                   CALL      'NATC481A'
     C                   PARM                    AR(1)
     P ARRAYPAR        E
      * FACTORS moves K to NEWN, which the PARM defines, and gets it back
      * in LF; the program variable GN gets LF + 1 and one more by the
      * program
     P FACTORS         B
     D FACTORS         PI             7  0
     D  K                             7  0 CONST
     D LF              S              7  0
     C                   CALL      'NATC481A'
     C     LF            PARM      K             NEWN              7 0
     C                   EVAL      LF = LF + 1
     C                   CALL      'NATC481A'
     C                   PARM      LF            GN
     C                   RETURN    LF + NEWN
     P FACTORS         E
     P PLISTS          B
     D PLISTS          PI
     D LN              S              7  0 INZ(70)
     D LS              S             10    INZ('LOCAL')
     D LMSG            S             52
     C     PLOWN         PLIST
     C                   PARM                    LN
     C                   PARM                    LS
     C                   CALL      'NATC473A'    PLMAIN
     C                   CALL      'NATC473B'    PLOWN
     C                   EVAL      LMSG = '6 ' + %CHAR(GN) + ' ' + GS +
     C                                    %CHAR(GC) + ' ' + %CHAR(LN) + LS
     C     LMSG          DSPLY
     P PLISTS          E
      * ERRORS: a program not found with %ERROR and with an indicator, one
      * that fails after changing its parameters (nothing is given back),
      * the error caught by MONITOR, a call that ends well. LN gets factor
      * 2 also when the call fails
     P ERRORS          B
     D ERRORS          PI
     D LN              S              7  0 INZ(1)
     D LS              S             10    INZ('LOCAL')
     D LMSG            S             52
     C                   IF        %ERROR
     C                   EVAL      LMSG = '7 WRONG'
     C     LMSG          DSPLY
     C                   ENDIF
     C                   CALL(E)   'NATNOPGM'
     C                   PARM                    LN
     C                   IF        %ERROR
     C                   EVAL      LMSG = '7 E ' + %CHAR(LN)
     C     LMSG          DSPLY
     C                   ENDIF
     C                   CALL      'NATNOPGM'                           98
     C                   PARM                    LN
     C   98              EVAL      LMSG = '7 98 ON'
     C   98LMSG          DSPLY
     C                   CALL      'NATC479A'                           97
     C                   PARM      49            LN
     C                   PARM                    LS
     C   97              EVAL      LMSG = '7 97 ' + %CHAR(LN) + ' ' + LS
     C   97LMSG          DSPLY
     C                   MONITOR
     C                   EVAL      LN = 60
     C                   CALL      'NATNOPGM'
     C                   PARM                    LN
     C                   ON-ERROR
     C                   EVAL      LMSG = '7 CAUGHT ' + %CHAR(LN)
     C     LMSG          DSPLY
     C                   ENDMON
      * An error without a CALL: LN is not changed
     C                   MONITOR
     C                   EVAL      LN = LN / (LN - 60)
     C                   ON-ERROR  *ALL
     C                   EVAL      LMSG = '7 DIVIDED ' + %CHAR(LN)
     C     LMSG          DSPLY
     C                   ENDMON
     C                   CALL(E)   'NATC479A'
     C                   PARM      LN            GN
     C                   PARM                    GS
     C                   IF        NOT %ERROR
     C                   EVAL      LMSG = '7 OK ' + %CHAR(GN) + ' ' + GS
     C     LMSG          DSPLY
     C                   ENDIF
     C                   EVAL      GS = 'AGAIN'
     C                   CALL(E)   'NATNOPGM'
     P ERRORS          E
     P COUNTED         B
     D COUNTED         PI             7  0
     D TIMES           S              7  0 STATIC INZ(4)
     D LN              S              7  0
     C                   EVAL      TIMES = TIMES + 1
     C                   CALL      'NATC481A'
     C     TIMES         PARM      TIMES         LN
     C                   RETURN    LN
     P COUNTED         E
     P BYNAME          B
     D BYNAME          PI            10
     D  PGM                          10    VALUE
     C                   CALL      PGM
     C                   PARM                    PGM
     C                   RETURN    PGM
     P BYNAME          E
      * NESTED passes B by reference to a program, then calls SCALARS
     P NESTED          B
     D NESTED          PI             7  0
     D  B                             7  0
     D LS              S             10
     D LR7             S              7  0
     C                   CALL      'NATC481A'
     C                   PARM                    B
     C                   EVAL      LR7 = SCALARS(B:LS) + B
     C                   CALL      'NATC481A'
     C                   PARM                    B
     C                   RETURN    LR7
     P NESTED          E
     P FLAGS           B
     D FLAGS           PI
     D  F                              N
     C                   CALL      'NATC485A'
     C                   PARM                    F
     P FLAGS           E
