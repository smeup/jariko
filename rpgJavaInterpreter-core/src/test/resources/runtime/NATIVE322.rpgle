      * NATIVE322: Z-ADD of *HIVAL into an unsigned number of 20 digits, more
      * than a long holds: 18446744073709551615, as on IBM i (issue #1003). Run
      * by NativeRuntimeTest.figurativeConstantsBeyondTheOldLimits, which
      * expects the same output on both runtimes.
      *
      * RPG notes: see NATIVE318 (types and figurative constants); DSPLY =
      * displayed output; SETON LR = end.
     DU20              S             20U 0
     DR                S             80    VARYING
     C                   Z-ADD     *HIVAL        U20
     C                   EVAL      R = %CHAR(U20)
     C     R             DSPLY
     C                   SETON                                        LR
