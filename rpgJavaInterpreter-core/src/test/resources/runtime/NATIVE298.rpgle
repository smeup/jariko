      * NATIVE298: a packed field whose bytes, written as a string,
      * are no packed digits ('Z1?': x'5A313F', the half byte A is no
      * digit, the last F is the sign): reading it fails, with the
      * same error on both runtimes. Run by NativeRuntimeTest.
      * packedFieldWithInvalidDigits.
      *
      * RPG notes: see NATIVE294 (RPS is a string over the packed
      * number RP).
     DRAW              DS
     D  RP                            5P 0
     D  RPS                           3    OVERLAY(RP)
     DK                S              9  0
     C                   EVAL      RP = -12
     C                   EVAL      K = RP + 1
     C     K             DSPLY
      * x'5A' holds the half byte A: the old runtime fails to read RP
     C                   EVAL      RPS = 'Z1?'
     C                   EVAL      K = RP + 1
     C     K             DSPLY
     C                   SETON                                        LR
