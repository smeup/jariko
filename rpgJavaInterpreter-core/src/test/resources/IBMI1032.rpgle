      * jariko #1032: a whole data structure compared with figurative
      * constants, strings and other data structures
      * Cases of docs/ibmi-proof/IBMI1032.rpgle left out: 06, 15, 22, 29, 36
      * (*HIVAL against another figurative, also wrong for a character field)
      * and 110-112 (a field of a qualified array element does not parse, #983)
     DM                S             52
     DR                S             20
     DC3               S              3
     DC7               S              7
     DC10              S             10
     DV10              S             10    VARYING
     DDA               DS
     D CA                             3
     D CB                             4
     DDB               DS
     D CC                             7
     DDL               DS
     D CL                            10
     DDZ               DS
     D ZA                             3S 0
     D ZB                             4S 0
     DDP               DS
     D PA                             3P 0
     D PB                             2
     DDO               DS                  OCCURS(2)
     D OA                             3
     C                   EVAL      DA = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DA = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '01 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'ab'
     C                   EVAL      R = '......'
     C                   IF        DA = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '02 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '0000000'
     C                   EVAL      R = '......'
     C                   IF        DA = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '03 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abababa'
     C                   EVAL      R = '......'
     C                   IF        DA = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '04 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '1111111'
     C                   EVAL      R = '......'
     C                   IF        DA = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '05 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *LOVAL
     C                   EVAL      R = '......'
     C                   IF        DA = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '07 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DA = *BLANK
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *BLANK
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *BLANK
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *BLANK
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *BLANK
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *BLANK
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '08 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'ab'
     C                   EVAL      R = '......'
     C                   IF        DA = *BLANK
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *BLANK
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *BLANK
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *BLANK
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *BLANK
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *BLANK
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '09 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DA = *ZEROS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ZEROS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ZEROS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ZEROS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ZEROS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ZEROS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '10 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'ab'
     C                   EVAL      R = '......'
     C                   IF        DA = *ZEROS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ZEROS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ZEROS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ZEROS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ZEROS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ZEROS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '11 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '0000000'
     C                   EVAL      R = '......'
     C                   IF        DA = *ZEROS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ZEROS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ZEROS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ZEROS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ZEROS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ZEROS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '12 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abababa'
     C                   EVAL      R = '......'
     C                   IF        DA = *ZEROS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ZEROS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ZEROS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ZEROS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ZEROS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ZEROS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '13 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '1111111'
     C                   EVAL      R = '......'
     C                   IF        DA = *ZEROS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ZEROS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ZEROS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ZEROS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ZEROS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ZEROS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '14 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *LOVAL
     C                   EVAL      R = '......'
     C                   IF        DA = *ZEROS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ZEROS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ZEROS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ZEROS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ZEROS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ZEROS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '16 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DA = *ALL'ab'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ALL'ab'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ALL'ab'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ALL'ab'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ALL'ab'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ALL'ab'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '17 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'ab'
     C                   EVAL      R = '......'
     C                   IF        DA = *ALL'ab'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ALL'ab'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ALL'ab'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ALL'ab'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ALL'ab'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ALL'ab'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '18 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '0000000'
     C                   EVAL      R = '......'
     C                   IF        DA = *ALL'ab'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ALL'ab'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ALL'ab'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ALL'ab'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ALL'ab'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ALL'ab'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '19 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abababa'
     C                   EVAL      R = '......'
     C                   IF        DA = *ALL'ab'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ALL'ab'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ALL'ab'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ALL'ab'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ALL'ab'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ALL'ab'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '20 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '1111111'
     C                   EVAL      R = '......'
     C                   IF        DA = *ALL'ab'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ALL'ab'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ALL'ab'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ALL'ab'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ALL'ab'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ALL'ab'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '21 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *LOVAL
     C                   EVAL      R = '......'
     C                   IF        DA = *ALL'ab'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ALL'ab'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ALL'ab'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ALL'ab'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ALL'ab'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ALL'ab'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '23 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DA = *ON
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ON
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ON
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ON
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ON
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ON
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '24 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'ab'
     C                   EVAL      R = '......'
     C                   IF        DA = *ON
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ON
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ON
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ON
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ON
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ON
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '25 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '0000000'
     C                   EVAL      R = '......'
     C                   IF        DA = *ON
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ON
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ON
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ON
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ON
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ON
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '26 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abababa'
     C                   EVAL      R = '......'
     C                   IF        DA = *ON
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ON
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ON
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ON
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ON
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ON
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '27 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '1111111'
     C                   EVAL      R = '......'
     C                   IF        DA = *ON
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ON
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ON
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ON
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ON
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ON
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '28 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *LOVAL
     C                   EVAL      R = '......'
     C                   IF        DA = *ON
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *ON
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *ON
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *ON
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *ON
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *ON
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '30 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DA = *OFF
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *OFF
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *OFF
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *OFF
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *OFF
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *OFF
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '31 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'ab'
     C                   EVAL      R = '......'
     C                   IF        DA = *OFF
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *OFF
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *OFF
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *OFF
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *OFF
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *OFF
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '32 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '0000000'
     C                   EVAL      R = '......'
     C                   IF        DA = *OFF
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *OFF
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *OFF
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *OFF
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *OFF
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *OFF
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '33 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abababa'
     C                   EVAL      R = '......'
     C                   IF        DA = *OFF
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *OFF
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *OFF
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *OFF
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *OFF
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *OFF
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '34 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '1111111'
     C                   EVAL      R = '......'
     C                   IF        DA = *OFF
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *OFF
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *OFF
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *OFF
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *OFF
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *OFF
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '35 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *LOVAL
     C                   EVAL      R = '......'
     C                   IF        DA = *OFF
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *OFF
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *OFF
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *OFF
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *OFF
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *OFF
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '37 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DA = *HIVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *HIVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *HIVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *HIVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *HIVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *HIVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '38 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'ab'
     C                   EVAL      R = '......'
     C                   IF        DA = *HIVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *HIVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *HIVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *HIVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *HIVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *HIVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '39 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '0000000'
     C                   EVAL      R = '......'
     C                   IF        DA = *HIVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *HIVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *HIVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *HIVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *HIVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *HIVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '40 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abababa'
     C                   EVAL      R = '......'
     C                   IF        DA = *HIVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *HIVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *HIVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *HIVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *HIVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *HIVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '41 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '1111111'
     C                   EVAL      R = '......'
     C                   IF        DA = *HIVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *HIVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *HIVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *HIVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *HIVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *HIVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '42 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *HIVAL
     C                   EVAL      R = '......'
     C                   IF        DA = *HIVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *HIVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *HIVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *HIVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *HIVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *HIVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '43 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *LOVAL
     C                   EVAL      R = '......'
     C                   IF        DA = *HIVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *HIVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *HIVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *HIVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *HIVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *HIVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '44 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DA = *LOVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *LOVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *LOVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *LOVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *LOVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *LOVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '45 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'ab'
     C                   EVAL      R = '......'
     C                   IF        DA = *LOVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *LOVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *LOVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *LOVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *LOVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *LOVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '46 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '0000000'
     C                   EVAL      R = '......'
     C                   IF        DA = *LOVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *LOVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *LOVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *LOVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *LOVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *LOVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '47 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abababa'
     C                   EVAL      R = '......'
     C                   IF        DA = *LOVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *LOVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *LOVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *LOVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *LOVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *LOVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '48 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '1111111'
     C                   EVAL      R = '......'
     C                   IF        DA = *LOVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *LOVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *LOVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *LOVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *LOVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *LOVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '49 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *HIVAL
     C                   EVAL      R = '......'
     C                   IF        DA = *LOVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *LOVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *LOVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *LOVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *LOVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *LOVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '50 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *LOVAL
     C                   EVAL      R = '......'
     C                   IF        DA = *LOVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> *LOVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < *LOVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > *LOVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= *LOVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= *LOVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '51 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'ab'
     C                   EVAL      R = '......'
     C                   IF        *BLANKS = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        *BLANKS <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        *BLANKS < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        *BLANKS > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        *BLANKS <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        *BLANKS >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '52 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'ab'
     C                   EVAL      R = '......'
     C                   IF        *ZEROS = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        *ZEROS <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        *ZEROS < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        *ZEROS > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        *ZEROS <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        *ZEROS >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '53 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'ab'
     C                   EVAL      R = '......'
     C                   IF        *HIVAL = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        *HIVAL <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        *HIVAL < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        *HIVAL > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        *HIVAL <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        *HIVAL >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '54 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      R = '......'
     C                   IF        DA = 'abc'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> 'abc'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < 'abc'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > 'abc'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= 'abc'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= 'abc'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '55 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      R = '......'
     C                   IF        'abc' = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        'abc' <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        'abc' < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        'abc' > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        'abc' <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        'abc' >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '56 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      R = '......'
     C                   IF        DA = 'abc       '
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> 'abc       '
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < 'abc       '
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > 'abc       '
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= 'abc       '
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= 'abc       '
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '57 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      R = '......'
     C                   IF        'abc       ' = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        'abc       ' <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        'abc       ' < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        'abc       ' > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        'abc       ' <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        'abc       ' >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '58 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      R = '......'
     C                   IF        DA = 'abd'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> 'abd'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < 'abd'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > 'abd'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= 'abd'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= 'abd'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '59 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      R = '......'
     C                   IF        'abd' = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        'abd' <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        'abd' < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        'abd' > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        'abd' <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        'abd' >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '60 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      R = '......'
     C                   IF        DA = 'ab'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> 'ab'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < 'ab'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > 'ab'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= 'ab'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= 'ab'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '61 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      R = '......'
     C                   IF        'ab' = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        'ab' <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        'ab' < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        'ab' > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        'ab' <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        'ab' >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '62 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'a'
     C                   EVAL      R = '......'
     C                   IF        DA = 'A'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> 'A'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < 'A'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > 'A'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= 'A'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= 'A'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '63 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'a'
     C                   EVAL      R = '......'
     C                   IF        'A' = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        'A' <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        'A' < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        'A' > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        'A' <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        'A' >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '64 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '1'
     C                   EVAL      R = '......'
     C                   IF        DA = 'A'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> 'A'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < 'A'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > 'A'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= 'A'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= 'A'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '65 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '1'
     C                   EVAL      R = '......'
     C                   IF        'A' = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        'A' <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        'A' < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        'A' > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        'A' <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        'A' >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '66 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DA = ''
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> ''
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < ''
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > ''
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= ''
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= ''
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '67 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      R = '......'
     C                   IF        DA = ''
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> ''
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < ''
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > ''
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= ''
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= ''
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '68 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      C3 = 'abc'
     C                   EVAL      R = '......'
     C                   IF        DA = C3
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> C3
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < C3
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > C3
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= C3
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= C3
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '69 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      C10 = 'abc'
     C                   EVAL      R = '......'
     C                   IF        C10 = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        C10 <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        C10 < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        C10 > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        C10 <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        C10 >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '70 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      V10 = 'abc'
     C                   EVAL      R = '......'
     C                   IF        DA = V10
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> V10
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < V10
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > V10
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= V10
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= V10
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '71 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      V10 = 'abc'
     C                   EVAL      R = '......'
     C                   IF        V10 = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        V10 <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        V10 < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        V10 > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        V10 <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        V10 >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '72 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      C3 = 'abd'
     C                   EVAL      R = '......'
     C                   IF        DA = C3
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> C3
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < C3
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > C3
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= C3
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= C3
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '73 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      C10 = 'abd'
     C                   EVAL      R = '......'
     C                   IF        C10 = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        C10 <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        C10 < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        C10 > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        C10 <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        C10 >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '74 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      V10 = 'abd'
     C                   EVAL      R = '......'
     C                   IF        DA = V10
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> V10
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < V10
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > V10
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= V10
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= V10
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '75 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      V10 = 'abd'
     C                   EVAL      R = '......'
     C                   IF        V10 = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        V10 <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        V10 < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        V10 > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        V10 <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        V10 >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '76 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      DB = 'abc'
     C                   EVAL      R = '......'
     C                   IF        DA = DB
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> DB
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < DB
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > DB
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= DB
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= DB
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '77 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      DL = 'abc'
     C                   EVAL      R = '......'
     C                   IF        DA = DL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> DL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < DL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > DL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= DL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= DL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '78 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      DB = 'abd'
     C                   EVAL      R = '......'
     C                   IF        DA = DB
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> DB
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < DB
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > DB
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= DB
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= DB
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '79 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      DL = 'abd'
     C                   EVAL      R = '......'
     C                   IF        DA = DL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> DL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < DL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > DL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= DL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= DL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '80 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'b'
     C                   EVAL      DB = 'a'
     C                   EVAL      R = '......'
     C                   IF        DA = DB
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> DB
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < DB
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > DB
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= DB
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= DB
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '81 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'b'
     C                   EVAL      DL = 'a'
     C                   EVAL      R = '......'
     C                   IF        DA = DL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> DL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < DL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > DL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= DL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= DL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '82 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'a'
     C                   EVAL      DB = 'A'
     C                   EVAL      R = '......'
     C                   IF        DA = DB
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> DB
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < DB
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > DB
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= DB
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= DB
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '83 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'a'
     C                   EVAL      DL = 'A'
     C                   EVAL      R = '......'
     C                   IF        DA = DL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> DL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < DL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > DL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= DL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= DL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '84 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '1'
     C                   EVAL      DB = 'A'
     C                   EVAL      R = '......'
     C                   IF        DA = DB
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> DB
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < DB
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > DB
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= DB
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= DB
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '85 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = '1'
     C                   EVAL      DL = 'A'
     C                   EVAL      R = '......'
     C                   IF        DA = DL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> DL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < DL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > DL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= DL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= DL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '86 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DA = DB
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DA <> DB
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DA < DB
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DA > DB
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DA <= DB
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DA >= DB
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '87 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      DL = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DL = DA
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DL <> DA
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DL < DA
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DL > DA
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DL <= DA
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DL >= DA
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '88 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      ZA = 0
     C                   EVAL      ZB = 0
     C                   EVAL      R = '......'
     C                   IF        DZ = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DZ <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DZ < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DZ > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DZ <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DZ >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '89 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      ZA = 0
     C                   EVAL      ZB = 0
     C                   EVAL      R = '......'
     C                   IF        DZ = *ZEROS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DZ <> *ZEROS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DZ < *ZEROS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DZ > *ZEROS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DZ <= *ZEROS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DZ >= *ZEROS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '90 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      ZA = 12
     C                   EVAL      ZB = 0
     C                   EVAL      R = '......'
     C                   IF        DZ = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DZ <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DZ < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DZ > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DZ <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DZ >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '91 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      ZA = 12
     C                   EVAL      ZB = 0
     C                   EVAL      R = '......'
     C                   IF        DZ = *ZEROS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DZ <> *ZEROS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DZ < *ZEROS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DZ > *ZEROS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DZ <= *ZEROS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DZ >= *ZEROS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '92 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      ZA = -1
     C                   EVAL      ZB = 0
     C                   EVAL      R = '......'
     C                   IF        DZ = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DZ <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DZ < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DZ > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DZ <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DZ >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '93 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      ZA = -1
     C                   EVAL      ZB = 0
     C                   EVAL      R = '......'
     C                   IF        DZ = *ZEROS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DZ <> *ZEROS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DZ < *ZEROS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DZ > *ZEROS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DZ <= *ZEROS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DZ >= *ZEROS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '94 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DZ = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DZ = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DZ <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DZ < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DZ > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DZ <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DZ >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '95 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DZ = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DZ = *ZEROS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DZ <> *ZEROS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DZ < *ZEROS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DZ > *ZEROS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DZ <= *ZEROS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DZ >= *ZEROS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '96 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      ZA = 12
     C                   EVAL      ZB = 34
     C                   EVAL      R = '......'
     C                   IF        DZ = '0120034'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DZ <> '0120034'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DZ < '0120034'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DZ > '0120034'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DZ <= '0120034'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DZ >= '0120034'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '97 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      PA = 0
     C                   EVAL      PB = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DP = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DP <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DP < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DP > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DP <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DP >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '98 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      PA = 0
     C                   EVAL      PB = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DP = *ZEROS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DP <> *ZEROS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DP < *ZEROS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DP > *ZEROS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DP <= *ZEROS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DP >= *ZEROS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '99 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      PA = 0
     C                   EVAL      PB = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DP = *HIVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DP <> *HIVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DP < *HIVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DP > *HIVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DP <= *HIVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DP >= *HIVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '100 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      PA = 0
     C                   EVAL      PB = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DP = *LOVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DP <> *LOVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DP < *LOVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DP > *LOVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DP <= *LOVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DP >= *LOVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '101 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      PA = 12
     C                   EVAL      PB = 'xy'
     C                   EVAL      R = '......'
     C                   IF        DP = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DP <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DP < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DP > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DP <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DP >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '102 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      PA = 12
     C                   EVAL      PB = 'xy'
     C                   EVAL      R = '......'
     C                   IF        DP = *ZEROS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DP <> *ZEROS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DP < *ZEROS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DP > *ZEROS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DP <= *ZEROS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DP >= *ZEROS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '103 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      PA = 12
     C                   EVAL      PB = 'xy'
     C                   EVAL      R = '......'
     C                   IF        DP = *HIVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DP <> *HIVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DP < *HIVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DP > *HIVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DP <= *HIVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DP >= *HIVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '104 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      PA = 12
     C                   EVAL      PB = 'xy'
     C                   EVAL      R = '......'
     C                   IF        DP = *LOVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DP <> *LOVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DP < *LOVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DP > *LOVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DP <= *LOVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DP >= *LOVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '105 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DP = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DP = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DP <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DP < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DP > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DP <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DP >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '106 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DP = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DP = *ZEROS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DP <> *ZEROS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DP < *ZEROS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DP > *ZEROS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DP <= *ZEROS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DP >= *ZEROS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '107 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DP = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DP = *HIVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DP <> *HIVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DP < *HIVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DP > *HIVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DP <= *HIVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DP >= *HIVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '108 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DP = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DP = *LOVAL
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DP <> *LOVAL
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DP < *LOVAL
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DP > *LOVAL
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DP <= *LOVAL
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DP >= *LOVAL
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '109 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      OA = *BLANKS
     C                   EVAL      R = '......'
     C                   IF        DO = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   ENDIF
     C                   IF        DO <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   ENDIF
     C                   IF        DO < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   ENDIF
     C                   IF        DO > *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   ENDIF
     C                   IF        DO <= *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   ENDIF
     C                   IF        DO >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   ENDIF
     C                   EVAL      M = '113 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C     DA            IFEQ      *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   END
     C     DA            IFNE      *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   END
     C     DA            IFLT      *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   END
     C     DA            IFGT      *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   END
     C     DA            IFLE      *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   END
     C     DA            IFGE      *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   END
     C                   EVAL      M = 'F1 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C                   MOVE      *OFF          *IN50
     C                   MOVE      *OFF          *IN51
     C                   MOVE      *OFF          *IN52
     C     DA            COMP      *BLANKS                            505152
     C                   IF        *IN50
     C                   EVAL      %SUBST(R:1:1) = 'G'
     C                   ENDIF
     C                   IF        *IN51
     C                   EVAL      %SUBST(R:2:1) = 'L'
     C                   ENDIF
     C                   IF        *IN52
     C                   EVAL      %SUBST(R:3:1) = 'E'
     C                   ENDIF
     C                   EVAL      M = 'F2 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C                   SELECT
     C     DA            WHENEQ    *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'W'
     C                   OTHER
     C                   EVAL      %SUBST(R:1:1) = 'O'
     C                   ENDSL
     C     DA            DOWEQ     *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'D'
     C                   LEAVE
     C                   ENDDO
     C                   SELECT
     C                   WHEN      DA = *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'W'
     C                   OTHER
     C                   EVAL      %SUBST(R:3:1) = 'O'
     C                   ENDSL
     C                   EVAL      M = 'F3 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C     DA            IFEQ      'abc'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   END
     C     DA            IFNE      'abc'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   END
     C     DA            IFLT      'abc'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   END
     C     DA            IFGT      'abc'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   END
     C     DA            IFLE      'abc'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   END
     C     DA            IFGE      'abc'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   END
     C                   EVAL      M = 'F4 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C                   MOVE      *OFF          *IN50
     C                   MOVE      *OFF          *IN51
     C                   MOVE      *OFF          *IN52
     C     DA            COMP      'abc'                              505152
     C                   IF        *IN50
     C                   EVAL      %SUBST(R:1:1) = 'G'
     C                   ENDIF
     C                   IF        *IN51
     C                   EVAL      %SUBST(R:2:1) = 'L'
     C                   ENDIF
     C                   IF        *IN52
     C                   EVAL      %SUBST(R:3:1) = 'E'
     C                   ENDIF
     C                   EVAL      M = 'F5 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C                   SELECT
     C     DA            WHENEQ    'abc'
     C                   EVAL      %SUBST(R:1:1) = 'W'
     C                   OTHER
     C                   EVAL      %SUBST(R:1:1) = 'O'
     C                   ENDSL
     C     DA            DOWEQ     'abc'
     C                   EVAL      %SUBST(R:2:1) = 'D'
     C                   LEAVE
     C                   ENDDO
     C                   SELECT
     C                   WHEN      DA = 'abc'
     C                   EVAL      %SUBST(R:3:1) = 'W'
     C                   OTHER
     C                   EVAL      %SUBST(R:3:1) = 'O'
     C                   ENDSL
     C                   EVAL      M = 'F6 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C     DA            IFEQ      DB
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   END
     C     DA            IFNE      DB
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   END
     C     DA            IFLT      DB
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   END
     C     DA            IFGT      DB
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   END
     C     DA            IFLE      DB
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   END
     C     DA            IFGE      DB
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   END
     C                   EVAL      M = 'F7 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C                   MOVE      *OFF          *IN50
     C                   MOVE      *OFF          *IN51
     C                   MOVE      *OFF          *IN52
     C     DA            COMP      DB                                 505152
     C                   IF        *IN50
     C                   EVAL      %SUBST(R:1:1) = 'G'
     C                   ENDIF
     C                   IF        *IN51
     C                   EVAL      %SUBST(R:2:1) = 'L'
     C                   ENDIF
     C                   IF        *IN52
     C                   EVAL      %SUBST(R:3:1) = 'E'
     C                   ENDIF
     C                   EVAL      M = 'F8 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = *BLANKS
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C                   SELECT
     C     DA            WHENEQ    DB
     C                   EVAL      %SUBST(R:1:1) = 'W'
     C                   OTHER
     C                   EVAL      %SUBST(R:1:1) = 'O'
     C                   ENDSL
     C     DA            DOWEQ     DB
     C                   EVAL      %SUBST(R:2:1) = 'D'
     C                   LEAVE
     C                   ENDDO
     C                   SELECT
     C                   WHEN      DA = DB
     C                   EVAL      %SUBST(R:3:1) = 'W'
     C                   OTHER
     C                   EVAL      %SUBST(R:3:1) = 'O'
     C                   ENDSL
     C                   EVAL      M = 'F9 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C     DA            IFEQ      *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   END
     C     DA            IFNE      *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   END
     C     DA            IFLT      *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   END
     C     DA            IFGT      *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   END
     C     DA            IFLE      *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   END
     C     DA            IFGE      *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   END
     C                   EVAL      M = 'F10 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C                   MOVE      *OFF          *IN50
     C                   MOVE      *OFF          *IN51
     C                   MOVE      *OFF          *IN52
     C     DA            COMP      *BLANKS                            505152
     C                   IF        *IN50
     C                   EVAL      %SUBST(R:1:1) = 'G'
     C                   ENDIF
     C                   IF        *IN51
     C                   EVAL      %SUBST(R:2:1) = 'L'
     C                   ENDIF
     C                   IF        *IN52
     C                   EVAL      %SUBST(R:3:1) = 'E'
     C                   ENDIF
     C                   EVAL      M = 'F11 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C                   SELECT
     C     DA            WHENEQ    *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'W'
     C                   OTHER
     C                   EVAL      %SUBST(R:1:1) = 'O'
     C                   ENDSL
     C     DA            DOWEQ     *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'D'
     C                   LEAVE
     C                   ENDDO
     C                   SELECT
     C                   WHEN      DA = *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'W'
     C                   OTHER
     C                   EVAL      %SUBST(R:3:1) = 'O'
     C                   ENDSL
     C                   EVAL      M = 'F12 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C     DA            IFEQ      'abc'
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   END
     C     DA            IFNE      'abc'
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   END
     C     DA            IFLT      'abc'
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   END
     C     DA            IFGT      'abc'
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   END
     C     DA            IFLE      'abc'
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   END
     C     DA            IFGE      'abc'
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   END
     C                   EVAL      M = 'F13 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C                   MOVE      *OFF          *IN50
     C                   MOVE      *OFF          *IN51
     C                   MOVE      *OFF          *IN52
     C     DA            COMP      'abc'                              505152
     C                   IF        *IN50
     C                   EVAL      %SUBST(R:1:1) = 'G'
     C                   ENDIF
     C                   IF        *IN51
     C                   EVAL      %SUBST(R:2:1) = 'L'
     C                   ENDIF
     C                   IF        *IN52
     C                   EVAL      %SUBST(R:3:1) = 'E'
     C                   ENDIF
     C                   EVAL      M = 'F14 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C                   SELECT
     C     DA            WHENEQ    'abc'
     C                   EVAL      %SUBST(R:1:1) = 'W'
     C                   OTHER
     C                   EVAL      %SUBST(R:1:1) = 'O'
     C                   ENDSL
     C     DA            DOWEQ     'abc'
     C                   EVAL      %SUBST(R:2:1) = 'D'
     C                   LEAVE
     C                   ENDDO
     C                   SELECT
     C                   WHEN      DA = 'abc'
     C                   EVAL      %SUBST(R:3:1) = 'W'
     C                   OTHER
     C                   EVAL      %SUBST(R:3:1) = 'O'
     C                   ENDSL
     C                   EVAL      M = 'F15 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C     DA            IFEQ      DB
     C                   EVAL      %SUBST(R:1:1) = 'E'
     C                   END
     C     DA            IFNE      DB
     C                   EVAL      %SUBST(R:2:1) = 'N'
     C                   END
     C     DA            IFLT      DB
     C                   EVAL      %SUBST(R:3:1) = 'L'
     C                   END
     C     DA            IFGT      DB
     C                   EVAL      %SUBST(R:4:1) = 'G'
     C                   END
     C     DA            IFLE      DB
     C                   EVAL      %SUBST(R:5:1) = 'A'
     C                   END
     C     DA            IFGE      DB
     C                   EVAL      %SUBST(R:6:1) = 'B'
     C                   END
     C                   EVAL      M = 'F16 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C                   MOVE      *OFF          *IN50
     C                   MOVE      *OFF          *IN51
     C                   MOVE      *OFF          *IN52
     C     DA            COMP      DB                                 505152
     C                   IF        *IN50
     C                   EVAL      %SUBST(R:1:1) = 'G'
     C                   ENDIF
     C                   IF        *IN51
     C                   EVAL      %SUBST(R:2:1) = 'L'
     C                   ENDIF
     C                   IF        *IN52
     C                   EVAL      %SUBST(R:3:1) = 'E'
     C                   ENDIF
     C                   EVAL      M = 'F17 [' + R + ']'
     C     M             DSPLY
     C                   EVAL      DA = 'abc'
     C                   EVAL      DB = *BLANKS
     C                   EVAL      R = '......'
     C                   SELECT
     C     DA            WHENEQ    DB
     C                   EVAL      %SUBST(R:1:1) = 'W'
     C                   OTHER
     C                   EVAL      %SUBST(R:1:1) = 'O'
     C                   ENDSL
     C     DA            DOWEQ     DB
     C                   EVAL      %SUBST(R:2:1) = 'D'
     C                   LEAVE
     C                   ENDDO
     C                   SELECT
     C                   WHEN      DA = DB
     C                   EVAL      %SUBST(R:3:1) = 'W'
     C                   OTHER
     C                   EVAL      %SUBST(R:3:1) = 'O'
     C                   ENDSL
     C                   EVAL      M = 'F18 [' + R + ']'
     C     M             DSPLY
     C                   SETON                                        LR
