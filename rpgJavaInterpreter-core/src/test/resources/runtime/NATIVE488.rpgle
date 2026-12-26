      * NATIVE488: procedures with a CALL that fails, or that the native
      * runtime leaves to the old one. MODE, the parameter, chooses the
      * procedure: each says what it does, and the main program shows G.
      * Run by NativeRuntimeTest.callsInProceduresLeftToTheOldRuntime
      * (the same output or error with the native runtime on and off).
      * RPG notes: see NATIVE485.
     D STATICR         PR
     D PGMFIELD        PR
     D QUALIF          PR
     D OCCURF          PR
     D CONSTP          PR
     D  C                             7  0 CONST
     D CALLER          PR
     D HIDES           PR
     D NOPLIST         PR
     D INDEXED         PR
     D FAILS           PR
     D MISSING         PR
     D OUTOF           PR
     D TOOLONG         PR
     D FILEERR         PR
     D SHARED          PR
     D GLOBALG         PR
     D ADDF2           PR             7  0
     D  A                             7  0 VALUE
     D MODE            S              3  0
     D G               S              7  0 INZ(1)
     D DS              DS
     D  F1                           10    INZ('FIELD')
     D  F2                            7  0 INZ(6)
     D Msg             S             52
     C     *ENTRY        PLIST
     C                   PARM                    MODE
     C     PLMAIN        PLIST
     C                   PARM                    G
     C                   SELECT
     C                   WHEN      MODE = 1
     C                   CALLP     STATICR()
     C                   WHEN      MODE = 2
     C                   CALLP     PGMFIELD()
     C                   WHEN      MODE = 3
     C                   CALLP     QUALIF()
     C                   WHEN      MODE = 4
     C                   CALLP     OCCURF()
     C                   WHEN      MODE = 5
     C                   CALLP     CONSTP(5)
     C                   WHEN      MODE = 6
     C                   CALLP     CALLER()
     C                   WHEN      MODE = 7
     C                   CALLP     HIDES()
     C                   WHEN      MODE = 8
     C                   CALLP     NOPLIST()
     C                   WHEN      MODE = 9
     C                   CALLP     INDEXED()
     C                   WHEN      MODE = 10
     C                   CALLP     FAILS()
     C                   WHEN      MODE = 11
     C                   CALLP     MISSING()
     C                   WHEN      MODE = 12
     C                   CALLP     OUTOF()
     C                   WHEN      MODE = 13
     C                   CALLP     TOOLONG()
     C                   WHEN      MODE = 14
     C                   CALLP     FILEERR()
     C                   WHEN      MODE = 15
     C                   CALLP     SHARED()
     C                   ENDSL
     C                   EVAL      Msg = 'G ' + %CHAR(G) + ' ' + %CHAR(F2)
     C     Msg           DSPLY
     C                   SETON                                        LR
      * STATICR: a STATIC variable as the result: fails in jariko
     P STATICR         B
     D STATICR         PI
     D L               S              7  0 STATIC
     C                   CALL      'NATC481A'
     C                   PARM                    L
     P STATICR         E
      * PGMFIELD: a field of a structure of the program: fails in jariko
     P PGMFIELD        B
     D PGMFIELD        PI
     C                   CALL      'NATC481A'
     C                   PARM                    F2
     P PGMFIELD        E
      * QUALIF: a field of a QUALIFIED structure, looked up by the name G
      * alone (issue 1047): the G of the program is passed, and LDS.G gets
      * the value back. Expected 2
     P QUALIF          B
     D QUALIF          PI
     D LDS             DS                  QUALIFIED
     D  G                             7  0 INZ(5)
     C                   CALL      'NATC481A'
     C                   PARM                    LDS.G
     C                   EVAL      G = LDS.G
     P QUALIF          E
      * OCCURF: a field of a structure with occurrences: fails in
      * jariko (issue 1048)
     P OCCURF          B
     D OCCURF          PI
     D LDS             DS                  OCCURS(2)
     D  LF                            7  0 INZ(5)
     C                   CALL      'NATC481A'
     C                   PARM                    LF
     P OCCURF          E
      * CONSTP: a CONST parameter as the result: it cannot be assigned
     P CONSTP          B
     D CONSTP          PI
     D  C                             7  0 CONST
     C                   CALL      'NATC481A'
     C                   PARM                    C
     P CONSTP          E
      * CALLER: calls GLOBALG, which passes the variable G of the program:
      * jariko finds the G of CALLER, and fails
     P CALLER          B
     D CALLER          PI
     D G               S              7  0 INZ(3)
     C                   CALLP     GLOBALG()
     P CALLER          E
      * HIDES: names a PLIST of the main program, whose G is hidden by its
      * own: jariko passes its own and gives back to the other
     P HIDES           B
     D HIDES           PI
     D G               S              7  0 INZ(3)
     C                   CALL      'NATC481A'    PLMAIN
     P HIDES           E
      * NOPLIST: names a PLIST that does not exist
     P NOPLIST         B
     D NOPLIST         PI
     C                   CALL      'NATC481A'    PLNONE
     P NOPLIST         E
      * INDEXED: an element whose index is a variable of the program:
      * the third one. Expected 6
     P INDEXED         B
     D INDEXED         PI
     D L               S              7  0 DIM(3) INZ(5)
     C                   EVAL      G = 3
     C                   CALL      'NATC481A'
     C                   PARM                    L(G)
     C                   EVAL      G = L(3)
     P INDEXED         E
      * FAILS: a program that fails, not handled
     P FAILS           B
     D FAILS           PI
     D L               S              7  0 INZ(49)
     D LS              S             10
     C                   CALL      'NATC479A'
     C                   PARM                    L
     C                   PARM                    LS
     P FAILS           E
      * MISSING: a program not found, not handled
     P MISSING         B
     D MISSING         PI
     D L               S              7  0 INZ(49)
     C                   CALL      'NATNOPGM'
     C                   PARM                    L
     P MISSING         E
      * OUTOF: an element out of the array
     P OUTOF           B
     D OUTOF           PI
     D L               S              7  0 DIM(3)
     D I               S              3  0 INZ(4)
     C                   CALL      'NATC481A'
     C                   PARM                    L(I)
     P OUTOF           E
      * TOOLONG: a value longer than the variable it is given back to
     P TOOLONG         B
     D TOOLONG         PI
     D L               S              1  0 INZ(9)
     C                   CALL      'NATC481A'
     C                   PARM                    L
     P TOOLONG         E
      * FILEERR: %ERROR after an OPEN(E) of a file that does not exist and
      * a CALL(E)
     P FILEERR         B
     D FILEERR         PI
     D L               S              7  0
     C                   CALL(E)   'NATC481A'
     C                   PARM                    L
     C                   IF        %ERROR
     C                   EVAL      G = 99
     C                   ENDIF
     C                   IF        G = 0
     C                   OPEN(E)   NOFILE
     C                   ENDIF
     P FILEERR         E
      * SHARED: two local structures passed as the same one, and one of
      * the program: ADDF2 changes F2 after D2 is read. Expected 27
     P SHARED          B
     D SHARED          PI
     D LD1             DS
     D  D1                           10
     D  D2                            7  0 INZ(11)
     C                   CALL      'NATC484A'
     C                   PARM      DS            LD1
     C                   PARM                    DS
     C                   EVAL      G = D2 + ADDF2(5)
     P SHARED          E
     P GLOBALG         B
     D GLOBALG         PI
     C                   CALL      'NATC481A'
     C                   PARM                    G
     P GLOBALG         E
     P ADDF2           B
     D ADDF2           PI             7  0
     D  A                             7  0 VALUE
     C                   EVAL      F2 = F2 + A
     C                   RETURN    F2
     P ADDF2           E
