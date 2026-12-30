      * jariko #1084: MOVE and MOVEL of characters into integer and
      * jariko #1084: unsigned fields. The target starts negative (when it can),
      * jariko #1084: a plus after its name means it starts positive.
     DC1               S              1
     DC3               S              3
     DC5               S              5
     DC10              S             10
     DV10              S             10    VARYING
     DI3               S              3I 0
     DU3               S              3U 0
     DI5               S              5I 0
     DU5               S              5U 0
     DI10              S             10I 0
     DU10              S             10U 0
     DI20              S             20I 0
     DU20              S             20U 0
     DMSG              S             52
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           I3
     C                   EVAL      MSG = 'A001 MOVE I3 V=AB [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A001 MOVE I3 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A001 MOVE I3 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A001 MOVE I3 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           I3
     C                   EVAL      MSG = 'A002 MOVEL I3 V=AB [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A002 MOVEL I3 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A002 MOVEL I3 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A002 MOVEL I3 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      V10 = ''
     C                   MOVE      V10           I3
     C                   EVAL      MSG = 'A003 MOVE I3 V=empty [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A003 MOVE I3 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A003 MOVE I3 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A003 MOVE I3 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           I3
     C                   EVAL      MSG = 'A004 MOVEL I3 V=empty [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A004 MOVEL I3 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A004 MOVEL I3 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A004 MOVEL I3 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            I3
     C                   EVAL      MSG = 'A005 MOVE I3 12L [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A005 MOVE I3 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A005 MOVE I3 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A005 MOVE I3 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            I3
     C                   EVAL      MSG = 'A006 MOVEL I3 12L [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A006 MOVEL I3 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A006 MOVEL I3 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A006 MOVEL I3 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            I3
     C                   EVAL      MSG = 'A007 MOVE I3 _7J [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A007 MOVE I3 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A007 MOVE I3 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A007 MOVE I3 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            I3
     C                   EVAL      MSG = 'A008 MOVEL I3 _7J [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A008 MOVEL I3 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A008 MOVEL I3 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A008 MOVEL I3 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            I3
     C                   EVAL      MSG = 'A009 MOVE I3 blank3 [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A009 MOVE I3 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A009 MOVE I3 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A009 MOVE I3 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            I3
     C                   EVAL      MSG = 'A010 MOVEL I3 blank3 [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A010 MOVEL I3 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A010 MOVEL I3 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A010 MOVEL I3 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            I3
     C                   EVAL      MSG = 'A011 MOVE I3 -12 [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A011 MOVE I3 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A011 MOVE I3 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A011 MOVE I3 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            I3
     C                   EVAL      MSG = 'A012 MOVEL I3 -12 [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A012 MOVEL I3 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A012 MOVEL I3 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A012 MOVEL I3 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            I3
     C                   EVAL      MSG = 'A013 MOVE I3 ABCDN [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A013 MOVE I3 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A013 MOVE I3 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A013 MOVE I3 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            I3
     C                   EVAL      MSG = 'A014 MOVEL I3 ABCDN [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A014 MOVEL I3 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A014 MOVEL I3 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A014 MOVEL I3 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           I3
     C                   EVAL      MSG = 'A015 MOVE I3 ABCDEFGHIJ [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A015 MOVE I3 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A015 MOVE I3 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A015 MOVE I3 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           I3
     C                   EVAL      MSG = 'A016 MOVEL I3 ABCDEFGHIJ [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A016 MOVEL I3 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A016 MOVEL I3 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A016 MOVEL I3 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           I3
     C                   EVAL      MSG = 'A017 MOVE I3 ABCDN67890 [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A017 MOVE I3 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A017 MOVE I3 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A017 MOVE I3 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           I3
     C                   EVAL      MSG = 'A018 MOVEL I3 ABCDN67890 [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A018 MOVEL I3 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A018 MOVEL I3 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A018 MOVEL I3 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           I3
     C                   EVAL      MSG = 'A019 MOVE I3 0000000012 [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A019 MOVE I3 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A019 MOVE I3 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A019 MOVE I3 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           I3
     C                   EVAL      MSG = 'A020 MOVEL I3 0000000012 [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A020 MOVEL I3 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A020 MOVEL I3 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A020 MOVEL I3 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 123
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           I3
     C                   EVAL      MSG = 'A021 MOVE I3+ V=AB [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A021 MOVE I3+ V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A021 MOVE I3+ V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A021 MOVE I3+ V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 123
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           I3
     C                   EVAL      MSG = 'A022 MOVEL I3+ V=AB [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A022 MOVEL I3+ V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A022 MOVEL I3+ V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A022 MOVEL I3+ V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 123
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            I3
     C                   EVAL      MSG = 'A023 MOVE I3+ 12L [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A023 MOVE I3+ 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A023 MOVE I3+ 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A023 MOVE I3+ 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 123
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            I3
     C                   EVAL      MSG = 'A024 MOVEL I3+ 12L [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A024 MOVEL I3+ 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A024 MOVEL I3+ 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A024 MOVEL I3+ 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 123
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            I3
     C                   EVAL      MSG = 'A025 MOVE I3+ _7J [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A025 MOVE I3+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A025 MOVE I3+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A025 MOVE I3+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = 123
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            I3
     C                   EVAL      MSG = 'A026 MOVEL I3+ _7J [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A026 MOVEL I3+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A026 MOVEL I3+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A026 MOVEL I3+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           I3
     C                   EVAL      MSG = 'A027 MOVE(P) I3 V=AB [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A027 MOVE(P) I3 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A027 MOVE(P) I3 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A027 MOVE(P) I3 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           I3
     C                   EVAL      MSG = 'A028 MOVEL(P) I3 V=AB [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A028 MOVEL(P) I3 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A028 MOVEL(P) I3 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A028 MOVEL(P) I3 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           I3
     C                   EVAL      MSG = 'A029 MOVE(P) I3 V=empty [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A029 MOVE(P) I3 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A029 MOVE(P) I3 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A029 MOVE(P) I3 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           I3
     C                   EVAL      MSG = 'A030 MOVEL(P) I3 V=empty [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A030 MOVEL(P) I3 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A030 MOVEL(P) I3 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A030 MOVEL(P) I3 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            I3
     C                   EVAL      MSG = 'A031 MOVE(P) I3 12L [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A031 MOVE(P) I3 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A031 MOVE(P) I3 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A031 MOVE(P) I3 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I3 = -123
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            I3
     C                   EVAL      MSG = 'A032 MOVEL(P) I3 12L [' +
     C                             %CHAR(I3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A032 MOVEL(P) I3 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A032 MOVEL(P) I3 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A032 MOVEL(P) I3 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           U3
     C                   EVAL      MSG = 'A033 MOVE U3 V=AB [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A033 MOVE U3 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A033 MOVE U3 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A033 MOVE U3 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           U3
     C                   EVAL      MSG = 'A034 MOVEL U3 V=AB [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A034 MOVEL U3 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A034 MOVEL U3 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A034 MOVEL U3 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      V10 = ''
     C                   MOVE      V10           U3
     C                   EVAL      MSG = 'A035 MOVE U3 V=empty [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A035 MOVE U3 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A035 MOVE U3 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A035 MOVE U3 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           U3
     C                   EVAL      MSG = 'A036 MOVEL U3 V=empty [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A036 MOVEL U3 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A036 MOVEL U3 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A036 MOVEL U3 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            U3
     C                   EVAL      MSG = 'A037 MOVE U3 12L [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A037 MOVE U3 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A037 MOVE U3 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A037 MOVE U3 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            U3
     C                   EVAL      MSG = 'A038 MOVEL U3 12L [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A038 MOVEL U3 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A038 MOVEL U3 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A038 MOVEL U3 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            U3
     C                   EVAL      MSG = 'A039 MOVE U3 _7J [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A039 MOVE U3 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A039 MOVE U3 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A039 MOVE U3 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            U3
     C                   EVAL      MSG = 'A040 MOVEL U3 _7J [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A040 MOVEL U3 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A040 MOVEL U3 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A040 MOVEL U3 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            U3
     C                   EVAL      MSG = 'A041 MOVE U3 blank3 [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A041 MOVE U3 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A041 MOVE U3 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A041 MOVE U3 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            U3
     C                   EVAL      MSG = 'A042 MOVEL U3 blank3 [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A042 MOVEL U3 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A042 MOVEL U3 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A042 MOVEL U3 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            U3
     C                   EVAL      MSG = 'A043 MOVE U3 -12 [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A043 MOVE U3 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A043 MOVE U3 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A043 MOVE U3 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            U3
     C                   EVAL      MSG = 'A044 MOVEL U3 -12 [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A044 MOVEL U3 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A044 MOVEL U3 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A044 MOVEL U3 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            U3
     C                   EVAL      MSG = 'A045 MOVE U3 ABCDN [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A045 MOVE U3 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A045 MOVE U3 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A045 MOVE U3 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            U3
     C                   EVAL      MSG = 'A046 MOVEL U3 ABCDN [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A046 MOVEL U3 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A046 MOVEL U3 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A046 MOVEL U3 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           U3
     C                   EVAL      MSG = 'A047 MOVE U3 ABCDEFGHIJ [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A047 MOVE U3 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A047 MOVE U3 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A047 MOVE U3 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           U3
     C                   EVAL      MSG = 'A048 MOVEL U3 ABCDEFGHIJ [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A048 MOVEL U3 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A048 MOVEL U3 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A048 MOVEL U3 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           U3
     C                   EVAL      MSG = 'A049 MOVE U3 ABCDN67890 [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A049 MOVE U3 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A049 MOVE U3 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A049 MOVE U3 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           U3
     C                   EVAL      MSG = 'A050 MOVEL U3 ABCDN67890 [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A050 MOVEL U3 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A050 MOVEL U3 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A050 MOVEL U3 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           U3
     C                   EVAL      MSG = 'A051 MOVE U3 0000000012 [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A051 MOVE U3 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A051 MOVE U3 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A051 MOVE U3 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           U3
     C                   EVAL      MSG = 'A052 MOVEL U3 0000000012 [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A052 MOVEL U3 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A052 MOVEL U3 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A052 MOVEL U3 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           U3
     C                   EVAL      MSG = 'A053 MOVE(P) U3 V=AB [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A053 MOVE(P) U3 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A053 MOVE(P) U3 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A053 MOVE(P) U3 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           U3
     C                   EVAL      MSG = 'A054 MOVEL(P) U3 V=AB [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A054 MOVEL(P) U3 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A054 MOVEL(P) U3 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A054 MOVEL(P) U3 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           U3
     C                   EVAL      MSG = 'A055 MOVE(P) U3 V=empty [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A055 MOVE(P) U3 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A055 MOVE(P) U3 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A055 MOVE(P) U3 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           U3
     C                   EVAL      MSG = 'A056 MOVEL(P) U3 V=empty [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A056 MOVEL(P) U3 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A056 MOVEL(P) U3 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A056 MOVEL(P) U3 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            U3
     C                   EVAL      MSG = 'A057 MOVE(P) U3 12L [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A057 MOVE(P) U3 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A057 MOVE(P) U3 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A057 MOVE(P) U3 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U3 = 234
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            U3
     C                   EVAL      MSG = 'A058 MOVEL(P) U3 12L [' +
     C                             %CHAR(U3) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A058 MOVEL(P) U3 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A058 MOVEL(P) U3 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A058 MOVEL(P) U3 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           I5
     C                   EVAL      MSG = 'A059 MOVE I5 V=AB [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A059 MOVE I5 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A059 MOVE I5 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A059 MOVE I5 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           I5
     C                   EVAL      MSG = 'A060 MOVEL I5 V=AB [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A060 MOVEL I5 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A060 MOVEL I5 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A060 MOVEL I5 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      V10 = ''
     C                   MOVE      V10           I5
     C                   EVAL      MSG = 'A061 MOVE I5 V=empty [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A061 MOVE I5 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A061 MOVE I5 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A061 MOVE I5 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           I5
     C                   EVAL      MSG = 'A062 MOVEL I5 V=empty [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A062 MOVEL I5 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A062 MOVEL I5 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A062 MOVEL I5 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'A063 MOVE I5 12L [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A063 MOVE I5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A063 MOVE I5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A063 MOVE I5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'A064 MOVEL I5 12L [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A064 MOVEL I5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A064 MOVEL I5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A064 MOVEL I5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'A065 MOVE I5 _7J [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A065 MOVE I5 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A065 MOVE I5 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A065 MOVE I5 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'A066 MOVEL I5 _7J [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A066 MOVEL I5 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A066 MOVEL I5 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A066 MOVEL I5 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'A067 MOVE I5 blank3 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A067 MOVE I5 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A067 MOVE I5 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A067 MOVE I5 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'A068 MOVEL I5 blank3 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A068 MOVEL I5 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A068 MOVEL I5 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A068 MOVEL I5 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'A069 MOVE I5 -12 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A069 MOVE I5 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A069 MOVE I5 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A069 MOVE I5 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'A070 MOVEL I5 -12 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A070 MOVEL I5 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A070 MOVEL I5 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A070 MOVEL I5 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            I5
     C                   EVAL      MSG = 'A071 MOVE I5 ABCDN [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A071 MOVE I5 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A071 MOVE I5 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A071 MOVE I5 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            I5
     C                   EVAL      MSG = 'A072 MOVEL I5 ABCDN [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A072 MOVEL I5 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A072 MOVEL I5 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A072 MOVEL I5 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           I5
     C                   EVAL      MSG = 'A073 MOVE I5 ABCDEFGHIJ [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A073 MOVE I5 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A073 MOVE I5 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A073 MOVE I5 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           I5
     C                   EVAL      MSG = 'A074 MOVEL I5 ABCDEFGHIJ [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A074 MOVEL I5 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A074 MOVEL I5 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A074 MOVEL I5 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           I5
     C                   EVAL      MSG = 'A075 MOVE I5 ABCDN67890 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A075 MOVE I5 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A075 MOVE I5 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A075 MOVE I5 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           I5
     C                   EVAL      MSG = 'A076 MOVEL I5 ABCDN67890 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A076 MOVEL I5 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A076 MOVEL I5 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A076 MOVEL I5 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           I5
     C                   EVAL      MSG = 'A077 MOVE I5 0000000012 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A077 MOVE I5 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A077 MOVE I5 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A077 MOVE I5 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           I5
     C                   EVAL      MSG = 'A078 MOVEL I5 0000000012 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A078 MOVEL I5 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A078 MOVEL I5 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A078 MOVEL I5 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           I5
     C                   EVAL      MSG = 'A079 MOVE I5+ V=AB [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A079 MOVE I5+ V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A079 MOVE I5+ V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A079 MOVE I5+ V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           I5
     C                   EVAL      MSG = 'A080 MOVEL I5+ V=AB [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A080 MOVEL I5+ V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A080 MOVEL I5+ V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A080 MOVEL I5+ V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'A081 MOVE I5+ 12L [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A081 MOVE I5+ 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A081 MOVE I5+ 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A081 MOVE I5+ 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'A082 MOVEL I5+ 12L [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A082 MOVEL I5+ 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A082 MOVEL I5+ 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A082 MOVEL I5+ 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'A083 MOVE I5+ _7J [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A083 MOVE I5+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A083 MOVE I5+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A083 MOVE I5+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'A084 MOVEL I5+ _7J [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A084 MOVEL I5+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A084 MOVEL I5+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A084 MOVEL I5+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           I5
     C                   EVAL      MSG = 'A085 MOVE(P) I5 V=AB [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A085 MOVE(P) I5 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A085 MOVE(P) I5 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A085 MOVE(P) I5 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           I5
     C                   EVAL      MSG = 'A086 MOVEL(P) I5 V=AB [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A086 MOVEL(P) I5 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A086 MOVEL(P) I5 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A086 MOVEL(P) I5 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           I5
     C                   EVAL      MSG = 'A087 MOVE(P) I5 V=empty [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A087 MOVE(P) I5 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A087 MOVE(P) I5 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A087 MOVE(P) I5 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           I5
     C                   EVAL      MSG = 'A088 MOVEL(P) I5 V=empty [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A088 MOVEL(P) I5 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A088 MOVEL(P) I5 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A088 MOVEL(P) I5 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            I5
     C                   EVAL      MSG = 'A089 MOVE(P) I5 12L [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A089 MOVE(P) I5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A089 MOVE(P) I5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A089 MOVE(P) I5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            I5
     C                   EVAL      MSG = 'A090 MOVEL(P) I5 12L [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A090 MOVEL(P) I5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A090 MOVEL(P) I5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A090 MOVEL(P) I5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           U5
     C                   EVAL      MSG = 'A091 MOVE U5 V=AB [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A091 MOVE U5 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A091 MOVE U5 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A091 MOVE U5 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           U5
     C                   EVAL      MSG = 'A092 MOVEL U5 V=AB [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A092 MOVEL U5 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A092 MOVEL U5 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A092 MOVEL U5 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      V10 = ''
     C                   MOVE      V10           U5
     C                   EVAL      MSG = 'A093 MOVE U5 V=empty [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A093 MOVE U5 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A093 MOVE U5 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A093 MOVE U5 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           U5
     C                   EVAL      MSG = 'A094 MOVEL U5 V=empty [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A094 MOVEL U5 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A094 MOVEL U5 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A094 MOVEL U5 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            U5
     C                   EVAL      MSG = 'A095 MOVE U5 12L [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A095 MOVE U5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A095 MOVE U5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A095 MOVE U5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            U5
     C                   EVAL      MSG = 'A096 MOVEL U5 12L [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A096 MOVEL U5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A096 MOVEL U5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A096 MOVEL U5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            U5
     C                   EVAL      MSG = 'A097 MOVE U5 _7J [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A097 MOVE U5 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A097 MOVE U5 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A097 MOVE U5 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            U5
     C                   EVAL      MSG = 'A098 MOVEL U5 _7J [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A098 MOVEL U5 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A098 MOVEL U5 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A098 MOVEL U5 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            U5
     C                   EVAL      MSG = 'A099 MOVE U5 blank3 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A099 MOVE U5 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A099 MOVE U5 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A099 MOVE U5 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            U5
     C                   EVAL      MSG = 'A100 MOVEL U5 blank3 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A100 MOVEL U5 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A100 MOVEL U5 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A100 MOVEL U5 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            U5
     C                   EVAL      MSG = 'A101 MOVE U5 -12 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A101 MOVE U5 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A101 MOVE U5 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A101 MOVE U5 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            U5
     C                   EVAL      MSG = 'A102 MOVEL U5 -12 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A102 MOVEL U5 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A102 MOVEL U5 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A102 MOVEL U5 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            U5
     C                   EVAL      MSG = 'A103 MOVE U5 ABCDN [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A103 MOVE U5 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A103 MOVE U5 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A103 MOVE U5 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            U5
     C                   EVAL      MSG = 'A104 MOVEL U5 ABCDN [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A104 MOVEL U5 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A104 MOVEL U5 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A104 MOVEL U5 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           U5
     C                   EVAL      MSG = 'A105 MOVE U5 ABCDEFGHIJ [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A105 MOVE U5 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A105 MOVE U5 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A105 MOVE U5 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           U5
     C                   EVAL      MSG = 'A106 MOVEL U5 ABCDEFGHIJ [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A106 MOVEL U5 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A106 MOVEL U5 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A106 MOVEL U5 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           U5
     C                   EVAL      MSG = 'A107 MOVE U5 ABCDN67890 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A107 MOVE U5 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A107 MOVE U5 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A107 MOVE U5 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           U5
     C                   EVAL      MSG = 'A108 MOVEL U5 ABCDN67890 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A108 MOVEL U5 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A108 MOVEL U5 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A108 MOVEL U5 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           U5
     C                   EVAL      MSG = 'A109 MOVE U5 0000000012 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A109 MOVE U5 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A109 MOVE U5 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A109 MOVE U5 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           U5
     C                   EVAL      MSG = 'A110 MOVEL U5 0000000012 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A110 MOVEL U5 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A110 MOVEL U5 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A110 MOVEL U5 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           U5
     C                   EVAL      MSG = 'A111 MOVE(P) U5 V=AB [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A111 MOVE(P) U5 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A111 MOVE(P) U5 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A111 MOVE(P) U5 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           U5
     C                   EVAL      MSG = 'A112 MOVEL(P) U5 V=AB [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A112 MOVEL(P) U5 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A112 MOVEL(P) U5 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A112 MOVEL(P) U5 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           U5
     C                   EVAL      MSG = 'A113 MOVE(P) U5 V=empty [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A113 MOVE(P) U5 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A113 MOVE(P) U5 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A113 MOVE(P) U5 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           U5
     C                   EVAL      MSG = 'A114 MOVEL(P) U5 V=empty [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A114 MOVEL(P) U5 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A114 MOVEL(P) U5 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A114 MOVEL(P) U5 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            U5
     C                   EVAL      MSG = 'A115 MOVE(P) U5 12L [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A115 MOVE(P) U5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A115 MOVE(P) U5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A115 MOVE(P) U5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            U5
     C                   EVAL      MSG = 'A116 MOVEL(P) U5 12L [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A116 MOVEL(P) U5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A116 MOVEL(P) U5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A116 MOVEL(P) U5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           I10
     C                   EVAL      MSG = 'A117 MOVE I10 V=AB [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A117 MOVE I10 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A117 MOVE I10 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A117 MOVE I10 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           I10
     C                   EVAL      MSG = 'A118 MOVEL I10 V=AB [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A118 MOVEL I10 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A118 MOVEL I10 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A118 MOVEL I10 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      V10 = ''
     C                   MOVE      V10           I10
     C                   EVAL      MSG = 'A119 MOVE I10 V=empty [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A119 MOVE I10 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A119 MOVE I10 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A119 MOVE I10 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           I10
     C                   EVAL      MSG = 'A120 MOVEL I10 V=empty [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A120 MOVEL I10 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A120 MOVEL I10 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A120 MOVEL I10 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            I10
     C                   EVAL      MSG = 'A121 MOVE I10 12L [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A121 MOVE I10 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A121 MOVE I10 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A121 MOVE I10 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            I10
     C                   EVAL      MSG = 'A122 MOVEL I10 12L [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A122 MOVEL I10 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A122 MOVEL I10 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A122 MOVEL I10 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            I10
     C                   EVAL      MSG = 'A123 MOVE I10 _7J [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A123 MOVE I10 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A123 MOVE I10 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A123 MOVE I10 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            I10
     C                   EVAL      MSG = 'A124 MOVEL I10 _7J [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A124 MOVEL I10 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A124 MOVEL I10 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A124 MOVEL I10 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            I10
     C                   EVAL      MSG = 'A125 MOVE I10 blank3 [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A125 MOVE I10 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A125 MOVE I10 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A125 MOVE I10 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            I10
     C                   EVAL      MSG = 'A126 MOVEL I10 blank3 [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A126 MOVEL I10 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A126 MOVEL I10 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A126 MOVEL I10 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            I10
     C                   EVAL      MSG = 'A127 MOVE I10 -12 [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A127 MOVE I10 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A127 MOVE I10 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A127 MOVE I10 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            I10
     C                   EVAL      MSG = 'A128 MOVEL I10 -12 [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A128 MOVEL I10 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A128 MOVEL I10 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A128 MOVEL I10 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            I10
     C                   EVAL      MSG = 'A129 MOVE I10 ABCDN [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A129 MOVE I10 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A129 MOVE I10 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A129 MOVE I10 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            I10
     C                   EVAL      MSG = 'A130 MOVEL I10 ABCDN [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A130 MOVEL I10 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A130 MOVEL I10 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A130 MOVEL I10 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           I10
     C                   EVAL      MSG = 'A131 MOVE I10 ABCDEFGHIJ [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A131 MOVE I10 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A131 MOVE I10 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A131 MOVE I10 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           I10
     C                   EVAL      MSG = 'A132 MOVEL I10 ABCDEFGHIJ [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A132 MOVEL I10 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A132 MOVEL I10 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A132 MOVEL I10 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           I10
     C                   EVAL      MSG = 'A133 MOVE I10 ABCDN67890 [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A133 MOVE I10 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A133 MOVE I10 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A133 MOVE I10 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           I10
     C                   EVAL      MSG = 'A134 MOVEL I10 ABCDN67890 [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A134 MOVEL I10 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A134 MOVEL I10 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A134 MOVEL I10 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           I10
     C                   EVAL      MSG = 'A135 MOVE I10 0000000012 [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A135 MOVE I10 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A135 MOVE I10 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A135 MOVE I10 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           I10
     C                   EVAL      MSG = 'A136 MOVEL I10 0000000012 [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A136 MOVEL I10 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A136 MOVEL I10 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A136 MOVEL I10 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 1234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           I10
     C                   EVAL      MSG = 'A137 MOVE I10+ V=AB [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A137 MOVE I10+ V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A137 MOVE I10+ V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A137 MOVE I10+ V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 1234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           I10
     C                   EVAL      MSG = 'A138 MOVEL I10+ V=AB [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A138 MOVEL I10+ V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A138 MOVEL I10+ V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A138 MOVEL I10+ V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 1234567890
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            I10
     C                   EVAL      MSG = 'A139 MOVE I10+ 12L [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A139 MOVE I10+ 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A139 MOVE I10+ 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A139 MOVE I10+ 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 1234567890
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            I10
     C                   EVAL      MSG = 'A140 MOVEL I10+ 12L [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A140 MOVEL I10+ 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A140 MOVEL I10+ 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A140 MOVEL I10+ 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 1234567890
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            I10
     C                   EVAL      MSG = 'A141 MOVE I10+ _7J [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A141 MOVE I10+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A141 MOVE I10+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A141 MOVE I10+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = 1234567890
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            I10
     C                   EVAL      MSG = 'A142 MOVEL I10+ _7J [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A142 MOVEL I10+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A142 MOVEL I10+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A142 MOVEL I10+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           I10
     C                   EVAL      MSG = 'A143 MOVE(P) I10 V=AB [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A143 MOVE(P) I10 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A143 MOVE(P) I10 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A143 MOVE(P) I10 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           I10
     C                   EVAL      MSG = 'A144 MOVEL(P) I10 V=AB [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A144 MOVEL(P) I10 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A144 MOVEL(P) I10 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A144 MOVEL(P) I10 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           I10
     C                   EVAL      MSG = 'A145 MOVE(P) I10 V=empty [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A145 MOVE(P) I10 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A145 MOVE(P) I10 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A145 MOVE(P) I10 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           I10
     C                   EVAL      MSG = 'A146 MOVEL(P) I10 V=empty [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A146 MOVEL(P) I10 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A146 MOVEL(P) I10 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A146 MOVEL(P) I10 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            I10
     C                   EVAL      MSG = 'A147 MOVE(P) I10 12L [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A147 MOVE(P) I10 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A147 MOVE(P) I10 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A147 MOVE(P) I10 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I10 = -1234567890
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            I10
     C                   EVAL      MSG = 'A148 MOVEL(P) I10 12L [' +
     C                             %CHAR(I10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A148 MOVEL(P) I10 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A148 MOVEL(P) I10 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A148 MOVEL(P) I10 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           U10
     C                   EVAL      MSG = 'A149 MOVE U10 V=AB [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A149 MOVE U10 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A149 MOVE U10 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A149 MOVE U10 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           U10
     C                   EVAL      MSG = 'A150 MOVEL U10 V=AB [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A150 MOVEL U10 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A150 MOVEL U10 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A150 MOVEL U10 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      V10 = ''
     C                   MOVE      V10           U10
     C                   EVAL      MSG = 'A151 MOVE U10 V=empty [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A151 MOVE U10 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A151 MOVE U10 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A151 MOVE U10 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           U10
     C                   EVAL      MSG = 'A152 MOVEL U10 V=empty [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A152 MOVEL U10 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A152 MOVEL U10 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A152 MOVEL U10 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            U10
     C                   EVAL      MSG = 'A153 MOVE U10 12L [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A153 MOVE U10 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A153 MOVE U10 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A153 MOVE U10 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            U10
     C                   EVAL      MSG = 'A154 MOVEL U10 12L [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A154 MOVEL U10 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A154 MOVEL U10 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A154 MOVEL U10 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            U10
     C                   EVAL      MSG = 'A155 MOVE U10 _7J [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A155 MOVE U10 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A155 MOVE U10 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A155 MOVE U10 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            U10
     C                   EVAL      MSG = 'A156 MOVEL U10 _7J [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A156 MOVEL U10 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A156 MOVEL U10 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A156 MOVEL U10 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            U10
     C                   EVAL      MSG = 'A157 MOVE U10 blank3 [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A157 MOVE U10 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A157 MOVE U10 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A157 MOVE U10 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            U10
     C                   EVAL      MSG = 'A158 MOVEL U10 blank3 [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A158 MOVEL U10 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A158 MOVEL U10 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A158 MOVEL U10 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            U10
     C                   EVAL      MSG = 'A159 MOVE U10 -12 [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A159 MOVE U10 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A159 MOVE U10 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A159 MOVE U10 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            U10
     C                   EVAL      MSG = 'A160 MOVEL U10 -12 [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A160 MOVEL U10 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A160 MOVEL U10 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A160 MOVEL U10 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            U10
     C                   EVAL      MSG = 'A161 MOVE U10 ABCDN [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A161 MOVE U10 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A161 MOVE U10 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A161 MOVE U10 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            U10
     C                   EVAL      MSG = 'A162 MOVEL U10 ABCDN [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A162 MOVEL U10 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A162 MOVEL U10 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A162 MOVEL U10 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           U10
     C                   EVAL      MSG = 'A163 MOVE U10 ABCDEFGHIJ [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A163 MOVE U10 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A163 MOVE U10 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A163 MOVE U10 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           U10
     C                   EVAL      MSG = 'A164 MOVEL U10 ABCDEFGHIJ [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A164 MOVEL U10 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A164 MOVEL U10 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A164 MOVEL U10 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           U10
     C                   EVAL      MSG = 'A165 MOVE U10 ABCDN67890 [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A165 MOVE U10 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A165 MOVE U10 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A165 MOVE U10 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           U10
     C                   EVAL      MSG = 'A166 MOVEL U10 ABCDN67890 [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A166 MOVEL U10 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A166 MOVEL U10 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A166 MOVEL U10 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           U10
     C                   EVAL      MSG = 'A167 MOVE U10 0000000012 [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A167 MOVE U10 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A167 MOVE U10 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A167 MOVE U10 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           U10
     C                   EVAL      MSG = 'A168 MOVEL U10 0000000012 [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A168 MOVEL U10 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A168 MOVEL U10 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A168 MOVEL U10 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           U10
     C                   EVAL      MSG = 'A169 MOVE(P) U10 V=AB [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A169 MOVE(P) U10 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A169 MOVE(P) U10 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A169 MOVE(P) U10 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           U10
     C                   EVAL      MSG = 'A170 MOVEL(P) U10 V=AB [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A170 MOVEL(P) U10 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A170 MOVEL(P) U10 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A170 MOVEL(P) U10 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           U10
     C                   EVAL      MSG = 'A171 MOVE(P) U10 V=empty [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A171 MOVE(P) U10 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A171 MOVE(P) U10 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A171 MOVE(P) U10 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           U10
     C                   EVAL      MSG = 'A172 MOVEL(P) U10 V=empty [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A172 MOVEL(P) U10 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A172 MOVEL(P) U10 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A172 MOVEL(P) U10 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            U10
     C                   EVAL      MSG = 'A173 MOVE(P) U10 12L [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A173 MOVE(P) U10 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A173 MOVE(P) U10 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A173 MOVE(P) U10 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U10 = 3234567890
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            U10
     C                   EVAL      MSG = 'A174 MOVEL(P) U10 12L [' +
     C                             %CHAR(U10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A174 MOVEL(P) U10 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A174 MOVEL(P) U10 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A174 MOVEL(P) U10 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           I20
     C                   EVAL      MSG = 'A175 MOVE I20 V=AB [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A175 MOVE I20 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A175 MOVE I20 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A175 MOVE I20 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           I20
     C                   EVAL      MSG = 'A176 MOVEL I20 V=AB [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A176 MOVEL I20 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A176 MOVEL I20 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A176 MOVEL I20 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      V10 = ''
     C                   MOVE      V10           I20
     C                   EVAL      MSG = 'A177 MOVE I20 V=empty [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A177 MOVE I20 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A177 MOVE I20 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A177 MOVE I20 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           I20
     C                   EVAL      MSG = 'A178 MOVEL I20 V=empty [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A178 MOVEL I20 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A178 MOVEL I20 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A178 MOVEL I20 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            I20
     C                   EVAL      MSG = 'A179 MOVE I20 12L [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A179 MOVE I20 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A179 MOVE I20 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A179 MOVE I20 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            I20
     C                   EVAL      MSG = 'A180 MOVEL I20 12L [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A180 MOVEL I20 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A180 MOVEL I20 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A180 MOVEL I20 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            I20
     C                   EVAL      MSG = 'A181 MOVE I20 _7J [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A181 MOVE I20 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A181 MOVE I20 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A181 MOVE I20 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            I20
     C                   EVAL      MSG = 'A182 MOVEL I20 _7J [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A182 MOVEL I20 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A182 MOVEL I20 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A182 MOVEL I20 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            I20
     C                   EVAL      MSG = 'A183 MOVE I20 blank3 [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A183 MOVE I20 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A183 MOVE I20 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A183 MOVE I20 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            I20
     C                   EVAL      MSG = 'A184 MOVEL I20 blank3 [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A184 MOVEL I20 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A184 MOVEL I20 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A184 MOVEL I20 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            I20
     C                   EVAL      MSG = 'A185 MOVE I20 -12 [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A185 MOVE I20 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A185 MOVE I20 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A185 MOVE I20 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            I20
     C                   EVAL      MSG = 'A186 MOVEL I20 -12 [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A186 MOVEL I20 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A186 MOVEL I20 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A186 MOVEL I20 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            I20
     C                   EVAL      MSG = 'A187 MOVE I20 ABCDN [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A187 MOVE I20 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A187 MOVE I20 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A187 MOVE I20 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            I20
     C                   EVAL      MSG = 'A188 MOVEL I20 ABCDN [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A188 MOVEL I20 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A188 MOVEL I20 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A188 MOVEL I20 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           I20
     C                   EVAL      MSG = 'A189 MOVE I20 ABCDEFGHIJ [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A189 MOVE I20 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A189 MOVE I20 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A189 MOVE I20 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           I20
     C                   EVAL      MSG = 'A190 MOVEL I20 ABCDEFGHIJ [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A190 MOVEL I20 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A190 MOVEL I20 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A190 MOVEL I20 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           I20
     C                   EVAL      MSG = 'A191 MOVE I20 ABCDN67890 [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A191 MOVE I20 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A191 MOVE I20 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A191 MOVE I20 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           I20
     C                   EVAL      MSG = 'A192 MOVEL I20 ABCDN67890 [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A192 MOVEL I20 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A192 MOVEL I20 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A192 MOVEL I20 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           I20
     C                   EVAL      MSG = 'A193 MOVE I20 0000000012 [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A193 MOVE I20 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A193 MOVE I20 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A193 MOVE I20 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           I20
     C                   EVAL      MSG = 'A194 MOVEL I20 0000000012 [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A194 MOVEL I20 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A194 MOVEL I20 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A194 MOVEL I20 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 1234567890123456789
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           I20
     C                   EVAL      MSG = 'A195 MOVE I20+ V=AB [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A195 MOVE I20+ V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A195 MOVE I20+ V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A195 MOVE I20+ V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 1234567890123456789
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           I20
     C                   EVAL      MSG = 'A196 MOVEL I20+ V=AB [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A196 MOVEL I20+ V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A196 MOVEL I20+ V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A196 MOVEL I20+ V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 1234567890123456789
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            I20
     C                   EVAL      MSG = 'A197 MOVE I20+ 12L [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A197 MOVE I20+ 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A197 MOVE I20+ 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A197 MOVE I20+ 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 1234567890123456789
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            I20
     C                   EVAL      MSG = 'A198 MOVEL I20+ 12L [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A198 MOVEL I20+ 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A198 MOVEL I20+ 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A198 MOVEL I20+ 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 1234567890123456789
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            I20
     C                   EVAL      MSG = 'A199 MOVE I20+ _7J [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A199 MOVE I20+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A199 MOVE I20+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A199 MOVE I20+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = 1234567890123456789
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            I20
     C                   EVAL      MSG = 'A200 MOVEL I20+ _7J [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A200 MOVEL I20+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A200 MOVEL I20+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A200 MOVEL I20+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           I20
     C                   EVAL      MSG = 'A201 MOVE(P) I20 V=AB [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A201 MOVE(P) I20 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A201 MOVE(P) I20 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A201 MOVE(P) I20 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           I20
     C                   EVAL      MSG = 'A202 MOVEL(P) I20 V=AB [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A202 MOVEL(P) I20 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A202 MOVEL(P) I20 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A202 MOVEL(P) I20 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           I20
     C                   EVAL      MSG = 'A203 MOVE(P) I20 V=empty [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A203 MOVE(P) I20 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A203 MOVE(P) I20 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A203 MOVE(P) I20 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           I20
     C                   EVAL      MSG = 'A204 MOVEL(P) I20 V=empty [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A204 MOVEL(P) I20 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A204 MOVEL(P) I20 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A204 MOVEL(P) I20 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            I20
     C                   EVAL      MSG = 'A205 MOVE(P) I20 12L [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A205 MOVE(P) I20 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A205 MOVE(P) I20 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A205 MOVE(P) I20 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I20 = -1234567890123456789
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            I20
     C                   EVAL      MSG = 'A206 MOVEL(P) I20 12L [' +
     C                             %CHAR(I20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A206 MOVEL(P) I20 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A206 MOVEL(P) I20 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A206 MOVEL(P) I20 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           U20
     C                   EVAL      MSG = 'A207 MOVE U20 V=AB [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A207 MOVE U20 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A207 MOVE U20 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A207 MOVE U20 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           U20
     C                   EVAL      MSG = 'A208 MOVEL U20 V=AB [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A208 MOVEL U20 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A208 MOVEL U20 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A208 MOVEL U20 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      V10 = ''
     C                   MOVE      V10           U20
     C                   EVAL      MSG = 'A209 MOVE U20 V=empty [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A209 MOVE U20 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A209 MOVE U20 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A209 MOVE U20 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           U20
     C                   EVAL      MSG = 'A210 MOVEL U20 V=empty [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A210 MOVEL U20 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A210 MOVEL U20 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A210 MOVEL U20 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            U20
     C                   EVAL      MSG = 'A211 MOVE U20 12L [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A211 MOVE U20 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A211 MOVE U20 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A211 MOVE U20 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            U20
     C                   EVAL      MSG = 'A212 MOVEL U20 12L [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A212 MOVEL U20 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A212 MOVEL U20 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A212 MOVEL U20 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            U20
     C                   EVAL      MSG = 'A213 MOVE U20 _7J [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A213 MOVE U20 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A213 MOVE U20 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A213 MOVE U20 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            U20
     C                   EVAL      MSG = 'A214 MOVEL U20 _7J [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A214 MOVEL U20 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A214 MOVEL U20 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A214 MOVEL U20 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            U20
     C                   EVAL      MSG = 'A215 MOVE U20 blank3 [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A215 MOVE U20 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A215 MOVE U20 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A215 MOVE U20 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            U20
     C                   EVAL      MSG = 'A216 MOVEL U20 blank3 [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A216 MOVEL U20 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A216 MOVEL U20 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A216 MOVEL U20 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            U20
     C                   EVAL      MSG = 'A217 MOVE U20 -12 [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A217 MOVE U20 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A217 MOVE U20 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A217 MOVE U20 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            U20
     C                   EVAL      MSG = 'A218 MOVEL U20 -12 [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A218 MOVEL U20 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A218 MOVEL U20 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A218 MOVEL U20 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            U20
     C                   EVAL      MSG = 'A219 MOVE U20 ABCDN [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A219 MOVE U20 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A219 MOVE U20 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A219 MOVE U20 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            U20
     C                   EVAL      MSG = 'A220 MOVEL U20 ABCDN [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A220 MOVEL U20 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A220 MOVEL U20 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A220 MOVEL U20 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           U20
     C                   EVAL      MSG = 'A221 MOVE U20 ABCDEFGHIJ [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A221 MOVE U20 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A221 MOVE U20 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A221 MOVE U20 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           U20
     C                   EVAL      MSG = 'A222 MOVEL U20 ABCDEFGHIJ [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A222 MOVEL U20 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A222 MOVEL U20 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A222 MOVEL U20 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           U20
     C                   EVAL      MSG = 'A223 MOVE U20 ABCDN67890 [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A223 MOVE U20 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A223 MOVE U20 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A223 MOVE U20 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           U20
     C                   EVAL      MSG = 'A224 MOVEL U20 ABCDN67890 [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A224 MOVEL U20 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A224 MOVEL U20 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A224 MOVEL U20 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           U20
     C                   EVAL      MSG = 'A225 MOVE U20 0000000012 [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A225 MOVE U20 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A225 MOVE U20 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A225 MOVE U20 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           U20
     C                   EVAL      MSG = 'A226 MOVEL U20 0000000012 [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A226 MOVEL U20 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A226 MOVEL U20 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A226 MOVEL U20 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           U20
     C                   EVAL      MSG = 'A227 MOVE(P) U20 V=AB [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A227 MOVE(P) U20 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A227 MOVE(P) U20 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A227 MOVE(P) U20 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           U20
     C                   EVAL      MSG = 'A228 MOVEL(P) U20 V=AB [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A228 MOVEL(P) U20 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A228 MOVEL(P) U20 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A228 MOVEL(P) U20 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           U20
     C                   EVAL      MSG = 'A229 MOVE(P) U20 V=empty [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A229 MOVE(P) U20 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A229 MOVE(P) U20 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A229 MOVE(P) U20 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           U20
     C                   EVAL      MSG = 'A230 MOVEL(P) U20 V=empty [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A230 MOVEL(P) U20 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A230 MOVEL(P) U20 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A230 MOVEL(P) U20 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            U20
     C                   EVAL      MSG = 'A231 MOVE(P) U20 12L [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A231 MOVE(P) U20 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A231 MOVE(P) U20 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A231 MOVE(P) U20 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U20 = 12345678901234567890
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            U20
     C                   EVAL      MSG = 'A232 MOVEL(P) U20 12L [' +
     C                             %CHAR(U20) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'A232 MOVEL(P) U20 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'A232 MOVEL(P) U20 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'A232 MOVEL(P) U20 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
