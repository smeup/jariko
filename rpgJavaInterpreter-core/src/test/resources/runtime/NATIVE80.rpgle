      * EVAL of a variable of 5 digits into one of 3: the value gets
      * more digits than its type: an error on both runtimes, before
      * the value is stored (the old runtime checks every assignment).
      * Run by NativeRuntimeTest. RPG notes: fixed format, D =
      * declarations (X: number of 3 digits; Y: of 5), C = code; EVAL =
      * assignment; FOR = loop; DSPLY = displayed output; SETON LR = end.
     DX                S              3  0
     DY                S              5  0
     DI                S             10I 0
     C                   FOR       I = 1 TO 3
     C                   EVAL      Y = 99 * I * I * I
     C                   EVAL      X = Y
     C     X             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
