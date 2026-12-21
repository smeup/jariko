      * DSPERF06: performance of a multiple-occurrence structure (OCCURS)
      * in loops: 500 occurrences filled, then read and updated 600
      * times each, selecting each one with OCCUR. Run by
      * DSPerformanceTest.executeDSPERF06 (a performance test), which
      * checks the displayed checksum.
      * RPG notes: see DSPERF03.
     DOCC              DS                  OCCURS(500)
     D  OCOD                          7  0
     D  ODES                         20
     D  OQTA                          5  0
     DJ                S              7  0
     DK                S              7  0
     DN                S              7  0
     DSUM              S             15  0
     DR                S             80
      * Occurrence J: code J, description 'O' + J, quantity J mod 9
     C     1             DO        500           J
     C     J             OCCUR     OCC
     C                   EVAL      OCOD = J
     C                   EVAL      ODES = 'O' + %CHAR(J)
     C                   EVAL      OQTA = %REM(J:9)
     C                   ENDDO
      * 600 passes over the 500 occurrences: SUM adds code * quantity,
      * N counts the descriptions starting with 'O1', the quantity
      * becomes (quantity + 1) mod 9. Shown: SUM, N, description and
      * quantity of occurrence 77. Expected: 300604524 66600 O77 2
     C     1             DO        600           K
     C     1             DO        500           J
     C     J             OCCUR     OCC
     C                   EVAL      SUM = SUM + OCOD * OQTA
     C                   IF        %SUBST(ODES:1:2) = 'O1'
     C                   EVAL      N = N + 1
     C                   ENDIF
     C                   EVAL      OQTA = %REM(OQTA + 1:9)
     C                   ENDDO
     C                   ENDDO
     C     77            OCCUR     OCC
     C                   EVAL      R = %CHAR(SUM) + ' ' + %CHAR(N) + ' '
     C                             + %TRIM(ODES) + ' ' + %CHAR(OQTA)
     C     R             DSPLY
     C                   SETON                                        LR
