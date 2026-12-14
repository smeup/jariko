      * EVAL into unlimited strings, natively. jariko declares an unlimited
      * string with the type 0 (U below): it has no fixed length. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same. RPG notes: fixed format, D = declarations; C =
      * code. EVAL = assignment; + of strings joins them (S keeps its
      * trailing blanks, being of fixed length); %TRIM = without leading and
      * trailing blanks; %CHAR = a number as a string; FOR = loop; DSPLY =
      * displayed output (what the test checks, without trailing blanks);
      * SETON LR = end of program.
     DU                S               0
     DS                S              5    INZ('ab')
     DK                S              3  0
     DR                S             80    VARYING
     C                   FOR       K = 1 TO 2
      * A literal, then a join with the blanks of S kept: [ab   x1]
     C                   EVAL      U = 'first'
     C     U             DSPLY
     C                   EVAL      U = S + 'x' + %CHAR(K)
     C                   EVAL      R = '[' + U + ']'
     C     R             DSPLY
      * A trimmed value, then a value of 41 characters
     C                   EVAL      U = %TRIM('  mid  ')
     C                   EVAL      R = '[' + U + ']'
     C     R             DSPLY
     C                   EVAL      U = S + S + S + S + S + S + S + S + 'z'
     C                   EVAL      R = '[' + U + ']'
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
