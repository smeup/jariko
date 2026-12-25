      * DSPERF04: performance of arrays inside data structures, read and
      * written in a loop: the array fields of a QUALIFIED structure
      * (QD.COD(J)) and an array of records of 20 characters whose
      * fields are arrays over them (ACOD(J), ADES(J), AQTA(J): the
      * "columns" of the records, the usual form of a structure array
      * in older programs). Run by DSPerformanceTest.executeDSPERF04 (a
      * performance test), which checks the displayed checksum.
      * Structure arrays with qualified fields, ART(I).COD, do not parse
      * in jariko yet, so they are not measured here.
      * RPG notes: see DSPERF03.
     DQD               DS                  QUALIFIED
     D  COD                           7  0 DIM(1000)
     D  DES                          10    DIM(1000)
     DART              DS
     D  ARTREC                       20    DIM(1000)
     D  ACOD                          7  0 OVERLAY(ARTREC:1)
     D  ADES                         10    OVERLAY(ARTREC:*NEXT)
     D  AQTA                          3  0 OVERLAY(ARTREC:*NEXT)
     DJ                S              7  0
     DK                S              7  0
     DN                S              7  0
     DSUM              S             15  0
     DR                S             80
      * Fill the 1000 elements: QD.COD(J) = 3 * J, QD.DES(J) = 'D' + J
      * mod 10; record J gets code J, description 'D' + J mod 20,
      * quantity J mod 7
     C     1             DO        1000          J
     C                   EVAL      QD.COD(J) = J * 3
     C                   EVAL      QD.DES(J) = 'D' + %CHAR(%REM(J:10))
     C                   EVAL      ACOD(J) = J
     C                   EVAL      ADES(J) = 'D' + %CHAR(%REM(J:20))
     C                   EVAL      AQTA(J) = %REM(J:7)
     C                   ENDDO
      * 300 passes over the 1000 elements: SUM adds QD.COD(J) and code
      * * quantity of record J, N counts the elements whose two
      * descriptions are equal, QD.COD(J) grows by 1 each pass. Shown:
      * SUM, N, QD.COD(1000) and record 12 as stored (code 0000012,
      * description D12, quantity 005). Expected:
      * 946951200 150000 3300 0000012D12       005
     C     1             DO        300           K
     C     1             DO        1000          J
     C                   EVAL      SUM = SUM + QD.COD(J) + ACOD(J) * AQTA(J)
     C                   IF        ADES(J) = QD.DES(J)
     C                   EVAL      N = N + 1
     C                   ENDIF
     C                   EVAL      QD.COD(J) = QD.COD(J) + 1
     C                   ENDDO
     C                   ENDDO
     C                   EVAL      R = %CHAR(SUM) + ' ' + %CHAR(N) + ' '
     C                             + %CHAR(QD.COD(1000)) + ' ' + ARTREC(12)
     C     R             DSPLY
     C                   SETON                                        LR
