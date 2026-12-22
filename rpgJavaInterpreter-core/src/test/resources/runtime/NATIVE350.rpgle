      * NATIVE350: an array field of a data structure passed by reference,
      * run by NativeRuntimeTest.arrayFieldParameter: the same error on both
      * runtimes, the call running natively. PDBL gets a copy of DF and
      * doubles it; giving it back to the field of DS fails in the old
      * runtime ("would conflict with an existing data definition").
      *
      * RPG notes: see NATIVE347. DS = data structure, its fields below it
      * (DH, DF and DT, one after the other in its storage; S = zoned).
     DDS               DS
     D DH                             3
     D DF                             3S 0 DIM(3)
     D DT                             3
     DR                S            100    VARYING
     DPDBL             PR
     DpA                              5  2 DIM(3)
     C                   EVAL      DH = 'ABC'
     C                   EVAL      DF(1) = 1
     C                   EVAL      DF(2) = 2
     C                   EVAL      DF(3) = 3
     C                   EVAL      DT = 'XYZ'
     C                   CALLP     PDBL(DF)
     C                   EVAL      R = DS + ' ' + %CHAR(DF(1))
     C                   EVAL      R = R + ' ' + %CHAR(DF(3))
     C     R             DSPLY
     C                   SETON                                        LR
      * PDBL: each element of pA doubled
     PPDBL             B
     DPDBL             PI
     DpA                              5  2 DIM(3)
     DK                S              5  0
     C                   FOR       K = 1 TO 3
     C                   EVAL      pA(K) = pA(K) * 2
     C                   ENDFOR
     PPDBL             E
