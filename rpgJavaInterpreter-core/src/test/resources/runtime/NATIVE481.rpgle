      * NATIVE481: calls the native runtime runs with every form of PARM.
      * Run by NativeRuntimeTest.callsWithEveryFormOfParm (the same
      * output with the native runtime on and off).
      * RPG notes: see NATIVE473 and NATIVE479. A PARM line has up to
      * three operands, F1 PARM F2 RESULT: before the call F2 is moved to
      * RESULT, RESULT is passed by reference, after the call RESULT is
      * moved to F1. A length after RESULT (7 0) declares it there. DS =
      * data structure, QUALIFIED = its fields are named DSQ.QN, OCCURS
      * = several copies of it, OCCUR chooses the current one.
      * NATC479A adds 1 to a number and puts CHANGED in a string (it
      * fails when passed 49); NATC481A adds 1 and 10 to two numbers;
      * NATC481B changes a structure and two arrays, NATC481C one with
      * OCCURS; NATJ478 and NATJ481 are Java programs of the test:
      * NATJ478 writes INPLACE in the structure and gives nothing back,
      * NATJ481 writes FAILED, then fails.
     D N               S              7  0
     D M               S              7  0
     D S               S             10
     D T               S             10
     D V               S             10    VARYING
     D W               S              9  2
     D I               S              5  0
     D J               S              7  0
     D B1              S              1  0
     D ARR             S              7  0 DIM(3)
     D SAR             S             10    DIM(3)
     D DS1             DS            17
     D  D1                           10
     D  D2                            7  0
     D  D2X                           3    OVERLAY(D2)
     D DSI             DS            10
     D  DSI1                         10
     D DS2             DS            17
     D  E1                           10
     D  E2                            7  0
     D DSQ             DS                  QUALIFIED
     D  QN                            7  0
     D  QS                           10
     D  QA                            7  0 DIM(3)
     D DSO             DS                  OCCURS(2)
     D  OS                           10
     D  ON                            7  0
     D Msg             S             52
      * 1: factor 2, a literal and a variable (T is not changed)
     C                   EVAL      T = 'FROMT'
     C                   CALL      'NATC479A'
     C                   PARM      5             N
     C                   PARM      T             S
     C                   EVAL      Msg = '1 ' + %CHAR(N) + ' ' + %TRIM(S) +
     C                                   ' ' + %TRIM(T)
     C     Msg           DSPLY
      * 2: factor 1, a number of other decimals and a varying string
     C                   EVAL      N = 7
     C                   CALL      'NATC479A'
     C     W             PARM                    N
     C     V             PARM                    S
     C                   EVAL      Msg = '2 ' + %CHAR(W) + ' ' + V + '!'
     C     Msg           DSPLY
      * 3: both, in a loop: M goes out and comes back, times 2 each time
     C                   EVAL      M = 1
     C                   FOR       I = 1 TO 3
     C                   EVAL      M = M * 2
     C                   CALL      'NATC479A'
     C     M             PARM      M             N
     C                   ENDFOR
     C                   EVAL      Msg = '3 ' + %CHAR(M) + ' ' + %CHAR(N)
     C     Msg           DSPLY
      * 4: variables the PARM defines, read before the call, then changed
      * between two calls
     C                   EVAL      Msg = '4 ' + %CHAR(NEWN) + '/' +
     C                                   %TRIM(NEWS) + '/' + %CHAR(NEWM)
     C     Msg           DSPLY
     C                   FOR       I = 1 TO 2
     C                   EVAL      NEWN = NEWN + 10
     C                   CALL      'NATC479A'
     C                   PARM                    NEWN              7 0
     C                   PARM      'LIT'         NEWS             10
     C                   CALL      'NATC481A'
     C                   PARM      M             NEWM              7 0
     C                   EVAL      NEWM = NEWM + NEWN
     C                   ENDFOR
     C                   EVAL      Msg = '4 ' + %CHAR(NEWN) + '/' +
     C                                   %TRIM(NEWS) + '/' + %CHAR(NEWM)
     C     Msg           DSPLY
      * 5: an element whose index the program called changes: ARR(2) is
      * given back, not ARR(3)
     C                   EXSR      SETARR
     C                   EVAL      J = 2
     C                   CALL      'NATC481A'
     C                   PARM                    J
     C                   PARM                    ARR(J)
     C                   EXSR      SHOWARR
      * 6: J becomes 3, then factor 2 ARR(2) goes to ARR(3), which is
      * passed; what comes back (30) goes to ARR(1) too
     C                   EXSR      SETARR
     C                   EVAL      J = 2
     C                   CALL      'NATC481A'
     C                   PARM      3             J
     C     ARR(1)        PARM      ARR(2)        ARR(J)
     C                   EXSR      SHOWARR
      * The other order: factor 2 (5) goes to ARR(2), chosen with the J
      * of that moment, then J becomes 1: ARR(1) is passed, not ARR(2)
     C                   EXSR      SETARR
     C                   EVAL      J = 2
     C                   CALL      'NATC481A'
     C                   PARM      5             ARR(J)
     C                   PARM      1             J
     C                   EXSR      SHOWARR
      * 7: elements of strings in a loop
     C                   FOR       I = 1 TO 3
     C                   EVAL      SAR(I) = 'E' + %CHAR(I)
     C                   CALL      'NATC479A'
     C                   PARM                    ARR(I)
     C     T             PARM      T             SAR(I)
     C                   EVAL      T = 'T' + %CHAR(I)
     C                   ENDFOR
     C                   EVAL      Msg = '7 ' + SAR(1) + SAR(2) + SAR(3) + T
     C     Msg           DSPLY
      * 8: a data structure and two arrays, passed whole; D2X is a part
      * of D2, whose first digits it shows
     C                   EXSR      SETARR
     C                   EVAL      D1 = 'BEFORE'
     C                   EVAL      D2 = 1229999
     C                   CALL      'NATC481B'
     C                   PARM                    DS1
     C                   PARM                    ARR
     C                   PARM                    SAR
     C                   EVAL      Msg = '8 ' + %TRIM(D1) + ' ' + %CHAR(D2) +
     C                                   ' ' + D2X + ' ' + %TRIM(SAR(3)) +
     C                                   ' ' + %CHAR(ARR(3))
     C     Msg           DSPLY
      * 9: fields of data structures, qualified or not, an element of an
      * array field, with factor 2 and factor 1 fields too
     C                   EVAL      DSQ.QN = 20
     C                   EVAL      DSQ.QA(2) = 30
     C                   EVAL      D2 = 5000000
     C                   CALL      'NATC479A'
     C                   PARM                    D2
     C                   PARM                    D1
     C                   CALL      'NATC481A'
     C                   PARM                    DSQ.QN
     C     D2            PARM                    DSQ.QA(2)
     C                   EVAL      Msg = '9 ' + %TRIM(D1) + ' ' + %CHAR(D2) +
     C                                   ' ' + D2X + ' ' + %CHAR(DSQ.QN) +
     C                                   ' ' + %CHAR(DSQ.QA(2))
     C     Msg           DSPLY
     C                   CALL      'NATC479A'
     C     DSQ.QN        PARM      N             DSQ.QA(3)
     C                   PARM      D1            DSQ.QS
     C                   EVAL      Msg = '9 ' + %CHAR(DSQ.QN) + ' ' +
     C                                   %CHAR(DSQ.QA(3)) + ' ' +
     C                                   %TRIM(DSQ.QS)
     C     Msg           DSPLY
      * 10: a structure with OCCURS, passed whole: both occurrences are
      * changed, the second one stays the current one
     C     1             OCCUR     DSO
     C                   EVAL      ON = 1
     C                   EVAL      OS = 'FIRST'
     C     2             OCCUR     DSO
     C                   EVAL      ON = 20
     C                   EVAL      OS = 'SECOND'
     C                   CALL      'NATC481C'
     C                   PARM                    DSO
     C                   EVAL      Msg = '10 ' + %CHAR(ON) + ' ' + %TRIM(OS)
     C     1             OCCUR     DSO
     C                   EVAL      Msg = %TRIM(Msg) + ' ' + %CHAR(ON) + ' ' +
     C                                   %TRIM(OS)
     C     Msg           DSPLY
      * 11: a data structure as factor 2 and as factor 1, then a field of
      * each changed, to see whether they share their bytes
     C                   EVAL      E1 = 'FROMDS2'
     C                   EVAL      E2 = 7
     C                   CALL      'NATC481B'
     C                   PARM      DS2           DS1
     C                   PARM                    ARR
     C                   PARM                    SAR
     C                   EXSR      SHOWDS
     C                   EVAL      D2 = 50
     C                   CALL      'NATC481B'
     C     DS2           PARM                    DS1
     C                   PARM                    ARR
     C                   PARM                    SAR
     C                   EVAL      E2 = 0
     C                   EXSR      SHOWDS
      * 12: an indicator as factor 1: the 1 given back sets on *IN50
     C                   EVAL      B1 = 0
     C                   CALL      'NATC481A'
     C     *IN50         PARM                    B1
     C     *IN50         DSPLY
      * 13: a named PLIST with these forms, called twice
     C                   EXSR      SETARR
     C                   EVAL      I = 1
     C                   EVAL      M = 10
     C                   CALL      'NATC479A'    PL1
     C                   EVAL      I = 3
     C                   EVAL      M = M + 1
     C                   CALL      'NATC479A'    PL1
     C                   EXSR      SHOWARR
     C                   EVAL      Msg = '13 ' + %CHAR(M) + ' ' + %TRIM(PLS)
     C     Msg           DSPLY
     C     PL1           PLIST
     C     M             PARM      M             ARR(I)
     C                   PARM      'PL'          PLS              10
      * 14: a program that does not exist: factor 2 is not moved
     C                   EVAL      N = 14
     C                   CALL      'NATNOPGM'                           99
     C                   PARM      1             N
     C                   EXSR      SHOWN
      * 15: a program that fails: factor 2 stays in the result, nothing
      * goes to factor 1 nor comes back, whatever handles the error
     C                   EVAL      M = 0
     C                   CALL      'NATC479A'                           99
     C     M             PARM      49            N
     C                   PARM      'F2'          S
     C                   EXSR      SHOWN
     C                   EXSR      SETARR
     C                   EVAL      J = 3
     C                   CALL(E)   'NATC479A'
     C     M             PARM      49            ARR(J)
     C                   PARM      'F3'          D1
     C                   EVAL      S = D1
     C                   EXSR      SHOWN
     C                   EXSR      SHOWARR
      * 16: a data structure changed in place: by a program that gives
      * nothing back, then by one that fails
     C                   EVAL      DSI1 = 'BEFORE'
     C                   CALL      'NATJ478'
     C                   PARM                    DSI
     C                   PARM      'F4'          S
     C                   EVAL      Msg = '16 ' + DSI1 + S
     C     Msg           DSPLY
     C                   EVAL      DSI1 = 'BEFORE'
     C                   CALL      'NATJ481'                            99
     C                   PARM                    DSI
     C                   PARM      'F5'          S
     C                   EVAL      Msg = '16 ' + DSI1 + S
     C     Msg           DSPLY
      * 17: the second factor 2 does not fit its result, an error that
      * ON-ERROR catches: the first one was moved, nothing is called
     C                   EVAL      N = 0
     C                   EVAL      M = 17
     C                   MONITOR
     C                   CALL      'NATC481A'
     C     M             PARM      170           N
     C                   PARM      N             B1
     C                   ON-ERROR
     C                   EVAL      S = 'CAUGHT'
     C                   ENDMON
     C                   EXSR      SHOWN
     C                   SETON                                        LR
      * SETARR puts 10, 20, 30 in ARR
     C     SETARR        BEGSR
     C                   FOR       I = 1 TO 3
     C                   EVAL      ARR(I) = I * 10
     C                   ENDFOR
     C                   ENDSR
      * SHOWARR shows J and ARR
     C     SHOWARR       BEGSR
     C                   EVAL      Msg = 'J ' + %CHAR(J) + ' ARR ' +
     C                                   %CHAR(ARR(1)) + ' ' +
     C                                   %CHAR(ARR(2)) + ' ' + %CHAR(ARR(3))
     C     Msg           DSPLY
     C                   ENDSR
      * SHOWDS shows the fields of DS2 and DS1
     C     SHOWDS        BEGSR
     C                   EVAL      Msg = '11 ' + %TRIM(E1) + ' ' + %CHAR(E2) +
     C                                   ' ' + %TRIM(D1) + ' ' + %CHAR(D2)
     C     Msg           DSPLY
     C                   ENDSR
      * SHOWN shows N, M and S
     C     SHOWN         BEGSR
     C                   EVAL      Msg = 'N ' + %CHAR(N) + ' M ' + %CHAR(M) +
     C                                   ' S ' + %TRIM(S)
     C     Msg           DSPLY
     C                   ENDSR
