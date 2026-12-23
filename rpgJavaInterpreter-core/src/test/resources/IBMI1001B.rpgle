      * MOVE and MOVEL of *ON and *OFF into a VARYING field, and of figurative
      * constants into a whole VARYING array, keep each current length
      * (jariko issue 1001). Test: Ibmi1001Test.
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
     D A               S              6    VARYING DIM(3)
      * D01 MOVE *ON into varying 'ab'
     C                   EVAL      V = 'ab'
     C                   MOVE      *ON           V
     C                   EVAL      MSG = 'D01 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * D02 MOVE *OFF into varying 'ab'
     C                   EVAL      V = 'ab'
     C                   MOVE      *OFF          V
     C                   EVAL      MSG = 'D02 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * D03 MOVEL *ON into varying 'ab'
     C                   EVAL      V = 'ab'
     C                   MOVEL     *ON           V
     C                   EVAL      MSG = 'D03 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * D04 MOVEL *OFF into varying 'ab'
     C                   EVAL      V = 'ab'
     C                   MOVEL     *OFF          V
     C                   EVAL      MSG = 'D04 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * D05 MOVE *ON into varying ''
     C                   EVAL      V = ''
     C                   MOVE      *ON           V
     C                   EVAL      MSG = 'D05 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * D06 MOVE *OFF into varying ''
     C                   EVAL      V = ''
     C                   MOVE      *OFF          V
     C                   EVAL      MSG = 'D06 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * D07 MOVEL *ON into varying ''
     C                   EVAL      V = ''
     C                   MOVEL     *ON           V
     C                   EVAL      MSG = 'D07 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * D08 MOVEL *OFF into varying ''
     C                   EVAL      V = ''
     C                   MOVEL     *OFF          V
     C                   EVAL      MSG = 'D08 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * D09 MOVE *ON into varying 'abcdef'
     C                   EVAL      V = 'abcdef'
     C                   MOVE      *ON           V
     C                   EVAL      MSG = 'D09 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * D10 MOVE *OFF into varying 'abcdef'
     C                   EVAL      V = 'abcdef'
     C                   MOVE      *OFF          V
     C                   EVAL      MSG = 'D10 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * D11 MOVEL *ON into varying 'abcdef'
     C                   EVAL      V = 'abcdef'
     C                   MOVEL     *ON           V
     C                   EVAL      MSG = 'D11 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * D12 MOVEL *OFF into varying 'abcdef'
     C                   EVAL      V = 'abcdef'
     C                   MOVEL     *OFF          V
     C                   EVAL      MSG = 'D12 ' + %CHAR(%LEN(V))
     C                   EVAL      MSG = MSG + ' [' + V + ']'
     C     MSG           DSPLY
      * D31 MOVE *BLANKS into varying array, lengths 1 0 5
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'abcde'
     C                   MOVE      *BLANKS       A
     C                   EVAL      MSG = 'D31-1 ' + %CHAR(%LEN(A(1)))
     C                   EVAL      MSG = MSG + ' [' + A(1) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D31-2 ' + %CHAR(%LEN(A(2)))
     C                   EVAL      MSG = MSG + ' [' + A(2) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D31-3 ' + %CHAR(%LEN(A(3)))
     C                   EVAL      MSG = MSG + ' [' + A(3) + ']'
     C     MSG           DSPLY
      * D32 MOVE *ZEROS into varying array, lengths 1 0 5
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'abcde'
     C                   MOVE      *ZEROS        A
     C                   EVAL      MSG = 'D32-1 ' + %CHAR(%LEN(A(1)))
     C                   EVAL      MSG = MSG + ' [' + A(1) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D32-2 ' + %CHAR(%LEN(A(2)))
     C                   EVAL      MSG = MSG + ' [' + A(2) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D32-3 ' + %CHAR(%LEN(A(3)))
     C                   EVAL      MSG = MSG + ' [' + A(3) + ']'
     C     MSG           DSPLY
      * D33 MOVE *ALL'xy' into varying array, lengths 1 0 5
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'abcde'
     C                   MOVE      *ALL'xy'      A
     C                   EVAL      MSG = 'D33-1 ' + %CHAR(%LEN(A(1)))
     C                   EVAL      MSG = MSG + ' [' + A(1) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D33-2 ' + %CHAR(%LEN(A(2)))
     C                   EVAL      MSG = MSG + ' [' + A(2) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D33-3 ' + %CHAR(%LEN(A(3)))
     C                   EVAL      MSG = MSG + ' [' + A(3) + ']'
     C     MSG           DSPLY
      * D34 MOVE *ON into varying array, lengths 1 0 5
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'abcde'
     C                   MOVE      *ON           A
     C                   EVAL      MSG = 'D34-1 ' + %CHAR(%LEN(A(1)))
     C                   EVAL      MSG = MSG + ' [' + A(1) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D34-2 ' + %CHAR(%LEN(A(2)))
     C                   EVAL      MSG = MSG + ' [' + A(2) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D34-3 ' + %CHAR(%LEN(A(3)))
     C                   EVAL      MSG = MSG + ' [' + A(3) + ']'
     C     MSG           DSPLY
      * D35 MOVE *HIVAL into varying array, lengths 1 0 5
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'abcde'
     C                   MOVE      *HIVAL        A
     C                   EVAL      MSG = 'D35-1 ' + %CHAR(%LEN(A(1)))
     C                   IF        A(1) = *HIVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D35-2 ' + %CHAR(%LEN(A(2)))
     C                   IF        A(2) = *HIVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D35-3 ' + %CHAR(%LEN(A(3)))
     C                   IF        A(3) = *HIVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * D36 MOVE *LOVAL into varying array, lengths 1 0 5
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'abcde'
     C                   MOVE      *LOVAL        A
     C                   EVAL      MSG = 'D36-1 ' + %CHAR(%LEN(A(1)))
     C                   IF        A(1) = *LOVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D36-2 ' + %CHAR(%LEN(A(2)))
     C                   IF        A(2) = *LOVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D36-3 ' + %CHAR(%LEN(A(3)))
     C                   IF        A(3) = *LOVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * D37 MOVEL *BLANKS into varying array, lengths 1 0 5
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'abcde'
     C                   MOVEL     *BLANKS       A
     C                   EVAL      MSG = 'D37-1 ' + %CHAR(%LEN(A(1)))
     C                   EVAL      MSG = MSG + ' [' + A(1) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D37-2 ' + %CHAR(%LEN(A(2)))
     C                   EVAL      MSG = MSG + ' [' + A(2) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D37-3 ' + %CHAR(%LEN(A(3)))
     C                   EVAL      MSG = MSG + ' [' + A(3) + ']'
     C     MSG           DSPLY
      * D38 MOVEL *ZEROS into varying array, lengths 1 0 5
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'abcde'
     C                   MOVEL     *ZEROS        A
     C                   EVAL      MSG = 'D38-1 ' + %CHAR(%LEN(A(1)))
     C                   EVAL      MSG = MSG + ' [' + A(1) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D38-2 ' + %CHAR(%LEN(A(2)))
     C                   EVAL      MSG = MSG + ' [' + A(2) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D38-3 ' + %CHAR(%LEN(A(3)))
     C                   EVAL      MSG = MSG + ' [' + A(3) + ']'
     C     MSG           DSPLY
      * D39 MOVEL *ALL'xy' into varying array, lengths 1 0 5
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'abcde'
     C                   MOVEL     *ALL'xy'      A
     C                   EVAL      MSG = 'D39-1 ' + %CHAR(%LEN(A(1)))
     C                   EVAL      MSG = MSG + ' [' + A(1) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D39-2 ' + %CHAR(%LEN(A(2)))
     C                   EVAL      MSG = MSG + ' [' + A(2) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D39-3 ' + %CHAR(%LEN(A(3)))
     C                   EVAL      MSG = MSG + ' [' + A(3) + ']'
     C     MSG           DSPLY
      * D40 MOVEL *ON into varying array, lengths 1 0 5
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'abcde'
     C                   MOVEL     *ON           A
     C                   EVAL      MSG = 'D40-1 ' + %CHAR(%LEN(A(1)))
     C                   EVAL      MSG = MSG + ' [' + A(1) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D40-2 ' + %CHAR(%LEN(A(2)))
     C                   EVAL      MSG = MSG + ' [' + A(2) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D40-3 ' + %CHAR(%LEN(A(3)))
     C                   EVAL      MSG = MSG + ' [' + A(3) + ']'
     C     MSG           DSPLY
      * D41 MOVEL *HIVAL into varying array, lengths 1 0 5
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'abcde'
     C                   MOVEL     *HIVAL        A
     C                   EVAL      MSG = 'D41-1 ' + %CHAR(%LEN(A(1)))
     C                   IF        A(1) = *HIVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D41-2 ' + %CHAR(%LEN(A(2)))
     C                   IF        A(2) = *HIVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D41-3 ' + %CHAR(%LEN(A(3)))
     C                   IF        A(3) = *HIVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
      * D42 MOVEL *LOVAL into varying array, lengths 1 0 5
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'abcde'
     C                   MOVEL     *LOVAL        A
     C                   EVAL      MSG = 'D42-1 ' + %CHAR(%LEN(A(1)))
     C                   IF        A(1) = *LOVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D42-2 ' + %CHAR(%LEN(A(2)))
     C                   IF        A(2) = *LOVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D42-3 ' + %CHAR(%LEN(A(3)))
     C                   IF        A(3) = *LOVAL
     C                   EVAL      MSG = MSG + ' EQ'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NE'
     C                   ENDIF
     C     MSG           DSPLY
     C                   SETON                                        LR
