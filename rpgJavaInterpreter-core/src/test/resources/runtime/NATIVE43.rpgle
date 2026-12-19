      * LOOKUP whose index variable is too small for the index found: the
      * same error on the old and the native runtime (NativeRuntimeTest).
      * RPG notes: see NATIVE36.rpgle. I has one digit, Q is the 12th
      * element; FOR = loop, so that the program runs natively.
     DARR              S              1    DIM(12)
     DI                S              1  0
     DN                S              3  0
     C                   FOR       N = 1 TO 3
     C                   ENDFOR
     C                   EVAL      ARR(12) = 'Q'
     C                   EVAL      I = 1
     C     'Q'           LOOKUP    ARR(I)                                 22
     C                   SETON                                        LR
