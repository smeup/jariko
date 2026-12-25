      * EVAL of *ALL'x' into string variables, natively. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same. RPG notes: fixed format, D = declarations (S5
      * and S3: fixed-length strings of 5 and 3 characters; V: varying
      * string of up to 4), C = code. *ALL'AB' = the characters AB
      * repeated to fill the whole variable; EVAL = assignment; + of
      * strings joins them; FOR = loop; DSPLY = displayed output (what the
      * test checks); SETON LR = end of program.
     DS5               S              5
     DS3               S              3
     DV                S              4    VARYING
     DK                S              3  0
     DR                S             30    VARYING
     C                   FOR       K = 1 TO 2
      * Changed first, then filled: [ABABA][xyz] in both passes
     C                   EVAL      S5 = 'q'
     C                   EVAL      S3 = 'w'
     C                   EVAL      S5 = *ALL'AB'
     C                   EVAL      S3 = *ALL'xyz1'
     C                   EVAL      R = '[' + S5 + '][' + S3 + ']'
     C     R             DSPLY
      * A pattern of one character, and a varying string (left to the
      * old runtime, which fills it to its maximum length): [-----][QQQQ]
     C                   EVAL      S5 = *ALL'-'
     C                   EVAL      V = *ALL'Q'
     C                   EVAL      R = '[' + S5 + '][' + V + ']'
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
