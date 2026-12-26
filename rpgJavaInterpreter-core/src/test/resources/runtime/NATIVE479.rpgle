      * NATIVE479: calls the native runtime runs with the name of the
      * program in a variable, an error indicator, the (E) extender or a
      * named PLIST. Run by NativeRuntimeTest.callsByNameInAVariable (the
      * same output with the native runtime on and off).
      * RPG notes: see NATIVE473. CALL PGM calls the program whose name
      * is in the variable PGM. A number in the indicator columns (99):
      * when the program is not found or fails, *IN99 is set on and this
      * program goes on; it is set off when the call succeeds. CALL(E)
      * does the same with %ERROR. A name in the result column is a
      * PLIST, a named list of PARM lines written once. MONITOR/ON-ERROR
      * = try/catch. NATC473A, B, C and NATC479A, B are the programs
      * called (see their comments).
     D PGM             S             10
     D NAMES           S             10    DIM(3)
     D                 DS
     D  DSPGM                        10    INZ('NATC473B')
     D CPGM            C                   'NATC473C'
     D N               S              7  0 INZ(10)
     D S               S             10    INZ('START')
     D C               S              5  0
     D I               S              5  0
     D ARR             S              7  0 DIM(2) INZ(5)
     D Msg             S             50
     C                   EVAL      NAMES(1) = 'NATC473A'
     C                   EVAL      NAMES(2) = 'NATC473B'
     C                   EVAL      NAMES(3) = 'NATC473A'
      * One CALL line calls three programs; the runs of NATC473A are
      * counted (RT), NATC473B starts again (LR): counts 1, 1, 2
     C                   FOR       I = 1 TO 3
     C                   EVAL      PGM = NAMES(I)
     C                   CALL      PGM
     C                   PARM                    N
     C                   PARM                    S
     C                   PARM                    C
     C                   EXSR      SHOW
     C                   ENDFOR
      * The name in an array element, a field of a data structure and a
      * constant: count 3 (NATC473A), 1 (NATC473B), then C CALLED
     C                   EVAL      I = 3
     C                   CALL      NAMES(I)
     C                   PARM                    N
     C                   PARM                    S
     C                   PARM                    C
     C                   EXSR      SHOW
     C                   CALL      DSPGM
     C                   PARM                    N
     C                   PARM                    S
     C                   PARM                    C
     C                   EXSR      SHOW
     C                   CALL      CPGM
      * The program called changes the name: the first pass calls
      * NATC479B, the second NATC473C. Expected C CALLED, NATC473C
     C                   EVAL      PGM = 'NATC479B'
     C                   FOR       I = 1 TO 2
     C                   CALL      PGM
     C                   PARM                    PGM
     C                   ENDFOR
     C     PGM           DSPLY
      * Error indicator: a program that does not exist sets it on, one
      * that ends well off, one that fails on, with nothing given back
     C                   EVAL      S = 'IND'
     C                   EVAL      PGM = 'NATNOPGM'
     C                   EXSR      CALLIND
     C                   EVAL      PGM = 'NATC479A'
     C                   EXSR      CALLIND
     C                   EVAL      N = 49
     C                   EVAL      S = 'FAILS'
     C                   EXSR      CALLIND
      * The same with the (E) extender and %ERROR
     C                   EVAL      PGM = 'NATNOPGM'
     C                   EXSR      CALLERR
     C                   EVAL      PGM = 'NATC479A'
     C                   EVAL      N = 20
     C                   EXSR      CALLERR
     C                   EVAL      N = 49
     C                   EVAL      S = 'FAILS'
     C                   EXSR      CALLERR
      * The named PLIST PL1, by a variable and by a literal with an error
      * indicator: count 4 (NATC473A), then 1 (NATC473B)
     C                   EVAL      PGM = 'NATC473A'
     C                   CALL      PGM           PL1
     C                   EXSR      SHOW
     C                   CALL      'NATC473B'    PL1                    99
     C                   EXSR      SHOW
     C     PL1           PLIST
     C                   PARM                    N
     C                   PARM                    S
     C                   PARM                    C
      * A PLIST with an array element (the test also leaves this call to
      * the old runtime): NATC479A adds 1 to it. Expected 6
     C                   EVAL      PGM = 'NATC479A'
     C                   CALL      PGM           PL2
     C                   EVAL      N = ARR(2)
     C                   EXSR      SHOW
     C     PL2           PLIST
     C                   PARM                    ARR(2)
     C                   PARM                    S
      * Without indicator nor (E) a program that does not exist is an
      * error MONITOR catches. Expected CAUGHT
     C                   EVAL      PGM = 'NATNOPGM'
     C                   MONITOR
     C                   EVAL      N = N + 1
     C                   CALL      PGM
     C                   PARM                    N
     C                   ON-ERROR
     C                   EVAL      S = 'CAUGHT'
     C                   ENDMON
     C                   EXSR      SHOW
      * So is a name in an array element out of range: nothing is called.
      * Expected CAUGHT 2
     C                   EVAL      I = 4
     C                   MONITOR
     C                   EVAL      N = N + 1
     C                   CALL      NAMES(I)                             99
     C                   PARM                    N
     C                   ON-ERROR
     C                   EVAL      S = 'CAUGHT 2'
     C                   ENDMON
     C                   EXSR      SHOW
     C                   SETON                                        LR
      * SHOW shows N, S and C on one line
     C     SHOW          BEGSR
     C                   EVAL      Msg = %CHAR(N) + ' ' + %TRIM(S) + ' ' +
     C                                   %CHAR(C)
     C     Msg           DSPLY
     C                   ENDSR
      * CALLIND calls PGM with the error indicator 99, then shows ON or
      * OFF and the variables
     C     CALLIND       BEGSR
     C                   CALL      PGM                                  99
     C                   PARM                    N
     C                   PARM                    S
     C                   IF        *IN99
     C     'ON'          DSPLY
     C                   ELSE
     C     'OFF'         DSPLY
     C                   ENDIF
     C                   EXSR      SHOW
     C                   ENDSR
      * CALLERR calls PGM with the (E) extender, then shows ERROR or OK
      * and the variables
     C     CALLERR       BEGSR
     C                   CALL(E)   PGM
     C                   PARM                    N
     C                   PARM                    S
     C                   IF        %ERROR
     C     'ERROR'       DSPLY
     C                   ELSE
     C     'OK'          DSPLY
     C                   ENDIF
     C                   EXSR      SHOW
     C                   ENDSR
