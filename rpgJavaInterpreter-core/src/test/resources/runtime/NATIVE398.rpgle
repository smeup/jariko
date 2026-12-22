      * NATIVE398: a data structure that holds *ZEROS added to a string:
      * the old runtime keeps the figurative constant as the value of
      * the structure, and fails on the sum. Run by
      * NativeRuntimeTest.structureHoldingZerosInAConcatenation, which
      * expects the same error on both runtimes.
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * its field below it with its positions FROM TO; S = standalone
      * variable; VARYING = string of varying length); C = code. EVAL =
      * assignment; *ZEROS = zeros; 'A' + B = text A followed by B;
      * DSPLY = the output the test asserts on; SETON LR = end of
      * program.
     DDS1              DS
     D F1                      1      3
     DR                S             20    VARYING
      * Expected: an error ("I do not know how to sum ...").
     C                   EVAL      DS1 = *ZEROS
     C                   EVAL      R = '[' + DS1 + ']'
     C     R             DSPLY
     C                   SETON                                        LR
