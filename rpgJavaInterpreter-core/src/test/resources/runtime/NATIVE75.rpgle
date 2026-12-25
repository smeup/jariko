      * An increment of an integer of 20 digits beyond the largest value
      * of a long (9223372036854775807), which the old runtime holds
      * integers in: an error on both runtimes. Run by NativeRuntimeTest.
      * RPG notes: fixed format, D = declarations (X: integer of 20
      * digits), C = code; EVAL = assignment; FOR = loop; SETON LR = end.
     DX                S             20I 0
     DI                S             10I 0
     C                   EVAL      X = 9223372036854775805
     C                   FOR       I = 1 TO 3
     C                   EVAL      X = X + 1
     C                   ENDFOR
     C                   SETON                                        LR
