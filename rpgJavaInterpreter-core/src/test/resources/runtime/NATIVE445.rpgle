      * NATIVE445: TIME into numbers the statement itself declares (6, 12
      * and 14 digits: the time, the time and the date, the time and the
      * date with a 4-digit year), as in T04_A80_P05. Run by
      * NativeRuntimeTest.timeIntoNumbersStatementsDefine, which expects
      * the same output on both runtimes and no statement left to the old
      * one. The clock changes from run to run: the test checks only that
      * each value is in its range.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length); C = code. TIME R n 0 = R, declared there with
      * n digits, gets the current time (hhmmss), then the date for 12 and
      * 14 digits; X IFLE Y ... ENDIF = runs when X <= Y; EVAL =
      * assignment; + joins strings; DSPLY = the output the test asserts
      * on; SETON LR = end of program.
     DR                S             20
      * hhmmss is at most 235959. Expected: ok
     C                   TIME                    D1                6 0
     C                   EVAL      R = 'no'
     C     D1            IFLE      235959
     C                   EVAL      R = 'ok'
     C                   ENDIF
     C     R             DSPLY
      * hhmmss then ddmmyy (or the order of the date format): 12 digits.
      * Expected: ok
     C                   TIME                    D2               12 0
     C                   EVAL      R = 'no'
     C     D2            IFGE      10000
     C                   EVAL      R = 'ok'
     C                   ENDIF
     C     R             DSPLY
      * hhmmss then the date with a 4-digit year: 14 digits. Expected: ok
     C                   TIME                    D3               14 0
     C                   EVAL      R = 'no'
     C     D3            IFGE      1000000
     C                   EVAL      R = 'ok'
     C                   ENDIF
     C     R             DSPLY
     C                   SETON                                        LR
