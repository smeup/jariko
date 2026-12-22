      * Checks binary fields with decimal positions (jariko issue 988). Run by Ibmi988Test.
      * D lines declare variables: "9B 2" is a binary number of 9 digits, 2 of them
      * decimals, held in 4 bytes (1 to 4 digits are held in 2 bytes). INZ is the
      * initial value, DS a data structure (fields sharing one area of memory), DIM an
      * array. EVAL assigns, DSPLY prints R, %CHAR turns a number into text.
     DB9               S              9B 2 INZ(-12.34)
     DB4               S              4B 1 INZ(12.5)
     DB99              S              9B 9 INZ(-0.000000005)
     DB44              S              4B 4 INZ(0.1234)
     DBL               S                   LIKE(B9)
     DBA               S              9B 2 DIM(3)
     DDS1              DS                  INZ
     D SB9                            9B 2
     D SB4                            4B 1
     D SB42                           4B 2
     D SI                             9B 2 INZ(-1.5)
     D SB0                            9B 0
     DDS2              DS                  INZ
     D PB4                     1      2B 1
     D PB9                     3      6B 2
     D PCH                     1      6
     DZ                S             11S 2
     DCH               S             10
     DR                S             80    VARYING
      * A: initial values, LIKE (same type as another field) and arrays
     C                   EVAL      R = 'A01 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      R = 'A02 ' + %CHAR(B4)
     C     R             DSPLY
     C                   EVAL      R = 'A03 ' + %CHAR(B99)
     C     R             DSPLY
     C                   EVAL      R = 'A04 ' + %CHAR(B44)
     C     R             DSPLY
     C                   EVAL      R = 'A05 ' + %CHAR(BL)
     C     R             DSPLY
     C                   EVAL      BL = -3.21
     C                   EVAL      R = 'A06 ' + %CHAR(BL)
     C     R             DSPLY
     C                   EVAL      R = 'A07 ' + %CHAR(BA(2))
     C     R             DSPLY
     C                   EVAL      BA(2) = -45.67
     C                   EVAL      R = 'A08 ' + %CHAR(BA(2))
     C     R             DSPLY
      * B: EVAL (extra decimals are cut, EVAL(H) rounds), comparisons, editing
      * and built-in functions on the value
     C                   EVAL      B9 = 7.25
     C                   EVAL      R = 'B01 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      B9 = B9 + 1.5
     C                   EVAL      R = 'B02 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      B9 = B9 * -3
     C                   EVAL      R = 'B03 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      B9 = 1.239
     C                   EVAL      R = 'B04 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      B9 = -1.239
     C                   EVAL      R = 'B05 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL(H)   B9 = 1.235
     C                   EVAL      R = 'B06 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      B9 = 10 / 3
     C                   EVAL      R = 'B07 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      B9 = 0.5
     C                   EVAL      R = 'B08 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      B9 = -0.05
     C                   EVAL      R = 'B09 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      B4 = -999.9
     C                   EVAL      R = 'B10 ' + %CHAR(B4)
     C     R             DSPLY
     C                   EVAL      B9 = 9999999.99
     C                   EVAL      R = 'B11 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      B44 = -0.9999
     C                   EVAL      R = 'B12 ' + %CHAR(B44)
     C     R             DSPLY
     C                   EVAL      B99 = 0.999999999
     C                   EVAL      R = 'B13 ' + %CHAR(B99)
     C     R             DSPLY
     C                   EVAL      B4 = 12.5
     C                   EVAL      B9 = B4
     C                   EVAL      R = 'B14 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      Z = B9 * B4
     C                   EVAL      R = 'B15 ' + %CHAR(Z)
     C     R             DSPLY
     C                   EVAL      R = 'B16 N'
     C                   IF        B4 = 12.5
     C                   EVAL      R = 'B16 Y'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'B17 N'
     C                   IF        B4 > 12
     C                   EVAL      R = 'B17 Y'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      B9 = -12.34
     C                   EVAL      R = 'B18 ' + %EDITC(B9 : 'J')
     C     R             DSPLY
     C                   EVAL      R = 'B19 ' + %EDITC(B4 : '1')
     C     R             DSPLY
     C                   EVAL      R = 'B20 ' + %CHAR(%INT(B9))
     C     R             DSPLY
     C                   EVAL      R = 'B21 ' + %CHAR(%DEC(B9 : 9 : 2))
     C     R             DSPLY
     C                   EVAL      R = 'B23 ' + %CHAR(%LEN(B9))
     C     R             DSPLY
     C                   EVAL      R = 'B24 ' + %CHAR(%SIZE(B9))
     C     R             DSPLY
     C                   EVAL      R = 'B25 ' + %CHAR(%SIZE(B4))
     C     R             DSPLY
     C                   EVAL      R = 'B26 ' + %CHAR(%ABS(B9))
     C     R             DSPLY
      * C: fixed-format operations: the result field is on the right
     C                   Z-ADD     3.45          B9
     C                   EVAL      R = 'C01 ' + %CHAR(B9)
     C     R             DSPLY
     C                   ADD       1.1           B9
     C                   EVAL      R = 'C02 ' + %CHAR(B9)
     C     R             DSPLY
     C                   SUB       10            B9
     C                   EVAL      R = 'C03 ' + %CHAR(B9)
     C     R             DSPLY
     C                   MULT      2.5           B9
     C                   EVAL      R = 'C04 ' + %CHAR(B9)
     C     R             DSPLY
     C                   DIV(H)    3             B9
     C                   EVAL      R = 'C05 ' + %CHAR(B9)
     C     R             DSPLY
     C                   Z-SUB     B9            B4
     C                   EVAL      R = 'C06 ' + %CHAR(B4)
     C     R             DSPLY
     C                   EVAL      CH = *BLANKS
     C                   MOVE      B9            CH
     C                   EVAL      R = 'C07 ' + CH
     C     R             DSPLY
     C                   MOVE      '123456'      B9
     C                   EVAL      R = 'C08 ' + %CHAR(B9)
     C     R             DSPLY
     C                   MOVEL     '987'         B9
     C                   EVAL      R = 'C09 ' + %CHAR(B9)
     C     R             DSPLY
      * D: *HIVAL / *LOVAL are the largest and smallest value of the field
     C                   EVAL      B9 = *HIVAL
     C                   EVAL      R = 'D01 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      B9 = *LOVAL
     C                   EVAL      R = 'D02 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      B4 = *HIVAL
     C                   EVAL      R = 'D03 ' + %CHAR(B4)
     C     R             DSPLY
     C                   EVAL      B9 = *ZERO
     C                   EVAL      R = 'D04 ' + %CHAR(B9)
     C     R             DSPLY
     C                   EVAL      B9 = 1.5
     C                   CLEAR                   B9
     C                   EVAL      R = 'D05 ' + %CHAR(B9)
     C     R             DSPLY
      * E: a result too big for the field raises status 103, caught by MONITOR;
      * Z-ADD just drops the high digits
     C                   EVAL      R = 'E01 ok'
     C                   MONITOR
     C                   EVAL      B4 = 999.9 + 0.1
     C                   ON-ERROR  00103
     C                   EVAL      R = 'E01 err103'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'E02 ' + %CHAR(B4)
     C     R             DSPLY
     C                   EVAL      R = 'E03 ok'
     C                   MONITOR
     C                   EVAL      B9 = 9999999.99 + 0.01
     C                   ON-ERROR  00103
     C                   EVAL      R = 'E03 err103'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1234.5        B4
     C                   EVAL      R = 'E04 ' + %CHAR(B4)
     C     R             DSPLY
      * F: binary subfields of a data structure, with their size in bytes
     C                   EVAL      R = 'F01 ' + %CHAR(SB9)
     C     R             DSPLY
     C                   EVAL      R = 'F02 ' + %CHAR(SI)
     C     R             DSPLY
     C                   EVAL      SB9 = 3.45
     C                   EVAL      R = 'F03 ' + %CHAR(SB9)
     C     R             DSPLY
     C                   EVAL      SB4 = -12.5
     C                   EVAL      R = 'F04 ' + %CHAR(SB4)
     C     R             DSPLY
     C                   EVAL      SB42 = -99.99
     C                   EVAL      R = 'F05 ' + %CHAR(SB42)
     C     R             DSPLY
     C                   EVAL      SB0 = -123456789
     C                   EVAL      R = 'F06 ' + %CHAR(SB0)
     C     R             DSPLY
     C                   EVAL      R = 'F07 ' + %CHAR(%SIZE(SB9))
     C     R             DSPLY
     C                   EVAL      R = 'F08 ' + %CHAR(%SIZE(SB4))
     C     R             DSPLY
     C                   EVAL      R = 'F09 ' + %CHAR(%SIZE(SB42))
     C     R             DSPLY
     C                   EVAL      R = 'F10 ' + %CHAR(%SIZE(DS1))
     C     R             DSPLY
     C                   EVAL      R = 'F11 ' + %CHAR(SB9)
     C     R             DSPLY
      * G: subfields declared by their first and last byte (from 1 to 2, 3 to 6)
     C                   EVAL      PB4 = 12.5
     C                   EVAL      PB9 = -12.34
     C                   EVAL      R = 'G01 ' + %CHAR(PB4)
     C     R             DSPLY
     C                   EVAL      R = 'G02 ' + %CHAR(PB9)
     C     R             DSPLY
     C                   EVAL      R = 'G03 ' + %CHAR(%SIZE(DS2))
     C     R             DSPLY
     C                   SETON                                        LR
