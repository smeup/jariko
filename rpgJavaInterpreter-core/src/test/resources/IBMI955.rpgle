     DMSG              S             60    VARYING
     D DS1             DS
     D  F1                            5  0 INZ(1)
     D  F2                            3    INZ('ABC')
     D DS2             DS
     D  P1                            7  2 INZ(1.5)
     D  C1                            4    INZ('abcd')
     D  Z1                            5  0 INZ(3)
     D DS3             DS                  INZ
     D  G1                            5  0
     D  G2                            3
     D DS4             DS                  QUALIFIED INZ
     D  H1                            5  0 INZ(4)
     D  H2                            3    INZ('QRS')
     D SA              S              5  0 INZ(3)
     D SB              S              5    INZ('abc')
     D AR              S              3  0 DIM(3) INZ(5)
     D DS6             DS
     D  K1                            5  0 INZ(2)
     D  K2                            5  0 DIM(2) INZ(6)
     D N               S              5  0
     D DS7             DS
     D  PK1                           7P 2 INZ(-1.5)
     D  IN1                          10I 0 INZ(-7)
     D  BN1                           4B 0 INZ(-3)
     D  UN1                          10U 0 INZ(5)
     D  VR1                          10    VARYING INZ('abc')
     D DS8             DS
     D  OA                            6    INZ('abcdef')
     D  OB                            3    OVERLAY(OA:4)
     C                   EVAL      F1 = 7
     C                   EVAL      F2 = 'Q1'
     C                   RESET                   DS1
     C                   EVAL      MSG = 'R01-1'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(F1)
     C                   EVAL      MSG = MSG + ' ' + F2
     C     MSG           DSPLY
     C                   EVAL      F1 = 8
     C                   EVAL      F2 = 'Q2'
     C                   RESET                   DS1
     C                   EVAL      MSG = 'R01-2'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(F1)
     C                   EVAL      MSG = MSG + ' ' + F2
     C     MSG           DSPLY
     C                   EVAL      F1 = 9
     C                   EVAL      F2 = 'Q3'
     C                   RESET                   DS1
     C                   EVAL      MSG = 'R01-3'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(F1)
     C                   EVAL      MSG = MSG + ' ' + F2
     C     MSG           DSPLY
     C                   EVAL      P1 = 9.25
     C                   EVAL      C1 = 'zzzz'
     C                   EVAL      Z1 = 77
     C                   RESET                   DS2
     C                   EVAL      MSG = 'R02-1'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(P1)
     C                   EVAL      MSG = MSG + ' ' + C1
     C                   EVAL      MSG = MSG + ' ' + %CHAR(Z1)
     C     MSG           DSPLY
     C                   EVAL      P1 = 9.25
     C                   EVAL      C1 = 'zzzz'
     C                   EVAL      Z1 = 77
     C                   RESET                   DS2
     C                   EVAL      MSG = 'R02-2'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(P1)
     C                   EVAL      MSG = MSG + ' ' + C1
     C                   EVAL      MSG = MSG + ' ' + %CHAR(Z1)
     C     MSG           DSPLY
     C                   EVAL      G1 = 55
     C                   EVAL      G2 = 'xyz'
     C                   RESET                   DS3
     C                   EVAL      MSG = 'R03-1'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(G1)
     C                   EVAL      MSG = MSG + ' ' + G2
     C     MSG           DSPLY
     C                   EVAL      G1 = 55
     C                   EVAL      G2 = 'xyz'
     C                   RESET                   DS3
     C                   EVAL      MSG = 'R03-2'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(G1)
     C                   EVAL      MSG = MSG + ' ' + G2
     C     MSG           DSPLY
     C                   EVAL      DS4.H1 = 8
     C                   EVAL      DS4.H2 = 'ZZZ'
     C                   RESET                   DS4
     C                   EVAL      MSG = 'R04-1'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(DS4.H1)
     C                   EVAL      MSG = MSG + ' ' + DS4.H2
     C     MSG           DSPLY
     C                   EVAL      DS4.H1 = 8
     C                   EVAL      DS4.H2 = 'ZZZ'
     C                   RESET                   DS4
     C                   EVAL      MSG = 'R04-2'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(DS4.H1)
     C                   EVAL      MSG = MSG + ' ' + DS4.H2
     C     MSG           DSPLY
      * R05 removed: jariko does not parse DS5(1).E1 as an EVAL target (DS array)
     C                   EVAL      SA = 99
     C                   EVAL      SB = 'zzzzz'
     C                   RESET                   SA
     C                   RESET                   SB
     C                   EVAL      MSG = 'R06-1'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(SA)
     C                   EVAL      MSG = MSG + ' ' + SB
     C     MSG           DSPLY
     C                   EVAL      SA = 99
     C                   EVAL      SB = 'zzzzz'
     C                   RESET                   SA
     C                   RESET                   SB
     C                   EVAL      MSG = 'R06-2'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(SA)
     C                   EVAL      MSG = MSG + ' ' + SB
     C     MSG           DSPLY
     C                   EVAL      AR(1) = 1
     C                   EVAL      AR(3) = 2
     C                   RESET                   AR
     C                   EVAL      MSG = 'R07-1'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(AR(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(AR(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(AR(3))
     C     MSG           DSPLY
     C                   EVAL      AR(1) = 1
     C                   EVAL      AR(3) = 2
     C                   RESET                   AR
     C                   EVAL      MSG = 'R07-2'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(AR(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(AR(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(AR(3))
     C     MSG           DSPLY
     C                   EVAL      F1 = 70
     C                   EVAL      F2 = 'ZZZ'
     C                   RESET                   F1
     C                   EVAL      MSG = 'R08-1'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(F1)
     C                   EVAL      MSG = MSG + ' ' + F2
     C     MSG           DSPLY
     C                   EVAL      F1 = 70
     C                   EVAL      F2 = 'ZZZ'
     C                   RESET                   F1
     C                   EVAL      MSG = 'R08-2'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(F1)
     C                   EVAL      MSG = MSG + ' ' + F2
     C     MSG           DSPLY
     C                   EVAL      K1 = 1
     C                   EVAL      K2(1) = 1
     C                   EVAL      K2(2) = 2
     C                   RESET                   DS6
     C                   EVAL      MSG = 'R09-1'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(K1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(K2(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(K2(2))
     C     MSG           DSPLY
     C                   EVAL      K1 = 1
     C                   EVAL      K2(1) = 1
     C                   EVAL      K2(2) = 2
     C                   RESET                   DS6
     C                   EVAL      MSG = 'R09-2'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(K1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(K2(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(K2(2))
     C     MSG           DSPLY
     C                   EVAL      PK1 = 9.75
     C                   EVAL      IN1 = 99
     C                   EVAL      BN1 = 88
     C                   EVAL      UN1 = 77
     C                   EVAL      VR1 = 'zzzzzz'
     C                   RESET                   DS7
     C                   EVAL      MSG = 'R11-1 ' + %CHAR(PK1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(IN1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(BN1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UN1)
     C                   EVAL      MSG = MSG + ' ' + VR1
     C                   EVAL      MSG = MSG + ' ' + %CHAR(%LEN(VR1))
     C     MSG           DSPLY
     C                   EVAL      PK1 = 9.75
     C                   EVAL      IN1 = 99
     C                   EVAL      BN1 = 88
     C                   EVAL      UN1 = 77
     C                   EVAL      VR1 = 'zzzzzz'
     C                   RESET                   DS7
     C                   EVAL      MSG = 'R11-2 ' + %CHAR(PK1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(IN1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(BN1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UN1)
     C                   EVAL      MSG = MSG + ' ' + VR1
     C                   EVAL      MSG = MSG + ' ' + %CHAR(%LEN(VR1))
     C     MSG           DSPLY
     C                   EVAL      OA = 'zzzzzz'
     C                   RESET                   DS8
     C                   EVAL      MSG = 'R12-1'
     C                   EVAL      MSG = MSG + ' ' + OA
     C     MSG           DSPLY
     C                   EVAL      OB = 'yyy'
     C                   RESET                   DS8
     C                   EVAL      MSG = 'R12b-1'
     C                   EVAL      MSG = MSG + ' ' + OA
     C     MSG           DSPLY
     C                   EVAL      OA = 'zzzzzz'
     C                   RESET                   DS8
     C                   EVAL      MSG = 'R12-2'
     C                   EVAL      MSG = MSG + ' ' + OA
     C     MSG           DSPLY
     C                   EVAL      OB = 'yyy'
     C                   RESET                   DS8
     C                   EVAL      MSG = 'R12b-2'
     C                   EVAL      MSG = MSG + ' ' + OA
     C     MSG           DSPLY
      * R13 removed: RESET of an OCCURS DS, see smeup/jariko#968 (RESETOCC)
     C                   EVAL      F1 = 70
     C                   EXSR      SUBR
     C                   EVAL      MSG = 'R14-1'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(F1)
     C                   EVAL      MSG = MSG + ' ' + F2
     C     MSG           DSPLY
     C                   EVAL      F1 = 70
     C                   EXSR      SUBR
     C                   EVAL      MSG = 'R14-2'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(F1)
     C                   EVAL      MSG = MSG + ' ' + F2
     C     MSG           DSPLY
     C                   RESET                   DS1
     C                   RESET                   DS1
     C                   EVAL      MSG = 'R10'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(F1)
     C                   EVAL      MSG = MSG + ' ' + F2
     C     MSG           DSPLY
     C                   SETON                                        LR
     C     SUBR          BEGSR
     C                   EVAL      F1 = 71
     C                   EVAL      F2 = 'SUB'
     C                   RESET                   DS1
     C                   ENDSR
