      * NATIVE422: Z-ADD with the ZAddLegacyFlag feature flag on. Run by
      * NativeRuntimeTest.legacyZAdd, which turns the flag on and
      * expects the same output on both runtimes and no statement left
      * to the old one. With the flag, Z-ADD cuts the integer digits and
      * the decimal digits of the value apart, as text, to those of the
      * target: 241122 into a 4 0 number is 1122, 123.456 into a 4 2 one
      * 23.45. The old runtime cuts the text of the number, so the minus
      * sign of -241122 is lost (1122): the native runtime does the
      * same. UDAY is the day of today as a number.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; INZ = initial value); C = code. Z-ADD = assignment of
      * a number; a length in the result field columns (RES 4 0) defines
      * that variable; EVAL = assignment; IF ... ENDIF = condition;
      * DSPLY = the output the test asserts on; SETON LR = end of
      * program.
     DSRC              S              6  0 INZ(241122)
     DSD               S              6  3 INZ(123.456)
     DNEG              S              6  0 INZ(-241122)
     DT52              S              5  2
     DT53              S              5  2
     DOK               S              2    INZ('ko')
      * Expected: 1122, 23.45, 1122, 5.1, 124.45, 122.00, ok
     C                   Z-ADD     SRC           RES               4 0
     C                   Z-ADD     SD            RD                4 2
     C                   Z-ADD     NEG           RN                4 0
     C                   Z-ADD     5.10          RL                3 1
     C                   Z-ADD     SD            T52
     C                   EVAL      T52 = T52 + 1
     C                   Z-ADD     SRC           T53
     C                   Z-ADD     UDAY          UD                2 0
     C                   IF        UD >= 1 AND UD <= 31
     C                   EVAL      OK = 'ok'
     C                   ENDIF
     C     RES           DSPLY
     C     RD            DSPLY
     C     RN            DSPLY
     C     RL            DSPLY
     C     T52           DSPLY
     C     T53           DSPLY
     C     OK            DSPLY
     C                   SETON                                        LR
