      * Checks the record and key fields held natively by file
      * statements in a loop, with statements the old runtime runs
      * around them: the record read straight into the native
      * variables reaches the old runtime, and a key field the old
      * runtime sets reaches the native key. Run by
      * NativeFileDBTest.fieldsReadNativelyMeetTheOldRuntime on table
      * NATF457 (see NATIVE457 for its records and the RPG notes); the
      * test keeps the EVAL statements marked OLD on the old runtime.
     FNATF457   IF   E           K DISK
     D N               S              3  0
     D MSG             S             60
     C     KEY           KLIST
     C                   KFLD                    KY1TST
     C                   KFLD                    KY2TST
      * 1. READ of the whole file in a loop, counted: the fields keep
      * the last record (XYZ 1 XYZ1), which the old runtime shows.
      * Expected: "1 4 XYZ1 XYZ1"
     C     *LOVAL        SETLL     NATF457
     C                   READ      NATF457
     C                   DOW       NOT %EOF
     C                   EVAL      N = N + 1
     C                   READ      NATF457
     C                   ENDDO
      * OLD
     C                   EVAL      MSG = '1 ' + %CHAR(N) + ' ' + %TRIM(KY1TST)
     C                             + %CHAR(KY2TST) + ' ' + DESTST
     C                   DSPLY                   MSG
      * 2. The key set by the old runtime, CHAIN in a loop twice (found
      * both times). Expected: "2 ABC12 ABC12"
      * OLD
     C                   EVAL      KY1TST = 'ABC'
      * OLD
     C                   EVAL      KY2TST = 12
     C                   EVAL      MSG = '2'
     C                   DO        2
     C     KEY           CHAIN     NATF457
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + DESTST
     C                   ENDDO
     C                   DSPLY                   MSG
     C                   SETON                                        LR
