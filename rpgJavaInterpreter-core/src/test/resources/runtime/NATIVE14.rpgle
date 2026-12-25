      * Assignments to fields of data structures, which the native runtime
      * writes straight into the storage of the data structure, and %EDITC
      * with Z of integers.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (expected values in the comments).
      * RPG notes: fixed format, D = declarations (DS = data structure: its
      * fields share one storage string; a numeric field with no type letter
      * is zoned: one character per digit, the sign of a negative number in
      * the last one; P = packed; OCCURS(3) = 3 copies of the structure,
      * OCCUR selects the current one), C = code. EVAL = assignment, %CHAR =
      * number as text, %EDITC(N:'Z') = N without sign and leading zeros,
      * blanks for zero; DSPLY = displayed output (what the test checks),
      * SETON LR = end. The | marks where a value ends.
     D DS1             DS
     D  Z1                            5  0
     D  Z2                            7  2
     D  P1                            5P 0
     D  S1                            6
     D OD              DS                  OCCURS(3)
     D  OF                            3  0
     D N               S              5  0
     D M               S              7  2
     D BIG             S              9  0
     D X               S              3  0
     D W               S             40
      * Zoned fields from numbers with their decimals: 123 and -12.34; in
      * the storage 00123 and 000123M (M = 3 with the minus sign)
     C                   EVAL      N = 123
     C                   EVAL      M = -12,34
     C                   EVAL      Z1 = N
     C                   EVAL      Z2 = M
     C                   EVAL      W = %CHAR(Z1) + ' ' + %CHAR(Z2)
     C     W             DSPLY
     C                   EVAL      W = %SUBST(DS1:1:12)
     C     W             DSPLY
      * The largest and smallest values of Z1: 99999 and -99999
     C                   EVAL      N = 99999
     C                   EVAL      Z1 = N
     C                   EVAL      W = %CHAR(Z1)
     C     W             DSPLY
     C                   EVAL      N = -99999
     C                   EVAL      Z1 = N
     C                   EVAL      W = %CHAR(Z1)
     C     W             DSPLY
      * An integer into Z2 (2 decimals) and a packed field (through the old
      * runtime's path): 77.00 and 77
     C                   EVAL      N = 77
     C                   EVAL      Z2 = N
     C                   EVAL      P1 = N
     C                   EVAL      W = %CHAR(Z2) + ' ' + %CHAR(P1)
     C     W             DSPLY
      * %EDITC Z into a 6-character field: |  123 |; 9 digits cut to 6:
      * |123456|; zero: blanks |      |; a negative number loses its sign:
      * |   45 |
     C                   EVAL      N = 123
     C                   EVAL      S1 = %EDITC(N:'Z')
     C                   EVAL      W = '|' + S1 + '|'
     C     W             DSPLY
     C                   EVAL      BIG = 123456789
     C                   EVAL      S1 = %EDITC(BIG:'Z')
     C                   EVAL      W = '|' + S1 + '|'
     C     W             DSPLY
     C                   EVAL      N = 0
     C                   EVAL      S1 = %EDITC(N:'Z')
     C                   EVAL      W = '|' + S1 + '|'
     C     W             DSPLY
     C                   EVAL      N = -45
     C                   EVAL      S1 = %EDITC(N:'Z')
     C                   EVAL      W = '|' + S1 + '|'
     C     W             DSPLY
      * Each occurrence keeps its own value: 10 20 30
     C     1             DO        3             X
     C     X             OCCUR     OD
     C                   EVAL      OF = X * 10
     C                   ENDDO
     C                   EVAL      W = ''
     C     1             DO        3             X
     C     X             OCCUR     OD
     C                   EVAL      W = %TRIM(W) + ' ' + %CHAR(OF)
     C                   ENDDO
     C                   EVAL      W = %TRIM(W)
     C     W             DSPLY
     C                   SETON                                        LR
