      * IFxx comparisons of an empty VARYING field with figurative constants
      * (jariko issue 1001). Test: Ibmi1001Test.
      *
      * RPG notes: fixed format; D = declarations; C = code; VARYING = a
      * string with a current length (0 here); IF/IFEQ.. ENDIF = condition;
      * *LOVAL, *HIVAL, *BLANKS, *ZEROS, *ALL'x', *ON and *OFF are figurative
      * constants; DSPLY = the output the test asserts on; SETON LR = end.
      * Each tag (G11, K11..) is one comparison, printed with YES or NO.
      * The output was verified on IBM i V7R5.
     D MSG             S             80    VARYING
     D V               S              6    VARYING
     C                   EVAL      V = ''
      * Empty field: IFEQ, IFGE, IFLE print YES; IFNE, IFGT, IFLT print NO.
     C                   EVAL      MSG = 'K11'
     C     V             IFEQ      *ON
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K12'
     C     V             IFNE      *ON
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K13'
     C     V             IFGT      *ON
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K14'
     C     V             IFLT      *ON
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K15'
     C     V             IFGE      *ON
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K16'
     C     V             IFLE      *ON
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K17'
     C     *ON           IFEQ      V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Empty field: IFEQ, IFGE, IFLE print YES; IFNE, IFGT, IFLT print NO.
     C                   EVAL      MSG = 'K21'
     C     V             IFEQ      *OFF
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K22'
     C     V             IFNE      *OFF
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K23'
     C     V             IFGT      *OFF
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K24'
     C     V             IFLT      *OFF
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K25'
     C     V             IFGE      *OFF
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K26'
     C     V             IFLE      *OFF
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K27'
     C     *OFF          IFEQ      V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Empty field: IFEQ, IFGE, IFLE print YES; IFNE, IFGT, IFLT print NO.
     C                   EVAL      MSG = 'K31'
     C     V             IFEQ      *LOVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K32'
     C     V             IFNE      *LOVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K33'
     C     V             IFGT      *LOVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K34'
     C     V             IFLT      *LOVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K35'
     C     V             IFGE      *LOVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K36'
     C     V             IFLE      *LOVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K37'
     C     *LOVAL        IFEQ      V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Empty field: IFEQ, IFGE, IFLE print YES; IFNE, IFGT, IFLT print NO.
     C                   EVAL      MSG = 'K41'
     C     V             IFEQ      *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K42'
     C     V             IFNE      *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K43'
     C     V             IFGT      *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K44'
     C     V             IFLT      *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K45'
     C     V             IFGE      *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K46'
     C     V             IFLE      *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K47'
     C     *HIVAL        IFEQ      V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Empty field: IFEQ, IFGE, IFLE print YES; IFNE, IFGT, IFLT print NO.
     C                   EVAL      MSG = 'K51'
     C     V             IFEQ      *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K52'
     C     V             IFNE      *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K53'
     C     V             IFGT      *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K54'
     C     V             IFLT      *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K55'
     C     V             IFGE      *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K56'
     C     V             IFLE      *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K57'
     C     *BLANKS       IFEQ      V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Empty field: IFEQ, IFGE, IFLE print YES; IFNE, IFGT, IFLT print NO.
     C                   EVAL      MSG = 'K61'
     C     V             IFEQ      *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K62'
     C     V             IFNE      *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K63'
     C     V             IFGT      *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K64'
     C     V             IFLT      *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K65'
     C     V             IFGE      *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K66'
     C     V             IFLE      *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'K67'
     C     *ZEROS        IFEQ      V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   SETON                                        LR
