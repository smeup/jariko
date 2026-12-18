      * NATIVE142: TIME into a local of a procedure of 8 digits, a length
      * TIME does not support (6, 12 or 14). Run by
      * NativeRuntimeTest.timeIntoWrongLocal, which expects the same error
      * on both runtimes.
      *
      * RPG notes: see NATIVE141 (TIME T = the current time into T).
     DR                S             10
     DTIM              PR             2
     C                   EVAL      R = TIM()
     C     R             DSPLY
     C                   SETON                                        LR
      * TIM: TIME into T8, of 8 digits: an error.
     PTIM              B
     DTIM              PI             2
     DT8               S              8  0
     C                   TIME                    T8
     C                   RETURN    'OK'
     PTIM              E
