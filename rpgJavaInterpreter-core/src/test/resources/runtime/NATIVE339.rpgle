      * NATIVE339: an indicator on the LEFT of a concatenation. jariko
      * adds an indicator ("1" or "0") to a string only on the right
      * ('A' + *IN21); *IN21 + 'A' fails. Run by NativeRuntimeTest.
      * indicatorOnTheLeftOfAString, which expects the same error on
      * both runtimes, after the first DSPLY ("A1").
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable, 30 = string of 30 characters); C = code; *IN21 =
      * indicator 21, SETON = set it on; EVAL = assignment; '+' between
      * strings = concatenation; DSPLY = output; SETON LR = end of
      * program.
     D R               S             30
     C                   SETON                                        21
     C                   EVAL      R = 'A' + *IN21
     C     R             DSPLY
     C                   EVAL      R = *IN21 + 'A'
     C     R             DSPLY
     C                   SETON                                        LR
