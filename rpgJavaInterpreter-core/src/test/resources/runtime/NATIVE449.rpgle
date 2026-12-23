      * NATIVE449: *LOVAL, *HIVAL and *ZEROS assigned to whole data
      * structures. Run by NativeRuntimeTest.figurativeConstantsInto
      * Structures, which expects the same output on both runtimes and
      * no statement left to the old one. The old runtime keeps *ZEROS
      * itself as the value of the structure: %TRIM of it gives 0.
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * its fields on the lines that follow: length, decimals; S =
      * standalone variable; VARYING = string of varying length); C =
      * code. EVAL = assignment; *LOVAL, *HIVAL and *ZEROS = the lowest
      * value, the highest value and zeros; %TRIM = the text without
      * blanks around it; %LEN = its length; %CHAR = a value as text;
      * DSPLY = the output the test asserts on; SETON LR = end of
      * program.
     DDS2              DS
     D F1                             3
     D F2                             2
     DDS3              DS
     D G1                             2
     D G2                             3  0
     DR                S             40    VARYING
      * Expected: 5 (no blank to trim), twice
     C                   EVAL      DS2 = *LOVAL
     C                   EVAL      R = %CHAR(%LEN(%TRIM(DS2)))
     C     R             DSPLY
     C                   EVAL      DS2 = *HIVAL
     C                   EVAL      R = %CHAR(%LEN(%TRIM(DS2)))
     C     R             DSPLY
      * Expected: 0
     C                   EVAL      DS3 = *ZEROS
     C                   EVAL      R = %TRIM(DS3)
     C     R             DSPLY
     C                   SETON                                        LR
