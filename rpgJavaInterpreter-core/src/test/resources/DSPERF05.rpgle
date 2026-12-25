      * DSPERF05: performance of fields sharing storage and of whole
      * structure moves: a record REC whose date RDAT (yyyymmdd) is
      * read through the year, month and day fields over it (OVERLAY),
      * cleared (CLEAR REC), copied into another structure (EVAL SAV =
      * REC) and into a string (EVAL BUF = REC), and loaded back from
      * the string (MOVEL BUF REC), as programs do with file records.
      * Run by DSPerformanceTest.executeDSPERF05 (a performance test),
      * which checks the displayed checksum.
      * RPG notes: see DSPERF03.
     DREC              DS
     D  RKEY                         10
     D  RDAT                          8  0
     D   RYY                          4  0 OVERLAY(RDAT:1)
     D   RMM                          2  0 OVERLAY(RDAT:5)
     D   RDD                          2  0 OVERLAY(RDAT:7)
     D  RQTA                          7  0
     D  RNOT                         20
     DSAV              DS                  LIKEDS(REC)
     DBUF              S             45
     DI                S              7  0
     DN                S              7  0
     DSUM              S             15  0
     DR                S             80
      * 300000 records: key 'K' + I mod 500, date 2026-01-dd with dd =
      * I mod 28 + 1, quantity day * month + year. The record goes to
      * SAV and BUF, is cleared and loaded back from BUF: N counts the
      * records whose key equals the one SAV kept (all of them), SUM
      * adds the quantity and the day SAV kept. Shown: SUM, N and the
      * last record as text (key K0, date 20260109, quantity 0002035,
      * note blank). Expected: 616499856 300000 K0        202601090002035
     C     1             DO        300000        I
     C                   CLEAR                   REC
     C                   EVAL      RKEY = 'K' + %CHAR(%REM(I:500))
     C                   EVAL      RDAT = 20260100 + %REM(I:28) + 1
     C                   EVAL      RQTA = RDD * RMM + RYY
     C                   EVAL      SAV = REC
     C                   EVAL      BUF = REC
     C                   CLEAR                   REC
     C                   MOVEL     BUF           REC
     C                   IF        RKEY = SAV.RKEY
     C                   EVAL      N = N + 1
     C                   ENDIF
     C                   EVAL      SUM = SUM + RQTA + SAV.RDD
     C                   ENDDO
     C                   EVAL      R = %CHAR(SUM) + ' ' + %CHAR(N) + ' ' + BUF
     C     R             DSPLY
     C                   SETON                                        LR
