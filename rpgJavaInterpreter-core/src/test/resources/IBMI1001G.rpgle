      * Each operator against each figurative constant (jariko issue 1001).
      * Test: Ibmi1001CompareTest.
      * A line 'P12 NYNYNY-NNY' is value 1, constant 2: results of field =, <>,
      * >,
      * <, >=, <= constant, then constant =, <, > field (Y/N). P = fixed field,
      * Q = varying. Order is that of EBCDIC: blank < letters < digits.
      *
      * RPG notes: fixed format; D = declarations; C = code; VARYING = a string
      * with a current length; IF..ENDIF = condition; DSPLY = the output the
      * test
      * asserts on; SETON LR = end of program. A figurative constant (*BLANKS,
      * *ZEROS, *ALL'x', *ON..) has the length of the field it is compared with.
      * The output was verified on IBM i V7R5.
     D MSG             S             80    VARYING
     D F               S              2
     D V               S              6    VARYING
      * value 'ab' of F: an ordinary comparison, with the constant at its length
     C                   EVAL      F = 'ab'
     C                   EVAL      MSG = 'P11 '
     C                   IF        F = *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *BLANKS = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P12 '
     C                   IF        F = *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ZEROS = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P13 '
     C                   IF        F = *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'k' = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P14 '
     C                   IF        F = *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'xyz' = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P15 '
     C                   IF        F = *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *HIVAL = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P16 '
     C                   IF        F = *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *LOVAL = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P17 '
     C                   IF        F = *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ON = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P18 '
     C                   IF        F = *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *OFF = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
      * value '  ' of F: an ordinary comparison, with the constant at its length
     C                   EVAL      F = '  '
     C                   EVAL      MSG = 'P21 '
     C                   IF        F = *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *BLANKS = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P22 '
     C                   IF        F = *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ZEROS = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P23 '
     C                   IF        F = *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'k' = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P24 '
     C                   IF        F = *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'xyz' = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P25 '
     C                   IF        F = *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *HIVAL = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P26 '
     C                   IF        F = *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *LOVAL = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P27 '
     C                   IF        F = *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ON = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P28 '
     C                   IF        F = *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *OFF = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
      * value '00' of F: an ordinary comparison, with the constant at its length
     C                   EVAL      F = '00'
     C                   EVAL      MSG = 'P31 '
     C                   IF        F = *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *BLANKS = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P32 '
     C                   IF        F = *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ZEROS = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P33 '
     C                   IF        F = *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'k' = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P34 '
     C                   IF        F = *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'xyz' = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P35 '
     C                   IF        F = *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *HIVAL = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P36 '
     C                   IF        F = *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *LOVAL = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P37 '
     C                   IF        F = *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ON = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P38 '
     C                   IF        F = *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *OFF = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
      * value '11' of F: an ordinary comparison, with the constant at its length
     C                   EVAL      F = '11'
     C                   EVAL      MSG = 'P41 '
     C                   IF        F = *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *BLANKS = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P42 '
     C                   IF        F = *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ZEROS = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P43 '
     C                   IF        F = *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'k' = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P44 '
     C                   IF        F = *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'xyz' = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P45 '
     C                   IF        F = *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *HIVAL = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P46 '
     C                   IF        F = *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *LOVAL = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P47 '
     C                   IF        F = *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ON = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P48 '
     C                   IF        F = *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *OFF = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
      * value 'k ' of F: an ordinary comparison, with the constant at its length
     C                   EVAL      F = 'k '
     C                   EVAL      MSG = 'P51 '
     C                   IF        F = *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *BLANKS = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P52 '
     C                   IF        F = *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ZEROS = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P53 '
     C                   IF        F = *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'k' = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P54 '
     C                   IF        F = *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'xyz' = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P55 '
     C                   IF        F = *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *HIVAL = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P56 '
     C                   IF        F = *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *LOVAL = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P57 '
     C                   IF        F = *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ON = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P58 '
     C                   IF        F = *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *OFF = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
      * value *LOVAL of F: an ordinary comparison, with the constant at its
      * length
     C                   EVAL      F = *LOVAL
     C                   EVAL      MSG = 'P61 '
     C                   IF        F = *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *BLANKS = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P62 '
     C                   IF        F = *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ZEROS = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P63 '
     C                   IF        F = *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'k' = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P64 '
     C                   IF        F = *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'xyz' = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P65 '
     C                   IF        F = *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *HIVAL = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P66 '
     C                   IF        F = *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *LOVAL = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P67 '
     C                   IF        F = *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ON = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'P68 '
     C                   IF        F = *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <> *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F > *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F < *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F >= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        F <= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *OFF = F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF < F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF > F
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
      * value 'ab' of V: an ordinary comparison, with the constant at its length
     C                   EVAL      V = 'ab'
     C                   EVAL      MSG = 'Q11 '
     C                   IF        V = *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *BLANKS = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q12 '
     C                   IF        V = *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ZEROS = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q13 '
     C                   IF        V = *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'k' = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q14 '
     C                   IF        V = *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'xyz' = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q15 '
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *HIVAL = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q16 '
     C                   IF        V = *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *LOVAL = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q17 '
     C                   IF        V = *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ON = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q18 '
     C                   IF        V = *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *OFF = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
      * value '  ' of V: an ordinary comparison, with the constant at its length
     C                   EVAL      V = '  '
     C                   EVAL      MSG = 'Q21 '
     C                   IF        V = *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *BLANKS = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q22 '
     C                   IF        V = *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ZEROS = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q23 '
     C                   IF        V = *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'k' = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q24 '
     C                   IF        V = *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'xyz' = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q25 '
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *HIVAL = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q26 '
     C                   IF        V = *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *LOVAL = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q27 '
     C                   IF        V = *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ON = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q28 '
     C                   IF        V = *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *OFF = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
      * value '00' of V: an ordinary comparison, with the constant at its length
     C                   EVAL      V = '00'
     C                   EVAL      MSG = 'Q31 '
     C                   IF        V = *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *BLANKS = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q32 '
     C                   IF        V = *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ZEROS = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q33 '
     C                   IF        V = *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'k' = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q34 '
     C                   IF        V = *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'xyz' = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q35 '
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *HIVAL = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q36 '
     C                   IF        V = *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *LOVAL = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q37 '
     C                   IF        V = *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ON = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q38 '
     C                   IF        V = *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *OFF = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
      * value '11' of V: an ordinary comparison, with the constant at its length
     C                   EVAL      V = '11'
     C                   EVAL      MSG = 'Q41 '
     C                   IF        V = *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *BLANKS = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q42 '
     C                   IF        V = *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ZEROS = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q43 '
     C                   IF        V = *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'k' = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q44 '
     C                   IF        V = *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'xyz' = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q45 '
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *HIVAL = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q46 '
     C                   IF        V = *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *LOVAL = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q47 '
     C                   IF        V = *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ON = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q48 '
     C                   IF        V = *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *OFF = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
      * value 'k ' of V: an ordinary comparison, with the constant at its length
     C                   EVAL      V = 'k '
     C                   EVAL      MSG = 'Q51 '
     C                   IF        V = *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *BLANKS = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q52 '
     C                   IF        V = *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ZEROS = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q53 '
     C                   IF        V = *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'k' = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q54 '
     C                   IF        V = *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'xyz' = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q55 '
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *HIVAL = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q56 '
     C                   IF        V = *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *LOVAL = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q57 '
     C                   IF        V = *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ON = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q58 '
     C                   IF        V = *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *OFF = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
      * value *LOVAL of V: an ordinary comparison, with the constant at its
      * length
     C                   EVAL      V = 'ab'
     C                   MOVE      *LOVAL        V
     C                   EVAL      MSG = 'Q61 '
     C                   IF        V = *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *BLANKS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *BLANKS = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *BLANKS > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q62 '
     C                   IF        V = *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ZEROS
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ZEROS = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ZEROS > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q63 '
     C                   IF        V = *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ALL'k'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'k' = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'k' > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q64 '
     C                   IF        V = *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ALL'xyz'
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ALL'xyz' = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ALL'xyz' > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q65 '
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *HIVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *HIVAL = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *HIVAL > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q66 '
     C                   IF        V = *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *LOVAL
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *LOVAL = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *LOVAL > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q67 '
     C                   IF        V = *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *ON
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *ON = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *ON > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q68 '
     C                   IF        V = *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <> *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V > *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V < *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V >= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        V <= *OFF
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   EVAL      MSG = MSG + '-'
     C                   IF        *OFF = V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF < V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C                   IF        *OFF > V
     C                   EVAL      MSG = MSG + 'Y'
     C                   ELSE
     C                   EVAL      MSG = MSG + 'N'
     C                   ENDIF
     C     MSG           DSPLY
     C                   SETON                                        LR
