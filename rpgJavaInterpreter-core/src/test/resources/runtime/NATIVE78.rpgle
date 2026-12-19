      * The index of a FOR loop that goes past 9: the index gets
      * more digits than its type: an error on both runtimes, before
      * the value is stored (the old runtime checks every assignment).
      * Run by NativeRuntimeTest. RPG notes: fixed format, D =
      * declarations (I: number of 1 digit), C = code; FOR I = 1 TO 12 =
      * loop with I from 1 to 12; DSPLY = displayed output; SETON LR =
      * end.
     DI                S              1  0
     C                   FOR       I = 1 TO 12
     C     I             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
