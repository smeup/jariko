      * NATIVE323: MOVEL of *ALL'12' into a binary number of 4 digits: the old
      * runtime cannot decode the 2 characters '12' as its 2 bytes and fails.
      * The native runtime cannot compute the value once: it hands the constant
      * to the assignment of the old runtime at every execution, which fails.
      * Run by NativeRuntimeTest.figurativeConstantRefused, which expects the
      * same error on both runtimes.
      *
      * RPG notes: see NATIVE318 (types and figurative constants); DSPLY =
      * displayed output, never reached; SETON LR = end.
     DB4               S              4B 0
     DR                S             80    VARYING
     C                   MOVEL     *ALL'12'      B4
     C                   EVAL      R = %CHAR(B4)
     C     R             DSPLY
     C                   SETON                                        LR
