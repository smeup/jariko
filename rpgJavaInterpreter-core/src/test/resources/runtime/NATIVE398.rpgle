      * NATIVE398: a data structure assigned *ZEROS added to a string:
      * the structure is filled with zeros. Run by
      * NativeRuntimeTest.structureHoldingZerosInAConcatenation, which
      * expects the same output on both runtimes.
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
      * Expected: [000]
     C                   EVAL      DS1 = *ZEROS
     C                   EVAL      R = '[' + DS1 + ']'
     C     R             DSPLY
     C                   SETON                                        LR
