      * jariko #1084: MOVE and MOVEL of characters into binary, packed and
      * jariko #1084: zoned fields, with decimals. The target starts negative,
      * jariko #1084: a plus after its name means it starts positive.
     DC1               S              1
     DC3               S              3
     DC5               S              5
     DC10              S             10
     DV10              S             10    VARYING
     DB40              S              4B 0
     DB90              S              9B 0
     DB42              S              4B 2
     DB92              S              9B 2
     DP40              S              4P 0
     DP72              S              7P 2
     DP300             S             30P 0
     DZ10              S              1S 0
     DZ30              S              3S 0
     DZ52              S              5S 2
     DMSG              S             52
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           B40
     C                   EVAL      MSG = 'B001 MOVE B40 V=AB [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B001 MOVE B40 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B001 MOVE B40 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B001 MOVE B40 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           B40
     C                   EVAL      MSG = 'B002 MOVEL B40 V=AB [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B002 MOVEL B40 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B002 MOVEL B40 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B002 MOVEL B40 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      V10 = ''
     C                   MOVE      V10           B40
     C                   EVAL      MSG = 'B003 MOVE B40 V=empty [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B003 MOVE B40 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B003 MOVE B40 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B003 MOVE B40 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           B40
     C                   EVAL      MSG = 'B004 MOVEL B40 V=empty [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B004 MOVEL B40 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B004 MOVEL B40 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B004 MOVEL B40 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            B40
     C                   EVAL      MSG = 'B005 MOVE B40 12L [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B005 MOVE B40 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B005 MOVE B40 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B005 MOVE B40 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            B40
     C                   EVAL      MSG = 'B006 MOVEL B40 12L [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B006 MOVEL B40 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B006 MOVEL B40 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B006 MOVEL B40 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            B40
     C                   EVAL      MSG = 'B007 MOVE B40 _7J [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B007 MOVE B40 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B007 MOVE B40 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B007 MOVE B40 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            B40
     C                   EVAL      MSG = 'B008 MOVEL B40 _7J [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B008 MOVEL B40 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B008 MOVEL B40 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B008 MOVEL B40 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            B40
     C                   EVAL      MSG = 'B009 MOVE B40 blank3 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B009 MOVE B40 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B009 MOVE B40 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B009 MOVE B40 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            B40
     C                   EVAL      MSG = 'B010 MOVEL B40 blank3 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B010 MOVEL B40 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B010 MOVEL B40 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B010 MOVEL B40 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            B40
     C                   EVAL      MSG = 'B011 MOVE B40 -12 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B011 MOVE B40 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B011 MOVE B40 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B011 MOVE B40 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            B40
     C                   EVAL      MSG = 'B012 MOVEL B40 -12 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B012 MOVEL B40 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B012 MOVEL B40 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B012 MOVEL B40 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            B40
     C                   EVAL      MSG = 'B013 MOVE B40 ABCDN [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B013 MOVE B40 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B013 MOVE B40 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B013 MOVE B40 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            B40
     C                   EVAL      MSG = 'B014 MOVEL B40 ABCDN [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B014 MOVEL B40 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B014 MOVEL B40 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B014 MOVEL B40 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           B40
     C                   EVAL      MSG = 'B015 MOVE B40 ABCDEFGHIJ [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B015 MOVE B40 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B015 MOVE B40 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B015 MOVE B40 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           B40
     C                   EVAL      MSG = 'B016 MOVEL B40 ABCDEFGHIJ [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B016 MOVEL B40 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B016 MOVEL B40 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B016 MOVEL B40 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           B40
     C                   EVAL      MSG = 'B017 MOVE B40 ABCDN67890 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B017 MOVE B40 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B017 MOVE B40 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B017 MOVE B40 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           B40
     C                   EVAL      MSG = 'B018 MOVEL B40 ABCDN67890 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B018 MOVEL B40 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B018 MOVEL B40 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B018 MOVEL B40 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           B40
     C                   EVAL      MSG = 'B019 MOVE B40 0000000012 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B019 MOVE B40 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B019 MOVE B40 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B019 MOVE B40 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           B40
     C                   EVAL      MSG = 'B020 MOVEL B40 0000000012 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B020 MOVEL B40 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B020 MOVEL B40 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B020 MOVEL B40 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 1234
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            B40
     C                   EVAL      MSG = 'B021 MOVE B40+ _7J [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B021 MOVE B40+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B021 MOVE B40+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B021 MOVE B40+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = 1234
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            B40
     C                   EVAL      MSG = 'B022 MOVEL B40+ _7J [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B022 MOVEL B40+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B022 MOVEL B40+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B022 MOVEL B40+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           B40
     C                   EVAL      MSG = 'B023 MOVE(P) B40 V=AB [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B023 MOVE(P) B40 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B023 MOVE(P) B40 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B023 MOVE(P) B40 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           B40
     C                   EVAL      MSG = 'B024 MOVEL(P) B40 V=AB [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B024 MOVEL(P) B40 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B024 MOVEL(P) B40 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B024 MOVEL(P) B40 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           B40
     C                   EVAL      MSG = 'B025 MOVE(P) B40 V=empty [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B025 MOVE(P) B40 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B025 MOVE(P) B40 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B025 MOVE(P) B40 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           B40
     C                   EVAL      MSG = 'B026 MOVEL(P) B40 V=empty [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B026 MOVEL(P) B40 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B026 MOVEL(P) B40 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B026 MOVEL(P) B40 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            B40
     C                   EVAL      MSG = 'B027 MOVE(P) B40 12L [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B027 MOVE(P) B40 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B027 MOVE(P) B40 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B027 MOVE(P) B40 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            B40
     C                   EVAL      MSG = 'B028 MOVEL(P) B40 12L [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B028 MOVEL(P) B40 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B028 MOVEL(P) B40 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B028 MOVEL(P) B40 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           B90
     C                   EVAL      MSG = 'B029 MOVE B90 V=AB [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B029 MOVE B90 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B029 MOVE B90 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B029 MOVE B90 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           B90
     C                   EVAL      MSG = 'B030 MOVEL B90 V=AB [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B030 MOVEL B90 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B030 MOVEL B90 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B030 MOVEL B90 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      V10 = ''
     C                   MOVE      V10           B90
     C                   EVAL      MSG = 'B031 MOVE B90 V=empty [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B031 MOVE B90 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B031 MOVE B90 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B031 MOVE B90 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           B90
     C                   EVAL      MSG = 'B032 MOVEL B90 V=empty [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B032 MOVEL B90 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B032 MOVEL B90 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B032 MOVEL B90 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            B90
     C                   EVAL      MSG = 'B033 MOVE B90 12L [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B033 MOVE B90 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B033 MOVE B90 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B033 MOVE B90 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            B90
     C                   EVAL      MSG = 'B034 MOVEL B90 12L [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B034 MOVEL B90 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B034 MOVEL B90 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B034 MOVEL B90 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            B90
     C                   EVAL      MSG = 'B035 MOVE B90 _7J [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B035 MOVE B90 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B035 MOVE B90 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B035 MOVE B90 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            B90
     C                   EVAL      MSG = 'B036 MOVEL B90 _7J [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B036 MOVEL B90 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B036 MOVEL B90 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B036 MOVEL B90 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            B90
     C                   EVAL      MSG = 'B037 MOVE B90 blank3 [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B037 MOVE B90 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B037 MOVE B90 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B037 MOVE B90 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            B90
     C                   EVAL      MSG = 'B038 MOVEL B90 blank3 [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B038 MOVEL B90 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B038 MOVEL B90 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B038 MOVEL B90 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            B90
     C                   EVAL      MSG = 'B039 MOVE B90 -12 [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B039 MOVE B90 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B039 MOVE B90 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B039 MOVE B90 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            B90
     C                   EVAL      MSG = 'B040 MOVEL B90 -12 [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B040 MOVEL B90 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B040 MOVEL B90 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B040 MOVEL B90 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            B90
     C                   EVAL      MSG = 'B041 MOVE B90 ABCDN [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B041 MOVE B90 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B041 MOVE B90 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B041 MOVE B90 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            B90
     C                   EVAL      MSG = 'B042 MOVEL B90 ABCDN [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B042 MOVEL B90 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B042 MOVEL B90 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B042 MOVEL B90 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           B90
     C                   EVAL      MSG = 'B043 MOVE B90 ABCDEFGHIJ [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B043 MOVE B90 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B043 MOVE B90 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B043 MOVE B90 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           B90
     C                   EVAL      MSG = 'B044 MOVEL B90 ABCDEFGHIJ [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B044 MOVEL B90 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B044 MOVEL B90 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B044 MOVEL B90 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           B90
     C                   EVAL      MSG = 'B045 MOVE B90 ABCDN67890 [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B045 MOVE B90 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B045 MOVE B90 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B045 MOVE B90 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           B90
     C                   EVAL      MSG = 'B046 MOVEL B90 ABCDN67890 [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B046 MOVEL B90 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B046 MOVEL B90 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B046 MOVEL B90 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           B90
     C                   EVAL      MSG = 'B047 MOVE B90 0000000012 [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B047 MOVE B90 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B047 MOVE B90 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B047 MOVE B90 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           B90
     C                   EVAL      MSG = 'B048 MOVEL B90 0000000012 [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B048 MOVEL B90 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B048 MOVEL B90 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B048 MOVEL B90 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 123456789
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            B90
     C                   EVAL      MSG = 'B049 MOVE B90+ _7J [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B049 MOVE B90+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B049 MOVE B90+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B049 MOVE B90+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = 123456789
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            B90
     C                   EVAL      MSG = 'B050 MOVEL B90+ _7J [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B050 MOVEL B90+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B050 MOVEL B90+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B050 MOVEL B90+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           B90
     C                   EVAL      MSG = 'B051 MOVE(P) B90 V=AB [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B051 MOVE(P) B90 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B051 MOVE(P) B90 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B051 MOVE(P) B90 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           B90
     C                   EVAL      MSG = 'B052 MOVEL(P) B90 V=AB [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B052 MOVEL(P) B90 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B052 MOVEL(P) B90 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B052 MOVEL(P) B90 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           B90
     C                   EVAL      MSG = 'B053 MOVE(P) B90 V=empty [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B053 MOVE(P) B90 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B053 MOVE(P) B90 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B053 MOVE(P) B90 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           B90
     C                   EVAL      MSG = 'B054 MOVEL(P) B90 V=empty [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B054 MOVEL(P) B90 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B054 MOVEL(P) B90 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B054 MOVEL(P) B90 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            B90
     C                   EVAL      MSG = 'B055 MOVE(P) B90 12L [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B055 MOVE(P) B90 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B055 MOVE(P) B90 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B055 MOVE(P) B90 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B90 = -123456789
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            B90
     C                   EVAL      MSG = 'B056 MOVEL(P) B90 12L [' +
     C                             %CHAR(B90) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B056 MOVEL(P) B90 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B056 MOVEL(P) B90 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B056 MOVEL(P) B90 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           B42
     C                   EVAL      MSG = 'B057 MOVE B42 V=AB [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B057 MOVE B42 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B057 MOVE B42 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B057 MOVE B42 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           B42
     C                   EVAL      MSG = 'B058 MOVEL B42 V=AB [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B058 MOVEL B42 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B058 MOVEL B42 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B058 MOVEL B42 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      V10 = ''
     C                   MOVE      V10           B42
     C                   EVAL      MSG = 'B059 MOVE B42 V=empty [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B059 MOVE B42 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B059 MOVE B42 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B059 MOVE B42 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           B42
     C                   EVAL      MSG = 'B060 MOVEL B42 V=empty [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B060 MOVEL B42 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B060 MOVEL B42 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B060 MOVEL B42 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            B42
     C                   EVAL      MSG = 'B061 MOVE B42 12L [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B061 MOVE B42 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B061 MOVE B42 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B061 MOVE B42 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            B42
     C                   EVAL      MSG = 'B062 MOVEL B42 12L [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B062 MOVEL B42 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B062 MOVEL B42 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B062 MOVEL B42 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            B42
     C                   EVAL      MSG = 'B063 MOVE B42 _7J [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B063 MOVE B42 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B063 MOVE B42 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B063 MOVE B42 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            B42
     C                   EVAL      MSG = 'B064 MOVEL B42 _7J [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B064 MOVEL B42 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B064 MOVEL B42 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B064 MOVEL B42 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            B42
     C                   EVAL      MSG = 'B065 MOVE B42 blank3 [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B065 MOVE B42 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B065 MOVE B42 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B065 MOVE B42 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            B42
     C                   EVAL      MSG = 'B066 MOVEL B42 blank3 [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B066 MOVEL B42 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B066 MOVEL B42 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B066 MOVEL B42 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            B42
     C                   EVAL      MSG = 'B067 MOVE B42 -12 [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B067 MOVE B42 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B067 MOVE B42 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B067 MOVE B42 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            B42
     C                   EVAL      MSG = 'B068 MOVEL B42 -12 [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B068 MOVEL B42 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B068 MOVEL B42 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B068 MOVEL B42 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            B42
     C                   EVAL      MSG = 'B069 MOVE B42 ABCDN [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B069 MOVE B42 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B069 MOVE B42 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B069 MOVE B42 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            B42
     C                   EVAL      MSG = 'B070 MOVEL B42 ABCDN [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B070 MOVEL B42 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B070 MOVEL B42 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B070 MOVEL B42 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           B42
     C                   EVAL      MSG = 'B071 MOVE B42 ABCDEFGHIJ [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B071 MOVE B42 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B071 MOVE B42 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B071 MOVE B42 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           B42
     C                   EVAL      MSG = 'B072 MOVEL B42 ABCDEFGHIJ [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B072 MOVEL B42 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B072 MOVEL B42 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B072 MOVEL B42 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           B42
     C                   EVAL      MSG = 'B073 MOVE B42 ABCDN67890 [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B073 MOVE B42 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B073 MOVE B42 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B073 MOVE B42 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           B42
     C                   EVAL      MSG = 'B074 MOVEL B42 ABCDN67890 [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B074 MOVEL B42 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B074 MOVEL B42 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B074 MOVEL B42 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           B42
     C                   EVAL      MSG = 'B075 MOVE B42 0000000012 [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B075 MOVE B42 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B075 MOVE B42 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B075 MOVE B42 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           B42
     C                   EVAL      MSG = 'B076 MOVEL B42 0000000012 [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B076 MOVEL B42 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B076 MOVEL B42 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B076 MOVEL B42 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 12.34
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            B42
     C                   EVAL      MSG = 'B077 MOVE B42+ _7J [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B077 MOVE B42+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B077 MOVE B42+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B077 MOVE B42+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = 12.34
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            B42
     C                   EVAL      MSG = 'B078 MOVEL B42+ _7J [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B078 MOVEL B42+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B078 MOVEL B42+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B078 MOVEL B42+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           B42
     C                   EVAL      MSG = 'B079 MOVE(P) B42 V=AB [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B079 MOVE(P) B42 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B079 MOVE(P) B42 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B079 MOVE(P) B42 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           B42
     C                   EVAL      MSG = 'B080 MOVEL(P) B42 V=AB [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B080 MOVEL(P) B42 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B080 MOVEL(P) B42 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B080 MOVEL(P) B42 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           B42
     C                   EVAL      MSG = 'B081 MOVE(P) B42 V=empty [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B081 MOVE(P) B42 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B081 MOVE(P) B42 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B081 MOVE(P) B42 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           B42
     C                   EVAL      MSG = 'B082 MOVEL(P) B42 V=empty [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B082 MOVEL(P) B42 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B082 MOVEL(P) B42 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B082 MOVEL(P) B42 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            B42
     C                   EVAL      MSG = 'B083 MOVE(P) B42 12L [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B083 MOVE(P) B42 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B083 MOVE(P) B42 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B083 MOVE(P) B42 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B42 = -12.34
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            B42
     C                   EVAL      MSG = 'B084 MOVEL(P) B42 12L [' +
     C                             %CHAR(B42) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B084 MOVEL(P) B42 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B084 MOVEL(P) B42 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B084 MOVEL(P) B42 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           B92
     C                   EVAL      MSG = 'B085 MOVE B92 V=AB [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B085 MOVE B92 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B085 MOVE B92 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B085 MOVE B92 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           B92
     C                   EVAL      MSG = 'B086 MOVEL B92 V=AB [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B086 MOVEL B92 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B086 MOVEL B92 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B086 MOVEL B92 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      V10 = ''
     C                   MOVE      V10           B92
     C                   EVAL      MSG = 'B087 MOVE B92 V=empty [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B087 MOVE B92 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B087 MOVE B92 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B087 MOVE B92 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           B92
     C                   EVAL      MSG = 'B088 MOVEL B92 V=empty [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B088 MOVEL B92 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B088 MOVEL B92 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B088 MOVEL B92 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            B92
     C                   EVAL      MSG = 'B089 MOVE B92 12L [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B089 MOVE B92 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B089 MOVE B92 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B089 MOVE B92 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            B92
     C                   EVAL      MSG = 'B090 MOVEL B92 12L [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B090 MOVEL B92 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B090 MOVEL B92 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B090 MOVEL B92 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            B92
     C                   EVAL      MSG = 'B091 MOVE B92 _7J [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B091 MOVE B92 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B091 MOVE B92 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B091 MOVE B92 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            B92
     C                   EVAL      MSG = 'B092 MOVEL B92 _7J [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B092 MOVEL B92 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B092 MOVEL B92 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B092 MOVEL B92 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            B92
     C                   EVAL      MSG = 'B093 MOVE B92 blank3 [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B093 MOVE B92 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B093 MOVE B92 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B093 MOVE B92 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            B92
     C                   EVAL      MSG = 'B094 MOVEL B92 blank3 [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B094 MOVEL B92 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B094 MOVEL B92 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B094 MOVEL B92 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            B92
     C                   EVAL      MSG = 'B095 MOVE B92 -12 [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B095 MOVE B92 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B095 MOVE B92 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B095 MOVE B92 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            B92
     C                   EVAL      MSG = 'B096 MOVEL B92 -12 [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B096 MOVEL B92 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B096 MOVEL B92 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B096 MOVEL B92 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            B92
     C                   EVAL      MSG = 'B097 MOVE B92 ABCDN [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B097 MOVE B92 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B097 MOVE B92 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B097 MOVE B92 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            B92
     C                   EVAL      MSG = 'B098 MOVEL B92 ABCDN [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B098 MOVEL B92 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B098 MOVEL B92 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B098 MOVEL B92 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           B92
     C                   EVAL      MSG = 'B099 MOVE B92 ABCDEFGHIJ [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B099 MOVE B92 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B099 MOVE B92 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B099 MOVE B92 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           B92
     C                   EVAL      MSG = 'B100 MOVEL B92 ABCDEFGHIJ [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B100 MOVEL B92 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B100 MOVEL B92 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B100 MOVEL B92 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           B92
     C                   EVAL      MSG = 'B101 MOVE B92 ABCDN67890 [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B101 MOVE B92 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B101 MOVE B92 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B101 MOVE B92 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           B92
     C                   EVAL      MSG = 'B102 MOVEL B92 ABCDN67890 [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B102 MOVEL B92 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B102 MOVEL B92 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B102 MOVEL B92 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           B92
     C                   EVAL      MSG = 'B103 MOVE B92 0000000012 [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B103 MOVE B92 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B103 MOVE B92 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B103 MOVE B92 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           B92
     C                   EVAL      MSG = 'B104 MOVEL B92 0000000012 [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B104 MOVEL B92 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B104 MOVEL B92 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B104 MOVEL B92 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = 1234567.89
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            B92
     C                   EVAL      MSG = 'B105 MOVE B92+ _7J [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B105 MOVE B92+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B105 MOVE B92+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B105 MOVE B92+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = 1234567.89
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            B92
     C                   EVAL      MSG = 'B106 MOVEL B92+ _7J [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B106 MOVEL B92+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B106 MOVEL B92+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B106 MOVEL B92+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           B92
     C                   EVAL      MSG = 'B107 MOVE(P) B92 V=AB [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B107 MOVE(P) B92 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B107 MOVE(P) B92 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B107 MOVE(P) B92 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           B92
     C                   EVAL      MSG = 'B108 MOVEL(P) B92 V=AB [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B108 MOVEL(P) B92 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B108 MOVEL(P) B92 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B108 MOVEL(P) B92 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           B92
     C                   EVAL      MSG = 'B109 MOVE(P) B92 V=empty [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B109 MOVE(P) B92 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B109 MOVE(P) B92 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B109 MOVE(P) B92 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           B92
     C                   EVAL      MSG = 'B110 MOVEL(P) B92 V=empty [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B110 MOVEL(P) B92 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B110 MOVEL(P) B92 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B110 MOVEL(P) B92 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            B92
     C                   EVAL      MSG = 'B111 MOVE(P) B92 12L [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B111 MOVE(P) B92 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B111 MOVE(P) B92 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B111 MOVE(P) B92 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B92 = -1234567.89
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            B92
     C                   EVAL      MSG = 'B112 MOVEL(P) B92 12L [' +
     C                             %CHAR(B92) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B112 MOVEL(P) B92 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B112 MOVEL(P) B92 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B112 MOVEL(P) B92 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           P40
     C                   EVAL      MSG = 'B113 MOVE P40 V=AB [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B113 MOVE P40 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B113 MOVE P40 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B113 MOVE P40 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           P40
     C                   EVAL      MSG = 'B114 MOVEL P40 V=AB [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B114 MOVEL P40 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B114 MOVEL P40 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B114 MOVEL P40 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      V10 = ''
     C                   MOVE      V10           P40
     C                   EVAL      MSG = 'B115 MOVE P40 V=empty [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B115 MOVE P40 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B115 MOVE P40 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B115 MOVE P40 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           P40
     C                   EVAL      MSG = 'B116 MOVEL P40 V=empty [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B116 MOVEL P40 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B116 MOVEL P40 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B116 MOVEL P40 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            P40
     C                   EVAL      MSG = 'B117 MOVE P40 12L [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B117 MOVE P40 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B117 MOVE P40 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B117 MOVE P40 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            P40
     C                   EVAL      MSG = 'B118 MOVEL P40 12L [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B118 MOVEL P40 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B118 MOVEL P40 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B118 MOVEL P40 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            P40
     C                   EVAL      MSG = 'B119 MOVE P40 _7J [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B119 MOVE P40 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B119 MOVE P40 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B119 MOVE P40 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            P40
     C                   EVAL      MSG = 'B120 MOVEL P40 _7J [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B120 MOVEL P40 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B120 MOVEL P40 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B120 MOVEL P40 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            P40
     C                   EVAL      MSG = 'B121 MOVE P40 blank3 [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B121 MOVE P40 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B121 MOVE P40 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B121 MOVE P40 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            P40
     C                   EVAL      MSG = 'B122 MOVEL P40 blank3 [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B122 MOVEL P40 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B122 MOVEL P40 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B122 MOVEL P40 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            P40
     C                   EVAL      MSG = 'B123 MOVE P40 -12 [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B123 MOVE P40 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B123 MOVE P40 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B123 MOVE P40 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            P40
     C                   EVAL      MSG = 'B124 MOVEL P40 -12 [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B124 MOVEL P40 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B124 MOVEL P40 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B124 MOVEL P40 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            P40
     C                   EVAL      MSG = 'B125 MOVE P40 ABCDN [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B125 MOVE P40 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B125 MOVE P40 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B125 MOVE P40 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            P40
     C                   EVAL      MSG = 'B126 MOVEL P40 ABCDN [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B126 MOVEL P40 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B126 MOVEL P40 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B126 MOVEL P40 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           P40
     C                   EVAL      MSG = 'B127 MOVE P40 ABCDEFGHIJ [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B127 MOVE P40 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B127 MOVE P40 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B127 MOVE P40 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           P40
     C                   EVAL      MSG = 'B128 MOVEL P40 ABCDEFGHIJ [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B128 MOVEL P40 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B128 MOVEL P40 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B128 MOVEL P40 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           P40
     C                   EVAL      MSG = 'B129 MOVE P40 ABCDN67890 [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B129 MOVE P40 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B129 MOVE P40 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B129 MOVE P40 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           P40
     C                   EVAL      MSG = 'B130 MOVEL P40 ABCDN67890 [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B130 MOVEL P40 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B130 MOVEL P40 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B130 MOVEL P40 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           P40
     C                   EVAL      MSG = 'B131 MOVE P40 0000000012 [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B131 MOVE P40 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B131 MOVE P40 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B131 MOVE P40 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           P40
     C                   EVAL      MSG = 'B132 MOVEL P40 0000000012 [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B132 MOVEL P40 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B132 MOVEL P40 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B132 MOVEL P40 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 1234
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            P40
     C                   EVAL      MSG = 'B133 MOVE P40+ _7J [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B133 MOVE P40+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B133 MOVE P40+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B133 MOVE P40+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = 1234
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            P40
     C                   EVAL      MSG = 'B134 MOVEL P40+ _7J [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B134 MOVEL P40+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B134 MOVEL P40+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B134 MOVEL P40+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           P40
     C                   EVAL      MSG = 'B135 MOVE(P) P40 V=AB [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B135 MOVE(P) P40 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B135 MOVE(P) P40 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B135 MOVE(P) P40 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           P40
     C                   EVAL      MSG = 'B136 MOVEL(P) P40 V=AB [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B136 MOVEL(P) P40 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B136 MOVEL(P) P40 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B136 MOVEL(P) P40 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           P40
     C                   EVAL      MSG = 'B137 MOVE(P) P40 V=empty [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B137 MOVE(P) P40 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B137 MOVE(P) P40 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B137 MOVE(P) P40 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           P40
     C                   EVAL      MSG = 'B138 MOVEL(P) P40 V=empty [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B138 MOVEL(P) P40 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B138 MOVEL(P) P40 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B138 MOVEL(P) P40 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            P40
     C                   EVAL      MSG = 'B139 MOVE(P) P40 12L [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B139 MOVE(P) P40 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B139 MOVE(P) P40 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B139 MOVE(P) P40 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P40 = -1234
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            P40
     C                   EVAL      MSG = 'B140 MOVEL(P) P40 12L [' +
     C                             %CHAR(P40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B140 MOVEL(P) P40 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B140 MOVEL(P) P40 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B140 MOVEL(P) P40 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           P72
     C                   EVAL      MSG = 'B141 MOVE P72 V=AB [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B141 MOVE P72 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B141 MOVE P72 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B141 MOVE P72 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           P72
     C                   EVAL      MSG = 'B142 MOVEL P72 V=AB [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B142 MOVEL P72 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B142 MOVEL P72 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B142 MOVEL P72 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      V10 = ''
     C                   MOVE      V10           P72
     C                   EVAL      MSG = 'B143 MOVE P72 V=empty [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B143 MOVE P72 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B143 MOVE P72 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B143 MOVE P72 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           P72
     C                   EVAL      MSG = 'B144 MOVEL P72 V=empty [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B144 MOVEL P72 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B144 MOVEL P72 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B144 MOVEL P72 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            P72
     C                   EVAL      MSG = 'B145 MOVE P72 12L [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B145 MOVE P72 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B145 MOVE P72 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B145 MOVE P72 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            P72
     C                   EVAL      MSG = 'B146 MOVEL P72 12L [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B146 MOVEL P72 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B146 MOVEL P72 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B146 MOVEL P72 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            P72
     C                   EVAL      MSG = 'B147 MOVE P72 _7J [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B147 MOVE P72 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B147 MOVE P72 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B147 MOVE P72 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            P72
     C                   EVAL      MSG = 'B148 MOVEL P72 _7J [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B148 MOVEL P72 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B148 MOVEL P72 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B148 MOVEL P72 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            P72
     C                   EVAL      MSG = 'B149 MOVE P72 blank3 [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B149 MOVE P72 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B149 MOVE P72 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B149 MOVE P72 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            P72
     C                   EVAL      MSG = 'B150 MOVEL P72 blank3 [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B150 MOVEL P72 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B150 MOVEL P72 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B150 MOVEL P72 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            P72
     C                   EVAL      MSG = 'B151 MOVE P72 -12 [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B151 MOVE P72 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B151 MOVE P72 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B151 MOVE P72 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            P72
     C                   EVAL      MSG = 'B152 MOVEL P72 -12 [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B152 MOVEL P72 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B152 MOVEL P72 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B152 MOVEL P72 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            P72
     C                   EVAL      MSG = 'B153 MOVE P72 ABCDN [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B153 MOVE P72 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B153 MOVE P72 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B153 MOVE P72 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            P72
     C                   EVAL      MSG = 'B154 MOVEL P72 ABCDN [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B154 MOVEL P72 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B154 MOVEL P72 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B154 MOVEL P72 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           P72
     C                   EVAL      MSG = 'B155 MOVE P72 ABCDEFGHIJ [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B155 MOVE P72 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B155 MOVE P72 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B155 MOVE P72 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           P72
     C                   EVAL      MSG = 'B156 MOVEL P72 ABCDEFGHIJ [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B156 MOVEL P72 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B156 MOVEL P72 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B156 MOVEL P72 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           P72
     C                   EVAL      MSG = 'B157 MOVE P72 ABCDN67890 [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B157 MOVE P72 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B157 MOVE P72 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B157 MOVE P72 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           P72
     C                   EVAL      MSG = 'B158 MOVEL P72 ABCDN67890 [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B158 MOVEL P72 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B158 MOVEL P72 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B158 MOVEL P72 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           P72
     C                   EVAL      MSG = 'B159 MOVE P72 0000000012 [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B159 MOVE P72 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B159 MOVE P72 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B159 MOVE P72 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           P72
     C                   EVAL      MSG = 'B160 MOVEL P72 0000000012 [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B160 MOVEL P72 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B160 MOVEL P72 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B160 MOVEL P72 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 12345.67
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            P72
     C                   EVAL      MSG = 'B161 MOVE P72+ _7J [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B161 MOVE P72+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B161 MOVE P72+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B161 MOVE P72+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = 12345.67
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            P72
     C                   EVAL      MSG = 'B162 MOVEL P72+ _7J [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B162 MOVEL P72+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B162 MOVEL P72+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B162 MOVEL P72+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           P72
     C                   EVAL      MSG = 'B163 MOVE(P) P72 V=AB [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B163 MOVE(P) P72 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B163 MOVE(P) P72 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B163 MOVE(P) P72 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           P72
     C                   EVAL      MSG = 'B164 MOVEL(P) P72 V=AB [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B164 MOVEL(P) P72 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B164 MOVEL(P) P72 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B164 MOVEL(P) P72 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           P72
     C                   EVAL      MSG = 'B165 MOVE(P) P72 V=empty [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B165 MOVE(P) P72 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B165 MOVE(P) P72 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B165 MOVE(P) P72 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           P72
     C                   EVAL      MSG = 'B166 MOVEL(P) P72 V=empty [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B166 MOVEL(P) P72 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B166 MOVEL(P) P72 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B166 MOVEL(P) P72 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            P72
     C                   EVAL      MSG = 'B167 MOVE(P) P72 12L [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B167 MOVE(P) P72 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B167 MOVE(P) P72 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B167 MOVE(P) P72 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P72 = -12345.67
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            P72
     C                   EVAL      MSG = 'B168 MOVEL(P) P72 12L [' +
     C                             %CHAR(P72) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B168 MOVEL(P) P72 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B168 MOVEL(P) P72 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B168 MOVEL(P) P72 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           P300
     C                   EVAL      MSG = 'B169 MOVE P300 V=AB [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B169 MOVE P300 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B169 MOVE P300 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B169 MOVE P300 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           P300
     C                   EVAL      MSG = 'B170 MOVEL P300 V=AB [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B170 MOVEL P300 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B170 MOVEL P300 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B170 MOVEL P300 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      V10 = ''
     C                   MOVE      V10           P300
     C                   EVAL      MSG = 'B171 MOVE P300 V=empty [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B171 MOVE P300 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B171 MOVE P300 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B171 MOVE P300 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           P300
     C                   EVAL      MSG = 'B172 MOVEL P300 V=empty [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B172 MOVEL P300 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B172 MOVEL P300 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B172 MOVEL P300 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            P300
     C                   EVAL      MSG = 'B173 MOVE P300 12L [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B173 MOVE P300 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B173 MOVE P300 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B173 MOVE P300 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            P300
     C                   EVAL      MSG = 'B174 MOVEL P300 12L [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B174 MOVEL P300 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B174 MOVEL P300 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B174 MOVEL P300 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            P300
     C                   EVAL      MSG = 'B175 MOVE P300 _7J [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B175 MOVE P300 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B175 MOVE P300 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B175 MOVE P300 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            P300
     C                   EVAL      MSG = 'B176 MOVEL P300 _7J [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B176 MOVEL P300 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B176 MOVEL P300 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B176 MOVEL P300 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            P300
     C                   EVAL      MSG = 'B177 MOVE P300 blank3 [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B177 MOVE P300 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B177 MOVE P300 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B177 MOVE P300 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            P300
     C                   EVAL      MSG = 'B178 MOVEL P300 blank3 [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B178 MOVEL P300 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B178 MOVEL P300 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B178 MOVEL P300 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            P300
     C                   EVAL      MSG = 'B179 MOVE P300 -12 [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B179 MOVE P300 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B179 MOVE P300 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B179 MOVE P300 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            P300
     C                   EVAL      MSG = 'B180 MOVEL P300 -12 [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B180 MOVEL P300 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B180 MOVEL P300 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B180 MOVEL P300 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            P300
     C                   EVAL      MSG = 'B181 MOVE P300 ABCDN [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B181 MOVE P300 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B181 MOVE P300 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B181 MOVE P300 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            P300
     C                   EVAL      MSG = 'B182 MOVEL P300 ABCDN [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B182 MOVEL P300 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B182 MOVEL P300 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B182 MOVEL P300 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           P300
     C                   EVAL      MSG = 'B183 MOVE P300 ABCDEFGHIJ [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B183 MOVE P300 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B183 MOVE P300 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B183 MOVE P300 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           P300
     C                   EVAL      MSG = 'B184 MOVEL P300 ABCDEFGHIJ [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B184 MOVEL P300 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B184 MOVEL P300 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B184 MOVEL P300 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           P300
     C                   EVAL      MSG = 'B185 MOVE P300 ABCDN67890 [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B185 MOVE P300 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B185 MOVE P300 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B185 MOVE P300 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           P300
     C                   EVAL      MSG = 'B186 MOVEL P300 ABCDN67890 [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B186 MOVEL P300 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B186 MOVEL P300 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B186 MOVEL P300 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           P300
     C                   EVAL      MSG = 'B187 MOVE P300 0000000012 [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B187 MOVE P300 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B187 MOVE P300 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B187 MOVE P300 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           P300
     C                   EVAL      MSG = 'B188 MOVEL P300 0000000012 [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B188 MOVEL P300 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B188 MOVEL P300 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B188 MOVEL P300 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = 123456789012345678901234567
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            P300
     C                   EVAL      MSG = 'B189 MOVE P300+ _7J [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B189 MOVE P300+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B189 MOVE P300+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B189 MOVE P300+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = 123456789012345678901234567
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            P300
     C                   EVAL      MSG = 'B190 MOVEL P300+ _7J [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B190 MOVEL P300+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B190 MOVEL P300+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B190 MOVEL P300+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           P300
     C                   EVAL      MSG = 'B191 MOVE(P) P300 V=AB [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B191 MOVE(P) P300 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B191 MOVE(P) P300 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B191 MOVE(P) P300 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           P300
     C                   EVAL      MSG = 'B192 MOVEL(P) P300 V=AB [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B192 MOVEL(P) P300 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B192 MOVEL(P) P300 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B192 MOVEL(P) P300 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           P300
     C                   EVAL      MSG = 'B193 MOVE(P) P300 V=empty [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B193 MOVE(P) P300 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B193 MOVE(P) P300 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B193 MOVE(P) P300 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           P300
     C                   EVAL      MSG = 'B194 MOVEL(P) P300 V=empty [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B194 MOVEL(P) P300 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B194 MOVEL(P) P300 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B194 MOVEL(P) P300 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            P300
     C                   EVAL      MSG = 'B195 MOVE(P) P300 12L [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B195 MOVE(P) P300 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B195 MOVE(P) P300 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B195 MOVE(P) P300 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P300 = -123456789012345678901234567
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            P300
     C                   EVAL      MSG = 'B196 MOVEL(P) P300 12L [' +
     C                             %CHAR(P300) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B196 MOVEL(P) P300 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B196 MOVEL(P) P300 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B196 MOVEL(P) P300 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           Z10
     C                   EVAL      MSG = 'B197 MOVE Z10 V=AB [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B197 MOVE Z10 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B197 MOVE Z10 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B197 MOVE Z10 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           Z10
     C                   EVAL      MSG = 'B198 MOVEL Z10 V=AB [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B198 MOVEL Z10 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B198 MOVEL Z10 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B198 MOVEL Z10 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      V10 = ''
     C                   MOVE      V10           Z10
     C                   EVAL      MSG = 'B199 MOVE Z10 V=empty [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B199 MOVE Z10 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B199 MOVE Z10 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B199 MOVE Z10 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           Z10
     C                   EVAL      MSG = 'B200 MOVEL Z10 V=empty [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B200 MOVEL Z10 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B200 MOVEL Z10 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B200 MOVEL Z10 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            Z10
     C                   EVAL      MSG = 'B201 MOVE Z10 12L [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B201 MOVE Z10 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B201 MOVE Z10 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B201 MOVE Z10 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            Z10
     C                   EVAL      MSG = 'B202 MOVEL Z10 12L [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B202 MOVEL Z10 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B202 MOVEL Z10 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B202 MOVEL Z10 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            Z10
     C                   EVAL      MSG = 'B203 MOVE Z10 _7J [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B203 MOVE Z10 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B203 MOVE Z10 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B203 MOVE Z10 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            Z10
     C                   EVAL      MSG = 'B204 MOVEL Z10 _7J [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B204 MOVEL Z10 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B204 MOVEL Z10 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B204 MOVEL Z10 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            Z10
     C                   EVAL      MSG = 'B205 MOVE Z10 blank3 [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B205 MOVE Z10 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B205 MOVE Z10 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B205 MOVE Z10 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            Z10
     C                   EVAL      MSG = 'B206 MOVEL Z10 blank3 [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B206 MOVEL Z10 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B206 MOVEL Z10 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B206 MOVEL Z10 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            Z10
     C                   EVAL      MSG = 'B207 MOVE Z10 -12 [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B207 MOVE Z10 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B207 MOVE Z10 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B207 MOVE Z10 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            Z10
     C                   EVAL      MSG = 'B208 MOVEL Z10 -12 [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B208 MOVEL Z10 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B208 MOVEL Z10 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B208 MOVEL Z10 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            Z10
     C                   EVAL      MSG = 'B209 MOVE Z10 ABCDN [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B209 MOVE Z10 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B209 MOVE Z10 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B209 MOVE Z10 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            Z10
     C                   EVAL      MSG = 'B210 MOVEL Z10 ABCDN [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B210 MOVEL Z10 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B210 MOVEL Z10 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B210 MOVEL Z10 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           Z10
     C                   EVAL      MSG = 'B211 MOVE Z10 ABCDEFGHIJ [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B211 MOVE Z10 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B211 MOVE Z10 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B211 MOVE Z10 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           Z10
     C                   EVAL      MSG = 'B212 MOVEL Z10 ABCDEFGHIJ [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B212 MOVEL Z10 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B212 MOVEL Z10 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B212 MOVEL Z10 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           Z10
     C                   EVAL      MSG = 'B213 MOVE Z10 ABCDN67890 [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B213 MOVE Z10 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B213 MOVE Z10 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B213 MOVE Z10 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           Z10
     C                   EVAL      MSG = 'B214 MOVEL Z10 ABCDN67890 [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B214 MOVEL Z10 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B214 MOVEL Z10 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B214 MOVEL Z10 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           Z10
     C                   EVAL      MSG = 'B215 MOVE Z10 0000000012 [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B215 MOVE Z10 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B215 MOVE Z10 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B215 MOVE Z10 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           Z10
     C                   EVAL      MSG = 'B216 MOVEL Z10 0000000012 [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B216 MOVEL Z10 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B216 MOVEL Z10 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B216 MOVEL Z10 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = 5
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            Z10
     C                   EVAL      MSG = 'B217 MOVE Z10+ _7J [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B217 MOVE Z10+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B217 MOVE Z10+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B217 MOVE Z10+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = 5
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            Z10
     C                   EVAL      MSG = 'B218 MOVEL Z10+ _7J [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B218 MOVEL Z10+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B218 MOVEL Z10+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B218 MOVEL Z10+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           Z10
     C                   EVAL      MSG = 'B219 MOVE(P) Z10 V=AB [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B219 MOVE(P) Z10 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B219 MOVE(P) Z10 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B219 MOVE(P) Z10 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           Z10
     C                   EVAL      MSG = 'B220 MOVEL(P) Z10 V=AB [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B220 MOVEL(P) Z10 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B220 MOVEL(P) Z10 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B220 MOVEL(P) Z10 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           Z10
     C                   EVAL      MSG = 'B221 MOVE(P) Z10 V=empty [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B221 MOVE(P) Z10 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B221 MOVE(P) Z10 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B221 MOVE(P) Z10 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           Z10
     C                   EVAL      MSG = 'B222 MOVEL(P) Z10 V=empty [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B222 MOVEL(P) Z10 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B222 MOVEL(P) Z10 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B222 MOVEL(P) Z10 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            Z10
     C                   EVAL      MSG = 'B223 MOVE(P) Z10 12L [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B223 MOVE(P) Z10 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B223 MOVE(P) Z10 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B223 MOVE(P) Z10 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z10 = -5
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            Z10
     C                   EVAL      MSG = 'B224 MOVEL(P) Z10 12L [' +
     C                             %CHAR(Z10) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B224 MOVEL(P) Z10 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B224 MOVEL(P) Z10 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B224 MOVEL(P) Z10 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           Z30
     C                   EVAL      MSG = 'B225 MOVE Z30 V=AB [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B225 MOVE Z30 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B225 MOVE Z30 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B225 MOVE Z30 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           Z30
     C                   EVAL      MSG = 'B226 MOVEL Z30 V=AB [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B226 MOVEL Z30 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B226 MOVEL Z30 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B226 MOVEL Z30 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      V10 = ''
     C                   MOVE      V10           Z30
     C                   EVAL      MSG = 'B227 MOVE Z30 V=empty [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B227 MOVE Z30 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B227 MOVE Z30 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B227 MOVE Z30 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           Z30
     C                   EVAL      MSG = 'B228 MOVEL Z30 V=empty [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B228 MOVEL Z30 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B228 MOVEL Z30 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B228 MOVEL Z30 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'B229 MOVE Z30 12L [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B229 MOVE Z30 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B229 MOVE Z30 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B229 MOVE Z30 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'B230 MOVEL Z30 12L [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B230 MOVEL Z30 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B230 MOVEL Z30 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B230 MOVEL Z30 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'B231 MOVE Z30 _7J [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B231 MOVE Z30 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B231 MOVE Z30 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B231 MOVE Z30 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'B232 MOVEL Z30 _7J [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B232 MOVEL Z30 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B232 MOVEL Z30 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B232 MOVEL Z30 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'B233 MOVE Z30 blank3 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B233 MOVE Z30 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B233 MOVE Z30 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B233 MOVE Z30 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'B234 MOVEL Z30 blank3 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B234 MOVEL Z30 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B234 MOVEL Z30 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B234 MOVEL Z30 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'B235 MOVE Z30 -12 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B235 MOVE Z30 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B235 MOVE Z30 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B235 MOVE Z30 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'B236 MOVEL Z30 -12 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B236 MOVEL Z30 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B236 MOVEL Z30 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B236 MOVEL Z30 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            Z30
     C                   EVAL      MSG = 'B237 MOVE Z30 ABCDN [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B237 MOVE Z30 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B237 MOVE Z30 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B237 MOVE Z30 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            Z30
     C                   EVAL      MSG = 'B238 MOVEL Z30 ABCDN [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B238 MOVEL Z30 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B238 MOVEL Z30 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B238 MOVEL Z30 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           Z30
     C                   EVAL      MSG = 'B239 MOVE Z30 ABCDEFGHIJ [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B239 MOVE Z30 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B239 MOVE Z30 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B239 MOVE Z30 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           Z30
     C                   EVAL      MSG = 'B240 MOVEL Z30 ABCDEFGHIJ [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B240 MOVEL Z30 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B240 MOVEL Z30 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B240 MOVEL Z30 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           Z30
     C                   EVAL      MSG = 'B241 MOVE Z30 ABCDN67890 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B241 MOVE Z30 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B241 MOVE Z30 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B241 MOVE Z30 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           Z30
     C                   EVAL      MSG = 'B242 MOVEL Z30 ABCDN67890 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B242 MOVEL Z30 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B242 MOVEL Z30 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B242 MOVEL Z30 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           Z30
     C                   EVAL      MSG = 'B243 MOVE Z30 0000000012 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B243 MOVE Z30 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B243 MOVE Z30 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B243 MOVE Z30 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           Z30
     C                   EVAL      MSG = 'B244 MOVEL Z30 0000000012 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B244 MOVEL Z30 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B244 MOVEL Z30 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B244 MOVEL Z30 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 123
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'B245 MOVE Z30+ _7J [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B245 MOVE Z30+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B245 MOVE Z30+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B245 MOVE Z30+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 123
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'B246 MOVEL Z30+ _7J [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B246 MOVEL Z30+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B246 MOVEL Z30+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B246 MOVEL Z30+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           Z30
     C                   EVAL      MSG = 'B247 MOVE(P) Z30 V=AB [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B247 MOVE(P) Z30 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B247 MOVE(P) Z30 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B247 MOVE(P) Z30 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           Z30
     C                   EVAL      MSG = 'B248 MOVEL(P) Z30 V=AB [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B248 MOVEL(P) Z30 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B248 MOVEL(P) Z30 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B248 MOVEL(P) Z30 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           Z30
     C                   EVAL      MSG = 'B249 MOVE(P) Z30 V=empty [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B249 MOVE(P) Z30 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B249 MOVE(P) Z30 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B249 MOVE(P) Z30 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           Z30
     C                   EVAL      MSG = 'B250 MOVEL(P) Z30 V=empty [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B250 MOVEL(P) Z30 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B250 MOVEL(P) Z30 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B250 MOVEL(P) Z30 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            Z30
     C                   EVAL      MSG = 'B251 MOVE(P) Z30 12L [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B251 MOVE(P) Z30 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B251 MOVE(P) Z30 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B251 MOVE(P) Z30 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -123
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            Z30
     C                   EVAL      MSG = 'B252 MOVEL(P) Z30 12L [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B252 MOVEL(P) Z30 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B252 MOVEL(P) Z30 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B252 MOVEL(P) Z30 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           Z52
     C                   EVAL      MSG = 'B253 MOVE Z52 V=AB [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B253 MOVE Z52 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B253 MOVE Z52 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B253 MOVE Z52 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           Z52
     C                   EVAL      MSG = 'B254 MOVEL Z52 V=AB [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B254 MOVEL Z52 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B254 MOVEL Z52 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B254 MOVEL Z52 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      V10 = ''
     C                   MOVE      V10           Z52
     C                   EVAL      MSG = 'B255 MOVE Z52 V=empty [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B255 MOVE Z52 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B255 MOVE Z52 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B255 MOVE Z52 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           Z52
     C                   EVAL      MSG = 'B256 MOVEL Z52 V=empty [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B256 MOVEL Z52 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B256 MOVEL Z52 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B256 MOVEL Z52 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C3 = '12L'
     C                   MOVE      C3            Z52
     C                   EVAL      MSG = 'B257 MOVE Z52 12L [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B257 MOVE Z52 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B257 MOVE Z52 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B257 MOVE Z52 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C3 = '12L'
     C                   MOVEL     C3            Z52
     C                   EVAL      MSG = 'B258 MOVEL Z52 12L [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B258 MOVEL Z52 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B258 MOVEL Z52 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B258 MOVEL Z52 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            Z52
     C                   EVAL      MSG = 'B259 MOVE Z52 _7J [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B259 MOVE Z52 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B259 MOVE Z52 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B259 MOVE Z52 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            Z52
     C                   EVAL      MSG = 'B260 MOVEL Z52 _7J [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B260 MOVEL Z52 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B260 MOVEL Z52 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B260 MOVEL Z52 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            Z52
     C                   EVAL      MSG = 'B261 MOVE Z52 blank3 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B261 MOVE Z52 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B261 MOVE Z52 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B261 MOVE Z52 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            Z52
     C                   EVAL      MSG = 'B262 MOVEL Z52 blank3 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B262 MOVEL Z52 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B262 MOVEL Z52 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B262 MOVEL Z52 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C3 = '-12'
     C                   MOVE      C3            Z52
     C                   EVAL      MSG = 'B263 MOVE Z52 -12 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B263 MOVE Z52 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B263 MOVE Z52 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B263 MOVE Z52 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C3 = '-12'
     C                   MOVEL     C3            Z52
     C                   EVAL      MSG = 'B264 MOVEL Z52 -12 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B264 MOVEL Z52 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B264 MOVEL Z52 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B264 MOVEL Z52 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVE      C5            Z52
     C                   EVAL      MSG = 'B265 MOVE Z52 ABCDN [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B265 MOVE Z52 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B265 MOVE Z52 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B265 MOVE Z52 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C5 = 'ABCDN'
     C                   MOVEL     C5            Z52
     C                   EVAL      MSG = 'B266 MOVEL Z52 ABCDN [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B266 MOVEL Z52 ABCDN E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B266 MOVEL Z52 ABCDN E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B266 MOVEL Z52 ABCDN ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVE      C10           Z52
     C                   EVAL      MSG = 'B267 MOVE Z52 ABCDEFGHIJ [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B267 MOVE Z52 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B267 MOVE Z52 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B267 MOVE Z52 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C10 = 'ABCDEFGHIJ'
     C                   MOVEL     C10           Z52
     C                   EVAL      MSG = 'B268 MOVEL Z52 ABCDEFGHIJ [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B268 MOVEL Z52 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B268 MOVEL Z52 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B268 MOVEL Z52 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVE      C10           Z52
     C                   EVAL      MSG = 'B269 MOVE Z52 ABCDN67890 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B269 MOVE Z52 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B269 MOVE Z52 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B269 MOVE Z52 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C10 = 'ABCDN67890'
     C                   MOVEL     C10           Z52
     C                   EVAL      MSG = 'B270 MOVEL Z52 ABCDN67890 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B270 MOVEL Z52 ABCDN67890 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B270 MOVEL Z52 ABCDN67890 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B270 MOVEL Z52 ABCDN67890 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C10 = '0000000012'
     C                   MOVE      C10           Z52
     C                   EVAL      MSG = 'B271 MOVE Z52 0000000012 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B271 MOVE Z52 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B271 MOVE Z52 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B271 MOVE Z52 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C10 = '0000000012'
     C                   MOVEL     C10           Z52
     C                   EVAL      MSG = 'B272 MOVEL Z52 0000000012 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B272 MOVEL Z52 0000000012 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B272 MOVEL Z52 0000000012 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B272 MOVEL Z52 0000000012 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 123.45
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            Z52
     C                   EVAL      MSG = 'B273 MOVE Z52+ _7J [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B273 MOVE Z52+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B273 MOVE Z52+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B273 MOVE Z52+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = 123.45
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            Z52
     C                   EVAL      MSG = 'B274 MOVEL Z52+ _7J [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B274 MOVEL Z52+ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B274 MOVEL Z52+ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B274 MOVEL Z52+ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      V10 = 'AB'
     C                   MOVE(P)   V10           Z52
     C                   EVAL      MSG = 'B275 MOVE(P) Z52 V=AB [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B275 MOVE(P) Z52 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B275 MOVE(P) Z52 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B275 MOVE(P) Z52 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           Z52
     C                   EVAL      MSG = 'B276 MOVEL(P) Z52 V=AB [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B276 MOVEL(P) Z52 V=AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B276 MOVEL(P) Z52 V=AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B276 MOVEL(P) Z52 V=AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      V10 = ''
     C                   MOVE(P)   V10           Z52
     C                   EVAL      MSG = 'B277 MOVE(P) Z52 V=empty [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B277 MOVE(P) Z52 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B277 MOVE(P) Z52 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B277 MOVE(P) Z52 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           Z52
     C                   EVAL      MSG = 'B278 MOVEL(P) Z52 V=empty [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B278 MOVEL(P) Z52 V=empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B278 MOVEL(P) Z52 V=empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B278 MOVEL(P) Z52 V=empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C3 = '12L'
     C                   MOVE(P)   C3            Z52
     C                   EVAL      MSG = 'B279 MOVE(P) Z52 12L [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B279 MOVE(P) Z52 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B279 MOVE(P) Z52 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B279 MOVE(P) Z52 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   EVAL      C3 = '12L'
     C                   MOVEL(P)  C3            Z52
     C                   EVAL      MSG = 'B280 MOVEL(P) Z52 12L [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'B280 MOVEL(P) Z52 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'B280 MOVEL(P) Z52 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'B280 MOVEL(P) Z52 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
