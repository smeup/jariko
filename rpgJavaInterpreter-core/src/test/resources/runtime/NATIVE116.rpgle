      * NATIVE116: a GOTO in a procedure to a TAG the procedure does not
      * have is an error, the same on both runtimes ("Cannot find TAG"). Run
      * by NativeRuntimeTest.gotoToAMissingTagInAProcedure, which compares
      * the errors of the two runtimes.
      *
      * RPG notes: fixed format; D = declarations (10I 0 = integer; PR/PI =
      * prototype/interface of a procedure; VALUE = parameter by value); C =
      * code; P ... B / P ... E = the procedure. TAG names a place, GOTO
      * jumps there; DOW/ENDDO = loop while; EVAL = assignment; RETURN = the
      * value of the procedure; DSPLY = output; SETON LR = end of program.
     DR                S             10I 0
     DNOTAG            PR            10I 0
     DpN                             10I 0 VALUE
      * The call fails: R is never shown.
     C                   EVAL      R = NOTAG(3)
     C     R             DSPLY
     C                   SETON                                        LR
      * NOTAG counts K up to pN in a loop, then jumps to a missing TAG.
     PNOTAG            B
     DNOTAG            PI            10I 0
     DpN                             10I 0 VALUE
     DK                S             10I 0
     C                   EVAL      K = 0
     C                   DOW       K < pN
     C                   EVAL      K = K + 1
     C                   ENDDO
     C                   GOTO      NOWHERE
     C     THERE         TAG
     C                   RETURN    K
     PNOTAG            E
