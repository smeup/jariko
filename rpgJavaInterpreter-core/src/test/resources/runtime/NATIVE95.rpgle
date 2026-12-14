      * %TIMESTAMP of a string that is not a timestamp: the same error with
      * the native runtime as with the old one. Run by NativeRuntimeTest.
      * RPG notes: fixed format, D = declarations (Z: timestamp; S: string),
      * C = code. %TIMESTAMP = the timestamp a string gives; EVAL =
      * assignment; SETON LR = end of program.
     DT                S               Z
     DS                S             26    INZ('not a timestamp')
     C                   EVAL      T = %TIMESTAMP(S)
     C                   SETON                                        LR
