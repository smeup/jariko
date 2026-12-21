     DK                S              5  0 INZ(2)
     DPK               S              5P 0 INZ(2)
     DII               S             10I 0 INZ(2)
     DUU               S             10U 0 INZ(2)
     DBB               S              4B 0 INZ(2)
     DP                S              7  2 INZ(2.5)
     DPP               S              7P 2 INZ(2.5)
     DP2               S              7  2 INZ(2)
     DKN               S              5  0 INZ(-2)
     DPN               S              7  2 INZ(-2.5)
     DPZ               S              7  2 INZ(0.5)
     DN                S              7  2 DIM(4)
     DIA               S              5  0 DIM(3)
     DAS               S              5  0 DIM(3) ASCEND
     DDA               S              7  2 DIM(4) ASCEND
     DDD               S              7  2 DIM(4) DESCEND
     DID               S              5  0 DIM(3) DESCEND
     DR                S             60    VARYING
     C                   EVAL      N(1) = 1.5
     C                   EVAL      N(2) = 2.5
     C                   EVAL      N(3) = 2
     C                   EVAL      N(4) = 3.25
     C                   EVAL      IA(1) = 1
     C                   EVAL      IA(2) = 2
     C                   EVAL      IA(3) = 3
     C                   EVAL      R = 'C01:'
     C                   IF        K = P
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        K <> P
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        K < P
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        K <= P
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        K > P
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        K >= P
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C02:'
     C                   IF        PK = P
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        PK <> P
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        PK < P
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        PK <= P
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        PK > P
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        PK >= P
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C03:'
     C                   IF        II = P
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        II <> P
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        II < P
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        II <= P
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        II > P
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        II >= P
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C04:'
     C                   IF        UU = P
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        UU <> P
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        UU < P
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        UU <= P
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        UU > P
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        UU >= P
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C05:'
     C                   IF        BB = P
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        BB <> P
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        BB < P
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        BB <= P
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        BB > P
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        BB >= P
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C06:'
     C                   IF        K = PP
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        K <> PP
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        K < PP
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        K <= PP
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        K > PP
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        K >= PP
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C07:'
     C                   IF        P = K
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        P <> K
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        P < K
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        P <= K
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        P > K
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        P >= K
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C08:'
     C                   IF        P = 2
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        P <> 2
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        P < 2
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        P <= 2
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        P > 2
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        P >= 2
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C09:'
     C                   IF        2 = P
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        2 <> P
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        2 < P
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        2 <= P
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        2 > P
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        2 >= P
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C10:'
     C                   IF        KN = PN
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        KN <> PN
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        KN < PN
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        KN <= PN
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        KN > PN
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        KN >= PN
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C11:'
     C                   IF        PZ = 0
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        PZ <> 0
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        PZ < 0
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        PZ <= 0
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        PZ > 0
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        PZ >= 0
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C12:'
     C                   IF        0 = PZ
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        0 <> PZ
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        0 < PZ
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        0 <= PZ
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        0 > PZ
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        0 >= PZ
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C13:'
     C                   IF        K = P2
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        K <> P2
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        K < P2
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        K <= P2
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        K > P2
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        K >= P2
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C14:'
     C                   IF        P = II
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        P <> II
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        P < II
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        P <= II
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        P > II
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        P >= II
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C15:'
     C                   IF        K = 2.5
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        K <> 2.5
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        K < 2.5
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        K <= 2.5
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        K > 2.5
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        K >= 2.5
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C16:'
     C                   IF        II = 2.5
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        II <> 2.5
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        II < 2.5
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        II <= 2.5
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        II > 2.5
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        II >= 2.5
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C17:'
     C                   IF        PN = -2
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        PN <> -2
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        PN < -2
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        PN <= -2
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        PN > -2
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        PN >= -2
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C18:'
     C                   IF        PZ = K
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C                   IF        PZ <> K
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        PZ < K
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        PZ <= K
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        PZ > K
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        PZ >= K
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'L01:' + %CHAR(%LOOKUP(K:N))
     C     R             DSPLY
     C                   EVAL      R = 'L02:' + %CHAR(%LOOKUP(P:IA))
     C     R             DSPLY
     C                   EVAL      R = 'L03:' + %CHAR(%LOOKUP(2:N))
     C     R             DSPLY
     C                   EVAL      R = 'L04:' + %CHAR(%LOOKUP(II:N))
     C     R             DSPLY
     C                   EVAL      R = 'L05:' + %CHAR(%LOOKUP(2.5:IA))
     C     R             DSPLY
     C                   EVAL      AS(1) = 1
     C                   EVAL      AS(2) = 2
     C                   EVAL      AS(3) = 3
     C                   EVAL      DA(1) = 1.5
     C                   EVAL      DA(2) = 2
     C                   EVAL      DA(3) = 2.5
     C                   EVAL      DA(4) = 3.25
     C                   EVAL      DD(1) = 3.25
     C                   EVAL      DD(2) = 2.5
     C                   EVAL      DD(3) = 2
     C                   EVAL      DD(4) = 1.5
     C                   EVAL      ID(1) = 3
     C                   EVAL      ID(2) = 2
     C                   EVAL      ID(3) = 1
     C                   EVAL      R = 'L06:' + %CHAR(%LOOKUP(K:DA))
     C     R             DSPLY
     C                   EVAL      R = 'L07:' + %CHAR(%LOOKUP(P:AS))
     C     R             DSPLY
     C                   EVAL      R = 'L08:' + %CHAR(%LOOKUP(K:DD))
     C     R             DSPLY
     C                   EVAL      R = 'L09:' + %CHAR(%LOOKUP(P:ID))
     C     R             DSPLY
     C                   EVAL      R = 'L10:' + %CHAR(%LOOKUP(2.5:DA))
     C     R             DSPLY
     C                   EVAL      R = 'F01:'
     C     K             IFEQ      P
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C     K             IFNE      P
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C     K             IFLT      P
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C     K             IFLE      P
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C     K             IFGT      P
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C     K             IFGE      P
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'F02:'
     C     P             IFEQ      K
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C     P             IFNE      K
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C     P             IFLT      K
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C     P             IFLE      K
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C     P             IFGT      K
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C     P             IFGE      K
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'F03:'
     C     PZ            IFEQ      0
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C     PZ            IFNE      0
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C     PZ            IFLT      0
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C     PZ            IFLE      0
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C     PZ            IFGT      0
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C     PZ            IFGE      0
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C     R             DSPLY
     C                   SETOFF                                       717273
     C     K             COMP      P                                  717273
     C                   EVAL      R = 'F04:'
     C                   IF        *IN71
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C                   IF        *IN72
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        *IN73
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C     R             DSPLY
     C                   SETOFF                                       717273
     C     P             COMP      K                                  717273
     C                   EVAL      R = 'F05:'
     C                   IF        *IN71
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C                   IF        *IN72
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        *IN73
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C     R             DSPLY
     C                   SETOFF                                       717273
     C     PZ            COMP      0                                  717273
     C                   EVAL      R = 'F06:'
     C                   IF        *IN71
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C                   IF        *IN72
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        *IN73
     C                   EVAL      R = R + 'E'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'F07:'
     C     K             CASEQ     P             SUBR1
     C                   ENDCS
     C     R             DSPLY
     C                   EVAL      R = 'F08:'
     C     K             CABEQ     P             TAG1
     C                   EVAL      R = R + 'N'
     C     TAG1          TAG
     C     R             DSPLY
     C                   SETON                                        LR
     C     SUBR1         BEGSR
     C                   EVAL      R = R + 'E'
     C                   ENDSR
