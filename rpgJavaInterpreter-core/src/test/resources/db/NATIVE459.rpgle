      * Checks a CHAIN run natively on a closed file fails as on the old
      * runtime: the same error, with the line of the CHAIN. Its key is
      * not the one of the first CHAIN: the cache of CHAIN would answer
      * that one even on a closed file (see NATIVE457, case 7).
      * Run by NativeFileDBTest.chainOnClosedFile on table NATF457 (see
      * NATIVE457 for its records and the RPG notes; CLOSE = the file
      * cannot be read until the next OPEN).
     FNATF457   IF   E           K DISK
     D MSG             S             60
     C     KEY           KLIST
     C                   KFLD                    KY1TST
     C                   KFLD                    KY2TST
      * A first CHAIN on the open file (found), then CLOSE
     C                   EVAL      KY1TST = 'ABC'
     C                   EVAL      KY2TST = 12
     C     KEY           CHAIN     NATF457
     C                   EVAL      MSG = DESTST
     C                   DSPLY                   MSG
     C                   CLOSE     NATF457
      * The CHAIN on the closed file, key ABC 1: the program fails with
      * "Cannot access to closed file NATF457"
     C                   EVAL      KY2TST = 1
     C     KEY           CHAIN     NATF457
     C                   EVAL      MSG = DESTST
     C                   DSPLY                   MSG
     C                   SETON                                        LR
