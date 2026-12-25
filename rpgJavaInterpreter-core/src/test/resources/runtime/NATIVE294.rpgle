      * NATIVE294: numeric fields of data structures read and written
      * by the native runtime straight from the characters of the
      * structure (zoned: one digit a character; packed: two digits a
      * byte). Run by NativeRuntimeTest.numericFieldsInStorage, which
      * expects the same output on both runtimes and checks that no
      * statement of the main program runs on the old runtime.
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 7 2 = a zoned number of 7 digits, 2 of them decimal;
      * 7P 2 = the same number packed; DS = data structure, the lines
      * under it its fields, which share its storage; OVERLAY(F:n) = a
      * field over field F from its position n; QUALIFIED = its fields
      * are named DS.FIELD; LIKEDS(QD) = a second structure with the
      * fields of QD and its own storage; OCCURS(3) = 3 copies of the
      * structure, OCCUR selects the one the fields refer to), C =
      * code. EVAL = assignment; + of strings joins them; %CHAR =
      * number as text (a negative ends with '-'); DO = counted loop;
      * DSPLY = displayed output (what the test checks); SETON LR =
      * end of program.
      *
      * Zoned and packed fields, with and without decimals, and the
      * largest ones read in place (18 zoned and 17 packed digits)
     DNUM              DS
     D  ZD                            7  2
     D  ZI                            5  0
     D  PD                            7P 2
     D  PI                            6P 0
     D  ZM                           18  0
     D  PM                           17P 4
     D  ZB                           20  2
      * Numbers with a string over them (OVERLAY), to write their
      * characters or bytes directly
     DRAW              DS
     D  RZ                            5  0
     D  RS                            5    OVERLAY(RZ)
     D  RP                            5P 0
     D  RPS                           3    OVERLAY(RP)
     D  RPD                           5P 2
     D  RPD12                         2    OVERLAY(RPD)
     D  RPD3                          1P 0 OVERLAY(RPD:3)
      * A date (8 digits) and its parts over it
     DDAT              DS
     D  YMD                           8  0
     D  YY                            4  0 OVERLAY(YMD)
     D  MM                            2  0 OVERLAY(YMD:5)
     D  DD                            2  0 OVERLAY(YMD:7)
     DOCC              DS                  OCCURS(3)
     D  OZ                            5  1
     D  OP                            5P 1
     DQD               DS                  QUALIFIED
     D  N                             7  2
     D  P                             9P 3
     D  I                             4  0
     DQL               DS                  LIKEDS(QD)
     DR                S             80    VARYING
     DK                S              5  0
     DS                S             15  2
      * Zoned and packed, positive, negative and zero, then sums and
      * products of the fields.
      * Expected: 12345.67 -42 -.01 123456 0
      * Expected: 12303.66 -5184.91 999999
     C                   EVAL      ZD = 12345.67
     C                   EVAL      ZI = -42
     C                   EVAL      PD = -0.01
     C                   EVAL      PI = 123456
     C                   EVAL      K = 0
     C                   EVAL      R = %CHAR(ZD) + ' ' + %CHAR(ZI) + ' '
     C                             + %CHAR(PD) + ' ' + %CHAR(PI) + ' '
     C                             + %CHAR(K)
     C     R             DSPLY
     C                   EVAL      ZD = ZD + ZI + PD
     C                   EVAL      PD = ZI * 123.45 + PD
     C                   EVAL      PI = 999999
     C                   EVAL      S = ZD
     C                   EVAL      R = %CHAR(S) + ' ' + %CHAR(PD) + ' '
     C                             + %CHAR(PI)
     C     R             DSPLY
      * Zero and minus zero, the largest values of each field, and
      * the 20-digit field (beyond the in-place reading)
      * Expected: 0 .00 999999999999999999 -9999999999999.9999
      * Expected: 999999999999999999.91 -99999.99 -999999
     C                   EVAL      ZI = 0
     C                   EVAL      PD = -0
     C                   EVAL      ZM = 999999999999999999
     C                   EVAL      PM = -9999999999999.9999
     C                   EVAL      ZB = ZM + 0.91
     C                   EVAL      R = %CHAR(ZI) + ' ' + %CHAR(PD) + ' '
     C                             + %CHAR(ZM) + ' ' + %CHAR(PM)
     C     R             DSPLY
     C                   EVAL      ZD = -99999.99
     C                   EVAL      PI = -999999
     C                   EVAL      R = %CHAR(ZB) + ' ' + %CHAR(ZD) + ' '
     C                             + %CHAR(PI)
     C     R             DSPLY
      * Fields whose characters are written as a string: '00123' is
      * 123; blanks are not plain digits, so the old runtime reads
      * them: zero; '0012R' is -129 (R = 9 with the minus sign). The packed
      * field RP over 3 characters: x'00123F' is 123 (written through
      * RP), then blanks read as 0
      * Expected: 123 0 -129 133 123 0
     C                   EVAL      RS = '00123'
     C                   EVAL      K = RZ
     C                   EVAL      R = %CHAR(K)
     C                   EVAL      RS = *BLANKS
     C                   EVAL      K = RZ
     C                   EVAL      R = R + ' ' + %CHAR(K)
     C                   EVAL      RS = '0012R'
     C                   EVAL      R = R + ' ' + %CHAR(RZ)
     C                   EVAL      K = 10
     C                   EVAL      RZ = RZ * -1 + 4
     C                   EVAL      R = R + ' ' + %CHAR(RZ)
     C                   EVAL      RP = 123
     C                   EVAL      R = R + ' ' + %CHAR(RP)
     C                   EVAL      RPS = *BLANKS
     C                   EVAL      R = R + ' ' + %CHAR(RP)
     C     R             DSPLY
      * '01J34' is not plain (a negative digit not at the end), so
      * the old runtime reads it: -1134 (it takes the J as a minus 1).
      * 'ABC' in the packed field (x'414243': its last half byte, 3,
      * is no sign) is not plain either: the old runtime reads 41424.
      * RPD (5 digits, 2 decimal) gets '12' in its first 2 bytes and
      * 1 packed in its last (x'1F', a character Java takes as a
      * blank): the old runtime does not read x'31321F' as packed
      * digits, it drops x'1F' and reads the characters '12' as the
      * digits of the number: .12
      * Expected: -1134 41424 .12
     C                   EVAL      RS = '01J34'
     C                   EVAL      R = %CHAR(RZ)
     C                   EVAL      RPS = 'ABC'
     C                   EVAL      R = R + ' ' + %CHAR(RP)
     C                   EVAL      RPD12 = '12'
     C                   EVAL      RPD3 = 1
     C                   EVAL      R = R + ' ' + %CHAR(RPD)
     C     R             DSPLY
      * Overlays: the date written whole, then its parts; a part
      * written, then the date
      * Expected: 2026 12 21 20271221 20270131
     C                   EVAL      YMD = 20261221
     C                   EVAL      R = %CHAR(YY) + ' ' + %CHAR(MM) + ' '
     C                             + %CHAR(DD)
     C                   EVAL      YY = YY + 1
     C                   EVAL      R = R + ' ' + %CHAR(YMD)
     C                   EVAL      MM = 1
     C                   EVAL      DD = DD + 10
     C                   EVAL      R = R + ' ' + %CHAR(YMD)
     C     R             DSPLY
      * OCCUR: each occurrence its own values; occurrence 2 read again
      * after writing the others
      * Expected: 1.5 -1.5 2.5 -5.0 3.5 -10.5 | 2.5 -5.0 7.5
     C     1             DO        3             K
     C     K             OCCUR     OCC
     C                   EVAL      OZ = K + 0.5
     C                   EVAL      OP = OZ * -K
     C                   ENDDO
     C                   EVAL      R = ''
     C     1             DO        3             K
     C     K             OCCUR     OCC
     C                   EVAL      R = R + %CHAR(OZ) + ' ' + %CHAR(OP) + ' '
     C                   ENDDO
     C     2             OCCUR     OCC
     C                   EVAL      R = R + '| ' + %CHAR(OZ) + ' ' + %CHAR(OP)
     C                   EVAL      OZ = OZ - OP
     C                   EVAL      R = R + ' ' + %CHAR(OZ)
     C     R             DSPLY
      * QUALIFIED and LIKEDS: QD and QL have their own storage; sums
      * and products of their fields, negatives and zero
      * Expected: 10.25 -3.500 7 .00 -.125 -3 6.75 3.375
     C                   EVAL      QD.N = 10.25
     C                   EVAL      QD.P = -3.5
     C                   EVAL      QD.I = 7
     C                   EVAL      QL.N = 0
     C                   EVAL      QL.P = -0.125
     C                   EVAL      QL.I = QD.I - 10
     C                   EVAL      R = %CHAR(QD.N) + ' ' + %CHAR(QD.P) + ' '
     C                             + %CHAR(QD.I) + ' ' + %CHAR(QL.N) + ' '
     C                             + %CHAR(QL.P) + ' ' + %CHAR(QL.I)
     C                   EVAL      QL.N = QD.N + QD.P
     C                   EVAL      QL.P = QD.P * QL.P * -QL.I + 2.0625
     C                   EVAL      R = R + ' ' + %CHAR(QL.N) + ' '
     C                             + %CHAR(QL.P)
     C     R             DSPLY
      * In a loop: sums into the fields, as DSPERF03 does (5.0005 is
      * cut to the 2 decimals of QL.N at each sum)
      * Expected: 1000 5000.00 -1001
     C                   EVAL      QD.I = 0
     C                   EVAL      QL.N = 0
     C                   EVAL      QL.I = -1
     C     1             DO        1000          K
     C                   EVAL      QD.I = QD.I + 1
     C                   EVAL      QL.N += 5.0005
     C                   EVAL      QL.I -= 1
     C                   ENDDO
     C                   EVAL      R = %CHAR(QD.I) + ' ' + %CHAR(QL.N) + ' '
     C                             + %CHAR(QL.I)
     C     R             DSPLY
     C                   SETON                                        LR
