      * NATIVE319: Z-ADD, MOVE and MOVEL of the figurative constants into
      * numbers of every type, as NATIVE318 for EVAL (the same numbers, the
      * same values: Z-ADD, MOVE and MOVEL assign a figurative constant as EVAL
      * does). Run by NativeRuntimeTest.figurativeConstantsZAddMoveIntoNumbers,
      * which expects the same output on both runtimes and checks that no
      * statement runs on the old runtime.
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
      * Z-ADD *HIVAL: the largest value of the declared digits (zoned, packed,
      * binary), or of the size of an integer or unsigned field. Not into U20,
      * which the old runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 99999 999999.999 9999 999999999 99999999999999.9999999
      * 127 32767 2147483647 9223372036854775807 255 65535 4294967295 7
     C                   EXSR      SET7
     C                   Z-ADD     *HIVAL        Z5
     C                   Z-ADD     *HIVAL        Z7
     C                   Z-ADD     *HIVAL        P5
     C                   Z-ADD     *HIVAL        P9
     C                   Z-ADD     *HIVAL        B4
     C                   Z-ADD     *HIVAL        B9
     C                   Z-ADD     *HIVAL        Z21
     C                   Z-ADD     *HIVAL        I3
     C                   Z-ADD     *HIVAL        I5
     C                   Z-ADD     *HIVAL        I10
     C                   Z-ADD     *HIVAL        I20
     C                   Z-ADD     *HIVAL        U3
     C                   Z-ADD     *HIVAL        U5
     C                   Z-ADD     *HIVAL        U10
     C                   EXSR      SHOW
      * Z-ADD *LOVAL: the smallest one (0 for an unsigned field).
      * Expected (a line too long goes on, indented):
      * -99999 -99999.99 -99999 -999999.999 -9999 -999999999
      *   -99999999999999.9999999
      * -128 -32768 -2147483648 -9223372036854775808 0 0 0 0
     C                   EXSR      SET7
     C                   Z-ADD     *LOVAL        Z5
     C                   Z-ADD     *LOVAL        Z7
     C                   Z-ADD     *LOVAL        P5
     C                   Z-ADD     *LOVAL        P9
     C                   Z-ADD     *LOVAL        B4
     C                   Z-ADD     *LOVAL        B9
     C                   Z-ADD     *LOVAL        Z21
     C                   Z-ADD     *LOVAL        I3
     C                   Z-ADD     *LOVAL        I5
     C                   Z-ADD     *LOVAL        I10
     C                   Z-ADD     *LOVAL        I20
     C                   Z-ADD     *LOVAL        U3
     C                   Z-ADD     *LOVAL        U5
     C                   Z-ADD     *LOVAL        U10
     C                   Z-ADD     *LOVAL        U20
     C                   EXSR      SHOW
      * Z-ADD *ZEROS: zero, with the decimals of the type (.00).
      * Expected (a line too long goes on, indented):
      * 0 .00 0 .000 0 0 .0000000
      * 0 0 0 0 0 0 0 0
     C                   EXSR      SET7
     C                   Z-ADD     *ZEROS        Z5
     C                   Z-ADD     *ZEROS        Z7
     C                   Z-ADD     *ZEROS        P5
     C                   Z-ADD     *ZEROS        P9
     C                   Z-ADD     *ZEROS        B4
     C                   Z-ADD     *ZEROS        B9
     C                   Z-ADD     *ZEROS        Z21
     C                   Z-ADD     *ZEROS        I3
     C                   Z-ADD     *ZEROS        I5
     C                   Z-ADD     *ZEROS        I10
     C                   Z-ADD     *ZEROS        I20
     C                   Z-ADD     *ZEROS        U3
     C                   Z-ADD     *ZEROS        U5
     C                   Z-ADD     *ZEROS        U10
     C                   Z-ADD     *ZEROS        U20
     C                   EXSR      SHOW
      * Z-ADD *BLANKS: zero too, as CLEAR gives it.
      * Expected (a line too long goes on, indented):
      * 0 .00 0 .000 0 0 .0000000
      * 0 0 0 0 0 0 0 0
     C                   EXSR      SET7
     C                   Z-ADD     *BLANKS       Z5
     C                   Z-ADD     *BLANKS       Z7
     C                   Z-ADD     *BLANKS       P5
     C                   Z-ADD     *BLANKS       P9
     C                   Z-ADD     *BLANKS       B4
     C                   Z-ADD     *BLANKS       B9
     C                   Z-ADD     *BLANKS       Z21
     C                   Z-ADD     *BLANKS       I3
     C                   Z-ADD     *BLANKS       I5
     C                   Z-ADD     *BLANKS       I10
     C                   Z-ADD     *BLANKS       I20
     C                   Z-ADD     *BLANKS       U3
     C                   Z-ADD     *BLANKS       U5
     C                   Z-ADD     *BLANKS       U10
     C                   Z-ADD     *BLANKS       U20
     C                   EXSR      SHOW
      * Z-ADD *ALL'9': '9' repeated to the size of the type in bytes, then read
      * as the bytes of the type (packed 5 0 takes 3 bytes: 999; an integer
      * reads the character codes as binary). Not into B4, which the old
      * runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 999 99.999 7 960051513 99999999999999.9999999
      * 57 14649 960051513 4123389851770370361 57 14649 960051513 960051513
     C                   EXSR      SET7
     C                   Z-ADD     *ALL'9'       Z5
     C                   Z-ADD     *ALL'9'       Z7
     C                   Z-ADD     *ALL'9'       P5
     C                   Z-ADD     *ALL'9'       P9
     C                   Z-ADD     *ALL'9'       B9
     C                   Z-ADD     *ALL'9'       Z21
     C                   Z-ADD     *ALL'9'       I3
     C                   Z-ADD     *ALL'9'       I5
     C                   Z-ADD     *ALL'9'       I10
     C                   Z-ADD     *ALL'9'       I20
     C                   Z-ADD     *ALL'9'       U3
     C                   Z-ADD     *ALL'9'       U5
     C                   Z-ADD     *ALL'9'       U10
     C                   Z-ADD     *ALL'9'       U20
     C                   EXSR      SHOW
      * Z-ADD *ALL'12': '12' repeated the same way. Not into B4, which the old
      * runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 12121 12121.21 121 12.121 7 842084913 12121212121212.1212121
      * 49 12849 842084913 3616727162632090161 49 12849 842084913 842084913
     C                   EXSR      SET7
     C                   Z-ADD     *ALL'12'      Z5
     C                   Z-ADD     *ALL'12'      Z7
     C                   Z-ADD     *ALL'12'      P5
     C                   Z-ADD     *ALL'12'      P9
     C                   Z-ADD     *ALL'12'      B9
     C                   Z-ADD     *ALL'12'      Z21
     C                   Z-ADD     *ALL'12'      I3
     C                   Z-ADD     *ALL'12'      I5
     C                   Z-ADD     *ALL'12'      I10
     C                   Z-ADD     *ALL'12'      I20
     C                   Z-ADD     *ALL'12'      U3
     C                   Z-ADD     *ALL'12'      U5
     C                   Z-ADD     *ALL'12'      U10
     C                   Z-ADD     *ALL'12'      U20
     C                   EXSR      SHOW
      * Z-ADD *ALL'X': 'X' repeated: only the types that do not refuse it. Not
      * into Z5, Z7, B4, B9, Z21, which the old runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 7 7.00 58585 585858.585 7 7 7.0000000
      * 88 22616 1482184792 6365935209750747224 88 22616 1482184792 1482184792
     C                   EXSR      SET7
     C                   Z-ADD     *ALL'X'       P5
     C                   Z-ADD     *ALL'X'       P9
     C                   Z-ADD     *ALL'X'       I3
     C                   Z-ADD     *ALL'X'       I5
     C                   Z-ADD     *ALL'X'       I10
     C                   Z-ADD     *ALL'X'       I20
     C                   Z-ADD     *ALL'X'       U3
     C                   Z-ADD     *ALL'X'       U5
     C                   Z-ADD     *ALL'X'       U10
     C                   Z-ADD     *ALL'X'       U20
     C                   EXSR      SHOW
      * MOVE *HIVAL: the largest value of the declared digits (zoned, packed,
      * binary), or of the size of an integer or unsigned field. Not into U20,
      * which the old runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 99999 999999.999 9999 999999999 99999999999999.9999999
      * 127 32767 2147483647 9223372036854775807 255 65535 4294967295 7
     C                   EXSR      SET7
     C                   MOVE      *HIVAL        Z5
     C                   MOVE      *HIVAL        Z7
     C                   MOVE      *HIVAL        P5
     C                   MOVE      *HIVAL        P9
     C                   MOVE      *HIVAL        B4
     C                   MOVE      *HIVAL        B9
     C                   MOVE      *HIVAL        Z21
     C                   MOVE      *HIVAL        I3
     C                   MOVE      *HIVAL        I5
     C                   MOVE      *HIVAL        I10
     C                   MOVE      *HIVAL        I20
     C                   MOVE      *HIVAL        U3
     C                   MOVE      *HIVAL        U5
     C                   MOVE      *HIVAL        U10
     C                   EXSR      SHOW
      * MOVE *LOVAL: the smallest one (0 for an unsigned field).
      * Expected (a line too long goes on, indented):
      * -99999 -99999.99 -99999 -999999.999 -9999 -999999999
      *   -99999999999999.9999999
      * -128 -32768 -2147483648 -9223372036854775808 0 0 0 0
     C                   EXSR      SET7
     C                   MOVE      *LOVAL        Z5
     C                   MOVE      *LOVAL        Z7
     C                   MOVE      *LOVAL        P5
     C                   MOVE      *LOVAL        P9
     C                   MOVE      *LOVAL        B4
     C                   MOVE      *LOVAL        B9
     C                   MOVE      *LOVAL        Z21
     C                   MOVE      *LOVAL        I3
     C                   MOVE      *LOVAL        I5
     C                   MOVE      *LOVAL        I10
     C                   MOVE      *LOVAL        I20
     C                   MOVE      *LOVAL        U3
     C                   MOVE      *LOVAL        U5
     C                   MOVE      *LOVAL        U10
     C                   MOVE      *LOVAL        U20
     C                   EXSR      SHOW
      * MOVE *ZEROS: zero, with the decimals of the type (.00).
      * Expected (a line too long goes on, indented):
      * 0 .00 0 .000 0 0 .0000000
      * 0 0 0 0 0 0 0 0
     C                   EXSR      SET7
     C                   MOVE      *ZEROS        Z5
     C                   MOVE      *ZEROS        Z7
     C                   MOVE      *ZEROS        P5
     C                   MOVE      *ZEROS        P9
     C                   MOVE      *ZEROS        B4
     C                   MOVE      *ZEROS        B9
     C                   MOVE      *ZEROS        Z21
     C                   MOVE      *ZEROS        I3
     C                   MOVE      *ZEROS        I5
     C                   MOVE      *ZEROS        I10
     C                   MOVE      *ZEROS        I20
     C                   MOVE      *ZEROS        U3
     C                   MOVE      *ZEROS        U5
     C                   MOVE      *ZEROS        U10
     C                   MOVE      *ZEROS        U20
     C                   EXSR      SHOW
      * MOVE *BLANKS: zero too, as CLEAR gives it.
      * Expected (a line too long goes on, indented):
      * 0 .00 0 .000 0 0 .0000000
      * 0 0 0 0 0 0 0 0
     C                   EXSR      SET7
     C                   MOVE      *BLANKS       Z5
     C                   MOVE      *BLANKS       Z7
     C                   MOVE      *BLANKS       P5
     C                   MOVE      *BLANKS       P9
     C                   MOVE      *BLANKS       B4
     C                   MOVE      *BLANKS       B9
     C                   MOVE      *BLANKS       Z21
     C                   MOVE      *BLANKS       I3
     C                   MOVE      *BLANKS       I5
     C                   MOVE      *BLANKS       I10
     C                   MOVE      *BLANKS       I20
     C                   MOVE      *BLANKS       U3
     C                   MOVE      *BLANKS       U5
     C                   MOVE      *BLANKS       U10
     C                   MOVE      *BLANKS       U20
     C                   EXSR      SHOW
      * MOVE *ALL'9': '9' repeated to the size of the type in bytes, then read
      * as the bytes of the type (packed 5 0 takes 3 bytes: 999; an integer
      * reads the character codes as binary). Not into B4, which the old
      * runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 999 99.999 7 960051513 99999999999999.9999999
      * 57 14649 960051513 4123389851770370361 57 14649 960051513 960051513
     C                   EXSR      SET7
     C                   MOVE      *ALL'9'       Z5
     C                   MOVE      *ALL'9'       Z7
     C                   MOVE      *ALL'9'       P5
     C                   MOVE      *ALL'9'       P9
     C                   MOVE      *ALL'9'       B9
     C                   MOVE      *ALL'9'       Z21
     C                   MOVE      *ALL'9'       I3
     C                   MOVE      *ALL'9'       I5
     C                   MOVE      *ALL'9'       I10
     C                   MOVE      *ALL'9'       I20
     C                   MOVE      *ALL'9'       U3
     C                   MOVE      *ALL'9'       U5
     C                   MOVE      *ALL'9'       U10
     C                   MOVE      *ALL'9'       U20
     C                   EXSR      SHOW
      * MOVE *ALL'12': '12' repeated the same way. Not into B4, which the old
      * runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 12121 12121.21 121 12.121 7 842084913 12121212121212.1212121
      * 49 12849 842084913 3616727162632090161 49 12849 842084913 842084913
     C                   EXSR      SET7
     C                   MOVE      *ALL'12'      Z5
     C                   MOVE      *ALL'12'      Z7
     C                   MOVE      *ALL'12'      P5
     C                   MOVE      *ALL'12'      P9
     C                   MOVE      *ALL'12'      B9
     C                   MOVE      *ALL'12'      Z21
     C                   MOVE      *ALL'12'      I3
     C                   MOVE      *ALL'12'      I5
     C                   MOVE      *ALL'12'      I10
     C                   MOVE      *ALL'12'      I20
     C                   MOVE      *ALL'12'      U3
     C                   MOVE      *ALL'12'      U5
     C                   MOVE      *ALL'12'      U10
     C                   MOVE      *ALL'12'      U20
     C                   EXSR      SHOW
      * MOVE *ALL'X': 'X' repeated: only the types that do not refuse it. Not
      * into Z5, Z7, B4, B9, Z21, which the old runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 7 7.00 58585 585858.585 7 7 7.0000000
      * 88 22616 1482184792 6365935209750747224 88 22616 1482184792 1482184792
     C                   EXSR      SET7
     C                   MOVE      *ALL'X'       P5
     C                   MOVE      *ALL'X'       P9
     C                   MOVE      *ALL'X'       I3
     C                   MOVE      *ALL'X'       I5
     C                   MOVE      *ALL'X'       I10
     C                   MOVE      *ALL'X'       I20
     C                   MOVE      *ALL'X'       U3
     C                   MOVE      *ALL'X'       U5
     C                   MOVE      *ALL'X'       U10
     C                   MOVE      *ALL'X'       U20
     C                   EXSR      SHOW
      * MOVEL *HIVAL: the largest value of the declared digits (zoned, packed,
      * binary), or of the size of an integer or unsigned field. Not into U20,
      * which the old runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 99999 999999.999 9999 999999999 99999999999999.9999999
      * 127 32767 2147483647 9223372036854775807 255 65535 4294967295 7
     C                   EXSR      SET7
     C                   MOVEL     *HIVAL        Z5
     C                   MOVEL     *HIVAL        Z7
     C                   MOVEL     *HIVAL        P5
     C                   MOVEL     *HIVAL        P9
     C                   MOVEL     *HIVAL        B4
     C                   MOVEL     *HIVAL        B9
     C                   MOVEL     *HIVAL        Z21
     C                   MOVEL     *HIVAL        I3
     C                   MOVEL     *HIVAL        I5
     C                   MOVEL     *HIVAL        I10
     C                   MOVEL     *HIVAL        I20
     C                   MOVEL     *HIVAL        U3
     C                   MOVEL     *HIVAL        U5
     C                   MOVEL     *HIVAL        U10
     C                   EXSR      SHOW
      * MOVEL *LOVAL: the smallest one (0 for an unsigned field).
      * Expected (a line too long goes on, indented):
      * -99999 -99999.99 -99999 -999999.999 -9999 -999999999
      *   -99999999999999.9999999
      * -128 -32768 -2147483648 -9223372036854775808 0 0 0 0
     C                   EXSR      SET7
     C                   MOVEL     *LOVAL        Z5
     C                   MOVEL     *LOVAL        Z7
     C                   MOVEL     *LOVAL        P5
     C                   MOVEL     *LOVAL        P9
     C                   MOVEL     *LOVAL        B4
     C                   MOVEL     *LOVAL        B9
     C                   MOVEL     *LOVAL        Z21
     C                   MOVEL     *LOVAL        I3
     C                   MOVEL     *LOVAL        I5
     C                   MOVEL     *LOVAL        I10
     C                   MOVEL     *LOVAL        I20
     C                   MOVEL     *LOVAL        U3
     C                   MOVEL     *LOVAL        U5
     C                   MOVEL     *LOVAL        U10
     C                   MOVEL     *LOVAL        U20
     C                   EXSR      SHOW
      * MOVEL *ZEROS: zero, with the decimals of the type (.00).
      * Expected (a line too long goes on, indented):
      * 0 .00 0 .000 0 0 .0000000
      * 0 0 0 0 0 0 0 0
     C                   EXSR      SET7
     C                   MOVEL     *ZEROS        Z5
     C                   MOVEL     *ZEROS        Z7
     C                   MOVEL     *ZEROS        P5
     C                   MOVEL     *ZEROS        P9
     C                   MOVEL     *ZEROS        B4
     C                   MOVEL     *ZEROS        B9
     C                   MOVEL     *ZEROS        Z21
     C                   MOVEL     *ZEROS        I3
     C                   MOVEL     *ZEROS        I5
     C                   MOVEL     *ZEROS        I10
     C                   MOVEL     *ZEROS        I20
     C                   MOVEL     *ZEROS        U3
     C                   MOVEL     *ZEROS        U5
     C                   MOVEL     *ZEROS        U10
     C                   MOVEL     *ZEROS        U20
     C                   EXSR      SHOW
      * MOVEL *BLANKS: zero too, as CLEAR gives it.
      * Expected (a line too long goes on, indented):
      * 0 .00 0 .000 0 0 .0000000
      * 0 0 0 0 0 0 0 0
     C                   EXSR      SET7
     C                   MOVEL     *BLANKS       Z5
     C                   MOVEL     *BLANKS       Z7
     C                   MOVEL     *BLANKS       P5
     C                   MOVEL     *BLANKS       P9
     C                   MOVEL     *BLANKS       B4
     C                   MOVEL     *BLANKS       B9
     C                   MOVEL     *BLANKS       Z21
     C                   MOVEL     *BLANKS       I3
     C                   MOVEL     *BLANKS       I5
     C                   MOVEL     *BLANKS       I10
     C                   MOVEL     *BLANKS       I20
     C                   MOVEL     *BLANKS       U3
     C                   MOVEL     *BLANKS       U5
     C                   MOVEL     *BLANKS       U10
     C                   MOVEL     *BLANKS       U20
     C                   EXSR      SHOW
      * MOVEL *ALL'9': '9' repeated to the size of the type in bytes, then read
      * as the bytes of the type (packed 5 0 takes 3 bytes: 999; an integer
      * reads the character codes as binary). Not into B4, which the old
      * runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 999 99.999 7 960051513 99999999999999.9999999
      * 57 14649 960051513 4123389851770370361 57 14649 960051513 960051513
     C                   EXSR      SET7
     C                   MOVEL     *ALL'9'       Z5
     C                   MOVEL     *ALL'9'       Z7
     C                   MOVEL     *ALL'9'       P5
     C                   MOVEL     *ALL'9'       P9
     C                   MOVEL     *ALL'9'       B9
     C                   MOVEL     *ALL'9'       Z21
     C                   MOVEL     *ALL'9'       I3
     C                   MOVEL     *ALL'9'       I5
     C                   MOVEL     *ALL'9'       I10
     C                   MOVEL     *ALL'9'       I20
     C                   MOVEL     *ALL'9'       U3
     C                   MOVEL     *ALL'9'       U5
     C                   MOVEL     *ALL'9'       U10
     C                   MOVEL     *ALL'9'       U20
     C                   EXSR      SHOW
      * MOVEL *ALL'12': '12' repeated the same way. Not into B4, which the old
      * runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 12121 12121.21 121 12.121 7 842084913 12121212121212.1212121
      * 49 12849 842084913 3616727162632090161 49 12849 842084913 842084913
     C                   EXSR      SET7
     C                   MOVEL     *ALL'12'      Z5
     C                   MOVEL     *ALL'12'      Z7
     C                   MOVEL     *ALL'12'      P5
     C                   MOVEL     *ALL'12'      P9
     C                   MOVEL     *ALL'12'      B9
     C                   MOVEL     *ALL'12'      Z21
     C                   MOVEL     *ALL'12'      I3
     C                   MOVEL     *ALL'12'      I5
     C                   MOVEL     *ALL'12'      I10
     C                   MOVEL     *ALL'12'      I20
     C                   MOVEL     *ALL'12'      U3
     C                   MOVEL     *ALL'12'      U5
     C                   MOVEL     *ALL'12'      U10
     C                   MOVEL     *ALL'12'      U20
     C                   EXSR      SHOW
      * MOVEL *ALL'X': 'X' repeated: only the types that do not refuse it. Not
      * into Z5, Z7, B4, B9, Z21, which the old runtime refuses (an error).
      * Expected (a line too long goes on, indented):
      * 7 7.00 58585 585858.585 7 7 7.0000000
      * 88 22616 1482184792 6365935209750747224 88 22616 1482184792 1482184792
     C                   EXSR      SET7
     C                   MOVEL     *ALL'X'       P5
     C                   MOVEL     *ALL'X'       P9
     C                   MOVEL     *ALL'X'       I3
     C                   MOVEL     *ALL'X'       I5
     C                   MOVEL     *ALL'X'       I10
     C                   MOVEL     *ALL'X'       I20
     C                   MOVEL     *ALL'X'       U3
     C                   MOVEL     *ALL'X'       U5
     C                   MOVEL     *ALL'X'       U10
     C                   MOVEL     *ALL'X'       U20
     C                   EXSR      SHOW
     C                   SETON                                        LR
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
