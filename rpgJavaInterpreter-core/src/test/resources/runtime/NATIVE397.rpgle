      * NATIVE397: whole data structures read as strings in string
      * expressions: on the right of a concatenation, in %TRIM, %TRIMR,
      * %TRIML and %SUBST, in the main program and in a procedure (a
      * structure of the program and one the procedure declares). Run by
      * NativeRuntimeTest.structuresInStringExpressions, which expects
      * the same output on both runtimes (the old runtime's) and no
      * statement left to the old runtime.
      * A data structure read as a string gives all the characters of
      * its storage (here 6 for DS1, 5 for DS2), trailing blanks too.
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * its fields below it with their positions FROM TO in the storage
      * of the structure; S = standalone variable; VARYING = string of
      * varying length); C = code. P ... B and P ... E = start and end of
      * a procedure, whose D lines are its own (local) data (PR = its
      * prototype, PI = its interface). EVAL = assignment; 'A' + B =
      * text A followed by B; %TRIM/%TRIMR/%TRIML = without the blanks
      * on both sides/on the right/on the left; %SUBST(S:start:length) =
      * part of S; CALLP = call of a procedure; DSPLY = the output the
      * test asserts on; SETON LR = end of program.
     DDS1              DS
     D F1                      1      3
     D F2                      4      6
     DDS2              DS
     D G1                      1      5
     DR                S             60    VARYING
     DV                S             10    VARYING
     DSHOW             PR
      * DS1 = 'abcde ' (F2 is 'de' and a blank). DS1 on the right of a
      * concatenation, and trimmed on the right.
      * Expected: [abcde ][abcde]
     C                   EVAL      F1 = 'abc'
     C                   EVAL      F2 = 'de'
     C                   EVAL      R = '[' + DS1 + '][' + %TRIMR(DS1) + ']'
     C     R             DSPLY
      * DS2 = '  xy ': trimmed on both sides and on the left.
      * Expected: [xy][xy ]
     C                   EVAL      G1 = '  xy'
     C                   EVAL      R = '[' + %TRIM(DS2) + '][' + %TRIML(DS2)
     C                             + ']'
     C     R             DSPLY
      * %SUBST of a structure, and a varying string on the left, which
      * keeps its trailing blank.
      * Expected: bcd|v abcde |
     C                   EVAL      V = 'v '
     C                   EVAL      R = %SUBST(DS1:2:3) + '|' + V + DS1 + '|'
     C     R             DSPLY
      * The same from a procedure (see SHOW).
      * Expected: <abcde ><12 >[2]
     C                   CALLP     SHOW()
     C                   SETON                                        LR
      * SHOW: DS1 of the program and LDS, a structure of its own.
     PSHOW             B
     DSHOW             PI
     DLDS              DS
     D L1                      1      3
     DOUT              S             30    VARYING
     C                   EVAL      L1 = '12'
     C                   EVAL      OUT = '<' + DS1 + '><' + LDS + '>['
     C                             + %SUBST(LDS:2:1) + ']'
     C     OUT           DSPLY
     PSHOW             E
