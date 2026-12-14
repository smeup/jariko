      * Increments of an integer of 20 digits, more than a long of 18
      * digits that the native runtime holds directly, and %EDITC of it
      * into an array element, natively. Run by NativeRuntimeTest, with
      * the native runtime off and on: the output must be the same. RPG
      * notes: fixed format, D = declarations (X: integer of 20 digits;
      * ARR: array of 3 strings of 20 characters), C = code. EVAL =
      * assignment; X += 1 adds 1 to X; %EDITC(X:'K') = X edited with
      * thousands separators, padded with blanks to the width of X; %TRIM
      * removes them; ARR(I) = element I; + of strings joins them; FOR =
      * loop; DSPLY = displayed output (what the test checks); SETON LR =
      * end of program.
     DX                S             20I 0
     DI                S             10I 0
     DARR              S             20    DIM(3)
     DR                S             40    VARYING
     C                   EVAL      X = 9999
     C                   FOR       I = 1 TO 3
     C                   EVAL      X = X + 1
     C                   EVAL      X += 1000
     C                   EVAL      ARR(I) = 'E ' + %TRIM(%EDITC(X:'K'))
     C                   ENDFOR
      * 11000, 12001 and 13002, edited: E 11,000 E 12,001 E 13,002
     C                   EVAL      R = %TRIMR(ARR(1)) + ' ' + %TRIMR(ARR(2))
     C     R             DSPLY
     C                   EVAL      R = %TRIMR(ARR(3))
     C     R             DSPLY
      * The largest value of a long, 9223372036854775807, reached by an
      * increment (NATIVE75 goes one further: an error)
     C                   EVAL      X = 9223372036854775806
     C                   EVAL      X = X + 1
     C                   EVAL      R = %CHAR(X)
     C     R             DSPLY
     C                   SETON                                        LR
