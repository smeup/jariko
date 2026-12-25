      * NATIVE367: an array returned by a procedure whose elements do not
      * fit the array it is assigned to, run by
      * NativeRuntimeTest.arrayReturnedTooLong, which expects the same
      * error on both runtimes, natively.
      *
      * RPG notes: see NATIVE366.
     DND               S              2  0 DIM(3)
     DPSQ              PR             5  2 DIM(3)
     DpN                              5  0 VALUE
      * PSQ(400) gives 100.00 200.00 300.00: too long for ND (2 digits)
     C                   EVAL      ND = PSQ(400)
     C     ND(1)         DSPLY
     C                   SETON                                        LR
      * PSQ: a local array with pN * K / 4 in element K
     PPSQ              B
     DPSQ              PI             5  2 DIM(3)
     DpN                              5  0 VALUE
     DL                S              5  2 DIM(3)
     DI                S              5  0
     C                   FOR       I = 1 TO 3
     C                   EVAL      L(I) = pN * I / 4
     C                   ENDFOR
     C                   RETURN    L
     PPSQ              E
