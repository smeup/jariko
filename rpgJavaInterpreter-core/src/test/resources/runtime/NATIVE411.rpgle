      * NATIVE411: MOVE and MOVEL of dates and timestamps. Run by
      * NativeRuntimeTest.movesOfDates, which expects the same output
      * on both runtimes and no statement left to the old one.
      * A date moved into a string gives its characters in the format
      * of factor 1 (*ISO 2024-12-31, *JUL 24/366) or else of the date;
      * into a number only its digits. A number or a string moved into
      * a date (MOVE only) is read as the digits of a date in the
      * format of factor 1 or of the target date. A date moved into a
      * timestamp replaces its date and keeps its time; a timestamp
      * moved into a date gives its date.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; D in the type column = date, DATFMT its format, Z =
      * timestamp; P = packed number; INZ = initial value; DS = data
      * structure, its fields below); C = code. Factor 1 (the column
      * before the operation) of MOVE/MOVEL is the format of the date.
      * MOVE/MOVEL = copy to the right / to the left, (P) = pad the
      * rest; a length in the result column (DEF 12) defines the target
      * there; EVAL = assignment; EXSR/BEGSR = call and start of a
      * subroutine; %CHAR = number as text; DSPLY = the output the test
      * asserts on; SETON LR = end of program.
     DD1               S               D   INZ(D'2024-12-31')
     DDJ               S               D   DATFMT(*JUL) INZ(D'2024-02-29')
     DD2               S               D   INZ(D'2025-12-29')
     DTS               S               Z   INZ(Z'2024-03-05-10.30.00.000000')
     DC10              S             10    INZ('abcdefghij')
     DC12              S             12    INZ('abcdefghijkl')
     DC6               S              6    INZ('uvwxyz')
     DN8               S              8  0 INZ(-11111111)
     DN6               S              6  0
     DP9               S              9P 2 INZ(1234567.89)
     DN5               S              5  0
     DDS               DS
     D DSF                           12    INZ('............')
     DR                S             80    VARYING
      * A date into strings: shorter, longer, (P), factor 1
     C                   MOVE      D1            C10
     C                   MOVEL     D1            C12
     C                   MOVE(P)   DJ            C12
     C     *JUL          MOVEL     D1            C6
     C                   EVAL      R = C10 + '|' + C12 + '|' + C6
     C     R             DSPLY
     C     *ISO          MOVEL(P)  DJ            C12
     C                   MOVE      D1            DSF
     C     *ISO          MOVEL     D1            DEF              12
     C                   EVAL      R = C12 + '|' + DSF + '|' + DEF
     C     R             DSPLY
      * A date into numbers: its digits only, the sign of the target
      * kept by MOVEL when the digits do not cover it
     C                   MOVE      D1            N8
     C                   MOVEL     DJ            N6
     C                   MOVE      DJ            P9
     C                   EVAL      R = %CHAR(N8) + ' ' + %CHAR(N6) + ' ' +
     C                                 %CHAR(P9)
     C     R             DSPLY
     C                   EVAL      N8 = -11111111
     C                   MOVEL     DJ            N8
     C     *ISO          MOVEL     DJ            P9
     C                   EVAL      R = %CHAR(N8) + ' ' + %CHAR(P9)
     C     R             DSPLY
      * Numbers and strings into dates, dates and timestamps
     C                   EVAL      R = ''
     C                   EVAL      N8 = 20230615
     C     *ISO          MOVE      N8            D2
     C                   EXSR      SHOWD2
     C                   EVAL      N5 = 5001
     C     *JUL          MOVE      N5            D2
     C                   EXSR      SHOWD2
     C     *JUL          MOVE      '24/060'      D2
     C                   EXSR      SHOWD2
     C                   MOVE      '1999-01-31'  D2
     C                   EXSR      SHOWD2
     C                   MOVE      24100         DJ
     C                   MOVE      DJ            D2
     C                   EXSR      SHOWD2
     C                   MOVEL     D1            DJ
     C     *JUL          MOVE      DJ            C10
     C                   MOVE      TS            D2
     C                   EVAL      R = C10 + '|'
     C                   EXSR      SHOWD2
     C                   MOVE      D1            TS
     C                   MOVEL     TS            DJ
     C     *JUL          MOVE      DJ            C10
     C                   EVAL      R = C10 + '|'
     C                   MOVEL     DJ            TS
     C                   MOVE      TS            D2
     C                   EXSR      SHOWD2
     C                   SETON                                        LR
      * Shows D2 as *ISO characters after what R holds
     C     SHOWD2        BEGSR
     C     *ISO          MOVE      D2            C10
     C                   EVAL      R = R + C10
     C     R             DSPLY
     C                   EVAL      R = ''
     C                   ENDSR
