      * NATIVE346: an argument with more digits than its CONST parameter,
      * run by NativeRuntimeTest.constArgumentTooLong: the call fails
      * with the same error on both runtimes. SMALL takes a number of 3
      * digits; the loop passes 99, 999, then 9999, which fails.
      *
      * RPG notes: see NATIVE344. DOW c ... ENDDO = loop while c is true.
     DI                S             10I 0
     DT                S             10I 0
     DSMALL            PR            10I 0
     DpN                              3P 0 CONST
     C                   EVAL      I = 99
     C                   DOW       I < 100000
     C                   EVAL      T = T + SMALL(I)
     C                   EVAL      I = I * 10 + 9
     C                   ENDDO
     C     T             DSPLY
     C                   SETON                                        LR
      * SMALL: pN plus 1
     PSMALL            B
     DSMALL            PI            10I 0
     DpN                              3P 0 CONST
     C                   RETURN    pN + 1
     PSMALL            E
