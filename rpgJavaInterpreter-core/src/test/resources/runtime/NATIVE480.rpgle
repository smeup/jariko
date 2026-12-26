      * NATIVE480: calls that end the program with an error: the native
      * runtime gives the same error, at the same line, with the same
      * events. Run once for each MODE by NativeRuntimeTest.
      * failuresOfCallsByNameInAVariable: 1 a program that does not
      * exist, 2 the name in an array element out of range (nothing is
      * called), 3 a program that fails, 4 a PLIST that does not exist,
      * 5 as 2, with an error indicator, which does not catch it.
      * RPG notes: see NATIVE473 and NATIVE479. *ENTRY PLIST lists the
      * parameters the program receives (here the MODE the test passes).
     D MODE            S              1  0
     D PGM             S             10    INZ('NATC479A')
     D NAMES           S             10    DIM(2)
     D N               S              7  0 INZ(49)
     D S               S             10    INZ('START')
     D I               S              5  0 INZ(3)
     C     *ENTRY        PLIST
     C                   PARM                    MODE
     C                   SELECT
     C                   WHEN      MODE = 1
     C                   EVAL      PGM = 'NATNOPGM'
     C                   CALL      PGM
     C                   PARM                    N
     C                   WHEN      MODE = 2
     C                   CALL      NAMES(I)
     C                   PARM                    N
     C                   WHEN      MODE = 3
     C                   CALL      PGM
     C                   PARM                    N
     C                   PARM                    S
     C                   WHEN      MODE = 4
     C                   CALL      PGM           PLNONE
     C                   WHEN      MODE = 5
     C                   CALL      NAMES(I)                             99
     C                   PARM                    N
     C                   ENDSL
     C     'NOT HERE'    DSPLY
     C                   SETON                                        LR
