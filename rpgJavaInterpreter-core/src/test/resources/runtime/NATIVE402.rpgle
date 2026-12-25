      * NATIVE402: a string that is not a number assigned to a packed
      * field of a data structure with occurrences, named DS.FIELD. Run
      * by NativeRuntimeTest.structureTargets, which expects the same
      * output on both runtimes and no statement left to the old one.
      * jariko decodes the characters 'abc' as the bytes of the packed
      * field and shows 616.26 (expected); IBM i does not compile a
      * string assigned to a number.
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * its fields on the lines below; QUALIFIED = fields named DS.FIELD;
      * S = standalone variable; VARYING = string of varying length;
      * OCCURS(n) = n copies of the structure, OCCUR picks the current
      * one; P = packed number); C = code. EVAL = assignment; %CHAR =
      * number as text; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DFO               DS                  QUALIFIED OCCURS(2)
     D PN                             9P 2
     DR                S             20    VARYING
     C     2             OCCUR     FO
     C                   EVAL      FO.PN = 'abc'
     C                   EVAL      R = %CHAR(FO.PN)
     C     R             DSPLY
     C                   SETON                                        LR
