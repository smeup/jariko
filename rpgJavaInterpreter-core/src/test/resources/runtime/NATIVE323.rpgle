      * NATIVE323: MOVEL of *ALL'12' into a binary number of 4 digits: 1212, as
      * on IBM i (issue #1003). Run by
      * NativeRuntimeTest.figurativeConstantsBeyondTheOldLimits, which expects
      * the same output on both runtimes.
      *
      * RPG notes: see NATIVE318 (types and figurative constants); DSPLY =
      * displayed output; SETON LR = end.
     DB4               S              4B 0
     DR                S             80    VARYING
     C                   MOVEL     *ALL'12'      B4
     C                   EVAL      R = %CHAR(B4)
     C     R             DSPLY
     C                   SETON                                        LR
