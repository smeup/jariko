      * EVAL into unlimited string fields of a data structure, natively:
      * the value is computed natively and assigned as the old runtime
      * assigns it. jariko declares an unlimited string with the length 0
      * (D below, and its fields A and B): it has no fixed length. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same. RPG notes: fixed format, D = declarations (DS =
      * data structure, followed by its fields; K: number; S: string of 5;
      * R: varying string), C = code. EVAL = assignment; + of strings joins
      * them (S keeps its trailing blanks, being of fixed length); %CHAR =
      * a number as a string; *BLANK = blanks; FOR = loop; DSPLY =
      * displayed output (what the test checks); SETON LR = end of program.
     DD                DS             0
     DA                                0
     DB                                0
     DK                S              3  0
     DS                S              5    INZ('ab')
     DR                S             80    VARYING
      * Twice: the data structure blanked, then its fields assigned
     C                   FOR       K = 1 TO 2
     C                   EVAL      D = *BLANK
     C                   EVAL      A = 'first' + %CHAR(K)
     C                   EVAL      B = S + 'x'
     C                   EVAL      R = '[' + A + '][' + B + ']'
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
