      * An argument with more digits than its parameter: the call fails
      * with the same error on both runtimes. Run by NativeRuntimeTest
      * (argumentTooLong). RPG notes: see NATIVE16. SMALL takes a number
      * of 3 digits; the loop passes 99, 999, then 9999, which fails.
     D I               S             10I 0
     D T               S             10I 0
     DSMALL            PR            10I 0
     D pN                             3P 0 VALUE
     C                   EVAL      I = 99
     C                   DOW       I < 100000
     C                   EVAL      T = T + SMALL(I)
     C                   EVAL      I = I * 10 + 9
     C                   ENDDO
     C     T             DSPLY
     C                   SETON                                        LR
      * pN plus 1
     PSMALL            B
     DSMALL            PI            10I 0
     D pN                             3P 0 VALUE
     C                   RETURN    pN + 1
     PSMALL            E
