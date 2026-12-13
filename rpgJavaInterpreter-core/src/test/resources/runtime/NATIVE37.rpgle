      * LOOKUP from element 0, before the first: the same error on the
      * old and the native runtime (NativeRuntimeTest). RPG notes: see
      * NATIVE36.rpgle; FOR = loop, so that the program runs natively.
     DARR              S              1    DIM(10)
     DI                S              3  0
     DN                S              3  0
     C                   FOR       N = 1 TO 3
     C                   ENDFOR
     C                   EVAL      I = 0
     C     'A'           LOOKUP    ARR(I)                                 22
     C                   SETON                                        LR
