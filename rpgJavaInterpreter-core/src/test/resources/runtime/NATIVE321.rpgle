      * NATIVE321: EVAL of *LOVAL into a packed number of 19 digits, more than a
      * long holds: the old runtime has no *LOVAL for it and fails (issue
      * #1065; IBM i gives -9999999999999999999). The native runtime cannot
      * compute the value once: it hands the constant to the assignment of the
      * old runtime at every execution, which fails. Run by
      * NativeRuntimeTest.figurativeConstantRefused, which expects the same
      * error on both runtimes: when #1065 is fixed, expect the value instead.
      *
      * RPG notes: see NATIVE318 (types and figurative constants); DSPLY =
      * displayed output, never reached; SETON LR = end.
     DP19              S             19P 0
     DR                S             80    VARYING
     C                   EVAL      P19 = *LOVAL
     C                   EVAL      R = %CHAR(P19)
     C     R             DSPLY
     C                   SETON                                        LR
