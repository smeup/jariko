      * NATIVE309: data structures local to a procedure. Each call
      * gets its local structures new, with their initial values
      * (INZ), so that a call does not see what the previous call
      * wrote (CNT); a LIKEDS structure takes the layout of a global
      * one (LK, LS); a local structure assigned a global one gets a
      * copy (issue #978, as the old runtime does), so that a field
      * written after the move changes only one (LK.QTA, LS.PRZ);
      * a structure is also moved to and from strings, and a
      * procedure that calls itself keeps its own structure (SUM).
      * Run by NativeRuntimeTest.localStructures, which expects the
      * same output on both runtimes and checks which statements of
      * the main program run on the old runtime.
      *
      * RPG notes: fixed format; D lines declare data (DS = data
      * structure, a record whose fields share its storage; QUALIFIED
      * = its fields are named DS.FIELD; LIKEDS(X) = the same fields
      * as X; INZ = initial value), C lines are code. PR = prototype
      * of a procedure, P ... B / P ... E = its start and end, PI =
      * its parameters (VALUE = passed by value), the number on the
      * PR and PI lines its return type; RETURN = the value it
      * returns; CALLP calls one without a value. DSPLY shows R, the
      * output the test checks; SETON LR ends the program.
     DGDS              DS                  QUALIFIED
     D  QTA                           5  0
     D  NAM                          10
     D  PRZ                           7  2
     DSTR              S             22
     DN                S              7  0
     DM                S              7  0
     DR                S             80    VARYING
     DCNT              PR             7  0
     D  V                             5  0 VALUE
     DSHR              PR             7  0
     DFRS              PR             7  0
     D  S                            22    VALUE
     DSUM              PR             7  0
     D  K                             3  0 VALUE
     DTXT              PR            22
      * CNT twice: 7 (INZ) + 1 at each call, not 7 + 1 + 1.
      * Expected: 8 8
     C                   EVAL      N = CNT(1)
     C                   EVAL      M = CNT(1)
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(M)
     C     R             DSPLY
      * SHR: LK = GDS gives LK a copy of GDS: LK.QTA = 99 and
      * LK.NAM = 'lk' written there do not change GDS.
      * Expected: 99 5 gds
     C                   EVAL      GDS.QTA = 5
     C                   EVAL      GDS.NAM = 'gds'
     C                   EVAL      N = SHR()
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(GDS.QTA)
     C                   EVAL      R = R + ' ' + GDS.NAM
     C     R             DSPLY
      * FRS: a string into a local structure (QTA 12 + 1), the local
      * into GDS, then LS.PRZ written after the move (1.50) is not
      * seen in GDS. STR = GDS: the characters of GDS.
      * Expected: 13 13 str .00 00013str       0000000
     C                   EVAL      STR = '00012str       0000000'
     C                   EVAL      N = FRS(STR)
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(GDS.QTA)
     C                   EVAL      R = R + ' ' + %TRIMR(GDS.NAM) + ' '
     C                   EVAL      R = R + %CHAR(GDS.PRZ)
     C                   EVAL      STR = GDS
     C                   EVAL      R = R + ' ' + STR
     C     R             DSPLY
      * SUM(3) = 3 + 2 + 1 + 0: each call has its own LR.
      * Expected: 6
     C                   EVAL      N = SUM(3)
     C                   EVAL      R = %CHAR(N)
     C     R             DSPLY
      * TXT: a LIKEDS structure with INZ read into a string: INZ gives
      * its numeric fields QTA and PRZ zeros, as on IBM i (since issue
      * #980 was fixed; before, the old runtime left them blank), as it
      * does on a plain structure (LI.Z: 0).
      * Expected: "00000tx        0000000 0"
     C                   EVAL      N = 9
     C                   EVAL      STR = TXT()
     C                   EVAL      R = STR + ' ' + %CHAR(N)
     C     R             DSPLY
     C                   SETON                                        LR
      * CNT: CNT of its local structure is 7 at every call, plus V
     PCNT              B
     DCNT              PI             7  0
     D  V                             5  0 VALUE
     DLOC              DS                  QUALIFIED
     D  CNT                           5  0 INZ(7)
     D  TAG                           4    INZ('init')
     C                   EVAL      LOC.CNT = LOC.CNT + V
     C                   EVAL      LOC.TAG = 'used'
     C                   RETURN    LOC.CNT
     PCNT              E
      * SHR: its LK gets a copy of GDS by LK = GDS
     PSHR              B
     DSHR              PI             7  0
     DLK               DS                  LIKEDS(GDS)
     C                   EVAL      LK = GDS
     C                   EVAL      LK.QTA = LK.QTA + 94
     C                   EVAL      LK.NAM = 'lk'
     C                   RETURN    LK.QTA
     PSHR              E
      * FRS: S into its LS, LS into GDS, then LS.PRZ = 1.5
     PFRS              B
     DFRS              PI             7  0
     D  S                            22    VALUE
     DLS               DS                  LIKEDS(GDS)
     C                   EVAL      LS = S
     C                   EVAL      LS.QTA = LS.QTA + 1
     C                   EVAL      GDS = LS
     C                   EVAL      LS.PRZ = 1.5
     C                   RETURN    LS.QTA
     PFRS              E
      * SUM: K plus SUM(K - 1), down to 0, kept in its own LR (the
      * RETURN 0 comes first: a call of a procedure being compiled
      * runs natively only after one of its RETURN statements)
     PSUM              B
     DSUM              PI             7  0
     D  K                             3  0 VALUE
     DLR               DS                  QUALIFIED
     D  V                             7  0
     C                   IF        K = 0
     C                   RETURN    0
     C                   ENDIF
     C                   EVAL      LR.V = K
     C                   EVAL      LR.V = SUM(K - 1) + LR.V
     C                   RETURN    LR.V
     PSUM              E
      * TXT: its LT (LIKEDS with INZ) with NAM 'tx', as a string;
      * N gets LI.Z, a field of a plain structure with INZ
     PTXT              B
     DTXT              PI            22
     DLT               DS                  LIKEDS(GDS) INZ
     DLI               DS                  QUALIFIED INZ
     D  Z                             5  0
     DW                S             22
     C                   EVAL      LT.NAM = 'tx'
     C                   EVAL      W = LT
     C                   EVAL      N = LI.Z
     C                   RETURN    W
     PTXT              E
