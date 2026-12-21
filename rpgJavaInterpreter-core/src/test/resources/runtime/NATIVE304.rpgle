      * NATIVE304: MOVE and MOVEL into and out of whole data
      * structures. A string into a structure: written over its left
      * (MOVEL) or its right (MOVE), with (P) over blanks, a longer
      * one cut; the structure gets new storage, no longer shared with
      * one assigned to it before (EVAL SAV = REC, issue #978); a
      * varying string moves its data, not its length (issue #971). A
      * structure into a string, a field, a number, another structure
      * and itself. Run by NativeRuntimeTest.wholeStructureMove, which
      * expects the same output on both runtimes and checks which
      * statements of the main program run on the old runtime.
      * 
      * RPG notes: see NATIVE303. MOVEL A B copies A over the left of
      * B, MOVE A B over its right (factor 2 into the result field);
      * (P) blanks B first. CLEAR blanks a structure (numbers zero).
      * OVERLAY(F:n) = a field over field F from its position n.
     DREC              DS
     D  RKEY                         10
     D  RDAT                          8  0
     D   RYY                          4  0 OVERLAY(RDAT:1)
     D   RMM                          2  0 OVERLAY(RDAT:5)
     D  RQTA                          7P 0
     DSAV              DS                  LIKEDS(REC)
     DT                DS
     D  TA                            4
     D  TN                            4  0
     DT2               DS                  LIKEDS(T)
     DDSV              DS
     D  VF                            6    VARYING
     D  VT                            2
     DBUF              S             30
     DSHORT            S              5
     DLONG             S             12
     DVAR              S             20    VARYING
     DN                S              4  0
     DR                S             60    VARYING
      * A record kept in SAV and in BUF, cleared, loaded back from
      * BUF (packed RQTA included). SAV still holds the record the
      * first EVAL shared (CLEAR and MOVEL give REC new storage).
      * Expected: K1 2026 12 -35 K1 K2 (K1 with the blanks of RKEY)
     C                   EVAL      RKEY = 'K1'
     C                   EVAL      RDAT = 20261221
     C                   EVAL      RQTA = -35
     C                   EVAL      SAV = REC
     C                   EVAL      BUF = REC
     C                   CLEAR                   REC
     C                   MOVEL     BUF           REC
     C                   EVAL      R = RKEY + ' ' + %CHAR(RYY) + ' '
     C                   EVAL      R = R + %CHAR(RMM)
     C                   EVAL      R = %TRIMR(R) + ' ' + %CHAR(RQTA)
     C                   EVAL      RKEY = 'K2'
     C                   EVAL      R = R + ' ' + %TRIMR(SAV.RKEY) + ' ' + RKEY
     C     R             DSPLY
      * MOVEL into REC after SAV = REC: SAV keeps K2.
      * Expected: K2 ZZ
     C                   EVAL      SAV = REC
     C                   MOVEL     'ZZ'          REC
     C                   EVAL      R = %TRIMR(SAV.RKEY) + ' ' + RKEY
     C     R             DSPLY
      * Over the right and the left of T, with and without (P).
      * Expected: abcd|5612 xycd|5612 pq  |0     |1234
     C                   EVAL      TA = 'abcd'
     C                   EVAL      TN = 5678
     C                   MOVE      '12'          T
     C                   EVAL      R = TA + '|' + %CHAR(TN)
     C                   MOVEL     'xy'          T
     C                   EVAL      R = R + ' ' + TA + '|' + %CHAR(TN)
     C                   MOVEL(P)  'pq'          T
     C                   EVAL      R = R + ' ' + TA + '|' + %CHAR(TN)
     C                   MOVE(P)   '1234'        T
     C                   EVAL      R = R + ' ' + TA + '|' + %CHAR(TN)
     C     R             DSPLY
      * A longer string, cut: its left (MOVEL), its right (MOVE); a
      * varying string, its 2 characters only.
      * Expected: ABCD|987 ABCD|4321 qrCD|4321
     C                   EVAL      LONG = 'ABCD0987XYZ'
     C                   MOVEL     LONG          T
     C                   EVAL      R = TA + '|' + %CHAR(TN)
     C                   EVAL      LONG = '....ABCD4321'
     C                   MOVE      LONG          T
     C                   EVAL      R = R + ' ' + TA + '|' + %CHAR(TN)
     C                   EVAL      VAR = 'qr'
     C                   MOVEL     VAR           T
     C                   EVAL      R = R + ' ' + TA + '|' + %CHAR(TN)
     C     R             DSPLY
      * T (qrCD4321) into a shorter string, a field of its own, a
      * number, another structure, itself and (with P) a string.
      * Expected: qrCD4 D4321 qrCD 4321 qrCD|4321 qrCD4321
     C                   MOVEL     T             SHORT
     C                   EVAL      R = SHORT
     C                   MOVE      T             SHORT
     C                   EVAL      R = R + ' ' + SHORT
     C                   MOVEL     T             TA
     C                   EVAL      R = R + ' ' + TA
     C                   MOVE      T             N
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C                   MOVEL     T             T2
     C                   EVAL      R = R + ' ' + T2.TA + '|' + %CHAR(T2.TN)
     C                   MOVE      T             T
     C                   MOVEL(P)  T             BUF
     C                   EVAL      R = R + ' ' + %TRIMR(BUF)
     C     R             DSPLY
      * A varying string into a structure with a varying subfield
      * (2 characters of stored length, 6 of data, then VT): MOVE
      * writes its 5 characters over the last 3 of VF and VT.
      * Expected: lo abchel
     C                   EVAL      VF = 'abc'
     C                   EVAL      VT = 'zz'
     C                   EVAL      VAR = 'hello'
     C                   MOVE      VAR           DSV
     C                   EVAL      R = VT
     C                   MOVEL     DSV           BUF
     C                   EVAL      R = R + ' ' + %SUBST(BUF:3:6)
     C     R             DSPLY
     C                   SETON                                        LR
