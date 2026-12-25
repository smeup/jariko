      * NATIVE158: SUBST of more characters than the value has, in a
      * procedure that runs natively, in a loop: the same error on both
      * runtimes (at K = 5, 3 characters from the 5th of 6). Run by
      * NativeRuntimeTest.substBeyondValueInProcedure. RPG notes: see
      * NATIVE156 (SUBST, procedures, DO loops).
     DS                S              6    INZ('abcdef')
     DR                S             80    VARYING
     DCUT              PR            80    VARYING
     C                   EVAL      R = CUT()
     C     R             DSPLY
     C                   SETON                                        LR
      * CUT(): 3 characters of S from K into X, for K from 1 to 6
     PCUT              B
     DCUT              PI            80    VARYING
     DK                S             10I 0
     DX                S              6
     C                   DO        6             K
     C     3             SUBST     S:K           X
     C                   ENDDO
     C                   RETURN    X
     PCUT              E
