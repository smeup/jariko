      * An error in a procedure called by CALLP (a division by zero): the
      * same error with the native runtime off and on. Run by
      * NativeRuntimeTest. RPG notes: fixed format, D = declarations (PR
      * = prototype of a procedure, PI = its parameters; without VALUE a
      * parameter is passed by reference), C = code, P ... B / P ... E =
      * start and end of the procedure. CALLP = call of a procedure; EVAL
      * = assignment; DSPLY = displayed output; SETON LR = end of program.
     DDIVIDE           PR
     DpN                              9  0
     DpD                              9  0
     DN                S              9  0
     DZ                S              9  0
     C                   EVAL      N = 7
     C                   CALLP     DIVIDE(N:Z)
     C     N             DSPLY
     C                   SETON                                        LR
     PDIVIDE           B
     DDIVIDE           PI
     DpN                              9  0
     DpD                              9  0
     C                   EVAL      pN = pN / pD
     PDIVIDE           E
