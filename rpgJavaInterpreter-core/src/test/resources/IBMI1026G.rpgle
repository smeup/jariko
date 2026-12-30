      * jariko #1026: figurative constants to %SUBST of a varying
      * string, *HIVAL and *LOVAL (not sure that the compiler accepts
      * them all: apart from IBMI1026B).
     DS10              S             10
     DV10              S             10    VARYING
     DW10              S             10    VARYING
     DC3               S              3
     DC10              S             10
     DI                S             10I 0
     DL                S             10I 0
     DPS               S              5P 0
     DZL               S              3S 0
     DE                S              3
     DMSG              S             52
      * 01 varying: *BLANKS
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:2:3)=*BLANKS
     C                   EVAL      MSG='01 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 02 varying: *BLANKS no length
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:3)=*BLANKS
     C                   EVAL      MSG='02 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 03 varying: *ZEROS
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:2:3)=*ZEROS
     C                   EVAL      MSG='03 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 04 varying: *ZEROS no length
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:3)=*ZEROS
     C                   EVAL      MSG='04 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 05 varying: *ALL'xy'
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:2:3)=*ALL'xy'
     C                   EVAL      MSG='05 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 06 varying: *ALL'xy' no length
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:3)=*ALL'xy'
     C                   EVAL      MSG='06 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 07 varying: *ON
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:2:3)=*ON
     C                   EVAL      MSG='07 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 08 varying: *ON no length
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:3)=*ON
     C                   EVAL      MSG='08 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 09 varying: *OFF
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:2:3)=*OFF
     C                   EVAL      MSG='09 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 10 varying: *OFF no length
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:3)=*OFF
     C                   EVAL      MSG='10 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 11 fixed: *HIVAL (1 = the three characters)
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4:3)=*HIVAL
     C                   EVAL      C3='0'
     C                   IF        %SUBST(S10:4:3)=*HIVAL
     C                   EVAL      C3='1'
     C                   ENDIF
     C                   EVAL      %SUBST(S10:4:3)='...'
     C                   EVAL      MSG='11 ['+S10+'/'+C3+']'
     C     MSG           DSPLY
      * 12 fixed: *LOVAL (1 = the three characters)
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4:3)=*LOVAL
     C                   EVAL      C3='0'
     C                   IF        %SUBST(S10:4:3)=*LOVAL
     C                   EVAL      C3='1'
     C                   ENDIF
     C                   EVAL      %SUBST(S10:4:3)='...'
     C                   EVAL      MSG='12 ['+S10+'/'+C3+']'
     C     MSG           DSPLY
     C                   SETON                                        LR
