      * NATIVE462: COMP of strings with *BLANKS, *ON and *OFF, run by
      * NativeRuntimeTest.stringsComparedWithFigurativeConstants, which
      * expects the same output on both runtimes and no statement left
      * to the old runtime. As on IBM i (jariko issue 1001) the constant
      * has the length of the string: *BLANKS is blanks, *ON and *OFF
      * are *ALL'1' and *ALL'0'; so 'A' is greater than *BLANKS, '0' is
      * smaller than *ON, '11' equals *ON, '10' is smaller than *ON and
      * greater than *OFF, and an empty varying string equals all of
      * them.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; VARYING = varying length); C = code. X COMP Y sets the
      * indicators of columns 71-76: 50 when X is greater, 51 when
      * smaller, 52 when equal; %CHAR(*INxx) = '1' or '0'; EXSR SHOW =
      * call of the subroutine SHOW (BEGSR ... ENDSR), which appends
      * the three indicators to R; DSPLY = the output the test asserts
      * on; SETON LR = end of program.
     DS1               S              1
     DS2               S              2
     DV                S              5    VARYING
     DR                S             80    VARYING
      * Expected (after a blank): 100 010 001 010 100 001 001 001
     C                   EVAL      S1 = 'A'
     C     S1            COMP      *BLANKS                            505152
     C                   EXSR      SHOW
     C                   EVAL      S1 = '0'
     C     S1            COMP      *ON                                505152
     C                   EXSR      SHOW
     C                   EVAL      S2 = '11'
     C     S2            COMP      *ON                                505152
     C                   EXSR      SHOW
     C                   EVAL      S2 = '10'
     C     S2            COMP      *ON                                505152
     C                   EXSR      SHOW
     C     S2            COMP      *OFF                               505152
     C                   EXSR      SHOW
     C                   EVAL      V = ''
     C     V             COMP      *BLANKS                            505152
     C                   EXSR      SHOW
     C     V             COMP      *ON                                505152
     C                   EXSR      SHOW
     C     V             COMP      *OFF                               505152
     C                   EXSR      SHOW
     C     R             DSPLY
     C                   SETON                                        LR
      * SHOW: the indicators 50, 51 and 52 after a blank
     C     SHOW          BEGSR
     C                   EVAL      R = R + ' ' + %CHAR(*IN50) + %CHAR(*IN51)
     C                             + %CHAR(*IN52)
     C                   ENDSR
