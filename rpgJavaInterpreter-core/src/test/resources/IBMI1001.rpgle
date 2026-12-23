      * MOVE and MOVEL of a figurative constant into a VARYING field keep its
      * current length (jariko issue 1001). Test: Ibmi1001Test.
      *
      * RPG notes: fixed format; D = declarations; C = code; VARYING = a
      * string with a current length, returned by %LEN; MOVE and MOVEL copy
      * factor 2 (middle column) into the result (right column); *BLANKS,
      * *ZEROS, *ALL'x', *HIVAL, *LOVAL, *ON and *OFF are figurative
      * constants; DSPLY = the output the test asserts on; SETON LR = end.
      * Each case is introduced by a comment with its number. The output was
      * verified on IBM i V7R5.
      * Expected in every case: the length set before the move, filled with the
      * constant (printed as [..]; *HIVAL and *LOVAL print EQ).
     D MSG             S             80    VARYING
     D V               S              6    VARYING
     D F               S              6
     D A               S              6    VARYING DIM(3)
     D REC             DS
     D  RV                            6    VARYING
     D  RT                            2
     D BIG             S           1024    VARYING
      * C01 MOVE *BLANKS into varying ab
     C                   EVAL      V = 'ab'
     C                   MOVE      *BLANKS       V
     C                   EVAL      MSG = 'C01 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C02 MOVE *ZEROS into varying ab
     C                   EVAL      V = 'ab'
     C                   MOVE      *ZEROS        V
     C                   EVAL      MSG = 'C02 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C03 MOVE *ALL'k' into varying ab
     C                   EVAL      V = 'ab'
     C                   MOVE      *ALL'k'       V
     C                   EVAL      MSG = 'C03 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C04 MOVE *ALL'xyz' into varying ab
     C                   EVAL      V = 'ab'
     C                   MOVE      *ALL'xyz'     V
     C                   EVAL      MSG = 'C04 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C05 MOVE *HIVAL into varying ab
     C                   EVAL      V = 'ab'
     C                   MOVE      *HIVAL        V
     C                   EVAL      MSG = 'C05 ' + %CHAR(%LEN(V))
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * C06 MOVE *LOVAL into varying ab
     C                   EVAL      V = 'ab'
     C                   MOVE      *LOVAL        V
     C                   EVAL      MSG = 'C06 ' + %CHAR(%LEN(V))
     C                   IF        V = *LOVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * C07 MOVEL *BLANKS into varying ab
     C                   EVAL      V = 'ab'
     C                   MOVEL     *BLANKS       V
     C                   EVAL      MSG = 'C07 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C08 MOVEL *ZEROS into varying ab
     C                   EVAL      V = 'ab'
     C                   MOVEL     *ZEROS        V
     C                   EVAL      MSG = 'C08 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C09 MOVEL *ALL'k' into varying ab
     C                   EVAL      V = 'ab'
     C                   MOVEL     *ALL'k'       V
     C                   EVAL      MSG = 'C09 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C10 MOVEL *ALL'xyz' into varying ab
     C                   EVAL      V = 'ab'
     C                   MOVEL     *ALL'xyz'     V
     C                   EVAL      MSG = 'C10 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C11 MOVEL *HIVAL into varying ab
     C                   EVAL      V = 'ab'
     C                   MOVEL     *HIVAL        V
     C                   EVAL      MSG = 'C11 ' + %CHAR(%LEN(V))
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * C12 MOVEL *LOVAL into varying ab
     C                   EVAL      V = 'ab'
     C                   MOVEL     *LOVAL        V
     C                   EVAL      MSG = 'C12 ' + %CHAR(%LEN(V))
     C                   IF        V = *LOVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * C13 MOVE *BLANKS into varying empty
     C                   EVAL      V = ''
     C                   MOVE      *BLANKS       V
     C                   EVAL      MSG = 'C13 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C14 MOVE *ZEROS into varying empty
     C                   EVAL      V = ''
     C                   MOVE      *ZEROS        V
     C                   EVAL      MSG = 'C14 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C15 MOVE *ALL'k' into varying empty
     C                   EVAL      V = ''
     C                   MOVE      *ALL'k'       V
     C                   EVAL      MSG = 'C15 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C16 MOVE *ALL'xyz' into varying empty
     C                   EVAL      V = ''
     C                   MOVE      *ALL'xyz'     V
     C                   EVAL      MSG = 'C16 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C17 MOVE *HIVAL into varying empty
     C                   EVAL      V = ''
     C                   MOVE      *HIVAL        V
     C                   EVAL      MSG = 'C17 ' + %CHAR(%LEN(V))
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * C18 MOVE *LOVAL into varying empty
     C                   EVAL      V = ''
     C                   MOVE      *LOVAL        V
     C                   EVAL      MSG = 'C18 ' + %CHAR(%LEN(V))
     C                   IF        V = *LOVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * C19 MOVEL *BLANKS into varying empty
     C                   EVAL      V = ''
     C                   MOVEL     *BLANKS       V
     C                   EVAL      MSG = 'C19 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C20 MOVEL *ZEROS into varying empty
     C                   EVAL      V = ''
     C                   MOVEL     *ZEROS        V
     C                   EVAL      MSG = 'C20 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C21 MOVEL *ALL'k' into varying empty
     C                   EVAL      V = ''
     C                   MOVEL     *ALL'k'       V
     C                   EVAL      MSG = 'C21 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C22 MOVEL *ALL'xyz' into varying empty
     C                   EVAL      V = ''
     C                   MOVEL     *ALL'xyz'     V
     C                   EVAL      MSG = 'C22 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C23 MOVEL *HIVAL into varying empty
     C                   EVAL      V = ''
     C                   MOVEL     *HIVAL        V
     C                   EVAL      MSG = 'C23 ' + %CHAR(%LEN(V))
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * C24 MOVEL *LOVAL into varying empty
     C                   EVAL      V = ''
     C                   MOVEL     *LOVAL        V
     C                   EVAL      MSG = 'C24 ' + %CHAR(%LEN(V))
     C                   IF        V = *LOVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * C25 MOVE *BLANKS into varying full
     C                   EVAL      V = 'abcdef'
     C                   MOVE      *BLANKS       V
     C                   EVAL      MSG = 'C25 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C26 MOVE *ZEROS into varying full
     C                   EVAL      V = 'abcdef'
     C                   MOVE      *ZEROS        V
     C                   EVAL      MSG = 'C26 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C27 MOVE *ALL'k' into varying full
     C                   EVAL      V = 'abcdef'
     C                   MOVE      *ALL'k'       V
     C                   EVAL      MSG = 'C27 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C28 MOVE *ALL'xyz' into varying full
     C                   EVAL      V = 'abcdef'
     C                   MOVE      *ALL'xyz'     V
     C                   EVAL      MSG = 'C28 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C29 MOVE *HIVAL into varying full
     C                   EVAL      V = 'abcdef'
     C                   MOVE      *HIVAL        V
     C                   EVAL      MSG = 'C29 ' + %CHAR(%LEN(V))
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * C30 MOVE *LOVAL into varying full
     C                   EVAL      V = 'abcdef'
     C                   MOVE      *LOVAL        V
     C                   EVAL      MSG = 'C30 ' + %CHAR(%LEN(V))
     C                   IF        V = *LOVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * C31 MOVEL *BLANKS into varying full
     C                   EVAL      V = 'abcdef'
     C                   MOVEL     *BLANKS       V
     C                   EVAL      MSG = 'C31 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C32 MOVEL *ZEROS into varying full
     C                   EVAL      V = 'abcdef'
     C                   MOVEL     *ZEROS        V
     C                   EVAL      MSG = 'C32 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C33 MOVEL *ALL'k' into varying full
     C                   EVAL      V = 'abcdef'
     C                   MOVEL     *ALL'k'       V
     C                   EVAL      MSG = 'C33 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C34 MOVEL *ALL'xyz' into varying full
     C                   EVAL      V = 'abcdef'
     C                   MOVEL     *ALL'xyz'     V
     C                   EVAL      MSG = 'C34 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C35 MOVEL *HIVAL into varying full
     C                   EVAL      V = 'abcdef'
     C                   MOVEL     *HIVAL        V
     C                   EVAL      MSG = 'C35 ' + %CHAR(%LEN(V))
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * C36 MOVEL *LOVAL into varying full
     C                   EVAL      V = 'abcdef'
     C                   MOVEL     *LOVAL        V
     C                   EVAL      MSG = 'C36 ' + %CHAR(%LEN(V))
     C                   IF        V = *LOVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * C37 MOVE(P) *ALL'9' into varying 'ab'
     C                   EVAL      V = 'ab'
     C                   MOVE(P)   *ALL'9'       V
     C                   EVAL      MSG = 'C37 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C38 MOVE(P) *BLANKS into varying 'ab'
     C                   EVAL      V = 'ab'
     C                   MOVE(P)   *BLANKS       V
     C                   EVAL      MSG = 'C38 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C39 MOVE(P) *ALL'9' into varying ''
     C                   EVAL      V = ''
     C                   MOVE(P)   *ALL'9'       V
     C                   EVAL      MSG = 'C39 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C40 MOVE(P) *BLANKS into varying ''
     C                   EVAL      V = ''
     C                   MOVE(P)   *BLANKS       V
     C                   EVAL      MSG = 'C40 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C41 MOVEL(P) *ALL'9' into varying 'ab'
     C                   EVAL      V = 'ab'
     C                   MOVEL(P)  *ALL'9'       V
     C                   EVAL      MSG = 'C41 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C42 MOVEL(P) *BLANKS into varying 'ab'
     C                   EVAL      V = 'ab'
     C                   MOVEL(P)  *BLANKS       V
     C                   EVAL      MSG = 'C42 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C43 MOVEL(P) *ALL'9' into varying ''
     C                   EVAL      V = ''
     C                   MOVEL(P)  *ALL'9'       V
     C                   EVAL      MSG = 'C43 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C44 MOVEL(P) *BLANKS into varying ''
     C                   EVAL      V = ''
     C                   MOVEL(P)  *BLANKS       V
     C                   EVAL      MSG = 'C44 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C45 MOVE *ALL'xyz' into varying of length 5
     C                   EVAL      V = 'abcde'
     C                   MOVE      *ALL'xyz'     V
     C                   EVAL      MSG = 'C45 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C46 MOVEL *ALL'xyz' into varying of length 5
     C                   EVAL      V = 'abcde'
     C                   MOVEL     *ALL'xyz'     V
     C                   EVAL      MSG = 'C46 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C47 MOVE *ALL'k' into varying subfield 'ab'
     C                   EVAL      RV = 'ab'
     C                   EVAL      RT = 'ZZ'
     C                   MOVE      *ALL'k'       RV
     C                   EVAL      MSG = 'C47 ' + %CHAR(%LEN(RV))
     C                   EVAL      MSG = MSG + ' [' + RV + ']'
     C     MSG           DSPLY
     C     RT            DSPLY
      * C48 MOVE *ALL'k' into varying element 'ab'
     C                   EVAL      A(2) = 'ab'
     C                   MOVE      *ALL'k'       A(2)
     C                   EVAL      MSG = 'C48 ' + %CHAR(%LEN(A(2)))
     C                   EVAL      MSG = MSG + ' [' + A(2) + ']'
     C     MSG           DSPLY
      * C49 MOVE *ALL'k' into varying subfield ''
     C                   EVAL      RV = ''
     C                   EVAL      RT = 'ZZ'
     C                   MOVE      *ALL'k'       RV
     C                   EVAL      MSG = 'C49 ' + %CHAR(%LEN(RV))
     C                   EVAL      MSG = MSG + ' [' + RV + ']'
     C     MSG           DSPLY
     C     RT            DSPLY
      * C50 MOVE *ALL'k' into varying element ''
     C                   EVAL      A(2) = ''
     C                   MOVE      *ALL'k'       A(2)
     C                   EVAL      MSG = 'C50 ' + %CHAR(%LEN(A(2)))
     C                   EVAL      MSG = MSG + ' [' + A(2) + ']'
     C     MSG           DSPLY
      * C51 MOVEL *ALL'k' into varying subfield 'ab'
     C                   EVAL      RV = 'ab'
     C                   EVAL      RT = 'ZZ'
     C                   MOVEL     *ALL'k'       RV
     C                   EVAL      MSG = 'C51 ' + %CHAR(%LEN(RV))
     C                   EVAL      MSG = MSG + ' [' + RV + ']'
     C     MSG           DSPLY
     C     RT            DSPLY
      * C52 MOVEL *ALL'k' into varying element 'ab'
     C                   EVAL      A(2) = 'ab'
     C                   MOVEL     *ALL'k'       A(2)
     C                   EVAL      MSG = 'C52 ' + %CHAR(%LEN(A(2)))
     C                   EVAL      MSG = MSG + ' [' + A(2) + ']'
     C     MSG           DSPLY
      * C53 MOVEL *ALL'k' into varying subfield ''
     C                   EVAL      RV = ''
     C                   EVAL      RT = 'ZZ'
     C                   MOVEL     *ALL'k'       RV
     C                   EVAL      MSG = 'C53 ' + %CHAR(%LEN(RV))
     C                   EVAL      MSG = MSG + ' [' + RV + ']'
     C     MSG           DSPLY
     C     RT            DSPLY
      * C54 MOVEL *ALL'k' into varying element ''
     C                   EVAL      A(2) = ''
     C                   MOVEL     *ALL'k'       A(2)
     C                   EVAL      MSG = 'C54 ' + %CHAR(%LEN(A(2)))
     C                   EVAL      MSG = MSG + ' [' + A(2) + ']'
     C     MSG           DSPLY
      * C55 MOVE *BLANKS into varying subfield
     C                   EVAL      RV = 'ab'
     C                   MOVE      *BLANKS       RV
     C                   EVAL      MSG = 'C55 ' + %CHAR(%LEN(RV))
     C                   EVAL      MSG = MSG + ' [' + RV + ']'
     C     MSG           DSPLY
      * C56 MOVEL(P) *ALL'9' into empty 1024 varying
     C                   EVAL      BIG = ''
     C                   MOVEL(P)  *ALL'9'       BIG
     C                   EVAL      MSG = 'C56 ' + %CHAR(%LEN(BIG))
     C     MSG           DSPLY
      * C57 MOVEL(P) *HIVAL into empty 1024 varying
     C                   EVAL      BIG = ''
     C                   MOVEL(P)  *HIVAL        BIG
     C                   EVAL      MSG = 'C57 ' + %CHAR(%LEN(BIG))
     C     MSG           DSPLY
      * C58 control: MOVE *ALL'xyz' into fixed
     C                   EVAL      F = 'abcdef'
     C                   MOVE      *ALL'xyz'     F
     C                   EVAL      MSG = 'C58 [' + F + ']'
     C     MSG           DSPLY
      * C59 control: MOVE *BLANKS into fixed
     C                   EVAL      F = 'abcdef'
     C                   MOVE      *BLANKS       F
     C                   EVAL      MSG = 'C59 [' + F + ']'
     C     MSG           DSPLY
      * C60 control: MOVE *ZEROS into fixed
     C                   EVAL      F = 'abcdef'
     C                   MOVE      *ZEROS        F
     C                   EVAL      MSG = 'C60 [' + F + ']'
     C     MSG           DSPLY
      * C61 control: MOVEL *ALL'xyz' into fixed
     C                   EVAL      F = 'abcdef'
     C                   MOVEL     *ALL'xyz'     F
     C                   EVAL      MSG = 'C61 [' + F + ']'
     C     MSG           DSPLY
      * C62 control: MOVEL *BLANKS into fixed
     C                   EVAL      F = 'abcdef'
     C                   MOVEL     *BLANKS       F
     C                   EVAL      MSG = 'C62 [' + F + ']'
     C     MSG           DSPLY
      * C63 control: MOVEL *ZEROS into fixed
     C                   EVAL      F = 'abcdef'
     C                   MOVEL     *ZEROS        F
     C                   EVAL      MSG = 'C63 [' + F + ']'
     C     MSG           DSPLY
      * C64 control: EVAL V = *BLANKS, varying 'ab'
     C                   EVAL      V = 'ab'
     C                   EVAL      V = *BLANKS
     C                   EVAL      MSG = 'C64 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C65 control: EVAL V = *ALL'k', varying 'ab'
     C                   EVAL      V = 'ab'
     C                   EVAL      V = *ALL'k'
     C                   EVAL      MSG = 'C65 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C66 control: EVAL V = *ZEROS, varying 'ab'
     C                   EVAL      V = 'ab'
     C                   EVAL      V = *ZEROS
     C                   EVAL      MSG = 'C66 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C67 control: EVAL V = *BLANKS, varying ''
     C                   EVAL      V = ''
     C                   EVAL      V = *BLANKS
     C                   EVAL      MSG = 'C67 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C68 control: EVAL V = *ALL'k', varying ''
     C                   EVAL      V = ''
     C                   EVAL      V = *ALL'k'
     C                   EVAL      MSG = 'C68 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * C69 control: EVAL V = *ZEROS, varying ''
     C                   EVAL      V = ''
     C                   EVAL      V = *ZEROS
     C                   EVAL      MSG = 'C69 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
     C                   SETON                                        LR
