      * NATIVE296: a zoned field whose characters, written as a
      * string, are not digits ('X1234'): reading it fails, with the
      * same error on both runtimes. Run by NativeRuntimeTest.
      * zonedFieldWithInvalidDigits.
      *
      * RPG notes: see NATIVE294 (RS is a string over the number RZ,
      * which has 2 decimals).
     DRAW              DS
     D  RZ                            5  2
     D  RS                            5    OVERLAY(RZ)
     DK                S              9  2
     C                   EVAL      RZ = 12
     C                   EVAL      K = RZ + 1
     C     K             DSPLY
      * 'X' is no digit: the old runtime fails to read RZ
     C                   EVAL      RS = 'X1234'
     C                   EVAL      K = RZ + 1
     C     K             DSPLY
     C                   SETON                                        LR
