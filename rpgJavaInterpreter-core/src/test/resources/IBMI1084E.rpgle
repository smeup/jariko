      * jariko #1084: MOVE and MOVEL of character literals into numbers.
      * jariko #1084: The compiler may refuse some of them.
     DC1               S              1
     DC3               S              3
     DC5               S              5
     DC10              S             10
     DV10              S             10    VARYING
     DZ30              S              3S 0
     DP50              S              5P 0
     DI5               S              5I 0
     DZ52              S              5S 2
     DB40              S              4B 0
     DU5               S              5U 0
     DMSG              S             52
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVE      'XY'          Z30
     C                   EVAL      MSG = 'E001 MOVE Z30 XY [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E001 MOVE Z30 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E001 MOVE Z30 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E001 MOVE Z30 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVE      'XY'          P50
     C                   EVAL      MSG = 'E002 MOVE P50 XY [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E002 MOVE P50 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E002 MOVE P50 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E002 MOVE P50 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVE      'XY'          Z52
     C                   EVAL      MSG = 'E003 MOVE Z52 XY [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E003 MOVE Z52 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E003 MOVE Z52 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E003 MOVE Z52 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVE      'XY'          I5
     C                   EVAL      MSG = 'E004 MOVE I5 XY [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E004 MOVE I5 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E004 MOVE I5 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E004 MOVE I5 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVE      'XY'          B40
     C                   EVAL      MSG = 'E005 MOVE B40 XY [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E005 MOVE B40 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E005 MOVE B40 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E005 MOVE B40 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVE      'XY'          U5
     C                   EVAL      MSG = 'E006 MOVE U5 XY [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E006 MOVE U5 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E006 MOVE U5 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E006 MOVE U5 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVE      '12L'         Z30
     C                   EVAL      MSG = 'E007 MOVE Z30 12L [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E007 MOVE Z30 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E007 MOVE Z30 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E007 MOVE Z30 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVE      '12L'         P50
     C                   EVAL      MSG = 'E008 MOVE P50 12L [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E008 MOVE P50 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E008 MOVE P50 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E008 MOVE P50 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVE      '12L'         Z52
     C                   EVAL      MSG = 'E009 MOVE Z52 12L [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E009 MOVE Z52 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E009 MOVE Z52 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E009 MOVE Z52 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVE      '12L'         I5
     C                   EVAL      MSG = 'E010 MOVE I5 12L [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E010 MOVE I5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E010 MOVE I5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E010 MOVE I5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVE      '12L'         B40
     C                   EVAL      MSG = 'E011 MOVE B40 12L [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E011 MOVE B40 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E011 MOVE B40 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E011 MOVE B40 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVE      '12L'         U5
     C                   EVAL      MSG = 'E012 MOVE U5 12L [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E012 MOVE U5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E012 MOVE U5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E012 MOVE U5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVE      ' 7J'         Z30
     C                   EVAL      MSG = 'E013 MOVE Z30 _7J [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E013 MOVE Z30 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E013 MOVE Z30 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E013 MOVE Z30 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVE      ' 7J'         P50
     C                   EVAL      MSG = 'E014 MOVE P50 _7J [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E014 MOVE P50 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E014 MOVE P50 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E014 MOVE P50 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVE      ' 7J'         Z52
     C                   EVAL      MSG = 'E015 MOVE Z52 _7J [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E015 MOVE Z52 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E015 MOVE Z52 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E015 MOVE Z52 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVE      ' 7J'         I5
     C                   EVAL      MSG = 'E016 MOVE I5 _7J [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E016 MOVE I5 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E016 MOVE I5 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E016 MOVE I5 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVE      ' 7J'         B40
     C                   EVAL      MSG = 'E017 MOVE B40 _7J [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E017 MOVE B40 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E017 MOVE B40 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E017 MOVE B40 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVE      ' 7J'         U5
     C                   EVAL      MSG = 'E018 MOVE U5 _7J [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E018 MOVE U5 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E018 MOVE U5 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E018 MOVE U5 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVE      '-12'         Z30
     C                   EVAL      MSG = 'E019 MOVE Z30 -12 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E019 MOVE Z30 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E019 MOVE Z30 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E019 MOVE Z30 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVE      '-12'         P50
     C                   EVAL      MSG = 'E020 MOVE P50 -12 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E020 MOVE P50 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E020 MOVE P50 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E020 MOVE P50 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVE      '-12'         Z52
     C                   EVAL      MSG = 'E021 MOVE Z52 -12 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E021 MOVE Z52 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E021 MOVE Z52 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E021 MOVE Z52 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVE      '-12'         I5
     C                   EVAL      MSG = 'E022 MOVE I5 -12 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E022 MOVE I5 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E022 MOVE I5 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E022 MOVE I5 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVE      '-12'         B40
     C                   EVAL      MSG = 'E023 MOVE B40 -12 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E023 MOVE B40 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E023 MOVE B40 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E023 MOVE B40 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVE      '-12'         U5
     C                   EVAL      MSG = 'E024 MOVE U5 -12 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E024 MOVE U5 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E024 MOVE U5 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E024 MOVE U5 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVE      '12-'         Z30
     C                   EVAL      MSG = 'E025 MOVE Z30 12- [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E025 MOVE Z30 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E025 MOVE Z30 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E025 MOVE Z30 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVE      '12-'         P50
     C                   EVAL      MSG = 'E026 MOVE P50 12- [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E026 MOVE P50 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E026 MOVE P50 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E026 MOVE P50 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVE      '12-'         Z52
     C                   EVAL      MSG = 'E027 MOVE Z52 12- [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E027 MOVE Z52 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E027 MOVE Z52 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E027 MOVE Z52 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVE      '12-'         I5
     C                   EVAL      MSG = 'E028 MOVE I5 12- [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E028 MOVE I5 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E028 MOVE I5 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E028 MOVE I5 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVE      '12-'         B40
     C                   EVAL      MSG = 'E029 MOVE B40 12- [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E029 MOVE B40 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E029 MOVE B40 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E029 MOVE B40 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVE      '12-'         U5
     C                   EVAL      MSG = 'E030 MOVE U5 12- [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E030 MOVE U5 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E030 MOVE U5 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E030 MOVE U5 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVE      '1.2'         Z30
     C                   EVAL      MSG = 'E031 MOVE Z30 1.2 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E031 MOVE Z30 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E031 MOVE Z30 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E031 MOVE Z30 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVE      '1.2'         P50
     C                   EVAL      MSG = 'E032 MOVE P50 1.2 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E032 MOVE P50 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E032 MOVE P50 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E032 MOVE P50 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVE      '1.2'         Z52
     C                   EVAL      MSG = 'E033 MOVE Z52 1.2 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E033 MOVE Z52 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E033 MOVE Z52 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E033 MOVE Z52 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVE      '1.2'         I5
     C                   EVAL      MSG = 'E034 MOVE I5 1.2 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E034 MOVE I5 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E034 MOVE I5 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E034 MOVE I5 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVE      '1.2'         B40
     C                   EVAL      MSG = 'E035 MOVE B40 1.2 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E035 MOVE B40 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E035 MOVE B40 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E035 MOVE B40 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVE      '1.2'         U5
     C                   EVAL      MSG = 'E036 MOVE U5 1.2 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E036 MOVE U5 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E036 MOVE U5 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E036 MOVE U5 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVE      '1,2'         Z30
     C                   EVAL      MSG = 'E037 MOVE Z30 1,2 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E037 MOVE Z30 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E037 MOVE Z30 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E037 MOVE Z30 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVE      '1,2'         P50
     C                   EVAL      MSG = 'E038 MOVE P50 1,2 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E038 MOVE P50 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E038 MOVE P50 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E038 MOVE P50 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVE      '1,2'         Z52
     C                   EVAL      MSG = 'E039 MOVE Z52 1,2 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E039 MOVE Z52 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E039 MOVE Z52 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E039 MOVE Z52 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVE      '1,2'         I5
     C                   EVAL      MSG = 'E040 MOVE I5 1,2 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E040 MOVE I5 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E040 MOVE I5 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E040 MOVE I5 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVE      '1,2'         B40
     C                   EVAL      MSG = 'E041 MOVE B40 1,2 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E041 MOVE B40 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E041 MOVE B40 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E041 MOVE B40 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVE      '1,2'         U5
     C                   EVAL      MSG = 'E042 MOVE U5 1,2 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E042 MOVE U5 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E042 MOVE U5 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E042 MOVE U5 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVE      '   '         Z30
     C                   EVAL      MSG = 'E043 MOVE Z30 blank3 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E043 MOVE Z30 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E043 MOVE Z30 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E043 MOVE Z30 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVE      '   '         P50
     C                   EVAL      MSG = 'E044 MOVE P50 blank3 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E044 MOVE P50 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E044 MOVE P50 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E044 MOVE P50 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVE      '   '         Z52
     C                   EVAL      MSG = 'E045 MOVE Z52 blank3 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E045 MOVE Z52 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E045 MOVE Z52 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E045 MOVE Z52 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVE      '   '         I5
     C                   EVAL      MSG = 'E046 MOVE I5 blank3 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E046 MOVE I5 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E046 MOVE I5 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E046 MOVE I5 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVE      '   '         B40
     C                   EVAL      MSG = 'E047 MOVE B40 blank3 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E047 MOVE B40 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E047 MOVE B40 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E047 MOVE B40 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVE      '   '         U5
     C                   EVAL      MSG = 'E048 MOVE U5 blank3 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E048 MOVE U5 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E048 MOVE U5 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E048 MOVE U5 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVE      'ABCDEFGHIJ'  Z30
     C                   EVAL      MSG = 'E049 MOVE Z30 ABCDEFGHIJ [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E049 MOVE Z30 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E049 MOVE Z30 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E049 MOVE Z30 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVE      'ABCDEFGHIJ'  P50
     C                   EVAL      MSG = 'E050 MOVE P50 ABCDEFGHIJ [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E050 MOVE P50 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E050 MOVE P50 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E050 MOVE P50 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVE      'ABCDEFGHIJ'  Z52
     C                   EVAL      MSG = 'E051 MOVE Z52 ABCDEFGHIJ [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E051 MOVE Z52 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E051 MOVE Z52 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E051 MOVE Z52 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVE      'ABCDEFGHIJ'  I5
     C                   EVAL      MSG = 'E052 MOVE I5 ABCDEFGHIJ [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E052 MOVE I5 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E052 MOVE I5 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E052 MOVE I5 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVE      'ABCDEFGHIJ'  B40
     C                   EVAL      MSG = 'E053 MOVE B40 ABCDEFGHIJ [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E053 MOVE B40 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E053 MOVE B40 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E053 MOVE B40 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVE      'ABCDEFGHIJ'  U5
     C                   EVAL      MSG = 'E054 MOVE U5 ABCDEFGHIJ [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E054 MOVE U5 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E054 MOVE U5 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E054 MOVE U5 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL     'XY'          Z30
     C                   EVAL      MSG = 'E055 MOVEL Z30 XY [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E055 MOVEL Z30 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E055 MOVEL Z30 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E055 MOVEL Z30 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL     'XY'          P50
     C                   EVAL      MSG = 'E056 MOVEL P50 XY [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E056 MOVEL P50 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E056 MOVEL P50 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E056 MOVEL P50 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL     'XY'          Z52
     C                   EVAL      MSG = 'E057 MOVEL Z52 XY [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E057 MOVEL Z52 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E057 MOVEL Z52 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E057 MOVEL Z52 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL     'XY'          I5
     C                   EVAL      MSG = 'E058 MOVEL I5 XY [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E058 MOVEL I5 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E058 MOVEL I5 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E058 MOVEL I5 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL     'XY'          B40
     C                   EVAL      MSG = 'E059 MOVEL B40 XY [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E059 MOVEL B40 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E059 MOVEL B40 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E059 MOVEL B40 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL     'XY'          U5
     C                   EVAL      MSG = 'E060 MOVEL U5 XY [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E060 MOVEL U5 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E060 MOVEL U5 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E060 MOVEL U5 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL     '12L'         Z30
     C                   EVAL      MSG = 'E061 MOVEL Z30 12L [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E061 MOVEL Z30 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E061 MOVEL Z30 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E061 MOVEL Z30 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL     '12L'         P50
     C                   EVAL      MSG = 'E062 MOVEL P50 12L [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E062 MOVEL P50 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E062 MOVEL P50 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E062 MOVEL P50 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL     '12L'         Z52
     C                   EVAL      MSG = 'E063 MOVEL Z52 12L [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E063 MOVEL Z52 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E063 MOVEL Z52 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E063 MOVEL Z52 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL     '12L'         I5
     C                   EVAL      MSG = 'E064 MOVEL I5 12L [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E064 MOVEL I5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E064 MOVEL I5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E064 MOVEL I5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL     '12L'         B40
     C                   EVAL      MSG = 'E065 MOVEL B40 12L [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E065 MOVEL B40 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E065 MOVEL B40 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E065 MOVEL B40 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL     '12L'         U5
     C                   EVAL      MSG = 'E066 MOVEL U5 12L [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E066 MOVEL U5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E066 MOVEL U5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E066 MOVEL U5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL     ' 7J'         Z30
     C                   EVAL      MSG = 'E067 MOVEL Z30 _7J [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E067 MOVEL Z30 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E067 MOVEL Z30 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E067 MOVEL Z30 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL     ' 7J'         P50
     C                   EVAL      MSG = 'E068 MOVEL P50 _7J [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E068 MOVEL P50 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E068 MOVEL P50 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E068 MOVEL P50 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL     ' 7J'         Z52
     C                   EVAL      MSG = 'E069 MOVEL Z52 _7J [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E069 MOVEL Z52 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E069 MOVEL Z52 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E069 MOVEL Z52 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL     ' 7J'         I5
     C                   EVAL      MSG = 'E070 MOVEL I5 _7J [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E070 MOVEL I5 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E070 MOVEL I5 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E070 MOVEL I5 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL     ' 7J'         B40
     C                   EVAL      MSG = 'E071 MOVEL B40 _7J [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E071 MOVEL B40 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E071 MOVEL B40 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E071 MOVEL B40 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL     ' 7J'         U5
     C                   EVAL      MSG = 'E072 MOVEL U5 _7J [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E072 MOVEL U5 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E072 MOVEL U5 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E072 MOVEL U5 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL     '-12'         Z30
     C                   EVAL      MSG = 'E073 MOVEL Z30 -12 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E073 MOVEL Z30 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E073 MOVEL Z30 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E073 MOVEL Z30 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL     '-12'         P50
     C                   EVAL      MSG = 'E074 MOVEL P50 -12 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E074 MOVEL P50 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E074 MOVEL P50 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E074 MOVEL P50 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL     '-12'         Z52
     C                   EVAL      MSG = 'E075 MOVEL Z52 -12 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E075 MOVEL Z52 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E075 MOVEL Z52 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E075 MOVEL Z52 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL     '-12'         I5
     C                   EVAL      MSG = 'E076 MOVEL I5 -12 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E076 MOVEL I5 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E076 MOVEL I5 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E076 MOVEL I5 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL     '-12'         B40
     C                   EVAL      MSG = 'E077 MOVEL B40 -12 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E077 MOVEL B40 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E077 MOVEL B40 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E077 MOVEL B40 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL     '-12'         U5
     C                   EVAL      MSG = 'E078 MOVEL U5 -12 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E078 MOVEL U5 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E078 MOVEL U5 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E078 MOVEL U5 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL     '12-'         Z30
     C                   EVAL      MSG = 'E079 MOVEL Z30 12- [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E079 MOVEL Z30 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E079 MOVEL Z30 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E079 MOVEL Z30 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL     '12-'         P50
     C                   EVAL      MSG = 'E080 MOVEL P50 12- [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E080 MOVEL P50 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E080 MOVEL P50 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E080 MOVEL P50 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL     '12-'         Z52
     C                   EVAL      MSG = 'E081 MOVEL Z52 12- [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E081 MOVEL Z52 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E081 MOVEL Z52 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E081 MOVEL Z52 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL     '12-'         I5
     C                   EVAL      MSG = 'E082 MOVEL I5 12- [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E082 MOVEL I5 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E082 MOVEL I5 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E082 MOVEL I5 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL     '12-'         B40
     C                   EVAL      MSG = 'E083 MOVEL B40 12- [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E083 MOVEL B40 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E083 MOVEL B40 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E083 MOVEL B40 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL     '12-'         U5
     C                   EVAL      MSG = 'E084 MOVEL U5 12- [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E084 MOVEL U5 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E084 MOVEL U5 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E084 MOVEL U5 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL     '1.2'         Z30
     C                   EVAL      MSG = 'E085 MOVEL Z30 1.2 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E085 MOVEL Z30 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E085 MOVEL Z30 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E085 MOVEL Z30 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL     '1.2'         P50
     C                   EVAL      MSG = 'E086 MOVEL P50 1.2 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E086 MOVEL P50 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E086 MOVEL P50 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E086 MOVEL P50 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL     '1.2'         Z52
     C                   EVAL      MSG = 'E087 MOVEL Z52 1.2 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E087 MOVEL Z52 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E087 MOVEL Z52 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E087 MOVEL Z52 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL     '1.2'         I5
     C                   EVAL      MSG = 'E088 MOVEL I5 1.2 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E088 MOVEL I5 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E088 MOVEL I5 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E088 MOVEL I5 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL     '1.2'         B40
     C                   EVAL      MSG = 'E089 MOVEL B40 1.2 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E089 MOVEL B40 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E089 MOVEL B40 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E089 MOVEL B40 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL     '1.2'         U5
     C                   EVAL      MSG = 'E090 MOVEL U5 1.2 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E090 MOVEL U5 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E090 MOVEL U5 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E090 MOVEL U5 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL     '1,2'         Z30
     C                   EVAL      MSG = 'E091 MOVEL Z30 1,2 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E091 MOVEL Z30 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E091 MOVEL Z30 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E091 MOVEL Z30 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL     '1,2'         P50
     C                   EVAL      MSG = 'E092 MOVEL P50 1,2 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E092 MOVEL P50 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E092 MOVEL P50 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E092 MOVEL P50 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL     '1,2'         Z52
     C                   EVAL      MSG = 'E093 MOVEL Z52 1,2 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E093 MOVEL Z52 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E093 MOVEL Z52 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E093 MOVEL Z52 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL     '1,2'         I5
     C                   EVAL      MSG = 'E094 MOVEL I5 1,2 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E094 MOVEL I5 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E094 MOVEL I5 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E094 MOVEL I5 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL     '1,2'         B40
     C                   EVAL      MSG = 'E095 MOVEL B40 1,2 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E095 MOVEL B40 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E095 MOVEL B40 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E095 MOVEL B40 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL     '1,2'         U5
     C                   EVAL      MSG = 'E096 MOVEL U5 1,2 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E096 MOVEL U5 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E096 MOVEL U5 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E096 MOVEL U5 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL     '   '         Z30
     C                   EVAL      MSG = 'E097 MOVEL Z30 blank3 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E097 MOVEL Z30 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E097 MOVEL Z30 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E097 MOVEL Z30 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL     '   '         P50
     C                   EVAL      MSG = 'E098 MOVEL P50 blank3 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E098 MOVEL P50 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E098 MOVEL P50 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E098 MOVEL P50 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL     '   '         Z52
     C                   EVAL      MSG = 'E099 MOVEL Z52 blank3 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E099 MOVEL Z52 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E099 MOVEL Z52 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E099 MOVEL Z52 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL     '   '         I5
     C                   EVAL      MSG = 'E100 MOVEL I5 blank3 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E100 MOVEL I5 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E100 MOVEL I5 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E100 MOVEL I5 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL     '   '         B40
     C                   EVAL      MSG = 'E101 MOVEL B40 blank3 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E101 MOVEL B40 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E101 MOVEL B40 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E101 MOVEL B40 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL     '   '         U5
     C                   EVAL      MSG = 'E102 MOVEL U5 blank3 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E102 MOVEL U5 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E102 MOVEL U5 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E102 MOVEL U5 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL     'ABCDEFGHIJ'  Z30
     C                   EVAL      MSG = 'E103 MOVEL Z30 ABCDEFGHIJ [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E103 MOVEL Z30 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E103 MOVEL Z30 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E103 MOVEL Z30 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL     'ABCDEFGHIJ'  P50
     C                   EVAL      MSG = 'E104 MOVEL P50 ABCDEFGHIJ [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E104 MOVEL P50 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E104 MOVEL P50 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E104 MOVEL P50 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL     'ABCDEFGHIJ'  Z52
     C                   EVAL      MSG = 'E105 MOVEL Z52 ABCDEFGHIJ [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E105 MOVEL Z52 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E105 MOVEL Z52 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E105 MOVEL Z52 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL     'ABCDEFGHIJ'  I5
     C                   EVAL      MSG = 'E106 MOVEL I5 ABCDEFGHIJ [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E106 MOVEL I5 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E106 MOVEL I5 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E106 MOVEL I5 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL     'ABCDEFGHIJ'  B40
     C                   EVAL      MSG = 'E107 MOVEL B40 ABCDEFGHIJ [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E107 MOVEL B40 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E107 MOVEL B40 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E107 MOVEL B40 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL     'ABCDEFGHIJ'  U5
     C                   EVAL      MSG = 'E108 MOVEL U5 ABCDEFGHIJ [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E108 MOVEL U5 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E108 MOVEL U5 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E108 MOVEL U5 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL(P)  'XY'          Z30
     C                   EVAL      MSG = 'E109 MOVEL(P) Z30 XY [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E109 MOVEL(P) Z30 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E109 MOVEL(P) Z30 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E109 MOVEL(P) Z30 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL(P)  'XY'          P50
     C                   EVAL      MSG = 'E110 MOVEL(P) P50 XY [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E110 MOVEL(P) P50 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E110 MOVEL(P) P50 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E110 MOVEL(P) P50 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL(P)  'XY'          Z52
     C                   EVAL      MSG = 'E111 MOVEL(P) Z52 XY [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E111 MOVEL(P) Z52 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E111 MOVEL(P) Z52 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E111 MOVEL(P) Z52 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL(P)  'XY'          I5
     C                   EVAL      MSG = 'E112 MOVEL(P) I5 XY [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E112 MOVEL(P) I5 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E112 MOVEL(P) I5 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E112 MOVEL(P) I5 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL(P)  'XY'          B40
     C                   EVAL      MSG = 'E113 MOVEL(P) B40 XY [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E113 MOVEL(P) B40 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E113 MOVEL(P) B40 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E113 MOVEL(P) B40 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL(P)  'XY'          U5
     C                   EVAL      MSG = 'E114 MOVEL(P) U5 XY [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E114 MOVEL(P) U5 XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E114 MOVEL(P) U5 XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E114 MOVEL(P) U5 XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL(P)  '12L'         Z30
     C                   EVAL      MSG = 'E115 MOVEL(P) Z30 12L [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E115 MOVEL(P) Z30 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E115 MOVEL(P) Z30 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E115 MOVEL(P) Z30 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL(P)  '12L'         P50
     C                   EVAL      MSG = 'E116 MOVEL(P) P50 12L [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E116 MOVEL(P) P50 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E116 MOVEL(P) P50 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E116 MOVEL(P) P50 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL(P)  '12L'         Z52
     C                   EVAL      MSG = 'E117 MOVEL(P) Z52 12L [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E117 MOVEL(P) Z52 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E117 MOVEL(P) Z52 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E117 MOVEL(P) Z52 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL(P)  '12L'         I5
     C                   EVAL      MSG = 'E118 MOVEL(P) I5 12L [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E118 MOVEL(P) I5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E118 MOVEL(P) I5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E118 MOVEL(P) I5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL(P)  '12L'         B40
     C                   EVAL      MSG = 'E119 MOVEL(P) B40 12L [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E119 MOVEL(P) B40 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E119 MOVEL(P) B40 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E119 MOVEL(P) B40 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL(P)  '12L'         U5
     C                   EVAL      MSG = 'E120 MOVEL(P) U5 12L [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E120 MOVEL(P) U5 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E120 MOVEL(P) U5 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E120 MOVEL(P) U5 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL(P)  ' 7J'         Z30
     C                   EVAL      MSG = 'E121 MOVEL(P) Z30 _7J [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E121 MOVEL(P) Z30 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E121 MOVEL(P) Z30 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E121 MOVEL(P) Z30 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL(P)  ' 7J'         P50
     C                   EVAL      MSG = 'E122 MOVEL(P) P50 _7J [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E122 MOVEL(P) P50 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E122 MOVEL(P) P50 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E122 MOVEL(P) P50 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL(P)  ' 7J'         Z52
     C                   EVAL      MSG = 'E123 MOVEL(P) Z52 _7J [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E123 MOVEL(P) Z52 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E123 MOVEL(P) Z52 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E123 MOVEL(P) Z52 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL(P)  ' 7J'         I5
     C                   EVAL      MSG = 'E124 MOVEL(P) I5 _7J [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E124 MOVEL(P) I5 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E124 MOVEL(P) I5 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E124 MOVEL(P) I5 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL(P)  ' 7J'         B40
     C                   EVAL      MSG = 'E125 MOVEL(P) B40 _7J [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E125 MOVEL(P) B40 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E125 MOVEL(P) B40 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E125 MOVEL(P) B40 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL(P)  ' 7J'         U5
     C                   EVAL      MSG = 'E126 MOVEL(P) U5 _7J [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E126 MOVEL(P) U5 _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E126 MOVEL(P) U5 _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E126 MOVEL(P) U5 _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL(P)  '-12'         Z30
     C                   EVAL      MSG = 'E127 MOVEL(P) Z30 -12 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E127 MOVEL(P) Z30 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E127 MOVEL(P) Z30 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E127 MOVEL(P) Z30 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL(P)  '-12'         P50
     C                   EVAL      MSG = 'E128 MOVEL(P) P50 -12 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E128 MOVEL(P) P50 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E128 MOVEL(P) P50 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E128 MOVEL(P) P50 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL(P)  '-12'         Z52
     C                   EVAL      MSG = 'E129 MOVEL(P) Z52 -12 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E129 MOVEL(P) Z52 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E129 MOVEL(P) Z52 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E129 MOVEL(P) Z52 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL(P)  '-12'         I5
     C                   EVAL      MSG = 'E130 MOVEL(P) I5 -12 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E130 MOVEL(P) I5 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E130 MOVEL(P) I5 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E130 MOVEL(P) I5 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL(P)  '-12'         B40
     C                   EVAL      MSG = 'E131 MOVEL(P) B40 -12 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E131 MOVEL(P) B40 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E131 MOVEL(P) B40 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E131 MOVEL(P) B40 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL(P)  '-12'         U5
     C                   EVAL      MSG = 'E132 MOVEL(P) U5 -12 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E132 MOVEL(P) U5 -12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E132 MOVEL(P) U5 -12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E132 MOVEL(P) U5 -12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL(P)  '12-'         Z30
     C                   EVAL      MSG = 'E133 MOVEL(P) Z30 12- [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E133 MOVEL(P) Z30 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E133 MOVEL(P) Z30 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E133 MOVEL(P) Z30 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL(P)  '12-'         P50
     C                   EVAL      MSG = 'E134 MOVEL(P) P50 12- [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E134 MOVEL(P) P50 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E134 MOVEL(P) P50 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E134 MOVEL(P) P50 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL(P)  '12-'         Z52
     C                   EVAL      MSG = 'E135 MOVEL(P) Z52 12- [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E135 MOVEL(P) Z52 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E135 MOVEL(P) Z52 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E135 MOVEL(P) Z52 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL(P)  '12-'         I5
     C                   EVAL      MSG = 'E136 MOVEL(P) I5 12- [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E136 MOVEL(P) I5 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E136 MOVEL(P) I5 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E136 MOVEL(P) I5 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL(P)  '12-'         B40
     C                   EVAL      MSG = 'E137 MOVEL(P) B40 12- [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E137 MOVEL(P) B40 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E137 MOVEL(P) B40 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E137 MOVEL(P) B40 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL(P)  '12-'         U5
     C                   EVAL      MSG = 'E138 MOVEL(P) U5 12- [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E138 MOVEL(P) U5 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E138 MOVEL(P) U5 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E138 MOVEL(P) U5 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL(P)  '1.2'         Z30
     C                   EVAL      MSG = 'E139 MOVEL(P) Z30 1.2 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E139 MOVEL(P) Z30 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E139 MOVEL(P) Z30 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E139 MOVEL(P) Z30 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL(P)  '1.2'         P50
     C                   EVAL      MSG = 'E140 MOVEL(P) P50 1.2 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E140 MOVEL(P) P50 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E140 MOVEL(P) P50 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E140 MOVEL(P) P50 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL(P)  '1.2'         Z52
     C                   EVAL      MSG = 'E141 MOVEL(P) Z52 1.2 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E141 MOVEL(P) Z52 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E141 MOVEL(P) Z52 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E141 MOVEL(P) Z52 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL(P)  '1.2'         I5
     C                   EVAL      MSG = 'E142 MOVEL(P) I5 1.2 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E142 MOVEL(P) I5 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E142 MOVEL(P) I5 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E142 MOVEL(P) I5 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL(P)  '1.2'         B40
     C                   EVAL      MSG = 'E143 MOVEL(P) B40 1.2 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E143 MOVEL(P) B40 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E143 MOVEL(P) B40 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E143 MOVEL(P) B40 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL(P)  '1.2'         U5
     C                   EVAL      MSG = 'E144 MOVEL(P) U5 1.2 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E144 MOVEL(P) U5 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E144 MOVEL(P) U5 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E144 MOVEL(P) U5 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL(P)  '1,2'         Z30
     C                   EVAL      MSG = 'E145 MOVEL(P) Z30 1,2 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E145 MOVEL(P) Z30 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E145 MOVEL(P) Z30 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E145 MOVEL(P) Z30 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL(P)  '1,2'         P50
     C                   EVAL      MSG = 'E146 MOVEL(P) P50 1,2 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E146 MOVEL(P) P50 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E146 MOVEL(P) P50 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E146 MOVEL(P) P50 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL(P)  '1,2'         Z52
     C                   EVAL      MSG = 'E147 MOVEL(P) Z52 1,2 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E147 MOVEL(P) Z52 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E147 MOVEL(P) Z52 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E147 MOVEL(P) Z52 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL(P)  '1,2'         I5
     C                   EVAL      MSG = 'E148 MOVEL(P) I5 1,2 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E148 MOVEL(P) I5 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E148 MOVEL(P) I5 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E148 MOVEL(P) I5 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL(P)  '1,2'         B40
     C                   EVAL      MSG = 'E149 MOVEL(P) B40 1,2 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E149 MOVEL(P) B40 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E149 MOVEL(P) B40 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E149 MOVEL(P) B40 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL(P)  '1,2'         U5
     C                   EVAL      MSG = 'E150 MOVEL(P) U5 1,2 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E150 MOVEL(P) U5 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E150 MOVEL(P) U5 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E150 MOVEL(P) U5 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL(P)  '   '         Z30
     C                   EVAL      MSG = 'E151 MOVEL(P) Z30 blank3 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E151 MOVEL(P) Z30 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E151 MOVEL(P) Z30 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E151 MOVEL(P) Z30 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL(P)  '   '         P50
     C                   EVAL      MSG = 'E152 MOVEL(P) P50 blank3 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E152 MOVEL(P) P50 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E152 MOVEL(P) P50 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E152 MOVEL(P) P50 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL(P)  '   '         Z52
     C                   EVAL      MSG = 'E153 MOVEL(P) Z52 blank3 [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E153 MOVEL(P) Z52 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E153 MOVEL(P) Z52 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E153 MOVEL(P) Z52 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL(P)  '   '         I5
     C                   EVAL      MSG = 'E154 MOVEL(P) I5 blank3 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E154 MOVEL(P) I5 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E154 MOVEL(P) I5 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E154 MOVEL(P) I5 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL(P)  '   '         B40
     C                   EVAL      MSG = 'E155 MOVEL(P) B40 blank3 [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E155 MOVEL(P) B40 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E155 MOVEL(P) B40 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E155 MOVEL(P) B40 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL(P)  '   '         U5
     C                   EVAL      MSG = 'E156 MOVEL(P) U5 blank3 [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E156 MOVEL(P) U5 blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E156 MOVEL(P) U5 blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E156 MOVEL(P) U5 blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL(P)  'ABCDEFGHIJ'  Z30
     C                   EVAL      MSG = 'E157 MOVEL(P) Z30 ABCDEFGHIJ [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E157 MOVEL(P) Z30 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E157 MOVEL(P) Z30 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E157 MOVEL(P) Z30 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   MOVEL(P)  'ABCDEFGHIJ'  P50
     C                   EVAL      MSG = 'E158 MOVEL(P) P50 ABCDEFGHIJ [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E158 MOVEL(P) P50 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E158 MOVEL(P) P50 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E158 MOVEL(P) P50 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z52 = -123.45
     C                   MOVEL(P)  'ABCDEFGHIJ'  Z52
     C                   EVAL      MSG = 'E159 MOVEL(P) Z52 ABCDEFGHIJ [' +
     C                             %CHAR(Z52) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E159 MOVEL(P) Z52 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E159 MOVEL(P) Z52 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E159 MOVEL(P) Z52 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   MOVEL(P)  'ABCDEFGHIJ'  I5
     C                   EVAL      MSG = 'E160 MOVEL(P) I5 ABCDEFGHIJ [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E160 MOVEL(P) I5 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E160 MOVEL(P) I5 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E160 MOVEL(P) I5 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      B40 = -1234
     C                   MOVEL(P)  'ABCDEFGHIJ'  B40
     C                   EVAL      MSG = 'E161 MOVEL(P) B40 ABCDEFGHIJ [' +
     C                             %CHAR(B40) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E161 MOVEL(P) B40 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E161 MOVEL(P) B40 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E161 MOVEL(P) B40 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      U5 = 54321
     C                   MOVEL(P)  'ABCDEFGHIJ'  U5
     C                   EVAL      MSG = 'E162 MOVEL(P) U5 ABCDEFGHIJ [' +
     C                             %CHAR(U5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E162 MOVEL(P) U5 ABCDEFGHIJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'E162 MOVEL(P) U5 ABCDEFGHIJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'E162 MOVEL(P) U5 ABCDEFGHIJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
