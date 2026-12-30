      * jariko #1032: whole data structures holding packed, binary and integer
      * subfields. Only = and <> for those (jariko refuses their order), all
      * the comparisons for zoned subfields.
      * Run by Ibmi1032Test. Each block ending with DSPLY is one case.
      * E =, N <>, L <, G >, A <=, B >=; a dot is a false comparison.
     DM                S             52
     DR                S             20
     DP1               DS
     DP1F                             3P 0
     DP2               DS
     DP2F                             3P 0
     DI1               DS
     DI1F                             5I 0
     DI2               DS
     DI2F                             5I 0
     DU1               DS
     DU1F                             5U 0
     DU2               DS
     DU2F                             5U 0
     DB1               DS
     DB1F                             4B 0
     DB2               DS
     DB2F                             4B 0
     DZ1               DS
     DZ1F                             3S 0
     DZ2               DS
     DZ2F                             3S 0
     DL1               DS
     DL1F                            10I 0
     DL2               DS
     DL2F                            10I 0
     C                   EVAL      P1F = 500
     C                   EVAL      P2F = 600
     C                   EVAL      R = '......'
     C                   IF        P1 = P2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        P1 <> P2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '01 P 500 600 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      P1F = 1
     C                   EVAL      P2F = -1
     C                   EVAL      R = '......'
     C                   IF        P1 = P2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        P1 <> P2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '02 P 1 -1 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      P1F = 12
     C                   EVAL      P2F = 3
     C                   EVAL      R = '......'
     C                   IF        P1 = P2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        P1 <> P2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '03 P 12 3 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      P1F = -1
     C                   EVAL      P2F = -2
     C                   EVAL      R = '......'
     C                   IF        P1 = P2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        P1 <> P2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '04 P -1 -2 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      P1F = 100
     C                   EVAL      P2F = 99
     C                   EVAL      R = '......'
     C                   IF        P1 = P2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        P1 <> P2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '05 P 100 99 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      P1F = 0
     C                   EVAL      P2F = 1
     C                   EVAL      R = '......'
     C                   IF        P1 = P2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        P1 <> P2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '06 P 0 1 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      I1F = 256
     C                   EVAL      I2F = 1
     C                   EVAL      R = '......'
     C                   IF        I1 = I2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        I1 <> I2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '07 I 256 1 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      I1F = 1
     C                   EVAL      I2F = -1
     C                   EVAL      R = '......'
     C                   IF        I1 = I2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        I1 <> I2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '08 I 1 -1 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      I1F = 10
     C                   EVAL      I2F = 9
     C                   EVAL      R = '......'
     C                   IF        I1 = I2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        I1 <> I2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '09 I 10 9 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      I1F = -1
     C                   EVAL      I2F = -2
     C                   EVAL      R = '......'
     C                   IF        I1 = I2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        I1 <> I2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '10 I -1 -2 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      U1F = 256
     C                   EVAL      U2F = 1
     C                   EVAL      R = '......'
     C                   IF        U1 = U2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        U1 <> U2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '11 U 256 1 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      U1F = 2
     C                   EVAL      U2F = 1
     C                   EVAL      R = '......'
     C                   IF        U1 = U2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        U1 <> U2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '12 U 2 1 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      B1F = 256
     C                   EVAL      B2F = 1
     C                   EVAL      R = '......'
     C                   IF        B1 = B2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        B1 <> B2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '13 B 256 1 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      B1F = 1
     C                   EVAL      B2F = -1
     C                   EVAL      R = '......'
     C                   IF        B1 = B2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        B1 <> B2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '14 B 1 -1 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      B1F = 64
     C                   EVAL      B2F = 65
     C                   EVAL      R = '......'
     C                   IF        B1 = B2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        B1 <> B2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '15 B 64 65 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      Z1F = 1
     C                   EVAL      Z2F = -1
     C                   EVAL      R = '......'
     C                   IF        Z1 = Z2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        Z1 <> Z2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        Z1 < Z2
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        Z1 > Z2
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        Z1 <= Z2
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        Z1 >= Z2
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '16 Z 1 -1 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      Z1F = -5
     C                   EVAL      Z2F = -3
     C                   EVAL      R = '......'
     C                   IF        Z1 = Z2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        Z1 <> Z2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        Z1 < Z2
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        Z1 > Z2
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        Z1 <= Z2
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        Z1 >= Z2
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '17 Z -5 -3 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      Z1F = 12
     C                   EVAL      Z2F = 3
     C                   EVAL      R = '......'
     C                   IF        Z1 = Z2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        Z1 <> Z2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        Z1 < Z2
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        Z1 > Z2
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        Z1 <= Z2
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        Z1 >= Z2
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '18 Z 12 3 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      L1F = 65536
     C                   EVAL      L2F = 1
     C                   EVAL      R = '......'
     C                   IF        L1 = L2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        L1 <> L2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '19 L 65536 1 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      L1F = 1
     C                   EVAL      L2F = -1
     C                   EVAL      R = '......'
     C                   IF        L1 = L2
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        L1 <> L2
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   EVAL      M = '20 L 1 -1 [' + R + ']'
     C     M             DSPLY
     C                   SETON                                        LR
