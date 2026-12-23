      * MOVE and MOVEL of figurative constants into a VARYING array subfield of
      * a data structure keep each current length and leave the next subfield
      * (RT) unchanged (jariko issue 1001). Test: Ibmi1001Test.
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
     D REC             DS
     D  AV                            6    VARYING DIM(3)
     D  RT                            2
      * E01 MOVE *BLANKS into a varying array subfield
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'abcde'
     C                   EVAL      RT = 'ZZ'
     C                   MOVE      *BLANKS       AV
     C                   EVAL      MSG = 'E01-1 ' + %CHAR(%LEN(AV(1)))
     C                   EVAL      MSG = MSG + ' [' + AV(1) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E01-2 ' + %CHAR(%LEN(AV(2)))
     C                   EVAL      MSG = MSG + ' [' + AV(2) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E01-3 ' + %CHAR(%LEN(AV(3)))
     C                   EVAL      MSG = MSG + ' [' + AV(3) + '] ' + RT
     C     MSG           DSPLY
      * E02 MOVE *ZEROS into a varying array subfield
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'abcde'
     C                   EVAL      RT = 'ZZ'
     C                   MOVE      *ZEROS        AV
     C                   EVAL      MSG = 'E02-1 ' + %CHAR(%LEN(AV(1)))
     C                   EVAL      MSG = MSG + ' [' + AV(1) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E02-2 ' + %CHAR(%LEN(AV(2)))
     C                   EVAL      MSG = MSG + ' [' + AV(2) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E02-3 ' + %CHAR(%LEN(AV(3)))
     C                   EVAL      MSG = MSG + ' [' + AV(3) + '] ' + RT
     C     MSG           DSPLY
      * E03 MOVE *ALL'xy' into a varying array subfield
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'abcde'
     C                   EVAL      RT = 'ZZ'
     C                   MOVE      *ALL'xy'      AV
     C                   EVAL      MSG = 'E03-1 ' + %CHAR(%LEN(AV(1)))
     C                   EVAL      MSG = MSG + ' [' + AV(1) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E03-2 ' + %CHAR(%LEN(AV(2)))
     C                   EVAL      MSG = MSG + ' [' + AV(2) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E03-3 ' + %CHAR(%LEN(AV(3)))
     C                   EVAL      MSG = MSG + ' [' + AV(3) + '] ' + RT
     C     MSG           DSPLY
      * E04 MOVE *ON into a varying array subfield
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'abcde'
     C                   EVAL      RT = 'ZZ'
     C                   MOVE      *ON           AV
     C                   EVAL      MSG = 'E04-1 ' + %CHAR(%LEN(AV(1)))
     C                   EVAL      MSG = MSG + ' [' + AV(1) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E04-2 ' + %CHAR(%LEN(AV(2)))
     C                   EVAL      MSG = MSG + ' [' + AV(2) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E04-3 ' + %CHAR(%LEN(AV(3)))
     C                   EVAL      MSG = MSG + ' [' + AV(3) + '] ' + RT
     C     MSG           DSPLY
      * E05 MOVEL *BLANKS into a varying array subfield
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'abcde'
     C                   EVAL      RT = 'ZZ'
     C                   MOVEL     *BLANKS       AV
     C                   EVAL      MSG = 'E05-1 ' + %CHAR(%LEN(AV(1)))
     C                   EVAL      MSG = MSG + ' [' + AV(1) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E05-2 ' + %CHAR(%LEN(AV(2)))
     C                   EVAL      MSG = MSG + ' [' + AV(2) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E05-3 ' + %CHAR(%LEN(AV(3)))
     C                   EVAL      MSG = MSG + ' [' + AV(3) + '] ' + RT
     C     MSG           DSPLY
      * E06 MOVEL *ZEROS into a varying array subfield
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'abcde'
     C                   EVAL      RT = 'ZZ'
     C                   MOVEL     *ZEROS        AV
     C                   EVAL      MSG = 'E06-1 ' + %CHAR(%LEN(AV(1)))
     C                   EVAL      MSG = MSG + ' [' + AV(1) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E06-2 ' + %CHAR(%LEN(AV(2)))
     C                   EVAL      MSG = MSG + ' [' + AV(2) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E06-3 ' + %CHAR(%LEN(AV(3)))
     C                   EVAL      MSG = MSG + ' [' + AV(3) + '] ' + RT
     C     MSG           DSPLY
      * E07 MOVEL *ALL'xy' into a varying array subfield
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'abcde'
     C                   EVAL      RT = 'ZZ'
     C                   MOVEL     *ALL'xy'      AV
     C                   EVAL      MSG = 'E07-1 ' + %CHAR(%LEN(AV(1)))
     C                   EVAL      MSG = MSG + ' [' + AV(1) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E07-2 ' + %CHAR(%LEN(AV(2)))
     C                   EVAL      MSG = MSG + ' [' + AV(2) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E07-3 ' + %CHAR(%LEN(AV(3)))
     C                   EVAL      MSG = MSG + ' [' + AV(3) + '] ' + RT
     C     MSG           DSPLY
      * E08 MOVEL *ON into a varying array subfield
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'abcde'
     C                   EVAL      RT = 'ZZ'
     C                   MOVEL     *ON           AV
     C                   EVAL      MSG = 'E08-1 ' + %CHAR(%LEN(AV(1)))
     C                   EVAL      MSG = MSG + ' [' + AV(1) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E08-2 ' + %CHAR(%LEN(AV(2)))
     C                   EVAL      MSG = MSG + ' [' + AV(2) + '] ' + RT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E08-3 ' + %CHAR(%LEN(AV(3)))
     C                   EVAL      MSG = MSG + ' [' + AV(3) + '] ' + RT
     C     MSG           DSPLY
     C                   SETON                                        LR
