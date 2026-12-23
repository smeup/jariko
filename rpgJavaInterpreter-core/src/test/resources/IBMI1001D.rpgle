      * Comparisons of an empty VARYING field with figurative constants: they
      * are equal (jariko issue 1001). Test: Ibmi1001Test.
      *
      * RPG notes: fixed format; D = declarations; C = code; VARYING = a
      * string with a current length (0 here); IF/IFEQ.. ENDIF = condition;
      * *LOVAL, *HIVAL, *BLANKS, *ZEROS, *ALL'x', *ON and *OFF are figurative
      * constants; DSPLY = the output the test asserts on; SETON LR = end.
      * Each tag (G11, K11..) is one comparison, printed with YES or NO.
      * The output was verified on IBM i V7R5.
     D MSG             S             80    VARYING
     D V               S              6    VARYING
     D F               S              2
      * Empty field: =, <=, >= print YES; <>, <, > print NO.
     C                   EVAL      V = ''
     C                   EVAL      MSG = 'G11'
     C                   IF        V = *LOVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G12'
     C                   IF        V <> *LOVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G13'
     C                   IF        V < *LOVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G14'
     C                   IF        V > *LOVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G15'
     C                   IF        V <= *LOVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G16'
     C                   IF        V >= *LOVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G17'
     C                   IF        *LOVAL = V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G18'
     C                   IF        *LOVAL < V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Empty field: =, <=, >= print YES; <>, <, > print NO.
     C                   EVAL      V = ''
     C                   EVAL      MSG = 'G21'
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G22'
     C                   IF        V <> *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G23'
     C                   IF        V < *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G24'
     C                   IF        V > *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G25'
     C                   IF        V <= *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G26'
     C                   IF        V >= *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G27'
     C                   IF        *HIVAL = V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G28'
     C                   IF        *HIVAL < V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Empty field: =, <=, >= print YES; <>, <, > print NO.
     C                   EVAL      V = ''
     C                   EVAL      MSG = 'G31'
     C                   IF        V = *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G32'
     C                   IF        V <> *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G33'
     C                   IF        V < *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G34'
     C                   IF        V > *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G35'
     C                   IF        V <= *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G36'
     C                   IF        V >= *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G37'
     C                   IF        *BLANKS = V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G38'
     C                   IF        *BLANKS < V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Empty field: =, <=, >= print YES; <>, <, > print NO.
     C                   EVAL      V = ''
     C                   EVAL      MSG = 'G41'
     C                   IF        V = *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G42'
     C                   IF        V <> *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G43'
     C                   IF        V < *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G44'
     C                   IF        V > *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G45'
     C                   IF        V <= *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G46'
     C                   IF        V >= *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G47'
     C                   IF        *ZEROS = V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G48'
     C                   IF        *ZEROS < V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Empty field: =, <=, >= print YES; <>, <, > print NO.
     C                   EVAL      V = ''
     C                   EVAL      MSG = 'G51'
     C                   IF        V = *ALL'x'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G52'
     C                   IF        V <> *ALL'x'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G53'
     C                   IF        V < *ALL'x'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G54'
     C                   IF        V > *ALL'x'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G55'
     C                   IF        V <= *ALL'x'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G56'
     C                   IF        V >= *ALL'x'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G57'
     C                   IF        *ALL'x' = V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G58'
     C                   IF        *ALL'x' < V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Empty field: =, <=, >= print YES; <>, <, > print NO.
     C                   EVAL      V = ''
     C                   EVAL      MSG = 'G61'
     C                   IF        V = *ON
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G62'
     C                   IF        V <> *ON
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G63'
     C                   IF        V < *ON
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G64'
     C                   IF        V > *ON
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G65'
     C                   IF        V <= *ON
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G66'
     C                   IF        V >= *ON
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G67'
     C                   IF        *ON = V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G68'
     C                   IF        *ON < V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Empty field: =, <=, >= print YES; <>, <, > print NO.
     C                   EVAL      V = ''
     C                   EVAL      MSG = 'G71'
     C                   IF        V = *OFF
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G72'
     C                   IF        V <> *OFF
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G73'
     C                   IF        V < *OFF
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G74'
     C                   IF        V > *OFF
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G75'
     C                   IF        V <= *OFF
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G76'
     C                   IF        V >= *OFF
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G77'
     C                   IF        *OFF = V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G78'
     C                   IF        *OFF < V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Control: the field is equal to the constant it holds.
     C                   EVAL      V = X'0000'
     C                   EVAL      MSG = 'H12'
     C                   IF        V = *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'H13'
     C                   IF        V = *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Control: the field is equal to the constant it holds.
     C                   EVAL      F = *LOVAL
     C                   EVAL      MSG = 'H21'
     C                   IF        F = *LOVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'H22'
     C                   IF        F = *HIVAL
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'H23'
     C                   IF        F = *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Empty field: =, <=, >= print YES; <>, <, > print NO.
     C                   EVAL      V = ''
     C                   EVAL      MSG = 'H31'
     C                   IF        V = ''
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'H32'
     C                   IF        V = F
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'H33'
     C                   IF        V < ' '
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * Control: the field is equal to the constant it holds.
     C                   SELECT
     C                   WHEN      V = *LOVAL
     C                   EVAL      MSG = 'H41 WHEN LOVAL'
     C                   OTHER
     C                   EVAL      MSG = 'H41 OTHER'
     C                   ENDSL
     C     MSG           DSPLY
     C                   SETON                                        LR
