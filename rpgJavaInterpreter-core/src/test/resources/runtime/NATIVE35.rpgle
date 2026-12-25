      * COMP of numbers and strings, and a statement left to the old
      * runtime (DSPLY) that runs only when its indicator is on. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same (expected values in the comments). RPG notes:
      * fixed format, D = declarations (5 0 = 5 digits, 7 2 = 7 digits
      * with 2 decimals, 5 = 5 characters), C = code. A COMP B compares
      * A with B and sets three indicators (columns 71-76): HI (20) when
      * A is greater, LO (21) when smaller, EQ (22) when equal. A number
      * in columns 10-11 conditions a line: it runs only when that
      * indicator is on. EXSR/BEGSR = call/define a subroutine, SETON =
      * set an indicator on, FOR = loop, DSPLY = displayed output (what
      * the test checks), LR = end. COMP compares strings in EBCDIC
      * order, the shorter padded with blanks: 'AB   ' equals 'AB'.
     DN1               S              5  0 INZ(5)
     DD1               S              7  2 INZ(5)
     DN2               S              5  0 INZ(10)
     DS1               S              5    INZ('AB')
     DS2               S              2    INZ('AB')
     DLO               S              1    INZ('a')
     DUP               S              1    INZ('A')
     DR                S             20    VARYING
     DI                S             10I 0
      * Each COMP adds H, L or E to R: LEHELE
      * 5 is smaller than 10: L
     C     N1            COMP      N2                                 202122
     C                   EXSR      SHOW
      * 5 and 5.00 are equal: E
     C     N1            COMP      D1                                 202122
     C                   EXSR      SHOW
      * 10 is greater than 5: H
     C     N2            COMP      N1                                 202122
     C                   EXSR      SHOW
      * 'AB' padded with blanks is 'AB   ': E
     C     S1            COMP      S2                                 202122
     C                   EXSR      SHOW
      * EBCDIC: 'a' comes before 'A': L
     C     LO            COMP      UP                                 202122
     C                   EXSR      SHOW
      * The same characters: E
     C     S1            COMP      'AB   '                            202122
     C                   EXSR      SHOW
     C     R             DSPLY
      * Indicator 50 is off: the DSPLY of the loop does not run; then
      * it is on and the last DSPLY runs once: only ON
     C                   FOR       I = 1 TO 3
     C   50'OFF'         DSPLY
     C                   ENDFOR
     C                   SETON                                        50
     C   50'ON'          DSPLY
     C                   SETON                                        LR
      * Adds to R the indicator COMP set: H, L or E
     C     SHOW          BEGSR
     C   20              EVAL      R = R + 'H'
     C   21              EVAL      R = R + 'L'
     C   22              EVAL      R = R + 'E'
     C                   ENDSR
