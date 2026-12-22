      * NATIVE363: a procedure with a value that ends without a RETURN
      * (its last RETURN is conditioned by an indicator that is off), run
      * by NativeRuntimeTest.procedureEndingWithoutReturn, which expects
      * the same error on both runtimes: the old runtime gives the call no
      * value (VoidValue), which the EVAL cannot assign. The procedure stays
      * on the old runtime.
      *
      * RPG notes: see NATIVE362.
     DN                S              5  0
     DPLAST            PR             5  0
     DpN                              5  0 VALUE
      * PLAST(2) reaches its end without a RETURN: the EVAL fails
     C                   EVAL      N = 4
     C                   EVAL      N = PLAST(2)
     C     N             DSPLY
     C                   SETON                                        LR
      * PLAST: RETURN pN only when indicator 52 is on (never: it is set off)
     PPLAST            B
     DPLAST            PI             5  0
     DpN                              5  0 VALUE
     C                   SETOFF                                       52
     C   52              RETURN    pN
     PPLAST            E
