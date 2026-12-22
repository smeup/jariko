      * NATIVE370: an array returned by a procedure whose elements do not
      * fit the array of the procedure it is assigned to, run by
      * NativeRuntimeTest.arrayReturnedTooLongInProcedure, which expects
      * the same error on both runtimes, natively.
      *
      * RPG notes: see NATIVE366 and NATIVE369.
     DPSQ              PR             5  2 DIM(3)
     DpN                              5  0 VALUE
     DPUSE             PR             5  0
     DY                S              5  0
      * PUSE assigns PSQ(400) (100.00 200.00 300.00) to its local array
      * of 2 digits: too long
     C                   EVAL      Y = PUSE()
     C     Y             DSPLY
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
      * PUSE: PSQ(400) assigned to a local array of 2 digits
     PPUSE             B
     DPUSE             PI             5  0
     DND               S              2  0 DIM(3)
     C                   EVAL      ND = PSQ(400)
     C                   RETURN    ND(1)
     PPUSE             E
