      * NATIVE399: %LEN of strings the old runtime holds (fields of data
      * structures, one with occurrences, a varying one, and a variable
      * that a statement kept on the old runtime in a loop names), and
      * %CHAR of indicator values (%FOUND, NOT %FOUND, *ON, *OFF, an
      * indicator variable). Run by
      * NativeRuntimeTest.lengthsAndIndicatorsAsText, which keeps the
      * statements with KEEPS on the old runtime and expects the same
      * output on both runtimes (the old runtime's) and no other
      * statement left to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * its fields below it with their positions FROM TO in its storage,
      * OCCURS(n) = n copies of it; S = standalone variable; VARYING =
      * string of varying length; N = indicator, a boolean; DIM(n) =
      * array of n elements; INZ = initial value); C = code. EVAL =
      * assignment; %LEN = length of a string; %CHAR = value as text (an
      * indicator as 1 or 0); 'A' + B = text A followed by B; LOOKUP =
      * search of factor 1 in an array, %FOUND = whether it was found
      * (and indicator 21, in columns 75-76, set when found);
      * DO n ... ENDDO = loop n times; DSPLY = the output the test
      * asserts on; SETON LR = end of program.
     DDS1              DS
     D FX                      1      5
     D FV                             8    VARYING
     DDSO              DS                  OCCURS(2)
     D OX                      1      4
     DS                S             10    VARYING
     DKEEPS            S             10    VARYING
     DARR              S              3    DIM(3) INZ('b')
     DIND              S               N
     DR                S             60    VARYING
      * Kept on the old runtime in a loop: S stays with the old runtime.
     C                   DO        1
     C                   EVAL      KEEPS = S
     C                   ENDDO
      * Fixed fields of 5 and 4 characters, a varying field holding 3,
      * S holding 5.
      * Expected: 5 4 3 5
     C                   EVAL      FV = 'abc'
     C                   EVAL      S = 'hello'
     C                   EVAL      R = %CHAR(%LEN(FX)) + ' ' + %CHAR(%LEN(OX))
     C                             + ' ' + %CHAR(%LEN(FV)) + ' '
     C                             + %CHAR(%LEN(S))
     C     R             DSPLY
      * 'b' is found in ARR; IND is off.
      * Expected: 10100
     C     'b'           LOOKUP    ARR                                    21
     C                   EVAL      R = %CHAR(%FOUND) + %CHAR(NOT %FOUND)
     C                             + %CHAR(*ON) + %CHAR(*OFF) + %CHAR(IND)
     C     R             DSPLY
      * 'z' is not found.
      * Expected: 01
     C     'z'           LOOKUP    ARR                                    21
     C                   EVAL      R = %CHAR(%FOUND) + %CHAR(NOT %FOUND)
     C     R             DSPLY
     C                   SETON                                        LR
