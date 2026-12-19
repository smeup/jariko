      * EVAL of a sum into a variable, inside a loop: the sum gets
      * more digits than its type: an error on both runtimes, before
      * the value is stored (the old runtime checks every assignment).
      * Run by NativeRuntimeTest. RPG notes: fixed format, D =
      * declarations (X: number of 5 digits), C = code; EVAL =
      * assignment; FOR = loop; DSPLY = displayed output; SETON LR = end.
     DX                S              5  0
     DI                S             10I 0
     C                   EVAL      X = 99997
     C                   FOR       I = 1 TO 3
     C                   EVAL      X = X + 2
     C     X             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
