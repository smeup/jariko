      * DSPLY of numbers and strings, natively. Run by NativeRuntimeTest,
      * with the native runtime off and on: the output must be the same
      * (expected values in the comments). RPG notes: fixed format, D =
      * declarations (n p = n digits, p of them decimal; VARYING = only its
      * current characters), C = code. X DSPLY shows X; X DSPLY Y shows X
      * and Y joined. A negative number shows its sign after it. EVAL =
      * assignment, FOR = loop, SETON LR = end of program.
     DI                S              5  0
     DD                S              7  2
     DB                S             25  0
     DS                S              6    INZ('AB')
     DV                S              6    VARYING INZ('CD')
     DK                S              3  0
     C                   FOR       K = 1 TO 2
      * -42 shows 42-; 3.5 in 2 decimals 3.50; -0.25 shows .25-; a
      * 25-digit number (a decimal product: the parser takes no longer
      * literal); AB (the test trims the blanks it shows); CD; X and CD
     C                   EVAL      I = -42
     C     I             DSPLY
     C                   EVAL      D = 3.5
     C     D             DSPLY
     C                   EVAL      D = -0.25
     C     D             DSPLY
     C                   EVAL      B = 123456789012.0 * 10000000000000
     C     B             DSPLY
     C     S             DSPLY
     C     V             DSPLY
     C     'X'           DSPLY                   V
     C                   ENDFOR
     C                   SETON                                        LR
