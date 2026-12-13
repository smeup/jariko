      * %INT of an integer variable, in a loop that runs natively: the
      * old runtime refuses it, and the native runtime fails with the same
      * error. Run by NativeRuntimeTest (intOfInteger). RPG notes: see
      * NATIVE19; %INT = integer part of a number or of a string.
     D I               S             10I 0
     D X               S             10I 0
     C                   FOR       I = 1 TO 2
     C                   EVAL      X = %INT(I)
     C                   ENDFOR
     C     X             DSPLY
     C                   SETON                                        LR
