      * jariko #1115: zoned numbers with a negative sign and last digit 0
     D DS1             DS
     D  Z30                           3S 0
     D  C3                            3    OVERLAY(Z30)
     D DS1B            DS
     D  Z30B                          3S 0
     D  C3B                           3    OVERLAY(Z30B)
     D DS2             DS
     D  Z52                           5S 2
     D  C5                            5    OVERLAY(Z52)
     D DS3             DS
     D  Z10                           1S 0
     D  C1                            1    OVERLAY(Z10)
     D DS4             DS
     D  Z20                          20S 0
     D  C20                          20    OVERLAY(Z20)
     D DSA             DS
     D  CAR                          12
     D  ARZ                           3S 0 DIM(4) OVERLAY(CAR)
     D DSO             DS                  OCCURS(3)
     D  OZ                            3S 0
     D  OC                            3    OVERLAY(OZ)
     D DSM             DS
     D  MP                            5P 2
     D  MZ                            5S 2
     D  MC                            5    OVERLAY(MZ)
     D  MX                            2
     D DS7             DS
     D  Q1                            3S 0
     D  Q2                            4S 1
     D  Q3                            2
     D DS8             DS
     D  W1                            3S 0
     D  W2                            4S 1
     D  W3                            2
     D DS8C            DS
     D  R1                            3S 0
     D  R2                            4S 1
     D  R3                            2
     D S30             S              3S 0
     D S52             S              5S 2
     D P20             S              2P 0
     D P30             S              3P 0
     D P50             S              5P 0
     D P52             S              5P 2
     D P73             S              7P 3
     D I5              S              5I 0
     D CH2             S              2
     D CH3             S              3
     D CH5             S              5
     D CH9             S              9
     D CHA             S              3    DIM(2)
     D CHNA            S              3S 0 DIM(2)
     D NEG0            S              1
     D MSG             S             52
      * NEG0 is the last digit of -10 as edit code X gives it (x-D0);
      * it is shown as * in the messages, so the CCSID does not matter
     C                   EVAL      P20 = -10
     C                   EVAL      CH2 = %EDITC(P20:'X')
     C                   EVAL      NEG0 = %SUBST(CH2:2:1)
     C                   MONITOR
     C                   EVAL      Z30 = -120
     C                   EVAL      MSG = 'A01 EVAL -120 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A01 EVAL -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -100
     C                   EVAL      MSG = 'A02 EVAL -100 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A02 EVAL -100 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -10
     C                   EVAL      MSG = 'A03 EVAL -10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A03 EVAL -10 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      MSG = 'A04 EVAL -123 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A04 EVAL -123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 120
     C                   EVAL      MSG = 'A05 EVAL 120 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A05 EVAL 120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -5
     C                   EVAL      Z30 = Z30 + 5
     C                   EVAL      MSG = 'A06 -5 + 5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A06 -5 + 5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -5
     C                   ADD       5             Z30
     C                   EVAL      MSG = 'A07 ADD 5 to -5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A07 ADD 5 to -5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -5
     C                   ADD       -5            Z30
     C                   EVAL      MSG = 'A08 ADD -5 to -5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A08 ADD -5 to -5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -100
     C                   SUB       20            Z30
     C                   EVAL      MSG = 'A09 SUB 20 from -100 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A09 SUB 20 from -100 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   Z-SUB     120           Z30
     C                   EVAL      MSG = 'A10 Z-SUB 120 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A10 Z-SUB 120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   Z-SUB     0             Z30
     C                   EVAL      MSG = 'A11 Z-SUB 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A11 Z-SUB 0 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = -120
     C                   Z-ADD     P30           Z30
     C                   EVAL      MSG = 'A12 Z-ADD P30 -120 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A12 Z-ADD P30 -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = 0
     C                   EVAL      Z30 = -5 * P30
     C                   EVAL      MSG = 'A13 -5 * 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A13 -5 * 0 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -5
     C                   MULT      0             Z30
     C                   EVAL      MSG = 'A14 MULT 0 on -5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A14 MULT 0 on -5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -1
     C                   MOVE      0             Z30
     C                   EVAL      MSG = 'A15 MOVE num 0 on -1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A15 MOVE num 0 on -1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = -120
     C                   MOVE      P30           Z30
     C                   EVAL      MSG = 'A16 MOVE P30 -120 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A16 MOVE P30 -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 500
     C                   MOVE      P20           Z30
     C                   EVAL      MSG = 'A17 MOVE P20 -10 on 500 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A17 MOVE P20 -10 on 500 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -550
     C                   MOVEL     P20           Z30
     C                   EVAL      MSG = 'A18 MOVEL P20 -10 on -550 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A18 MOVEL P20 -10 on -550 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -1000
     C                   MOVE      P50           Z30
     C                   EVAL      CH2 = 'GE'
     C                   IF        Z30 < 0
     C                   EVAL      CH2 = 'LT'
     C                   ENDIF
     C                   EVAL      MSG = 'A20 MOVE P50 -1000 then lt 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + CH2 +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A20 MOVE P50 -1000 then lt 0 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -1000
     C                   Z-ADD     P50           Z30
     C                   EVAL      MSG = 'A21 Z-ADD P50 -1000 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A21 Z-ADD P50 -1000 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = 0
     C                   EVAL      MSG = 'A22 1S EVAL 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C1) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z10) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A22 1S EVAL 0 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z20 = -120
     C                   EVAL      MSG = 'A24 20S -120 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C20) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z20) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A24 20S -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -1.00
     C                   EVAL      MSG = 'A25 5S2 EVAL -1.00 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C5) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z52) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A25 5S2 EVAL -1.00 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -1.50
     C                   EVAL      MSG = 'A26 5S2 EVAL -1.50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C5) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z52) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A26 5S2 EVAL -1.50 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -0.10
     C                   EVAL      MSG = 'A27 5S2 EVAL -0.10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C5) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z52) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A27 5S2 EVAL -0.10 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -0.01
     C                   EVAL      MSG = 'A28 5S2 EVAL -0.01 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C5) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z52) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A28 5S2 EVAL -0.01 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.40
     C                   EVAL      MSG = 'A29 5S2 EVAL -123.40 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C5) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z52) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A29 5S2 EVAL -123.40 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P73 = -0.001
     C                   EVAL      Z52 = P73
     C                   EVAL      MSG = 'A30 5S2 EVAL -0.001 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C5) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z52) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A30 5S2 EVAL -0.001 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P73 = -1.209
     C                   EVAL      Z52 = P73
     C                   EVAL      MSG = 'A31 5S2 EVAL -1.209 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C5) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z52) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A31 5S2 EVAL -1.209 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P73 = -0.001
     C                   Z-ADD     P73           Z52
     C                   EVAL      MSG = 'A32 5S2 Z-ADD -0.001 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C5) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z52) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A32 5S2 Z-ADD -0.001 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P73 = -1.296
     C                   EVAL(H)   Z52 = P73
     C                   EVAL      MSG = 'A33 5S2 EVAL(H) -1.296 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C5) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z52) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'A33 5S2 EVAL(H) -1.296 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12A'
     C                   EVAL      MSG = 'B01 read 12A ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B01 read 12A ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12B'
     C                   EVAL      MSG = 'B02 read 12B ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B02 read 12B ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12C'
     C                   EVAL      MSG = 'B03 read 12C ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B03 read 12C ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12D'
     C                   EVAL      MSG = 'B04 read 12D ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B04 read 12D ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12E'
     C                   EVAL      MSG = 'B05 read 12E ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B05 read 12E ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12F'
     C                   EVAL      MSG = 'B06 read 12F ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B06 read 12F ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12G'
     C                   EVAL      MSG = 'B07 read 12G ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B07 read 12G ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12H'
     C                   EVAL      MSG = 'B08 read 12H ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B08 read 12H ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12I'
     C                   EVAL      MSG = 'B09 read 12I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B09 read 12I ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12J'
     C                   EVAL      MSG = 'B10 read 12J ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B10 read 12J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12R'
     C                   EVAL      MSG = 'B11 read 12R ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B11 read 12R ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '00I'
     C                   EVAL      MSG = 'B12 read 00I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B12 read 00I ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '00A'
     C                   EVAL      MSG = 'B13 read 00A ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B13 read 00A ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12' + NEG0
     C                   EVAL      MSG = 'B14 read 12* ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B14 read 12* ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '00' + NEG0
     C                   EVAL      MSG = 'B15 read 00* ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B15 read 00* ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '00' + NEG0
     C                   EVAL      CH2 = 'NO'
     C                   IF        Z30 = 0
     C                   EVAL      CH2 = 'EQ'
     C                   ENDIF
     C                   EVAL      MSG = 'B16 read 00* = 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + CH2 +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B16 read 00* = 0 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C5 = '0012I'
     C                   EVAL      MSG = 'B17 read 0012I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z52) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B17 read 0012I ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C5 = '0012' + NEG0
     C                   EVAL      MSG = 'B18 read 0012* ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z52) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B18 read 0012* ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C5 = '0012A'
     C                   EVAL      MSG = 'B19 read 0012A ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z52) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B19 read 0012A ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C1 = NEG0
     C                   EVAL      MSG = 'B20 1S read * ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z10) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B20 1S read * ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C1 = 'I'
     C                   EVAL      MSG = 'B21 1S read I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z10) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B21 1S read I ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C1 = 'C'
     C                   EVAL      MSG = 'B22 1S read C ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z10) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B22 1S read C ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C20 = '0000000000000000012I'
     C                   EVAL      MSG = 'B23 20S read 12I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z20) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B23 20S read 12I ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C20 = '0000000000000000012' + NEG0
     C                   EVAL      MSG = 'B24 20S read 12* ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z20) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B24 20S read 12* ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12I'
     C                   EVAL      Z30 = Z30 + 1
     C                   EVAL      MSG = 'B25 12I plus 1 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B25 12I plus 1 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12I'
     C                   EVAL      Z30B = Z30
     C                   EVAL      MSG = 'B26 12I to other zoned ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3B) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30B) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B26 12I to other zoned ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12A'
     C                   EVAL      Z30B = Z30
     C                   EVAL      MSG = 'B27 12A to other zoned ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3B) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30B) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B27 12A to other zoned ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12A'
     C                   Z-ADD     Z30           Z30B
     C                   EVAL      MSG = 'B28 12A Z-ADD other ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3B) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30B) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B28 12A Z-ADD other ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12' + NEG0
     C                   EVAL      Z30B = Z30
     C                   EVAL      MSG = 'B29 12* to other zoned ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3B) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30B) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B29 12* to other zoned ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '00' + NEG0
     C                   EVAL      Z30B = Z30
     C                   EVAL      MSG = 'B30 00* to other zoned ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3B) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30B) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B30 00* to other zoned ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      C3 = '12I'
     C                   EVAL      P30 = Z30
     C                   EVAL      MSG = 'B31 12I to P30 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B31 12I to P30 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      ARZ(1) = -120
     C                   EVAL      ARZ(2) = -130
     C                   EVAL      ARZ(3) = 0
     C                   EVAL      ARZ(4) = -5
     C                   EVAL      MSG = 'C01 ARZ -120 -130 0 -5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CAR) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'C01 ARZ -120 -130 0 -5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'C02 read back ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(ARZ(1)) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(ARZ(2)) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(ARZ(3)) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(ARZ(4)) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'C02 read back ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   XFOOT     ARZ           P50
     C                   EVAL      MSG = 'C03 XFOOT ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'C03 XFOOT ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = %LOOKUP(-130:ARZ)
     C                   EVAL      MSG = 'C04 LOOKUP -130 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(P50) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'C04 LOOKUP -130 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      ARZ = -10
     C                   EVAL      MSG = 'C06 ARZ = -10 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CAR) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'C06 ARZ = -10 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      CAR = '12I12A12J12B'
     C                   EVAL      MSG = 'C07 read 12I12A12J12B ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(ARZ(1)) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(ARZ(2)) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(ARZ(3)) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(ARZ(4)) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'C07 read 12I12A12J12B ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      CAR = '12' + NEG0 + '00' + NEG0 + '129010'
     C                   EVAL      MSG = 'C08 read 12* 00* 129 010 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(ARZ(1)) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(ARZ(2)) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(ARZ(3)) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(ARZ(4)) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'C08 read 12* 00* 129 010 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = 2
     C                   EVAL      ARZ(P30) = -990
     C                   EVAL      MSG = 'C09 index variable ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CAR) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(ARZ(P30)) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'C09 index variable ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C     1             OCCUR     DSO
     C                   EVAL      OZ = -120
     C     2             OCCUR     DSO
     C                   EVAL      OZ = 0
     C     3             OCCUR     DSO
     C                   EVAL      OZ = -30
     C     1             OCCUR     DSO
     C                   EVAL      MSG = 'D01 occurrence 1 -120 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':OC) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(OZ) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'D01 occurrence 1 -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C     2             OCCUR     DSO
     C                   EVAL      MSG = 'D02 occurrence 2 0 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':OC) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(OZ) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'D02 occurrence 2 0 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C     3             OCCUR     DSO
     C                   EVAL      MSG = 'D03 occurrence 3 -30 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':OC) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(OZ) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'D03 occurrence 3 -30 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C     2             OCCUR     DSO
     C                   EVAL      OC = '12' + NEG0
     C                   EVAL      MSG = 'D04 occurrence 2 12* ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(OZ) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'D04 occurrence 2 12* ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C     2             OCCUR     DSO
     C                   EVAL      OC = '12I'
     C                   EVAL      MSG = 'D05 occurrence 2 12I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(OZ) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'D05 occurrence 2 12I ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30B = -120
     C                   EVAL      Z30 = 555
     C                   EVAL      C3 = C3B
     C                   EVAL      MSG = 'E01 EVAL overlay from -120 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'E01 EVAL overlay from -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30B = -120
     C                   EVAL      Z30 = 555
     C                   MOVE      C3B           C3
     C                   EVAL      MSG = 'E02 MOVE overlay from -120 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'E02 MOVE overlay from -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30B = -120
     C                   EVAL      Z30 = 555
     C                   MOVEL     C3B           C3
     C                   EVAL      MSG = 'E03 MOVEL overlay from -120 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'E03 MOVEL overlay from -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30B = 129
     C                   EVAL      Z30 = -550
     C                   EVAL      C3 = C3B
     C                   EVAL      MSG = 'E04 EVAL overlay from +129 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'E04 EVAL overlay from +129 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30B = -120
     C                   EVAL      CH3 = C3B
     C                   EVAL      C3 = CH3
     C                   EVAL      MSG = 'E05 overlay to CH3 and back ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'E05 overlay to CH3 and back ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -120
     C                   EVAL      CH2 = 'NO'
     C                   IF        C3 > '12I'
     C                   EVAL      CH2 = 'GT'
     C                   ENDIF
     C                   EVAL      MSG = 'E06 overlay of -120 gt 12I ['
     C                   EVAL      MSG = %TRIMR(MSG) + CH2 +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'E06 overlay of -120 gt 12I ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -120
     C                   EVAL      CH2 = 'NO'
     C                   IF        C3 < '12J'
     C                   EVAL      CH2 = 'LT'
     C                   ENDIF
     C                   EVAL      MSG = 'E07 overlay of -120 lt 12J ['
     C                   EVAL      MSG = %TRIMR(MSG) + CH2 +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'E07 overlay of -120 lt 12J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Q1 = -120
     C                   EVAL      Q2 = -30.0
     C                   EVAL      Q3 = 'AB'
     C                   EVAL      W1 = 1
     C                   EVAL      W2 = 2
     C                   EVAL      W3 = 'ZZ'
     C                   EVAL      CH9 = DS7
     C                   EVAL      MSG = 'F01 DS7 as characters ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH9) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'F01 DS7 as characters ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Q1 = -120
     C                   EVAL      Q2 = -30.0
     C                   EVAL      Q3 = 'AB'
     C                   EVAL      W1 = 1
     C                   EVAL      W2 = 2
     C                   EVAL      W3 = 'ZZ'
     C                   EVAL      DS8 = DS7
     C                   EVAL      MSG = 'F02 EVAL DS to DS ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(W1) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(W2) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + W3 +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'F02 EVAL DS to DS ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Q1 = -120
     C                   EVAL      Q2 = -30.0
     C                   EVAL      Q3 = 'AB'
     C                   EVAL      W1 = 1
     C                   EVAL      W2 = 2
     C                   EVAL      W3 = 'ZZ'
     C                   MOVE      DS7           DS8
     C                   EVAL      MSG = 'F03 MOVE DS to DS ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(W1) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(W2) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + W3 +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'F03 MOVE DS to DS ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Q1 = -120
     C                   EVAL      Q2 = -30.0
     C                   EVAL      Q3 = 'AB'
     C                   EVAL      W1 = 1
     C                   EVAL      W2 = 2
     C                   EVAL      W3 = 'ZZ'
     C                   MOVEL     DS7           DS8
     C                   EVAL      MSG = 'F04 MOVEL DS to DS ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(W1) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(W2) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + W3 +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'F04 MOVEL DS to DS ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Q1 = -120
     C                   EVAL      Q2 = -30.0
     C                   EVAL      Q3 = 'AB'
     C                   EVAL      W1 = 1
     C                   EVAL      W2 = 2
     C                   EVAL      W3 = 'ZZ'
     C                   EVAL      DS8 = DS7
     C                   EVAL      CH2 = 'NO'
     C                   IF        DS8 = DS7
     C                   EVAL      CH2 = 'EQ'
     C                   ENDIF
     C                   EVAL      MSG = 'F05 DS equal after copy ['
     C                   EVAL      MSG = %TRIMR(MSG) + CH2 +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'F05 DS equal after copy ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DS7 = '12' + NEG0 + '012ICD'
     C                   EVAL      MSG = 'F06 DS from characters ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Q1) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Q2) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + Q3 +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'F06 DS from characters ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Q1 = -120
     C                   EVAL      Q2 = -30.0
     C                   EVAL      Q3 = 'AB'
     C                   EVAL      W1 = 1
     C                   EVAL      W2 = 2
     C                   EVAL      W3 = 'ZZ'
     C                   CLEAR                   DS7
     C                   EVAL      CH9 = DS7
     C                   EVAL      MSG = 'F07 CLEAR after -120 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH9) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'F07 CLEAR after -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -120
     C                   MOVE      Z30           CH3
     C                   EVAL      MSG = 'G01 MOVE Z30 -120 to CH3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH3) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G01 MOVE Z30 -120 to CH3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = -120
     C                   MOVE      P30           CH3
     C                   EVAL      MSG = 'G02 MOVE P30 -120 to CH3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH3) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G02 MOVE P30 -120 to CH3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      S30 = -120
     C                   MOVE      S30           CH3
     C                   EVAL      MSG = 'G03 MOVE S30 -120 to CH3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH3) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G03 MOVE S30 -120 to CH3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = -120
     C                   EVAL      CH5 = 'abcde'
     C                   MOVE      P30           CH5
     C                   EVAL      MSG = 'G04 MOVE P30 -120 to CH5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH5) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G04 MOVE P30 -120 to CH5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P52 = -1.50
     C                   MOVE      P52           CH5
     C                   EVAL      MSG = 'G05 MOVE P52 -1.50 to CH5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH5) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G05 MOVE P52 -1.50 to CH5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -1200
     C                   MOVE      P50           CH3
     C                   EVAL      MSG = 'G06 MOVE P50 -1200 to CH3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH3) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G06 MOVE P50 -1200 to CH3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -120
     C                   MOVE      I5            CH5
     C                   EVAL      MSG = 'G07 MOVE I5 -120 to CH5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH5) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G07 MOVE I5 -120 to CH5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   MOVE      -120          CH3
     C                   EVAL      MSG = 'G08 MOVE literal -120 to CH3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH3) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G08 MOVE literal -120 to CH3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = -120
     C                   MOVE      P30           CHA
     C                   EVAL      MSG = 'G09 MOVE P30 -120 to char array ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CHA(1)) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CHA(2)) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G09 MOVE P30 -120 to char array ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = -120
     C                   EVAL      Z30 = 1
     C                   MOVE      P30           C3
     C                   EVAL      MSG = 'G10 MOVE P30 -120 to overlay C3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G10 MOVE P30 -120 to overlay C3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -120
     C                   MOVEL     Z30           CH3
     C                   EVAL      MSG = 'G11 MOVEL Z30 -120 to CH3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH3) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G11 MOVEL Z30 -120 to CH3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = -120
     C                   MOVEL     P30           CH3
     C                   EVAL      MSG = 'G12 MOVEL P30 -120 to CH3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH3) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G12 MOVEL P30 -120 to CH3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      S30 = -120
     C                   MOVEL     S30           CH3
     C                   EVAL      MSG = 'G13 MOVEL S30 -120 to CH3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH3) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G13 MOVEL S30 -120 to CH3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = -120
     C                   EVAL      CH5 = 'abcde'
     C                   MOVEL     P30           CH5
     C                   EVAL      MSG = 'G14 MOVEL P30 -120 to CH5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH5) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G14 MOVEL P30 -120 to CH5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P52 = -1.50
     C                   MOVEL     P52           CH5
     C                   EVAL      MSG = 'G15 MOVEL P52 -1.50 to CH5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH5) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G15 MOVEL P52 -1.50 to CH5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -1200
     C                   MOVEL     P50           CH3
     C                   EVAL      MSG = 'G16 MOVEL P50 -1200 to CH3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH3) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G16 MOVEL P50 -1200 to CH3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -120
     C                   MOVEL     I5            CH5
     C                   EVAL      MSG = 'G17 MOVEL I5 -120 to CH5 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH5) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G17 MOVEL I5 -120 to CH5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   MOVEL     -120          CH3
     C                   EVAL      MSG = 'G18 MOVEL literal -120 to CH3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH3) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G18 MOVEL literal -120 to CH3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = -120
     C                   MOVEL     P30           CHA
     C                   EVAL      MSG = 'G19 MOVEL P30 -120 to char array ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CHA(1)) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CHA(2)) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G19 MOVEL P30 -120 to char array ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = -120
     C                   EVAL      Z30 = 1
     C                   MOVEL     P30           C3
     C                   EVAL      MSG = 'G20 MOVEL P30 -120 to overlay C3 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':C3) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(Z30) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G20 MOVEL P30 -120 to overlay C3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      CHNA(1) = -120
     C                   EVAL      CHNA(2) = 129
     C                   MOVE      CHNA          CHA
     C                   EVAL      MSG = 'G21 MOVE array to char array ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CHA(1)) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CHA(2)) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'G21 MOVE array to char array ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MP = -1.50
     C                   EVAL      MZ = MP
     C                   EVAL      MSG = 'H01 MZ = MP -1.50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':MC) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(MZ) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(MP) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'H01 MZ = MP -1.50 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MZ = -1.50
     C                   EVAL      MP = 0
     C                   EVAL      MP = MZ
     C                   EVAL      MSG = 'H02 MP = MZ -1.50 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':MC) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(MP) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'H02 MP = MZ -1.50 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MP = -0.55
     C                   EVAL      MZ = MP * 2
     C                   EVAL      MSG = 'H03 MZ = MP * 2 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':MC) +
     C                             '/'
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(MZ) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'H03 MZ = MP * 2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MC = '0012I'
     C                   EVAL      MP = MZ
     C                   EVAL      MSG = 'H04 MC = 0012I MP = MZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(MP) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'H04 MC = 0012I MP = MZ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MP = -1.50
     C                   EVAL      MZ = -1.50
     C                   EVAL      CH2 = 'NO'
     C                   IF        MZ = MP
     C                   EVAL      CH2 = 'EQ'
     C                   ENDIF
     C                   EVAL      MSG = 'H05 MZ equal MP ['
     C                   EVAL      MSG = %TRIMR(MSG) + CH2 +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'H05 MZ equal MP ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -120
     C                   EVAL      CH3 = %EDITC(Z30:'X')
     C                   EVAL      MSG = 'H06 EDITC X of Z30 -120 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %XLATE(NEG0:'*':CH3) +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'H06 EDITC X of Z30 -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -120
     C                   EVAL      CH3 = %EDITC(Z30:'X')
     C                   EVAL      CH2 = 'NO'
     C                   IF        CH3 = C3
     C                   EVAL      CH2 = 'EQ'
     C                   ENDIF
     C                   EVAL      MSG = 'H07 EDITC X same as overlay ['
     C                   EVAL      MSG = %TRIMR(MSG) + CH2 +
     C                             ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'H07 EDITC X same as overlay ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
