      * ===========================================================
      * *LOVAL and *HIVAL assigned to a character field (jariko issue
      * 959). Run by Ibmi959Test, which asserts on the DSPLY lines;
      * every expected line was taken from a real IBM i.
      *
      * RPG notes: fixed format; D = declarations, C = code; EVAL =
      * assignment; MOVE/MOVEL = assignment aligned right/left; IF =
      * condition; DSPLY = the output the test asserts on; SETON LR =
      * end of program.
      *
      * *LOVAL in a character field is x'00' in every position (so it
      * is equal to *LOVAL and not to *BLANKS), *HIVAL is x'FF'. Each
      * case assigns the constant, then prints Lnn: followed by
      * L if the field is equal to *LOVAL, B if equal to *BLANKS, H if
      * equal to *HIVAL. A varying field also prints its length: the
      * constant fills the whole declared length.
      *
      * L01-L10, L12, L13: a field of 3, 1 and 10 characters, a
      * varying one, a data structure subfield and an array element,
      * with EVAL, MOVE and MOVEL. L12 (a plain value) and L13
      * (*BLANKS) show that the comparison itself tells them apart.
      * L15-L19: the same with *HIVAL. L20-L23: a data structure
      * assigned as a whole. M01-M04: the field after *LOVAL, 'abc',
      * *BLANKS and *HIVAL, compared with *LOVAL on either side: G is
      * >, g >=, l <, e <=, r = *LOVAL on the left, n <>, s and t the
      * ordering with *LOVAL on the left. M05: a field with INZ(*LOVAL).
      * ===========================================================
     DS3               S              3
     DC1               S              1
     DS10              S             10
     DV5               S              5    VARYING
     DAR               S              3    DIM(2)
     D DS1             DS
     D  CF                            4
     D  NF                            3  0
     D DS2             DS
     D  CA                            3
     D  CB                            2
     DI3               S              3    INZ(*LOVAL)
     DR                S             60    VARYING
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   EVAL      S3 = *LOVAL
     C                   EVAL      R = 'L01:'
     C                   IF        S3 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        S3 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        S3 = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   EVAL      S3 = *HIVAL
     C                   EVAL      R = 'L02:'
     C                   IF        S3 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        S3 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        S3 = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   EVAL      C1 = *LOVAL
     C                   EVAL      R = 'L03:'
     C                   IF        C1 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        C1 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        C1 = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   EVAL      S10 = *LOVAL
     C                   EVAL      R = 'L04:'
     C                   IF        S10 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        S10 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        S10 = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   EVAL      V5 = *LOVAL
     C                   EVAL      R = 'L05:'
     C                   IF        V5 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        V5 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        V5 = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C                   EVAL      R = R + ' len=' + %CHAR(%LEN(V5))
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   EVAL      CF = *LOVAL
     C                   EVAL      R = 'L06:'
     C                   IF        CF = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        CF = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        CF = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   EVAL      AR(1) = *LOVAL
     C                   EVAL      R = 'L07:'
     C                   IF        AR(1) = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        AR(1) = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        AR(1) = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   MOVE      *LOVAL        S3
     C                   EVAL      R = 'L08:'
     C                   IF        S3 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        S3 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        S3 = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   MOVEL     *LOVAL        S3
     C                   EVAL      R = 'L09:'
     C                   IF        S3 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        S3 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        S3 = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   MOVE      *HIVAL        S3
     C                   EVAL      R = 'L10:'
     C                   IF        S3 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        S3 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        S3 = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   EVAL      S3 = 'abc'
     C                   EVAL      R = 'L12:'
     C                   IF        S3 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        S3 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        S3 = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   EVAL      S3 = *BLANKS
     C                   EVAL      R = 'L13:'
     C                   IF        S3 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        S3 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        S3 = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   EVAL      V5 = *HIVAL
     C                   EVAL      R = 'L15:'
     C                   IF        V5 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        V5 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        V5 = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C                   EVAL      R = R + ' len=' + %CHAR(%LEN(V5))
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   EVAL      CF = *HIVAL
     C                   EVAL      R = 'L16:'
     C                   IF        CF = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        CF = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        CF = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   EVAL      AR(2) = *HIVAL
     C                   EVAL      R = 'L17:'
     C                   IF        AR(2) = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        AR(2) = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        AR(2) = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   MOVEL     *HIVAL        S3
     C                   EVAL      R = 'L18:'
     C                   IF        S3 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        S3 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        S3 = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   MOVE      *LOVAL        S10
     C                   EVAL      R = 'L19:'
     C                   IF        S10 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        S10 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        S10 = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   MOVEL     *LOVAL        DS2
     C                   EVAL      R = 'L20:'
     C                   IF        CA = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        CA = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        CA = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   MOVEL     *LOVAL        DS2
     C                   EVAL      R = 'L21:'
     C                   IF        CB = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        CB = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        CB = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   EVAL      DS2 = *LOVAL
     C                   EVAL      R = 'L22:'
     C                   IF        CA = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        CA = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        CA = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'xyz'
     C                   EVAL      V5 = 'xyz'
     C                   EVAL      CF = 'xyz'
     C                   EVAL      AR(1) = 'xyz'
     C                   EVAL      AR(2) = 'xyz'
     C                   EVAL      S10 = 'xyz'
     C                   EVAL      C1 = 'x'
     C                   EVAL      CA = 'xyz'
     C                   EVAL      CB = 'xy'
     C                   MOVEL     *HIVAL        DS2
     C                   EVAL      R = 'L23:'
     C                   IF        CB = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        CB = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C                   IF        CB = *HIVAL
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = *LOVAL
     C                   EVAL      R = 'M01:'
     C                   IF        S3 > *LOVAL
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        S3 >= *LOVAL
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C                   IF        S3 < *LOVAL
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        S3 <= *LOVAL
     C                   EVAL      R = R + 'e'
     C                   ENDIF
     C                   IF        *LOVAL = S3
     C                   EVAL      R = R + 'r'
     C                   ENDIF
     C                   IF        *LOVAL <> S3
     C                   EVAL      R = R + 'n'
     C                   ENDIF
     C                   IF        *LOVAL < S3
     C                   EVAL      R = R + 's'
     C                   ENDIF
     C                   IF        *LOVAL > S3
     C                   EVAL      R = R + 't'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = 'abc'
     C                   EVAL      R = 'M02:'
     C                   IF        S3 > *LOVAL
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        S3 >= *LOVAL
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C                   IF        S3 < *LOVAL
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        S3 <= *LOVAL
     C                   EVAL      R = R + 'e'
     C                   ENDIF
     C                   IF        *LOVAL = S3
     C                   EVAL      R = R + 'r'
     C                   ENDIF
     C                   IF        *LOVAL <> S3
     C                   EVAL      R = R + 'n'
     C                   ENDIF
     C                   IF        *LOVAL < S3
     C                   EVAL      R = R + 's'
     C                   ENDIF
     C                   IF        *LOVAL > S3
     C                   EVAL      R = R + 't'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = *BLANKS
     C                   EVAL      R = 'M03:'
     C                   IF        S3 > *LOVAL
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        S3 >= *LOVAL
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C                   IF        S3 < *LOVAL
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        S3 <= *LOVAL
     C                   EVAL      R = R + 'e'
     C                   ENDIF
     C                   IF        *LOVAL = S3
     C                   EVAL      R = R + 'r'
     C                   ENDIF
     C                   IF        *LOVAL <> S3
     C                   EVAL      R = R + 'n'
     C                   ENDIF
     C                   IF        *LOVAL < S3
     C                   EVAL      R = R + 's'
     C                   ENDIF
     C                   IF        *LOVAL > S3
     C                   EVAL      R = R + 't'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      S3 = *HIVAL
     C                   EVAL      R = 'M04:'
     C                   IF        S3 > *LOVAL
     C                   EVAL      R = R + 'G'
     C                   ENDIF
     C                   IF        S3 >= *LOVAL
     C                   EVAL      R = R + 'g'
     C                   ENDIF
     C                   IF        S3 < *LOVAL
     C                   EVAL      R = R + 'l'
     C                   ENDIF
     C                   IF        S3 <= *LOVAL
     C                   EVAL      R = R + 'e'
     C                   ENDIF
     C                   IF        *LOVAL = S3
     C                   EVAL      R = R + 'r'
     C                   ENDIF
     C                   IF        *LOVAL <> S3
     C                   EVAL      R = R + 'n'
     C                   ENDIF
     C                   IF        *LOVAL < S3
     C                   EVAL      R = R + 's'
     C                   ENDIF
     C                   IF        *LOVAL > S3
     C                   EVAL      R = R + 't'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'M05:'
     C                   IF        I3 = *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        I3 = *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C     R             DSPLY
     C                   SETON                                        LR
