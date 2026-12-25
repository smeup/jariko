      * Checks a program that holds no variable natively runs natively
      * when its only file statement is FEOD (native since NATIVE465:
      * it only tells the mock statement callback). Run by
      * NativeFileDBTest.fileStatementsOfAProgramHoldingNothing on table
      * NATF457, which expects the same output on both runtimes and the
      * program compiled natively, with no statement left to the old
      * runtime.
      * RPG notes: F = file declaration, C = code, FEOD = end the work
      * on the file, DSPLY = the output the test asserts on, SETON LR =
      * end of program.
      * Expected: "DONE"
     FNATF457   IF   E           K DISK
     C                   FEOD      NATF457
     C     'DONE'        DSPLY
     C                   SETON                                        LR
