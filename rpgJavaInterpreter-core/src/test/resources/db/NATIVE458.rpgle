      * Checks file statements in loops run natively: there the record
      * fields they fill and the fields of their keys stay held by the
      * old runtime (nothing is copied at each record), the counters are
      * native. Run by NativeFileDBTest.fileStatementsInLoops on table
      * NATF457 (see NATIVE457 for its records and the RPG notes).
     FNATF457   IF   E           K DISK
     D K1              S              5
     D N               S              3  0
     D I               S              3  0
     D SUM             S              5  0
     D MSG             S             60
     C     KEY           KLIST
     C                   KFLD                    KY1TST
     C                   KFLD                    KY2TST
     C     PKEY          KLIST
     C                   KFLD                    K1
      * 1. READ of the whole file in a loop, counted.
      * Expected: "1 4 XYZ1"
     C     *LOVAL        SETLL     NATF457
     C                   READ      NATF457
     C                   DOW       NOT %EOF
     C                   EVAL      N = N + 1
     C                   READ      NATF457
     C                   ENDDO
     C                   EVAL      MSG = '1 ' + %CHAR(N) + ' ' + DESTST
     C                   DSPLY                   MSG
      * 2. READE on the partial key ABC in a loop, KY2TST summed.
      * Expected: "2 2 13"
     C                   EVAL      N = 0
     C                   EVAL      K1 = 'ABC'
     C     PKEY          SETLL     NATF457
     C     PKEY          READE     NATF457
     C                   DOW       NOT %EOF
     C                   EVAL      N = N + 1
     C                   EVAL      SUM = SUM + KY2TST
     C     PKEY          READE     NATF457
     C                   ENDDO
     C                   EVAL      MSG = '2 ' + %CHAR(N) + ' ' + %CHAR(SUM)
     C                   DSPLY                   MSG
      * 3. CHAIN in a FOR loop on the keys ABC 1 (found) and ABC 13
      * (not found: DESTST keeps ABC1). Expected: "3 ABC1 ABC1"
     C                   EVAL      MSG = '3'
     C                   FOR       I = 1 TO 2
     C                   EVAL      KY1TST = 'ABC'
     C                   EVAL      KY2TST = I * 12 - 11
     C     KEY           CHAIN     NATF457
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + DESTST
     C                   ENDFOR
     C                   DSPLY                   MSG
     C                   SETON                                        LR
