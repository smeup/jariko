      * NATIVE318: EVAL of the figurative constants *HIVAL, *LOVAL, *ZEROS,
      * *BLANKS and *ALL'x' into numbers of every type: zoned, packed, binary,
      * integer and unsigned, with and without decimals, and a zoned number of
      * 21 digits (more than a long holds). The old runtime coerces the
      * constant to the type of the number; the native runtime computes that
      * value once, with the old runtime's own functions, and stores it. Run by
      * NativeRuntimeTest.figurativeConstantsEvalIntoNumbers, which expects the
      * same output on both runtimes, checks that no statement runs on the old
      * runtime but the final RETURN, and that the variables hold at the end
      * the same values, of the same kind (an integer or a decimal), on both
      * runtimes.
      * B9 (9B 2) keeps its 2 decimals since issue #988 was fixed (before,
      * the old runtime read it as an integer of 9 digits: 999999999).
      * U20 (20U 0) is read from all its 8 bytes since issue #1008 was fixed
      * (before, from its first 4 only: as U10).
      *
      * RPG notes: fixed format; D lines declare data (S = a standalone
      * variable; the number before the type letter is its digits, the one
      * after it its decimals; S = zoned, P = packed, B = binary, I = integer,
      * U = unsigned; VARYING = a string whose length changes), C lines are
      * code. EVAL = assignment; Z-ADD = factor 2 into the result; MOVE =
      * factor 2 over the right of the result, MOVEL over its left (with a
      * figurative constant both assign it as EVAL does). *HIVAL, *LOVAL,
      * *ZEROS, *BLANKS and *ALL'x' are figurative constants. %CHAR = number as
      * text; EXSR = run a subroutine (BEGSR ... ENDSR); DSPLY = displayed
      * output (what the test checks); SETON LR = end of the program; RETURN =
      * end of the program too, its variables kept.
     DZ5               S              5S 0
     DZ7               S              7S 2
     DP5               S              5P 0
     DP9               S              9P 3
     DB4               S              4B 0
     DB9               S              9B 2
     DZ21              S             21S 7
     DI3               S              3I 0
     DI5               S              5I 0
     DI10              S             10I 0
     DI20              S             20I 0
     DU3               S              3U 0
     DU5               S              5U 0
     DU10              S             10U 0
     DU20              S             20U 0
     DR                S             80    VARYING
      * EVAL *HIVAL: the largest value of the declared digits (zoned, packed,
      * binary), or of the size of an integer or unsigned field. Not into U20,
      * which the old runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 99999 999999.999 9999 9999999.99 99999999999999.9999999
      * 127 32767 2147483647 9223372036854775807 255 65535 4294967295 7
     C                   EXSR      SET7
     C                   EVAL      Z5 = *HIVAL
     C                   EVAL      Z7 = *HIVAL
     C                   EVAL      P5 = *HIVAL
     C                   EVAL      P9 = *HIVAL
     C                   EVAL      B4 = *HIVAL
     C                   EVAL      B9 = *HIVAL
     C                   EVAL      Z21 = *HIVAL
     C                   EVAL      I3 = *HIVAL
     C                   EVAL      I5 = *HIVAL
     C                   EVAL      I10 = *HIVAL
     C                   EVAL      I20 = *HIVAL
     C                   EVAL      U3 = *HIVAL
     C                   EVAL      U5 = *HIVAL
     C                   EVAL      U10 = *HIVAL
     C                   EXSR      SHOW
      * EVAL *LOVAL: the smallest one (0 for an unsigned field).
      * Expected (a line too long goes on, indented):
      * -99999 -99999.99 -99999 -999999.999 -9999 -9999999.99
      *   -99999999999999.9999999
      * -128 -32768 -2147483648 -9223372036854775808 0 0 0 0
     C                   EXSR      SET7
     C                   EVAL      Z5 = *LOVAL
     C                   EVAL      Z7 = *LOVAL
     C                   EVAL      P5 = *LOVAL
     C                   EVAL      P9 = *LOVAL
     C                   EVAL      B4 = *LOVAL
     C                   EVAL      B9 = *LOVAL
     C                   EVAL      Z21 = *LOVAL
     C                   EVAL      I3 = *LOVAL
     C                   EVAL      I5 = *LOVAL
     C                   EVAL      I10 = *LOVAL
     C                   EVAL      I20 = *LOVAL
     C                   EVAL      U3 = *LOVAL
     C                   EVAL      U5 = *LOVAL
     C                   EVAL      U10 = *LOVAL
     C                   EVAL      U20 = *LOVAL
     C                   EXSR      SHOW
      * EVAL *ZEROS: zero, with the decimals of the type (.00).
      * Expected (a line too long goes on, indented):
      * 0 .00 0 .000 0 .00 .0000000
      * 0 0 0 0 0 0 0 0
     C                   EXSR      SET7
     C                   EVAL      Z5 = *ZEROS
     C                   EVAL      Z7 = *ZEROS
     C                   EVAL      P5 = *ZEROS
     C                   EVAL      P9 = *ZEROS
     C                   EVAL      B4 = *ZEROS
     C                   EVAL      B9 = *ZEROS
     C                   EVAL      Z21 = *ZEROS
     C                   EVAL      I3 = *ZEROS
     C                   EVAL      I5 = *ZEROS
     C                   EVAL      I10 = *ZEROS
     C                   EVAL      I20 = *ZEROS
     C                   EVAL      U3 = *ZEROS
     C                   EVAL      U5 = *ZEROS
     C                   EVAL      U10 = *ZEROS
     C                   EVAL      U20 = *ZEROS
     C                   EXSR      SHOW
      * EVAL *BLANKS: zero too, as CLEAR gives it.
      * Expected (a line too long goes on, indented):
      * 0 .00 0 .000 0 .00 .0000000
      * 0 0 0 0 0 0 0 0
     C                   EXSR      SET7
     C                   EVAL      Z5 = *BLANKS
     C                   EVAL      Z7 = *BLANKS
     C                   EVAL      P5 = *BLANKS
     C                   EVAL      P9 = *BLANKS
     C                   EVAL      B4 = *BLANKS
     C                   EVAL      B9 = *BLANKS
     C                   EVAL      Z21 = *BLANKS
     C                   EVAL      I3 = *BLANKS
     C                   EVAL      I5 = *BLANKS
     C                   EVAL      I10 = *BLANKS
     C                   EVAL      I20 = *BLANKS
     C                   EVAL      U3 = *BLANKS
     C                   EVAL      U5 = *BLANKS
     C                   EVAL      U10 = *BLANKS
     C                   EVAL      U20 = *BLANKS
     C                   EXSR      SHOW
      * EVAL *ALL'9': '9' repeated to the size of the type in bytes, then read
      * as the bytes of the type (packed 5 0 takes 3 bytes: 999; an integer
      * reads the character codes as binary). Not into B4, which the old
      * runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 999 99.999 7 9600515.13 99999999999999.9999999
      * 57 14649 960051513 4123389851770370361 57 14649 960051513
      *   4123389851770370361
     C                   EXSR      SET7
     C                   EVAL      Z5 = *ALL'9'
     C                   EVAL      Z7 = *ALL'9'
     C                   EVAL      P5 = *ALL'9'
     C                   EVAL      P9 = *ALL'9'
     C                   EVAL      B9 = *ALL'9'
     C                   EVAL      Z21 = *ALL'9'
     C                   EVAL      I3 = *ALL'9'
     C                   EVAL      I5 = *ALL'9'
     C                   EVAL      I10 = *ALL'9'
     C                   EVAL      I20 = *ALL'9'
     C                   EVAL      U3 = *ALL'9'
     C                   EVAL      U5 = *ALL'9'
     C                   EVAL      U10 = *ALL'9'
     C                   EVAL      U20 = *ALL'9'
     C                   EXSR      SHOW
      * EVAL *ALL'12': '12' repeated the same way. Not into B4, which the old
      * runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 12121 12121.21 121 12.121 7 8420849.13 12121212121212.1212121
      * 49 12849 842084913 3616727162632090161 49 12849 842084913
      *   3616727162632090161
     C                   EXSR      SET7
     C                   EVAL      Z5 = *ALL'12'
     C                   EVAL      Z7 = *ALL'12'
     C                   EVAL      P5 = *ALL'12'
     C                   EVAL      P9 = *ALL'12'
     C                   EVAL      B9 = *ALL'12'
     C                   EVAL      Z21 = *ALL'12'
     C                   EVAL      I3 = *ALL'12'
     C                   EVAL      I5 = *ALL'12'
     C                   EVAL      I10 = *ALL'12'
     C                   EVAL      I20 = *ALL'12'
     C                   EVAL      U3 = *ALL'12'
     C                   EVAL      U5 = *ALL'12'
     C                   EVAL      U10 = *ALL'12'
     C                   EVAL      U20 = *ALL'12'
     C                   EXSR      SHOW
      * EVAL *ALL'X': 'X' repeated: only the types that do not refuse it. Not
      * into Z5, Z7, B4, B9, Z21, which the old runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 7 7.00 58585 585858.585 7 7.00 7.0000000
      * 88 22616 1482184792 6365935209750747224 88 22616 1482184792
      *   6365935209750747224
     C                   EXSR      SET7
     C                   EVAL      P5 = *ALL'X'
     C                   EVAL      P9 = *ALL'X'
     C                   EVAL      I3 = *ALL'X'
     C                   EVAL      I5 = *ALL'X'
     C                   EVAL      I10 = *ALL'X'
     C                   EVAL      I20 = *ALL'X'
     C                   EVAL      U3 = *ALL'X'
     C                   EVAL      U5 = *ALL'X'
     C                   EVAL      U10 = *ALL'X'
     C                   EVAL      U20 = *ALL'X'
     C                   EXSR      SHOW
      * RETURN without LR: the program ends keeping its variables, which the
      * test reads.
     C                   RETURN
      * SHOW: R gets the values of the first line of numbers (zoned, packed,
      * binary, the big zoned Z21), then of the second (integer, unsigned),
      * each displayed.
     C     SHOW          BEGSR
     C                   EVAL      R = %CHAR(Z5)
     C                   EVAL      R = R + ' ' + %CHAR(Z7)
     C                   EVAL      R = R + ' ' + %CHAR(P5)
     C                   EVAL      R = R + ' ' + %CHAR(P9)
     C                   EVAL      R = R + ' ' + %CHAR(B4)
     C                   EVAL      R = R + ' ' + %CHAR(B9)
     C                   EVAL      R = R + ' ' + %CHAR(Z21)
     C     R             DSPLY
     C                   EVAL      R = %CHAR(I3)
     C                   EVAL      R = R + ' ' + %CHAR(I5)
     C                   EVAL      R = R + ' ' + %CHAR(I10)
     C                   EVAL      R = R + ' ' + %CHAR(I20)
     C                   EVAL      R = R + ' ' + %CHAR(U3)
     C                   EVAL      R = R + ' ' + %CHAR(U5)
     C                   EVAL      R = R + ' ' + %CHAR(U10)
     C                   EVAL      R = R + ' ' + %CHAR(U20)
     C     R             DSPLY
     C                   ENDSR
      * SET7: every number gets 7 first, so that each line shows what the
      * figurative constant gave it.
     C     SET7          BEGSR
     C                   EVAL      Z5 = 7
     C                   EVAL      Z7 = 7
     C                   EVAL      P5 = 7
     C                   EVAL      P9 = 7
     C                   EVAL      B4 = 7
     C                   EVAL      B9 = 7
     C                   EVAL      Z21 = 7
     C                   EVAL      I3 = 7
     C                   EVAL      I5 = 7
     C                   EVAL      I10 = 7
     C                   EVAL      I20 = 7
     C                   EVAL      U3 = 7
     C                   EVAL      U5 = 7
     C                   EVAL      U10 = 7
     C                   EVAL      U20 = 7
     C                   ENDSR
