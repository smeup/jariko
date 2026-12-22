      * NATIVE321: EVAL of *ALL'X' into a zoned number with decimals: the old
      * runtime cannot read 'XXXXXXX' as a number and fails
      * (IllegalArgumentException). The native runtime cannot compute the value
      * once: it hands the constant to the assignment of the old runtime at
      * every execution, which fails. Run by
      * NativeRuntimeTest.figurativeConstantRefused, which expects the same
      * error on both runtimes.
      *
      * RPG notes: see NATIVE318 (types and figurative constants); DSPLY =
      * displayed output, never reached; SETON LR = end.
     DZ7               S              7S 2
     DR                S             80    VARYING
     C                   EVAL      Z7 = *ALL'X'
     C                   EVAL      R = %CHAR(Z7)
     C     R             DSPLY
     C                   SETON                                        LR
