      * Fields of a data structure read in expressions, natively. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same (expected values in the comments). RPG notes:
      * fixed format, D = declarations; DS = data structure, whose fields
      * share its bytes: FROM and TO are their positions (ALL covers all
      * the others); S = zoned decimal, P = packed, I = binary integer, no
      * letter = characters; INZ = initial value. C = code. EVAL =
      * assignment, %CHAR = number as text, %TRIM = without blanks, + of
      * strings joins them, IF = condition, FOR = loop, DSPLY = displayed
      * output (what the test checks), SETON LR = end of program.
     DDS1              DS
     D ZI                      1      5S 0 INZ(42)
     D ZD                      6     12S 2 INZ(-3.25)
     D PK                     13     16P 2 INZ(10.5)
     D BI                     17     20I 0 INZ(-7)
     D ST                     21     26    INZ('AB')
     D ALL                     1     26
     DN                S              9  2
     DK                S              3  0
     DR                S             60    VARYING
     C                   FOR       K = 1 TO 2
      * Numbers: 42 * 2 + -3.25 + 10.5 - -7 = 98.25
     C                   EVAL      N = ZI * 2 + ZD + PK - BI
     C                   EVAL      R = %CHAR(N)
     C     R             DSPLY
      * Strings: [AB    ] [AB-AB]
     C                   EVAL      R = '[' + ST + ']'
     C     R             DSPLY
     C                   EVAL      R = '[' + %TRIM(ST) + '-' + %TRIM(ST) + ']'
     C     R             DSPLY
      * Conditions on fields: GT
     C                   EVAL      R = 'LE'
     C                   IF        ZI > PK AND ST = 'AB'
     C                   EVAL      R = 'GT'
     C                   ENDIF
     C     R             DSPLY
      * A field changed through the overlay: ZI becomes 00123, read 123
      * then 124 (the overlay writes the 5 characters of ZI)
     C                   EVAL      %SUBST(ALL:1:5) = '00123'
     C                   EVAL      N = ZI + 1
     C                   EVAL      R = %CHAR(ZI) + '-' + %CHAR(N)
     C     R             DSPLY
      * Back to the initial values for the next pass
     C                   EVAL      ZI = 42
     C                   ENDFOR
     C                   SETON                                        LR
