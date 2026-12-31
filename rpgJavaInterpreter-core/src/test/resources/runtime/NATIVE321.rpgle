      * NATIVE321: EVAL of *LOVAL into a packed number of 19 digits, more
      * than a long holds. The native runtime cannot compute the value
      * once: it hands the constant to the assignment of the old runtime
      * at every execution (jariko issue 1065). Run by NativeRuntimeTest.
      * figurativeConstantDelegated: -9999999999999999999 on both runtimes.
      *
      * RPG notes: see NATIVE318 (types and figurative constants); DSPLY =
      * displayed output; SETON LR = end.
     DP19              S             19P 0
     DR                S             80    VARYING
     C                   EVAL      P19 = *LOVAL
     C                   EVAL      R = %CHAR(P19)
     C     R             DSPLY
     C                   SETON                                        LR
