      * EVAL of a decimal sum, inside a loop: the sum gets more digits
      * than its type: an error on both runtimes, before the value is
      * stored (the old runtime checks every assignment). Run by
      * NativeRuntimeTest. RPG notes: fixed format, D = declarations (X:
      * number of 5 digits, 2 of them decimals), C = code; EVAL =
      * assignment; FOR = loop; DSPLY = displayed output; SETON LR = end.
     DX                S              5  2
     DI                S             10I 0
     C                   EVAL      X = 999.97
     C                   FOR       I = 1 TO 3
     C                   EVAL      X = X + 0.02
     C     X             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
