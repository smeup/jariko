      * NATIVE447: unlimited strings read by %INT, %DEC and %LEN,
      * assigned to an unlimited field named with its data structure
      * (DS.FIELD), and *BLANKS, *ON and *OFF assigned to unlimited
      * strings. Run by NativeRuntimeTest.unlimitedStringsInBuiltInFunctions
      * AndConstants, which expects the same output on both runtimes and
      * only the statements that read DS.U left to the old one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length, decimals; a length of 0 = an unlimited string,
      * of any length; DS = data structure, its fields on the lines that
      * follow; QUALIFIED = its fields named DS.FIELD); C = code. EVAL =
      * assignment; %INT = integer part; %DEC(s:digits:decimals) = s as a
      * number; %LEN = length; *BLANKS = blanks; *ON and *OFF = the
      * indicator values '1' and '0'; %CHAR = a value as text; + joins
      * strings; DSPLY = the output the test asserts on; SETON LR = end of
      * program.
     DU                S               0
     DI                S             10  0
     DD                S              5  2
     DDS               DS                  QUALIFIED
     D F                             10    INZ('field')
     D U                               0
     DR                S             60    VARYING
      * %INT, %DEC and %LEN of U. Expected: 1234|1.50|4
     C                   EVAL      U = '1234'
     C                   EVAL      I = %INT(U)
     C                   EVAL      R = %CHAR(I)
     C                   EVAL      U = '1.5'
     C                   EVAL      D = %DEC(U:5:2)
     C                   EVAL      R = R + '|' + %CHAR(D)
     C                   EVAL      U = '1234'
     C                   EVAL      I = %LEN(U)
     C                   EVAL      R = R + '|' + %CHAR(I)
     C     R             DSPLY
      * A literal, *BLANKS and *ON into DS.U. The native runtime does not
      * read an unlimited DS.FIELD: the statements that read DS.U stay on
      * the old runtime. Expected: [abc][][1]
     C                   EVAL      DS.U = 'abc'
     C                   EVAL      R = '[' + DS.U + ']'
     C                   EVAL      DS.U = *BLANKS
     C                   EVAL      R = R + '[' + DS.U + ']'
     C                   EVAL      DS.U = *ON
     C                   EVAL      R = R + '[' + DS.U + ']'
     C     R             DSPLY
      * *BLANKS into U, then concatenated to 'x', and *OFF into U.
      * Expected: [x][0]
     C                   EVAL      U = *BLANKS
     C                   EVAL      U = U + 'x'
     C                   EVAL      R = '[' + U + ']'
     C                   EVAL      U = *OFF
     C                   EVAL      R = R + '[' + U + ']'
     C     R             DSPLY
     C                   SETON                                        LR
