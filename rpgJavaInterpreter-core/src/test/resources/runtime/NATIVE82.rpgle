      * %LEN of string expressions (not of a variable), natively. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same. RPG notes: fixed format, D = declarations (S:
      * fixed-length string of 10 characters; V, E, R: varying strings;
      * N: number of 3 digits), C = code. %LEN = length of a string;
      * %TRIM, %TRIML, %TRIMR = the string without blanks at both ends,
      * on the left, on the right; + of strings joins them; %CHAR = a
      * number as text; EVAL = assignment; DOW = loop while the condition
      * holds; DSPLY = displayed output (what the test checks); SETON LR =
      * end of program.
     DS                S             10
     DV                S             10    VARYING
     DE                S             10    VARYING
     DR                S             30    VARYING
     DN                S              3  0
     C                   EVAL      S = '  ab  '
     C                   EVAL      V = 'xyz'
      * Trimmed: 2, 8 without the 2 blanks on the left, 4 without the 6
      * on the right (S is ab with 2 blanks before it and 6 after)
     C                   EVAL      R = %CHAR(%LEN(%TRIM(S))) + ' ' +
     C                             %CHAR(%LEN(%TRIML(S))) + ' ' +
     C                             %CHAR(%LEN(%TRIMR(S)))
     C     R             DSPLY
      * Joined: 13 (the 10 characters of S and 3 of V), 5, 0 for the
      * empty varying string trimmed
     C                   EVAL      R = %CHAR(%LEN(S + V)) + ' ' +
     C                             %CHAR(%LEN('abc' + 'de')) + ' ' +
     C                             %CHAR(%LEN(%TRIM(E)))
     C     R             DSPLY
      * A loop on the length, as performance test MUTE10_04 does: S
      * grows by ab at each pass until its trimmed length reaches 7
      * (4 passes: abababab, of length 8)
     C                   EVAL      S = *BLANKS
     C                   EVAL      N = 0
     C                   DOW       %LEN(%TRIM(S)) < 7
     C                   EVAL      S = %TRIM(S) + 'ab'
     C                   EVAL      N = N + 1
     C                   ENDDO
     C                   EVAL      R = %CHAR(N) + ' ' + %TRIM(S)
     C     R             DSPLY
     C                   SETON                                        LR
