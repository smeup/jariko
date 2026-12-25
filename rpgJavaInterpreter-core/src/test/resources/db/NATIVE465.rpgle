      * Checks FEOD and UNLOCK run natively as the old runtime runs them:
      * they do nothing but tell the mock statement callback, once for
      * each time they run. Run by NativeFileDBTest.feodAndUnlock on
      * table NATF457 (records ABA 1 ABA1, ABC 1 ABC1, ABC 12 ABC12,
      * XYZ 1 XYZ1, keyed by KY1TST, KY2TST), which counts the calls of
      * the callback on both runtimes and expects no statement left to
      * the old runtime.
      * RPG notes: fixed format, F = file declaration (U = update, E =
      * its fields come from the database, K = keyed), D = declarations,
      * C = code, FEOD = end the work on the file, UNLOCK = free the
      * record locked, DO = a loop run 3 times, EVAL = assignment,
      * DSPLY = the output the test asserts on, SETON LR = end of
      * program.
     FNATF457   UF   E           K DISK
     D N               S              3  0
     D MSG             S             20
      * The record ABC 1 is read, then FEOD and UNLOCK run three times
      * in a loop, and once more after it: the callback is told 8 times.
      * Expected: "3 ABC1" (the loop counter, then DESTST: the first
      * record of the key ABC)
     C     'ABC'         CHAIN     NATF457
     C                   DO        3
     C                   EVAL      N = N + 1
     C                   FEOD      NATF457
     C                   UNLOCK    NATF457
     C                   ENDDO
     C                   FEOD      NATF457
     C                   UNLOCK    NATF457
     C                   EVAL      MSG = %CHAR(N) + ' ' + DESTST
     C                   DSPLY                   MSG
     C                   SETON                                        LR
