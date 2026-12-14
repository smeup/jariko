      * The index of a DO loop that goes past 9: the index gets
      * more digits than its type: an error on both runtimes, before
      * the value is stored (the old runtime checks every assignment).
      * Run by NativeRuntimeTest. RPG notes: fixed format, D =
      * declarations (I: number of 1 digit), C = code; 12 DO I = loop
      * with I from 1 to 12; DSPLY = displayed output; SETON LR = end.
     DI                S              1  0
     C     1             DO        12            I
     C     I             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
