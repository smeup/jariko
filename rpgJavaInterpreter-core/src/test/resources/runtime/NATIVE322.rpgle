      * NATIVE322: Z-ADD of *HIVAL into an unsigned number of 20 digits: the
      * old runtime has no *HIVAL for it and fails (NotImplementedError). The
      * native runtime cannot compute the value once: it hands the constant to
      * the assignment of the old runtime at every execution, which fails. Run
      * by NativeRuntimeTest.figurativeConstantRefused, which expects the same
      * error on both runtimes.
      *
      * RPG notes: see NATIVE318 (types and figurative constants); DSPLY =
      * displayed output, never reached; SETON LR = end.
     DU20              S             20U 0
     DR                S             80    VARYING
     C                   Z-ADD     *HIVAL        U20
     C                   EVAL      R = %CHAR(U20)
     C     R             DSPLY
     C                   SETON                                        LR
