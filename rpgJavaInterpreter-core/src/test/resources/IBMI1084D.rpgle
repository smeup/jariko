      * jariko #1084: MOVE and MOVEL of characters into numbers: data
      * jariko #1084: structures, subfields, array elements, whole arrays,
      * jariko #1084: indicators, constants.
     DC1               S              1
     DC3               S              3
     DC5               S              5
     DC10              S             10
     DV10              S             10    VARYING
     DZ30              S              3S 0
     DP50              S              5P 0
     DI5               S              5I 0
     DKXY              C                   CONST('XY')
     DK7J              C                   CONST(' 7J')
     DIND              S              1N
     DDS1              DS
     D  S1C                           3
     D  S1Z                           3S 0 OVERLAY(S1C)
     DDS2              DS
     D  S2C                           3
     D  S2N                           4
     DDS3              DS
     D  T3Z                           5S 0
     D  T3P                           7P 2
     D  T3I                           5I 0
     D  T3B                           4B 0
     D  T3U                           5U 0
     DDS4              DS                  QUALIFIED
     D  QZ                            5S 0
     D  QC                            3
     DDS5              DS
     D  E5                            3S 0 DIM(3)
     DAZ               S              5S 0 DIM(3)
     DAP               S              7P 2 DIM(3)
     DAI               S              5I 0 DIM(3)
     DAC               S              3    DIM(3)
     DAS               S              3    DIM(2)
     DAV               S              5    DIM(3) VARYING
     DX                S              5I 0
     DMSG              S             52
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      S1C = '12L'
     C                   MOVE      DS1           Z30
     C                   EVAL      MSG = 'D001 MOVE Z30 DS1 12L [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D001 MOVE Z30 DS1 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D001 MOVE Z30 DS1 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D001 MOVE Z30 DS1 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      S1C = '120'
     C                   MOVE      DS1           Z30
     C                   EVAL      MSG = 'D002 MOVE Z30 DS1 120 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D002 MOVE Z30 DS1 120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D002 MOVE Z30 DS1 120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D002 MOVE Z30 DS1 120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      S1C = 'XYZ'
     C                   MOVE      DS1           Z30
     C                   EVAL      MSG = 'D003 MOVE Z30 DS1 XYZ [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D003 MOVE Z30 DS1 XYZ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D003 MOVE Z30 DS1 XYZ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D003 MOVE Z30 DS1 XYZ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      S2C = '12L'
     C                   EVAL      S2N = '4N6P'
     C                   MOVE      DS2           Z30
     C                   EVAL      MSG = 'D004 MOVE Z30 DS2 7ch [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D004 MOVE Z30 DS2 7ch E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D004 MOVE Z30 DS2 7ch E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D004 MOVE Z30 DS2 7ch ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      S1Z = -123
     C                   MOVE      S1C           Z30
     C                   EVAL      MSG = 'D005 MOVE Z30 sub -123 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D005 MOVE Z30 sub -123 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D005 MOVE Z30 sub -123 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D005 MOVE Z30 sub -123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      S1Z = -120
     C                   MOVE      S1C           Z30
     C                   EVAL      MSG = 'D006 MOVE Z30 sub -120 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D006 MOVE Z30 sub -120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D006 MOVE Z30 sub -120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D006 MOVE Z30 sub -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVE      KXY           Z30
     C                   EVAL      MSG = 'D007 MOVE Z30 const XY [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D007 MOVE Z30 const XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D007 MOVE Z30 const XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D007 MOVE Z30 const XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVE      K7J           Z30
     C                   EVAL      MSG = 'D008 MOVE Z30 const _7J [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D008 MOVE Z30 const _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D008 MOVE Z30 const _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D008 MOVE Z30 const _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      X = 2
     C                   EVAL      AC(2) = ' 7J'
     C                   MOVE      AC(X)         Z30
     C                   EVAL      MSG = 'D009 MOVE Z30 elem [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D009 MOVE Z30 elem E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D009 MOVE Z30 elem E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D009 MOVE Z30 elem ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      IND = *ON
     C                   MOVE      IND           Z30
     C                   EVAL      MSG = 'D010 MOVE Z30 ind [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D010 MOVE Z30 ind E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D010 MOVE Z30 ind E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D010 MOVE Z30 ind ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      S1C = '12L'
     C                   MOVE      DS1           P50
     C                   EVAL      MSG = 'D011 MOVE P50 DS1 12L [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D011 MOVE P50 DS1 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D011 MOVE P50 DS1 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D011 MOVE P50 DS1 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      S1C = '120'
     C                   MOVE      DS1           P50
     C                   EVAL      MSG = 'D012 MOVE P50 DS1 120 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D012 MOVE P50 DS1 120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D012 MOVE P50 DS1 120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D012 MOVE P50 DS1 120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      S1C = 'XYZ'
     C                   MOVE      DS1           P50
     C                   EVAL      MSG = 'D013 MOVE P50 DS1 XYZ [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D013 MOVE P50 DS1 XYZ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D013 MOVE P50 DS1 XYZ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D013 MOVE P50 DS1 XYZ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      S2C = '12L'
     C                   EVAL      S2N = '4N6P'
     C                   MOVE      DS2           P50
     C                   EVAL      MSG = 'D014 MOVE P50 DS2 7ch [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D014 MOVE P50 DS2 7ch E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D014 MOVE P50 DS2 7ch E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D014 MOVE P50 DS2 7ch ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 555
     C                   EVAL      S1Z = -123
     C                   MOVE      S1C           P50
     C                   EVAL      MSG = 'D015 MOVE P50 sub -123 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D015 MOVE P50 sub -123 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D015 MOVE P50 sub -123 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D015 MOVE P50 sub -123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 555
     C                   EVAL      S1Z = -120
     C                   MOVE      S1C           P50
     C                   EVAL      MSG = 'D016 MOVE P50 sub -120 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D016 MOVE P50 sub -120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D016 MOVE P50 sub -120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D016 MOVE P50 sub -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   MOVE      KXY           P50
     C                   EVAL      MSG = 'D017 MOVE P50 const XY [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D017 MOVE P50 const XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D017 MOVE P50 const XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D017 MOVE P50 const XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   MOVE      K7J           P50
     C                   EVAL      MSG = 'D018 MOVE P50 const _7J [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D018 MOVE P50 const _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D018 MOVE P50 const _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D018 MOVE P50 const _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      X = 2
     C                   EVAL      AC(2) = ' 7J'
     C                   MOVE      AC(X)         P50
     C                   EVAL      MSG = 'D019 MOVE P50 elem [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D019 MOVE P50 elem E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D019 MOVE P50 elem E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D019 MOVE P50 elem ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      IND = *ON
     C                   MOVE      IND           P50
     C                   EVAL      MSG = 'D020 MOVE P50 ind [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D020 MOVE P50 ind E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D020 MOVE P50 ind E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D020 MOVE P50 ind ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      S1C = '12L'
     C                   MOVE      DS1           I5
     C                   EVAL      MSG = 'D021 MOVE I5 DS1 12L [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D021 MOVE I5 DS1 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D021 MOVE I5 DS1 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D021 MOVE I5 DS1 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      S1C = '120'
     C                   MOVE      DS1           I5
     C                   EVAL      MSG = 'D022 MOVE I5 DS1 120 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D022 MOVE I5 DS1 120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D022 MOVE I5 DS1 120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D022 MOVE I5 DS1 120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      S1C = 'XYZ'
     C                   MOVE      DS1           I5
     C                   EVAL      MSG = 'D023 MOVE I5 DS1 XYZ [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D023 MOVE I5 DS1 XYZ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D023 MOVE I5 DS1 XYZ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D023 MOVE I5 DS1 XYZ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      S2C = '12L'
     C                   EVAL      S2N = '4N6P'
     C                   MOVE      DS2           I5
     C                   EVAL      MSG = 'D024 MOVE I5 DS2 7ch [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D024 MOVE I5 DS2 7ch E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D024 MOVE I5 DS2 7ch E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D024 MOVE I5 DS2 7ch ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 555
     C                   EVAL      S1Z = -123
     C                   MOVE      S1C           I5
     C                   EVAL      MSG = 'D025 MOVE I5 sub -123 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D025 MOVE I5 sub -123 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D025 MOVE I5 sub -123 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D025 MOVE I5 sub -123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 555
     C                   EVAL      S1Z = -120
     C                   MOVE      S1C           I5
     C                   EVAL      MSG = 'D026 MOVE I5 sub -120 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D026 MOVE I5 sub -120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D026 MOVE I5 sub -120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D026 MOVE I5 sub -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   MOVE      KXY           I5
     C                   EVAL      MSG = 'D027 MOVE I5 const XY [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D027 MOVE I5 const XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D027 MOVE I5 const XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D027 MOVE I5 const XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   MOVE      K7J           I5
     C                   EVAL      MSG = 'D028 MOVE I5 const _7J [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D028 MOVE I5 const _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D028 MOVE I5 const _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D028 MOVE I5 const _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      X = 2
     C                   EVAL      AC(2) = ' 7J'
     C                   MOVE      AC(X)         I5
     C                   EVAL      MSG = 'D029 MOVE I5 elem [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D029 MOVE I5 elem E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D029 MOVE I5 elem E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D029 MOVE I5 elem ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      IND = *ON
     C                   MOVE      IND           I5
     C                   EVAL      MSG = 'D030 MOVE I5 ind [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D030 MOVE I5 ind E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D030 MOVE I5 ind E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D030 MOVE I5 ind ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      S1C = '12L'
     C                   MOVEL     DS1           Z30
     C                   EVAL      MSG = 'D031 MOVEL Z30 DS1 12L [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D031 MOVEL Z30 DS1 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D031 MOVEL Z30 DS1 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D031 MOVEL Z30 DS1 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      S1C = '120'
     C                   MOVEL     DS1           Z30
     C                   EVAL      MSG = 'D032 MOVEL Z30 DS1 120 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D032 MOVEL Z30 DS1 120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D032 MOVEL Z30 DS1 120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D032 MOVEL Z30 DS1 120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      S1C = 'XYZ'
     C                   MOVEL     DS1           Z30
     C                   EVAL      MSG = 'D033 MOVEL Z30 DS1 XYZ [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D033 MOVEL Z30 DS1 XYZ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D033 MOVEL Z30 DS1 XYZ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D033 MOVEL Z30 DS1 XYZ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      S2C = '12L'
     C                   EVAL      S2N = '4N6P'
     C                   MOVEL     DS2           Z30
     C                   EVAL      MSG = 'D034 MOVEL Z30 DS2 7ch [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D034 MOVEL Z30 DS2 7ch E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D034 MOVEL Z30 DS2 7ch E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D034 MOVEL Z30 DS2 7ch ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      S1Z = -123
     C                   MOVEL     S1C           Z30
     C                   EVAL      MSG = 'D035 MOVEL Z30 sub -123 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D035 MOVEL Z30 sub -123 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D035 MOVEL Z30 sub -123 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D035 MOVEL Z30 sub -123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      S1Z = -120
     C                   MOVEL     S1C           Z30
     C                   EVAL      MSG = 'D036 MOVEL Z30 sub -120 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D036 MOVEL Z30 sub -120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D036 MOVEL Z30 sub -120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D036 MOVEL Z30 sub -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL     KXY           Z30
     C                   EVAL      MSG = 'D037 MOVEL Z30 const XY [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D037 MOVEL Z30 const XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D037 MOVEL Z30 const XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D037 MOVEL Z30 const XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL     K7J           Z30
     C                   EVAL      MSG = 'D038 MOVEL Z30 const _7J [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D038 MOVEL Z30 const _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D038 MOVEL Z30 const _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D038 MOVEL Z30 const _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      X = 2
     C                   EVAL      AC(2) = ' 7J'
     C                   MOVEL     AC(X)         Z30
     C                   EVAL      MSG = 'D039 MOVEL Z30 elem [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D039 MOVEL Z30 elem E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D039 MOVEL Z30 elem E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D039 MOVEL Z30 elem ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      IND = *ON
     C                   MOVEL     IND           Z30
     C                   EVAL      MSG = 'D040 MOVEL Z30 ind [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D040 MOVEL Z30 ind E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D040 MOVEL Z30 ind E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D040 MOVEL Z30 ind ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      S1C = '12L'
     C                   MOVEL     DS1           P50
     C                   EVAL      MSG = 'D041 MOVEL P50 DS1 12L [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D041 MOVEL P50 DS1 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D041 MOVEL P50 DS1 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D041 MOVEL P50 DS1 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      S1C = '120'
     C                   MOVEL     DS1           P50
     C                   EVAL      MSG = 'D042 MOVEL P50 DS1 120 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D042 MOVEL P50 DS1 120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D042 MOVEL P50 DS1 120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D042 MOVEL P50 DS1 120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      S1C = 'XYZ'
     C                   MOVEL     DS1           P50
     C                   EVAL      MSG = 'D043 MOVEL P50 DS1 XYZ [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D043 MOVEL P50 DS1 XYZ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D043 MOVEL P50 DS1 XYZ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D043 MOVEL P50 DS1 XYZ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      S2C = '12L'
     C                   EVAL      S2N = '4N6P'
     C                   MOVEL     DS2           P50
     C                   EVAL      MSG = 'D044 MOVEL P50 DS2 7ch [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D044 MOVEL P50 DS2 7ch E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D044 MOVEL P50 DS2 7ch E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D044 MOVEL P50 DS2 7ch ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 555
     C                   EVAL      S1Z = -123
     C                   MOVEL     S1C           P50
     C                   EVAL      MSG = 'D045 MOVEL P50 sub -123 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D045 MOVEL P50 sub -123 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D045 MOVEL P50 sub -123 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D045 MOVEL P50 sub -123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 555
     C                   EVAL      S1Z = -120
     C                   MOVEL     S1C           P50
     C                   EVAL      MSG = 'D046 MOVEL P50 sub -120 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D046 MOVEL P50 sub -120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D046 MOVEL P50 sub -120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D046 MOVEL P50 sub -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   MOVEL     KXY           P50
     C                   EVAL      MSG = 'D047 MOVEL P50 const XY [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D047 MOVEL P50 const XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D047 MOVEL P50 const XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D047 MOVEL P50 const XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   MOVEL     K7J           P50
     C                   EVAL      MSG = 'D048 MOVEL P50 const _7J [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D048 MOVEL P50 const _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D048 MOVEL P50 const _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D048 MOVEL P50 const _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      X = 2
     C                   EVAL      AC(2) = ' 7J'
     C                   MOVEL     AC(X)         P50
     C                   EVAL      MSG = 'D049 MOVEL P50 elem [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D049 MOVEL P50 elem E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D049 MOVEL P50 elem E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D049 MOVEL P50 elem ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      IND = *ON
     C                   MOVEL     IND           P50
     C                   EVAL      MSG = 'D050 MOVEL P50 ind [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D050 MOVEL P50 ind E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D050 MOVEL P50 ind E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D050 MOVEL P50 ind ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      S1C = '12L'
     C                   MOVEL     DS1           I5
     C                   EVAL      MSG = 'D051 MOVEL I5 DS1 12L [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D051 MOVEL I5 DS1 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D051 MOVEL I5 DS1 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D051 MOVEL I5 DS1 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      S1C = '120'
     C                   MOVEL     DS1           I5
     C                   EVAL      MSG = 'D052 MOVEL I5 DS1 120 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D052 MOVEL I5 DS1 120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D052 MOVEL I5 DS1 120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D052 MOVEL I5 DS1 120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      S1C = 'XYZ'
     C                   MOVEL     DS1           I5
     C                   EVAL      MSG = 'D053 MOVEL I5 DS1 XYZ [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D053 MOVEL I5 DS1 XYZ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D053 MOVEL I5 DS1 XYZ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D053 MOVEL I5 DS1 XYZ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      S2C = '12L'
     C                   EVAL      S2N = '4N6P'
     C                   MOVEL     DS2           I5
     C                   EVAL      MSG = 'D054 MOVEL I5 DS2 7ch [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D054 MOVEL I5 DS2 7ch E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D054 MOVEL I5 DS2 7ch E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D054 MOVEL I5 DS2 7ch ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 555
     C                   EVAL      S1Z = -123
     C                   MOVEL     S1C           I5
     C                   EVAL      MSG = 'D055 MOVEL I5 sub -123 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D055 MOVEL I5 sub -123 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D055 MOVEL I5 sub -123 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D055 MOVEL I5 sub -123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 555
     C                   EVAL      S1Z = -120
     C                   MOVEL     S1C           I5
     C                   EVAL      MSG = 'D056 MOVEL I5 sub -120 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D056 MOVEL I5 sub -120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D056 MOVEL I5 sub -120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D056 MOVEL I5 sub -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   MOVEL     KXY           I5
     C                   EVAL      MSG = 'D057 MOVEL I5 const XY [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D057 MOVEL I5 const XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D057 MOVEL I5 const XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D057 MOVEL I5 const XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   MOVEL     K7J           I5
     C                   EVAL      MSG = 'D058 MOVEL I5 const _7J [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D058 MOVEL I5 const _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D058 MOVEL I5 const _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D058 MOVEL I5 const _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      X = 2
     C                   EVAL      AC(2) = ' 7J'
     C                   MOVEL     AC(X)         I5
     C                   EVAL      MSG = 'D059 MOVEL I5 elem [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D059 MOVEL I5 elem E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D059 MOVEL I5 elem E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D059 MOVEL I5 elem ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      IND = *ON
     C                   MOVEL     IND           I5
     C                   EVAL      MSG = 'D060 MOVEL I5 ind [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D060 MOVEL I5 ind E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D060 MOVEL I5 ind E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D060 MOVEL I5 ind ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      S1C = '12L'
     C                   MOVEL(P)  DS1           Z30
     C                   EVAL      MSG = 'D061 MOVEL(P) Z30 DS1 12L [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D061 MOVEL(P) Z30 DS1 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D061 MOVEL(P) Z30 DS1 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D061 MOVEL(P) Z30 DS1 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      S1C = '120'
     C                   MOVEL(P)  DS1           Z30
     C                   EVAL      MSG = 'D062 MOVEL(P) Z30 DS1 120 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D062 MOVEL(P) Z30 DS1 120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D062 MOVEL(P) Z30 DS1 120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D062 MOVEL(P) Z30 DS1 120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      S1C = 'XYZ'
     C                   MOVEL(P)  DS1           Z30
     C                   EVAL      MSG = 'D063 MOVEL(P) Z30 DS1 XYZ [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D063 MOVEL(P) Z30 DS1 XYZ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D063 MOVEL(P) Z30 DS1 XYZ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D063 MOVEL(P) Z30 DS1 XYZ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      S2C = '12L'
     C                   EVAL      S2N = '4N6P'
     C                   MOVEL(P)  DS2           Z30
     C                   EVAL      MSG = 'D064 MOVEL(P) Z30 DS2 7ch [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D064 MOVEL(P) Z30 DS2 7ch E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D064 MOVEL(P) Z30 DS2 7ch E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D064 MOVEL(P) Z30 DS2 7ch ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      S1Z = -123
     C                   MOVEL(P)  S1C           Z30
     C                   EVAL      MSG = 'D065 MOVEL(P) Z30 sub -123 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D065 MOVEL(P) Z30 sub -123 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D065 MOVEL(P) Z30 sub -123 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D065 MOVEL(P) Z30 sub -123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      S1Z = -120
     C                   MOVEL(P)  S1C           Z30
     C                   EVAL      MSG = 'D066 MOVEL(P) Z30 sub -120 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D066 MOVEL(P) Z30 sub -120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D066 MOVEL(P) Z30 sub -120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D066 MOVEL(P) Z30 sub -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL(P)  KXY           Z30
     C                   EVAL      MSG = 'D067 MOVEL(P) Z30 const XY [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D067 MOVEL(P) Z30 const XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D067 MOVEL(P) Z30 const XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D067 MOVEL(P) Z30 const XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL(P)  K7J           Z30
     C                   EVAL      MSG = 'D068 MOVEL(P) Z30 const _7J [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D068 MOVEL(P) Z30 const _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D068 MOVEL(P) Z30 const _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D068 MOVEL(P) Z30 const _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      X = 2
     C                   EVAL      AC(2) = ' 7J'
     C                   MOVEL(P)  AC(X)         Z30
     C                   EVAL      MSG = 'D069 MOVEL(P) Z30 elem [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D069 MOVEL(P) Z30 elem E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D069 MOVEL(P) Z30 elem E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D069 MOVEL(P) Z30 elem ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      IND = *ON
     C                   MOVEL(P)  IND           Z30
     C                   EVAL      MSG = 'D070 MOVEL(P) Z30 ind [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D070 MOVEL(P) Z30 ind E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D070 MOVEL(P) Z30 ind E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D070 MOVEL(P) Z30 ind ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      S1C = '12L'
     C                   MOVEL(P)  DS1           P50
     C                   EVAL      MSG = 'D071 MOVEL(P) P50 DS1 12L [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D071 MOVEL(P) P50 DS1 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D071 MOVEL(P) P50 DS1 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D071 MOVEL(P) P50 DS1 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      S1C = '120'
     C                   MOVEL(P)  DS1           P50
     C                   EVAL      MSG = 'D072 MOVEL(P) P50 DS1 120 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D072 MOVEL(P) P50 DS1 120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D072 MOVEL(P) P50 DS1 120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D072 MOVEL(P) P50 DS1 120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      S1C = 'XYZ'
     C                   MOVEL(P)  DS1           P50
     C                   EVAL      MSG = 'D073 MOVEL(P) P50 DS1 XYZ [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D073 MOVEL(P) P50 DS1 XYZ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D073 MOVEL(P) P50 DS1 XYZ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D073 MOVEL(P) P50 DS1 XYZ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      S2C = '12L'
     C                   EVAL      S2N = '4N6P'
     C                   MOVEL(P)  DS2           P50
     C                   EVAL      MSG = 'D074 MOVEL(P) P50 DS2 7ch [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D074 MOVEL(P) P50 DS2 7ch E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D074 MOVEL(P) P50 DS2 7ch E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D074 MOVEL(P) P50 DS2 7ch ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 555
     C                   EVAL      S1Z = -123
     C                   MOVEL(P)  S1C           P50
     C                   EVAL      MSG = 'D075 MOVEL(P) P50 sub -123 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D075 MOVEL(P) P50 sub -123 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D075 MOVEL(P) P50 sub -123 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D075 MOVEL(P) P50 sub -123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 555
     C                   EVAL      S1Z = -120
     C                   MOVEL(P)  S1C           P50
     C                   EVAL      MSG = 'D076 MOVEL(P) P50 sub -120 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D076 MOVEL(P) P50 sub -120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D076 MOVEL(P) P50 sub -120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D076 MOVEL(P) P50 sub -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   MOVEL(P)  KXY           P50
     C                   EVAL      MSG = 'D077 MOVEL(P) P50 const XY [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D077 MOVEL(P) P50 const XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D077 MOVEL(P) P50 const XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D077 MOVEL(P) P50 const XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   MOVEL(P)  K7J           P50
     C                   EVAL      MSG = 'D078 MOVEL(P) P50 const _7J [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D078 MOVEL(P) P50 const _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D078 MOVEL(P) P50 const _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D078 MOVEL(P) P50 const _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      X = 2
     C                   EVAL      AC(2) = ' 7J'
     C                   MOVEL(P)  AC(X)         P50
     C                   EVAL      MSG = 'D079 MOVEL(P) P50 elem [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D079 MOVEL(P) P50 elem E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D079 MOVEL(P) P50 elem E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D079 MOVEL(P) P50 elem ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      IND = *ON
     C                   MOVEL(P)  IND           P50
     C                   EVAL      MSG = 'D080 MOVEL(P) P50 ind [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D080 MOVEL(P) P50 ind E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D080 MOVEL(P) P50 ind E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D080 MOVEL(P) P50 ind ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      S1C = '12L'
     C                   MOVEL(P)  DS1           I5
     C                   EVAL      MSG = 'D081 MOVEL(P) I5 DS1 12L [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D081 MOVEL(P) I5 DS1 12L E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D081 MOVEL(P) I5 DS1 12L E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D081 MOVEL(P) I5 DS1 12L ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      S1C = '120'
     C                   MOVEL(P)  DS1           I5
     C                   EVAL      MSG = 'D082 MOVEL(P) I5 DS1 120 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D082 MOVEL(P) I5 DS1 120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D082 MOVEL(P) I5 DS1 120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D082 MOVEL(P) I5 DS1 120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      S1C = 'XYZ'
     C                   MOVEL(P)  DS1           I5
     C                   EVAL      MSG = 'D083 MOVEL(P) I5 DS1 XYZ [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D083 MOVEL(P) I5 DS1 XYZ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D083 MOVEL(P) I5 DS1 XYZ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D083 MOVEL(P) I5 DS1 XYZ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      S2C = '12L'
     C                   EVAL      S2N = '4N6P'
     C                   MOVEL(P)  DS2           I5
     C                   EVAL      MSG = 'D084 MOVEL(P) I5 DS2 7ch [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D084 MOVEL(P) I5 DS2 7ch E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D084 MOVEL(P) I5 DS2 7ch E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D084 MOVEL(P) I5 DS2 7ch ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 555
     C                   EVAL      S1Z = -123
     C                   MOVEL(P)  S1C           I5
     C                   EVAL      MSG = 'D085 MOVEL(P) I5 sub -123 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D085 MOVEL(P) I5 sub -123 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D085 MOVEL(P) I5 sub -123 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D085 MOVEL(P) I5 sub -123 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 555
     C                   EVAL      S1Z = -120
     C                   MOVEL(P)  S1C           I5
     C                   EVAL      MSG = 'D086 MOVEL(P) I5 sub -120 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D086 MOVEL(P) I5 sub -120 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D086 MOVEL(P) I5 sub -120 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D086 MOVEL(P) I5 sub -120 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   MOVEL(P)  KXY           I5
     C                   EVAL      MSG = 'D087 MOVEL(P) I5 const XY [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D087 MOVEL(P) I5 const XY E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D087 MOVEL(P) I5 const XY E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D087 MOVEL(P) I5 const XY ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   MOVEL(P)  K7J           I5
     C                   EVAL      MSG = 'D088 MOVEL(P) I5 const _7J [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D088 MOVEL(P) I5 const _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D088 MOVEL(P) I5 const _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D088 MOVEL(P) I5 const _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      X = 2
     C                   EVAL      AC(2) = ' 7J'
     C                   MOVEL(P)  AC(X)         I5
     C                   EVAL      MSG = 'D089 MOVEL(P) I5 elem [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D089 MOVEL(P) I5 elem E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D089 MOVEL(P) I5 elem E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D089 MOVEL(P) I5 elem ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      IND = *ON
     C                   MOVEL(P)  IND           I5
     C                   EVAL      MSG = 'D090 MOVEL(P) I5 ind [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D090 MOVEL(P) I5 ind E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D090 MOVEL(P) I5 ind E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D090 MOVEL(P) I5 ind ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3Z = -555
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            T3Z
     C                   EVAL      MSG = 'D091 MOVE T3Z _7J [' +
     C                             %CHAR(T3Z) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D091 MOVE T3Z _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D091 MOVE T3Z _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D091 MOVE T3Z _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3P = -12345.67
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            T3P
     C                   EVAL      MSG = 'D092 MOVE T3P _7J [' +
     C                             %CHAR(T3P) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D092 MOVE T3P _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D092 MOVE T3P _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D092 MOVE T3P _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3I = -555
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            T3I
     C                   EVAL      MSG = 'D093 MOVE T3I _7J [' +
     C                             %CHAR(T3I) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D093 MOVE T3I _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D093 MOVE T3I _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D093 MOVE T3I _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3B = -555
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            T3B
     C                   EVAL      MSG = 'D094 MOVE T3B _7J [' +
     C                             %CHAR(T3B) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D094 MOVE T3B _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D094 MOVE T3B _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D094 MOVE T3B _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3U = 555
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            T3U
     C                   EVAL      MSG = 'D095 MOVE T3U _7J [' +
     C                             %CHAR(T3U) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D095 MOVE T3U _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D095 MOVE T3U _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D095 MOVE T3U _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DS4.QZ = -555
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            DS4.QZ
     C                   EVAL      MSG = 'D096 MOVE DS4.QZ _7J [' +
     C                             %CHAR(DS4.QZ) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D096 MOVE DS4.QZ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D096 MOVE DS4.QZ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D096 MOVE DS4.QZ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      E5(2) = -123
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            E5(X)
     C                   EVAL      MSG = 'D097 MOVE E5(X) _7J [' +
     C                             %CHAR(E5(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D097 MOVE E5(X) _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D097 MOVE E5(X) _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D097 MOVE E5(X) _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AZ(2) = -12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            AZ(X)
     C                   EVAL      MSG = 'D098 MOVE AZ(X) _7J [' +
     C                             %CHAR(AZ(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D098 MOVE AZ(X) _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D098 MOVE AZ(X) _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D098 MOVE AZ(X) _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AP(2) = -12345.67
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            AP(X)
     C                   EVAL      MSG = 'D099 MOVE AP(X) _7J [' +
     C                             %CHAR(AP(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D099 MOVE AP(X) _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D099 MOVE AP(X) _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D099 MOVE AP(X) _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AI(2) = -12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            AI(X)
     C                   EVAL      MSG = 'D100 MOVE AI(X) _7J [' +
     C                             %CHAR(AI(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D100 MOVE AI(X) _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D100 MOVE AI(X) _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D100 MOVE AI(X) _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AZ(3) = 12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            AZ
     C                   EVAL      MSG = 'D101 MOVE AZ _7J [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D101 MOVE AZ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D101 MOVE AZ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D101 MOVE AZ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AP(3) = 12345.67
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            AP
     C                   EVAL      MSG = 'D102 MOVE AP _7J [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D102 MOVE AP _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D102 MOVE AP _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D102 MOVE AP _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AI(3) = 12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVE      C3            AI
     C                   EVAL      MSG = 'D103 MOVE AI _7J [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D103 MOVE AI _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D103 MOVE AI _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D103 MOVE AI _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3Z = -555
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           T3Z
     C                   EVAL      MSG = 'D104 MOVE T3Z AB [' +
     C                             %CHAR(T3Z) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D104 MOVE T3Z AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D104 MOVE T3Z AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D104 MOVE T3Z AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3P = -12345.67
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           T3P
     C                   EVAL      MSG = 'D105 MOVE T3P AB [' +
     C                             %CHAR(T3P) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D105 MOVE T3P AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D105 MOVE T3P AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D105 MOVE T3P AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3I = -555
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           T3I
     C                   EVAL      MSG = 'D106 MOVE T3I AB [' +
     C                             %CHAR(T3I) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D106 MOVE T3I AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D106 MOVE T3I AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D106 MOVE T3I AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3B = -555
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           T3B
     C                   EVAL      MSG = 'D107 MOVE T3B AB [' +
     C                             %CHAR(T3B) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D107 MOVE T3B AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D107 MOVE T3B AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D107 MOVE T3B AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3U = 555
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           T3U
     C                   EVAL      MSG = 'D108 MOVE T3U AB [' +
     C                             %CHAR(T3U) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D108 MOVE T3U AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D108 MOVE T3U AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D108 MOVE T3U AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DS4.QZ = -555
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           DS4.QZ
     C                   EVAL      MSG = 'D109 MOVE DS4.QZ AB [' +
     C                             %CHAR(DS4.QZ) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D109 MOVE DS4.QZ AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D109 MOVE DS4.QZ AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D109 MOVE DS4.QZ AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      E5(2) = -123
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           E5(X)
     C                   EVAL      MSG = 'D110 MOVE E5(X) AB [' +
     C                             %CHAR(E5(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D110 MOVE E5(X) AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D110 MOVE E5(X) AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D110 MOVE E5(X) AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AZ(2) = -12345
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           AZ(X)
     C                   EVAL      MSG = 'D111 MOVE AZ(X) AB [' +
     C                             %CHAR(AZ(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D111 MOVE AZ(X) AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D111 MOVE AZ(X) AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D111 MOVE AZ(X) AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AP(2) = -12345.67
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           AP(X)
     C                   EVAL      MSG = 'D112 MOVE AP(X) AB [' +
     C                             %CHAR(AP(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D112 MOVE AP(X) AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D112 MOVE AP(X) AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D112 MOVE AP(X) AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AI(2) = -12345
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           AI(X)
     C                   EVAL      MSG = 'D113 MOVE AI(X) AB [' +
     C                             %CHAR(AI(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D113 MOVE AI(X) AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D113 MOVE AI(X) AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D113 MOVE AI(X) AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AZ(3) = 12345
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           AZ
     C                   EVAL      MSG = 'D114 MOVE AZ AB [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D114 MOVE AZ AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D114 MOVE AZ AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D114 MOVE AZ AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AP(3) = 12345.67
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           AP
     C                   EVAL      MSG = 'D115 MOVE AP AB [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D115 MOVE AP AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D115 MOVE AP AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D115 MOVE AP AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AI(3) = 12345
     C                   EVAL      V10 = 'AB'
     C                   MOVE      V10           AI
     C                   EVAL      MSG = 'D116 MOVE AI AB [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D116 MOVE AI AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D116 MOVE AI AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D116 MOVE AI AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3Z = -555
     C                   EVAL      V10 = ''
     C                   MOVE      V10           T3Z
     C                   EVAL      MSG = 'D117 MOVE T3Z empty [' +
     C                             %CHAR(T3Z) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D117 MOVE T3Z empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D117 MOVE T3Z empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D117 MOVE T3Z empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3P = -12345.67
     C                   EVAL      V10 = ''
     C                   MOVE      V10           T3P
     C                   EVAL      MSG = 'D118 MOVE T3P empty [' +
     C                             %CHAR(T3P) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D118 MOVE T3P empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D118 MOVE T3P empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D118 MOVE T3P empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3I = -555
     C                   EVAL      V10 = ''
     C                   MOVE      V10           T3I
     C                   EVAL      MSG = 'D119 MOVE T3I empty [' +
     C                             %CHAR(T3I) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D119 MOVE T3I empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D119 MOVE T3I empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D119 MOVE T3I empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3B = -555
     C                   EVAL      V10 = ''
     C                   MOVE      V10           T3B
     C                   EVAL      MSG = 'D120 MOVE T3B empty [' +
     C                             %CHAR(T3B) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D120 MOVE T3B empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D120 MOVE T3B empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D120 MOVE T3B empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3U = 555
     C                   EVAL      V10 = ''
     C                   MOVE      V10           T3U
     C                   EVAL      MSG = 'D121 MOVE T3U empty [' +
     C                             %CHAR(T3U) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D121 MOVE T3U empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D121 MOVE T3U empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D121 MOVE T3U empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DS4.QZ = -555
     C                   EVAL      V10 = ''
     C                   MOVE      V10           DS4.QZ
     C                   EVAL      MSG = 'D122 MOVE DS4.QZ empty [' +
     C                             %CHAR(DS4.QZ) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D122 MOVE DS4.QZ empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D122 MOVE DS4.QZ empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D122 MOVE DS4.QZ empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      E5(2) = -123
     C                   EVAL      V10 = ''
     C                   MOVE      V10           E5(X)
     C                   EVAL      MSG = 'D123 MOVE E5(X) empty [' +
     C                             %CHAR(E5(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D123 MOVE E5(X) empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D123 MOVE E5(X) empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D123 MOVE E5(X) empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AZ(2) = -12345
     C                   EVAL      V10 = ''
     C                   MOVE      V10           AZ(X)
     C                   EVAL      MSG = 'D124 MOVE AZ(X) empty [' +
     C                             %CHAR(AZ(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D124 MOVE AZ(X) empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D124 MOVE AZ(X) empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D124 MOVE AZ(X) empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AP(2) = -12345.67
     C                   EVAL      V10 = ''
     C                   MOVE      V10           AP(X)
     C                   EVAL      MSG = 'D125 MOVE AP(X) empty [' +
     C                             %CHAR(AP(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D125 MOVE AP(X) empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D125 MOVE AP(X) empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D125 MOVE AP(X) empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AI(2) = -12345
     C                   EVAL      V10 = ''
     C                   MOVE      V10           AI(X)
     C                   EVAL      MSG = 'D126 MOVE AI(X) empty [' +
     C                             %CHAR(AI(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D126 MOVE AI(X) empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D126 MOVE AI(X) empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D126 MOVE AI(X) empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AZ(3) = 12345
     C                   EVAL      V10 = ''
     C                   MOVE      V10           AZ
     C                   EVAL      MSG = 'D127 MOVE AZ empty [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D127 MOVE AZ empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D127 MOVE AZ empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D127 MOVE AZ empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AP(3) = 12345.67
     C                   EVAL      V10 = ''
     C                   MOVE      V10           AP
     C                   EVAL      MSG = 'D128 MOVE AP empty [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D128 MOVE AP empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D128 MOVE AP empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D128 MOVE AP empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AI(3) = 12345
     C                   EVAL      V10 = ''
     C                   MOVE      V10           AI
     C                   EVAL      MSG = 'D129 MOVE AI empty [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D129 MOVE AI empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D129 MOVE AI empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D129 MOVE AI empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3Z = -555
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            T3Z
     C                   EVAL      MSG = 'D130 MOVE T3Z blank3 [' +
     C                             %CHAR(T3Z) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D130 MOVE T3Z blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D130 MOVE T3Z blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D130 MOVE T3Z blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3P = -12345.67
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            T3P
     C                   EVAL      MSG = 'D131 MOVE T3P blank3 [' +
     C                             %CHAR(T3P) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D131 MOVE T3P blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D131 MOVE T3P blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D131 MOVE T3P blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3I = -555
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            T3I
     C                   EVAL      MSG = 'D132 MOVE T3I blank3 [' +
     C                             %CHAR(T3I) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D132 MOVE T3I blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D132 MOVE T3I blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D132 MOVE T3I blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3B = -555
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            T3B
     C                   EVAL      MSG = 'D133 MOVE T3B blank3 [' +
     C                             %CHAR(T3B) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D133 MOVE T3B blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D133 MOVE T3B blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D133 MOVE T3B blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3U = 555
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            T3U
     C                   EVAL      MSG = 'D134 MOVE T3U blank3 [' +
     C                             %CHAR(T3U) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D134 MOVE T3U blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D134 MOVE T3U blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D134 MOVE T3U blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DS4.QZ = -555
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            DS4.QZ
     C                   EVAL      MSG = 'D135 MOVE DS4.QZ blank3 [' +
     C                             %CHAR(DS4.QZ) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D135 MOVE DS4.QZ blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D135 MOVE DS4.QZ blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D135 MOVE DS4.QZ blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      E5(2) = -123
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            E5(X)
     C                   EVAL      MSG = 'D136 MOVE E5(X) blank3 [' +
     C                             %CHAR(E5(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D136 MOVE E5(X) blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D136 MOVE E5(X) blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D136 MOVE E5(X) blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AZ(2) = -12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            AZ(X)
     C                   EVAL      MSG = 'D137 MOVE AZ(X) blank3 [' +
     C                             %CHAR(AZ(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D137 MOVE AZ(X) blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D137 MOVE AZ(X) blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D137 MOVE AZ(X) blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AP(2) = -12345.67
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            AP(X)
     C                   EVAL      MSG = 'D138 MOVE AP(X) blank3 [' +
     C                             %CHAR(AP(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D138 MOVE AP(X) blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D138 MOVE AP(X) blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D138 MOVE AP(X) blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AI(2) = -12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            AI(X)
     C                   EVAL      MSG = 'D139 MOVE AI(X) blank3 [' +
     C                             %CHAR(AI(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D139 MOVE AI(X) blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D139 MOVE AI(X) blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D139 MOVE AI(X) blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AZ(3) = 12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            AZ
     C                   EVAL      MSG = 'D140 MOVE AZ blank3 [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D140 MOVE AZ blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D140 MOVE AZ blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D140 MOVE AZ blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AP(3) = 12345.67
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            AP
     C                   EVAL      MSG = 'D141 MOVE AP blank3 [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D141 MOVE AP blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D141 MOVE AP blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D141 MOVE AP blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AI(3) = 12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVE      C3            AI
     C                   EVAL      MSG = 'D142 MOVE AI blank3 [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D142 MOVE AI blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D142 MOVE AI blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D142 MOVE AI blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AC(1) = ' 7J'
     C                   EVAL      AC(2) = *BLANKS
     C                   EVAL      AC(3) = 'AB'
     C                   MOVE      AC            AZ
     C                   EVAL      MSG = 'D143 MOVE AZ AC [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(2)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D143 MOVE AZ AC E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D143 MOVE AZ AC E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D143 MOVE AZ AC ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AS(1) = '12L'
     C                   EVAL      AS(2) = 'XYZ'
     C                   MOVE      AS            AZ
     C                   EVAL      MSG = 'D144 MOVE AZ AS [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(2)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D144 MOVE AZ AS E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D144 MOVE AZ AS E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D144 MOVE AZ AS ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AC(1) = ' 7J'
     C                   EVAL      AC(2) = *BLANKS
     C                   EVAL      AC(3) = 'AB'
     C                   MOVE      AC            AP
     C                   EVAL      MSG = 'D145 MOVE AP AC [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(2)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D145 MOVE AP AC E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D145 MOVE AP AC E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D145 MOVE AP AC ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AS(1) = '12L'
     C                   EVAL      AS(2) = 'XYZ'
     C                   MOVE      AS            AP
     C                   EVAL      MSG = 'D146 MOVE AP AS [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(2)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D146 MOVE AP AS E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D146 MOVE AP AS E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D146 MOVE AP AS ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AC(1) = ' 7J'
     C                   EVAL      AC(2) = *BLANKS
     C                   EVAL      AC(3) = 'AB'
     C                   MOVE      AC            AI
     C                   EVAL      MSG = 'D147 MOVE AI AC [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(2)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D147 MOVE AI AC E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D147 MOVE AI AC E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D147 MOVE AI AC ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AS(1) = '12L'
     C                   EVAL      AS(2) = 'XYZ'
     C                   MOVE      AS            AI
     C                   EVAL      MSG = 'D148 MOVE AI AS [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(2)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D148 MOVE AI AS E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D148 MOVE AI AS E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D148 MOVE AI AS ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3Z = -555
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            T3Z
     C                   EVAL      MSG = 'D149 MOVEL T3Z _7J [' +
     C                             %CHAR(T3Z) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D149 MOVEL T3Z _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D149 MOVEL T3Z _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D149 MOVEL T3Z _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3P = -12345.67
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            T3P
     C                   EVAL      MSG = 'D150 MOVEL T3P _7J [' +
     C                             %CHAR(T3P) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D150 MOVEL T3P _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D150 MOVEL T3P _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D150 MOVEL T3P _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3I = -555
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            T3I
     C                   EVAL      MSG = 'D151 MOVEL T3I _7J [' +
     C                             %CHAR(T3I) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D151 MOVEL T3I _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D151 MOVEL T3I _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D151 MOVEL T3I _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3B = -555
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            T3B
     C                   EVAL      MSG = 'D152 MOVEL T3B _7J [' +
     C                             %CHAR(T3B) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D152 MOVEL T3B _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D152 MOVEL T3B _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D152 MOVEL T3B _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3U = 555
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            T3U
     C                   EVAL      MSG = 'D153 MOVEL T3U _7J [' +
     C                             %CHAR(T3U) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D153 MOVEL T3U _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D153 MOVEL T3U _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D153 MOVEL T3U _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DS4.QZ = -555
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            DS4.QZ
     C                   EVAL      MSG = 'D154 MOVEL DS4.QZ _7J [' +
     C                             %CHAR(DS4.QZ) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D154 MOVEL DS4.QZ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D154 MOVEL DS4.QZ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D154 MOVEL DS4.QZ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      E5(2) = -123
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            E5(X)
     C                   EVAL      MSG = 'D155 MOVEL E5(X) _7J [' +
     C                             %CHAR(E5(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D155 MOVEL E5(X) _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D155 MOVEL E5(X) _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D155 MOVEL E5(X) _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AZ(2) = -12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            AZ(X)
     C                   EVAL      MSG = 'D156 MOVEL AZ(X) _7J [' +
     C                             %CHAR(AZ(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D156 MOVEL AZ(X) _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D156 MOVEL AZ(X) _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D156 MOVEL AZ(X) _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AP(2) = -12345.67
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            AP(X)
     C                   EVAL      MSG = 'D157 MOVEL AP(X) _7J [' +
     C                             %CHAR(AP(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D157 MOVEL AP(X) _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D157 MOVEL AP(X) _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D157 MOVEL AP(X) _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AI(2) = -12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            AI(X)
     C                   EVAL      MSG = 'D158 MOVEL AI(X) _7J [' +
     C                             %CHAR(AI(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D158 MOVEL AI(X) _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D158 MOVEL AI(X) _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D158 MOVEL AI(X) _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AZ(3) = 12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            AZ
     C                   EVAL      MSG = 'D159 MOVEL AZ _7J [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D159 MOVEL AZ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D159 MOVEL AZ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D159 MOVEL AZ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AP(3) = 12345.67
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            AP
     C                   EVAL      MSG = 'D160 MOVEL AP _7J [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D160 MOVEL AP _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D160 MOVEL AP _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D160 MOVEL AP _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AI(3) = 12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL     C3            AI
     C                   EVAL      MSG = 'D161 MOVEL AI _7J [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D161 MOVEL AI _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D161 MOVEL AI _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D161 MOVEL AI _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3Z = -555
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           T3Z
     C                   EVAL      MSG = 'D162 MOVEL T3Z AB [' +
     C                             %CHAR(T3Z) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D162 MOVEL T3Z AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D162 MOVEL T3Z AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D162 MOVEL T3Z AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3P = -12345.67
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           T3P
     C                   EVAL      MSG = 'D163 MOVEL T3P AB [' +
     C                             %CHAR(T3P) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D163 MOVEL T3P AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D163 MOVEL T3P AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D163 MOVEL T3P AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3I = -555
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           T3I
     C                   EVAL      MSG = 'D164 MOVEL T3I AB [' +
     C                             %CHAR(T3I) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D164 MOVEL T3I AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D164 MOVEL T3I AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D164 MOVEL T3I AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3B = -555
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           T3B
     C                   EVAL      MSG = 'D165 MOVEL T3B AB [' +
     C                             %CHAR(T3B) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D165 MOVEL T3B AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D165 MOVEL T3B AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D165 MOVEL T3B AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3U = 555
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           T3U
     C                   EVAL      MSG = 'D166 MOVEL T3U AB [' +
     C                             %CHAR(T3U) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D166 MOVEL T3U AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D166 MOVEL T3U AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D166 MOVEL T3U AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DS4.QZ = -555
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           DS4.QZ
     C                   EVAL      MSG = 'D167 MOVEL DS4.QZ AB [' +
     C                             %CHAR(DS4.QZ) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D167 MOVEL DS4.QZ AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D167 MOVEL DS4.QZ AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D167 MOVEL DS4.QZ AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      E5(2) = -123
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           E5(X)
     C                   EVAL      MSG = 'D168 MOVEL E5(X) AB [' +
     C                             %CHAR(E5(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D168 MOVEL E5(X) AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D168 MOVEL E5(X) AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D168 MOVEL E5(X) AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AZ(2) = -12345
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           AZ(X)
     C                   EVAL      MSG = 'D169 MOVEL AZ(X) AB [' +
     C                             %CHAR(AZ(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D169 MOVEL AZ(X) AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D169 MOVEL AZ(X) AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D169 MOVEL AZ(X) AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AP(2) = -12345.67
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           AP(X)
     C                   EVAL      MSG = 'D170 MOVEL AP(X) AB [' +
     C                             %CHAR(AP(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D170 MOVEL AP(X) AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D170 MOVEL AP(X) AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D170 MOVEL AP(X) AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AI(2) = -12345
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           AI(X)
     C                   EVAL      MSG = 'D171 MOVEL AI(X) AB [' +
     C                             %CHAR(AI(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D171 MOVEL AI(X) AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D171 MOVEL AI(X) AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D171 MOVEL AI(X) AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AZ(3) = 12345
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           AZ
     C                   EVAL      MSG = 'D172 MOVEL AZ AB [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D172 MOVEL AZ AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D172 MOVEL AZ AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D172 MOVEL AZ AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AP(3) = 12345.67
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           AP
     C                   EVAL      MSG = 'D173 MOVEL AP AB [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D173 MOVEL AP AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D173 MOVEL AP AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D173 MOVEL AP AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AI(3) = 12345
     C                   EVAL      V10 = 'AB'
     C                   MOVEL     V10           AI
     C                   EVAL      MSG = 'D174 MOVEL AI AB [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D174 MOVEL AI AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D174 MOVEL AI AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D174 MOVEL AI AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3Z = -555
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           T3Z
     C                   EVAL      MSG = 'D175 MOVEL T3Z empty [' +
     C                             %CHAR(T3Z) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D175 MOVEL T3Z empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D175 MOVEL T3Z empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D175 MOVEL T3Z empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3P = -12345.67
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           T3P
     C                   EVAL      MSG = 'D176 MOVEL T3P empty [' +
     C                             %CHAR(T3P) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D176 MOVEL T3P empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D176 MOVEL T3P empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D176 MOVEL T3P empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3I = -555
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           T3I
     C                   EVAL      MSG = 'D177 MOVEL T3I empty [' +
     C                             %CHAR(T3I) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D177 MOVEL T3I empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D177 MOVEL T3I empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D177 MOVEL T3I empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3B = -555
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           T3B
     C                   EVAL      MSG = 'D178 MOVEL T3B empty [' +
     C                             %CHAR(T3B) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D178 MOVEL T3B empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D178 MOVEL T3B empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D178 MOVEL T3B empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3U = 555
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           T3U
     C                   EVAL      MSG = 'D179 MOVEL T3U empty [' +
     C                             %CHAR(T3U) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D179 MOVEL T3U empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D179 MOVEL T3U empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D179 MOVEL T3U empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DS4.QZ = -555
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           DS4.QZ
     C                   EVAL      MSG = 'D180 MOVEL DS4.QZ empty [' +
     C                             %CHAR(DS4.QZ) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D180 MOVEL DS4.QZ empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D180 MOVEL DS4.QZ empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D180 MOVEL DS4.QZ empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      E5(2) = -123
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           E5(X)
     C                   EVAL      MSG = 'D181 MOVEL E5(X) empty [' +
     C                             %CHAR(E5(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D181 MOVEL E5(X) empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D181 MOVEL E5(X) empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D181 MOVEL E5(X) empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AZ(2) = -12345
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           AZ(X)
     C                   EVAL      MSG = 'D182 MOVEL AZ(X) empty [' +
     C                             %CHAR(AZ(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D182 MOVEL AZ(X) empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D182 MOVEL AZ(X) empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D182 MOVEL AZ(X) empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AP(2) = -12345.67
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           AP(X)
     C                   EVAL      MSG = 'D183 MOVEL AP(X) empty [' +
     C                             %CHAR(AP(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D183 MOVEL AP(X) empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D183 MOVEL AP(X) empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D183 MOVEL AP(X) empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AI(2) = -12345
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           AI(X)
     C                   EVAL      MSG = 'D184 MOVEL AI(X) empty [' +
     C                             %CHAR(AI(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D184 MOVEL AI(X) empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D184 MOVEL AI(X) empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D184 MOVEL AI(X) empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AZ(3) = 12345
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           AZ
     C                   EVAL      MSG = 'D185 MOVEL AZ empty [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D185 MOVEL AZ empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D185 MOVEL AZ empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D185 MOVEL AZ empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AP(3) = 12345.67
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           AP
     C                   EVAL      MSG = 'D186 MOVEL AP empty [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D186 MOVEL AP empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D186 MOVEL AP empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D186 MOVEL AP empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AI(3) = 12345
     C                   EVAL      V10 = ''
     C                   MOVEL     V10           AI
     C                   EVAL      MSG = 'D187 MOVEL AI empty [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D187 MOVEL AI empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D187 MOVEL AI empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D187 MOVEL AI empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3Z = -555
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            T3Z
     C                   EVAL      MSG = 'D188 MOVEL T3Z blank3 [' +
     C                             %CHAR(T3Z) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D188 MOVEL T3Z blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D188 MOVEL T3Z blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D188 MOVEL T3Z blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3P = -12345.67
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            T3P
     C                   EVAL      MSG = 'D189 MOVEL T3P blank3 [' +
     C                             %CHAR(T3P) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D189 MOVEL T3P blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D189 MOVEL T3P blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D189 MOVEL T3P blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3I = -555
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            T3I
     C                   EVAL      MSG = 'D190 MOVEL T3I blank3 [' +
     C                             %CHAR(T3I) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D190 MOVEL T3I blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D190 MOVEL T3I blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D190 MOVEL T3I blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3B = -555
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            T3B
     C                   EVAL      MSG = 'D191 MOVEL T3B blank3 [' +
     C                             %CHAR(T3B) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D191 MOVEL T3B blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D191 MOVEL T3B blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D191 MOVEL T3B blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3U = 555
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            T3U
     C                   EVAL      MSG = 'D192 MOVEL T3U blank3 [' +
     C                             %CHAR(T3U) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D192 MOVEL T3U blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D192 MOVEL T3U blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D192 MOVEL T3U blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DS4.QZ = -555
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            DS4.QZ
     C                   EVAL      MSG = 'D193 MOVEL DS4.QZ blank3 [' +
     C                             %CHAR(DS4.QZ) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D193 MOVEL DS4.QZ blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D193 MOVEL DS4.QZ blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D193 MOVEL DS4.QZ blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      E5(2) = -123
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            E5(X)
     C                   EVAL      MSG = 'D194 MOVEL E5(X) blank3 [' +
     C                             %CHAR(E5(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D194 MOVEL E5(X) blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D194 MOVEL E5(X) blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D194 MOVEL E5(X) blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AZ(2) = -12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            AZ(X)
     C                   EVAL      MSG = 'D195 MOVEL AZ(X) blank3 [' +
     C                             %CHAR(AZ(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D195 MOVEL AZ(X) blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D195 MOVEL AZ(X) blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D195 MOVEL AZ(X) blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AP(2) = -12345.67
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            AP(X)
     C                   EVAL      MSG = 'D196 MOVEL AP(X) blank3 [' +
     C                             %CHAR(AP(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D196 MOVEL AP(X) blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D196 MOVEL AP(X) blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D196 MOVEL AP(X) blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AI(2) = -12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            AI(X)
     C                   EVAL      MSG = 'D197 MOVEL AI(X) blank3 [' +
     C                             %CHAR(AI(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D197 MOVEL AI(X) blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D197 MOVEL AI(X) blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D197 MOVEL AI(X) blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AZ(3) = 12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            AZ
     C                   EVAL      MSG = 'D198 MOVEL AZ blank3 [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D198 MOVEL AZ blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D198 MOVEL AZ blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D198 MOVEL AZ blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AP(3) = 12345.67
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            AP
     C                   EVAL      MSG = 'D199 MOVEL AP blank3 [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D199 MOVEL AP blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D199 MOVEL AP blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D199 MOVEL AP blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AI(3) = 12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL     C3            AI
     C                   EVAL      MSG = 'D200 MOVEL AI blank3 [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D200 MOVEL AI blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D200 MOVEL AI blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D200 MOVEL AI blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AC(1) = ' 7J'
     C                   EVAL      AC(2) = *BLANKS
     C                   EVAL      AC(3) = 'AB'
     C                   MOVEL     AC            AZ
     C                   EVAL      MSG = 'D201 MOVEL AZ AC [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(2)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D201 MOVEL AZ AC E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D201 MOVEL AZ AC E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D201 MOVEL AZ AC ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AS(1) = '12L'
     C                   EVAL      AS(2) = 'XYZ'
     C                   MOVEL     AS            AZ
     C                   EVAL      MSG = 'D202 MOVEL AZ AS [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(2)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D202 MOVEL AZ AS E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D202 MOVEL AZ AS E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D202 MOVEL AZ AS ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AC(1) = ' 7J'
     C                   EVAL      AC(2) = *BLANKS
     C                   EVAL      AC(3) = 'AB'
     C                   MOVEL     AC            AP
     C                   EVAL      MSG = 'D203 MOVEL AP AC [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(2)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D203 MOVEL AP AC E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D203 MOVEL AP AC E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D203 MOVEL AP AC ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AS(1) = '12L'
     C                   EVAL      AS(2) = 'XYZ'
     C                   MOVEL     AS            AP
     C                   EVAL      MSG = 'D204 MOVEL AP AS [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(2)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D204 MOVEL AP AS E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D204 MOVEL AP AS E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D204 MOVEL AP AS ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AC(1) = ' 7J'
     C                   EVAL      AC(2) = *BLANKS
     C                   EVAL      AC(3) = 'AB'
     C                   MOVEL     AC            AI
     C                   EVAL      MSG = 'D205 MOVEL AI AC [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(2)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D205 MOVEL AI AC E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D205 MOVEL AI AC E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D205 MOVEL AI AC ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AS(1) = '12L'
     C                   EVAL      AS(2) = 'XYZ'
     C                   MOVEL     AS            AI
     C                   EVAL      MSG = 'D206 MOVEL AI AS [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(2)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D206 MOVEL AI AS E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D206 MOVEL AI AS E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D206 MOVEL AI AS ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3Z = -555
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL(P)  C3            T3Z
     C                   EVAL      MSG = 'D207 MOVEL(P) T3Z _7J [' +
     C                             %CHAR(T3Z) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D207 MOVEL(P) T3Z _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D207 MOVEL(P) T3Z _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D207 MOVEL(P) T3Z _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3P = -12345.67
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL(P)  C3            T3P
     C                   EVAL      MSG = 'D208 MOVEL(P) T3P _7J [' +
     C                             %CHAR(T3P) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D208 MOVEL(P) T3P _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D208 MOVEL(P) T3P _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D208 MOVEL(P) T3P _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3I = -555
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL(P)  C3            T3I
     C                   EVAL      MSG = 'D209 MOVEL(P) T3I _7J [' +
     C                             %CHAR(T3I) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D209 MOVEL(P) T3I _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D209 MOVEL(P) T3I _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D209 MOVEL(P) T3I _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3B = -555
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL(P)  C3            T3B
     C                   EVAL      MSG = 'D210 MOVEL(P) T3B _7J [' +
     C                             %CHAR(T3B) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D210 MOVEL(P) T3B _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D210 MOVEL(P) T3B _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D210 MOVEL(P) T3B _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3U = 555
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL(P)  C3            T3U
     C                   EVAL      MSG = 'D211 MOVEL(P) T3U _7J [' +
     C                             %CHAR(T3U) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D211 MOVEL(P) T3U _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D211 MOVEL(P) T3U _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D211 MOVEL(P) T3U _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DS4.QZ = -555
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL(P)  C3            DS4.QZ
     C                   EVAL      MSG = 'D212 MOVEL(P) DS4.QZ _7J [' +
     C                             %CHAR(DS4.QZ) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D212 MOVEL(P) DS4.QZ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D212 MOVEL(P) DS4.QZ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D212 MOVEL(P) DS4.QZ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      E5(2) = -123
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL(P)  C3            E5(X)
     C                   EVAL      MSG = 'D213 MOVEL(P) E5(X) _7J [' +
     C                             %CHAR(E5(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D213 MOVEL(P) E5(X) _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D213 MOVEL(P) E5(X) _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D213 MOVEL(P) E5(X) _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AZ(2) = -12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL(P)  C3            AZ(X)
     C                   EVAL      MSG = 'D214 MOVEL(P) AZ(X) _7J [' +
     C                             %CHAR(AZ(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D214 MOVEL(P) AZ(X) _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D214 MOVEL(P) AZ(X) _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D214 MOVEL(P) AZ(X) _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AP(2) = -12345.67
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL(P)  C3            AP(X)
     C                   EVAL      MSG = 'D215 MOVEL(P) AP(X) _7J [' +
     C                             %CHAR(AP(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D215 MOVEL(P) AP(X) _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D215 MOVEL(P) AP(X) _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D215 MOVEL(P) AP(X) _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AI(2) = -12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL(P)  C3            AI(X)
     C                   EVAL      MSG = 'D216 MOVEL(P) AI(X) _7J [' +
     C                             %CHAR(AI(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D216 MOVEL(P) AI(X) _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D216 MOVEL(P) AI(X) _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D216 MOVEL(P) AI(X) _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AZ(3) = 12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL(P)  C3            AZ
     C                   EVAL      MSG = 'D217 MOVEL(P) AZ _7J [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D217 MOVEL(P) AZ _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D217 MOVEL(P) AZ _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D217 MOVEL(P) AZ _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AP(3) = 12345.67
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL(P)  C3            AP
     C                   EVAL      MSG = 'D218 MOVEL(P) AP _7J [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D218 MOVEL(P) AP _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D218 MOVEL(P) AP _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D218 MOVEL(P) AP _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AI(3) = 12345
     C                   EVAL      C3 = ' 7J'
     C                   MOVEL(P)  C3            AI
     C                   EVAL      MSG = 'D219 MOVEL(P) AI _7J [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D219 MOVEL(P) AI _7J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D219 MOVEL(P) AI _7J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D219 MOVEL(P) AI _7J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3Z = -555
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           T3Z
     C                   EVAL      MSG = 'D220 MOVEL(P) T3Z AB [' +
     C                             %CHAR(T3Z) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D220 MOVEL(P) T3Z AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D220 MOVEL(P) T3Z AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D220 MOVEL(P) T3Z AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3P = -12345.67
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           T3P
     C                   EVAL      MSG = 'D221 MOVEL(P) T3P AB [' +
     C                             %CHAR(T3P) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D221 MOVEL(P) T3P AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D221 MOVEL(P) T3P AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D221 MOVEL(P) T3P AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3I = -555
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           T3I
     C                   EVAL      MSG = 'D222 MOVEL(P) T3I AB [' +
     C                             %CHAR(T3I) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D222 MOVEL(P) T3I AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D222 MOVEL(P) T3I AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D222 MOVEL(P) T3I AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3B = -555
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           T3B
     C                   EVAL      MSG = 'D223 MOVEL(P) T3B AB [' +
     C                             %CHAR(T3B) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D223 MOVEL(P) T3B AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D223 MOVEL(P) T3B AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D223 MOVEL(P) T3B AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3U = 555
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           T3U
     C                   EVAL      MSG = 'D224 MOVEL(P) T3U AB [' +
     C                             %CHAR(T3U) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D224 MOVEL(P) T3U AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D224 MOVEL(P) T3U AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D224 MOVEL(P) T3U AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DS4.QZ = -555
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           DS4.QZ
     C                   EVAL      MSG = 'D225 MOVEL(P) DS4.QZ AB [' +
     C                             %CHAR(DS4.QZ) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D225 MOVEL(P) DS4.QZ AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D225 MOVEL(P) DS4.QZ AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D225 MOVEL(P) DS4.QZ AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      E5(2) = -123
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           E5(X)
     C                   EVAL      MSG = 'D226 MOVEL(P) E5(X) AB [' +
     C                             %CHAR(E5(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D226 MOVEL(P) E5(X) AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D226 MOVEL(P) E5(X) AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D226 MOVEL(P) E5(X) AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AZ(2) = -12345
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           AZ(X)
     C                   EVAL      MSG = 'D227 MOVEL(P) AZ(X) AB [' +
     C                             %CHAR(AZ(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D227 MOVEL(P) AZ(X) AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D227 MOVEL(P) AZ(X) AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D227 MOVEL(P) AZ(X) AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AP(2) = -12345.67
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           AP(X)
     C                   EVAL      MSG = 'D228 MOVEL(P) AP(X) AB [' +
     C                             %CHAR(AP(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D228 MOVEL(P) AP(X) AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D228 MOVEL(P) AP(X) AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D228 MOVEL(P) AP(X) AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AI(2) = -12345
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           AI(X)
     C                   EVAL      MSG = 'D229 MOVEL(P) AI(X) AB [' +
     C                             %CHAR(AI(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D229 MOVEL(P) AI(X) AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D229 MOVEL(P) AI(X) AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D229 MOVEL(P) AI(X) AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AZ(3) = 12345
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           AZ
     C                   EVAL      MSG = 'D230 MOVEL(P) AZ AB [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D230 MOVEL(P) AZ AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D230 MOVEL(P) AZ AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D230 MOVEL(P) AZ AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AP(3) = 12345.67
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           AP
     C                   EVAL      MSG = 'D231 MOVEL(P) AP AB [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D231 MOVEL(P) AP AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D231 MOVEL(P) AP AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D231 MOVEL(P) AP AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AI(3) = 12345
     C                   EVAL      V10 = 'AB'
     C                   MOVEL(P)  V10           AI
     C                   EVAL      MSG = 'D232 MOVEL(P) AI AB [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D232 MOVEL(P) AI AB E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D232 MOVEL(P) AI AB E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D232 MOVEL(P) AI AB ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3Z = -555
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           T3Z
     C                   EVAL      MSG = 'D233 MOVEL(P) T3Z empty [' +
     C                             %CHAR(T3Z) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D233 MOVEL(P) T3Z empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D233 MOVEL(P) T3Z empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D233 MOVEL(P) T3Z empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3P = -12345.67
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           T3P
     C                   EVAL      MSG = 'D234 MOVEL(P) T3P empty [' +
     C                             %CHAR(T3P) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D234 MOVEL(P) T3P empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D234 MOVEL(P) T3P empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D234 MOVEL(P) T3P empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3I = -555
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           T3I
     C                   EVAL      MSG = 'D235 MOVEL(P) T3I empty [' +
     C                             %CHAR(T3I) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D235 MOVEL(P) T3I empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D235 MOVEL(P) T3I empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D235 MOVEL(P) T3I empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3B = -555
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           T3B
     C                   EVAL      MSG = 'D236 MOVEL(P) T3B empty [' +
     C                             %CHAR(T3B) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D236 MOVEL(P) T3B empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D236 MOVEL(P) T3B empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D236 MOVEL(P) T3B empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3U = 555
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           T3U
     C                   EVAL      MSG = 'D237 MOVEL(P) T3U empty [' +
     C                             %CHAR(T3U) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D237 MOVEL(P) T3U empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D237 MOVEL(P) T3U empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D237 MOVEL(P) T3U empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DS4.QZ = -555
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           DS4.QZ
     C                   EVAL      MSG = 'D238 MOVEL(P) DS4.QZ empty [' +
     C                             %CHAR(DS4.QZ) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D238 MOVEL(P) DS4.QZ empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D238 MOVEL(P) DS4.QZ empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D238 MOVEL(P) DS4.QZ empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      E5(2) = -123
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           E5(X)
     C                   EVAL      MSG = 'D239 MOVEL(P) E5(X) empty [' +
     C                             %CHAR(E5(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D239 MOVEL(P) E5(X) empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D239 MOVEL(P) E5(X) empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D239 MOVEL(P) E5(X) empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AZ(2) = -12345
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           AZ(X)
     C                   EVAL      MSG = 'D240 MOVEL(P) AZ(X) empty [' +
     C                             %CHAR(AZ(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D240 MOVEL(P) AZ(X) empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D240 MOVEL(P) AZ(X) empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D240 MOVEL(P) AZ(X) empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AP(2) = -12345.67
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           AP(X)
     C                   EVAL      MSG = 'D241 MOVEL(P) AP(X) empty [' +
     C                             %CHAR(AP(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D241 MOVEL(P) AP(X) empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D241 MOVEL(P) AP(X) empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D241 MOVEL(P) AP(X) empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AI(2) = -12345
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           AI(X)
     C                   EVAL      MSG = 'D242 MOVEL(P) AI(X) empty [' +
     C                             %CHAR(AI(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D242 MOVEL(P) AI(X) empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D242 MOVEL(P) AI(X) empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D242 MOVEL(P) AI(X) empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AZ(3) = 12345
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           AZ
     C                   EVAL      MSG = 'D243 MOVEL(P) AZ empty [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D243 MOVEL(P) AZ empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D243 MOVEL(P) AZ empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D243 MOVEL(P) AZ empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AP(3) = 12345.67
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           AP
     C                   EVAL      MSG = 'D244 MOVEL(P) AP empty [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D244 MOVEL(P) AP empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D244 MOVEL(P) AP empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D244 MOVEL(P) AP empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AI(3) = 12345
     C                   EVAL      V10 = ''
     C                   MOVEL(P)  V10           AI
     C                   EVAL      MSG = 'D245 MOVEL(P) AI empty [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D245 MOVEL(P) AI empty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D245 MOVEL(P) AI empty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D245 MOVEL(P) AI empty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3Z = -555
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL(P)  C3            T3Z
     C                   EVAL      MSG = 'D246 MOVEL(P) T3Z blank3 [' +
     C                             %CHAR(T3Z) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D246 MOVEL(P) T3Z blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D246 MOVEL(P) T3Z blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D246 MOVEL(P) T3Z blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3P = -12345.67
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL(P)  C3            T3P
     C                   EVAL      MSG = 'D247 MOVEL(P) T3P blank3 [' +
     C                             %CHAR(T3P) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D247 MOVEL(P) T3P blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D247 MOVEL(P) T3P blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D247 MOVEL(P) T3P blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3I = -555
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL(P)  C3            T3I
     C                   EVAL      MSG = 'D248 MOVEL(P) T3I blank3 [' +
     C                             %CHAR(T3I) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D248 MOVEL(P) T3I blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D248 MOVEL(P) T3I blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D248 MOVEL(P) T3I blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3B = -555
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL(P)  C3            T3B
     C                   EVAL      MSG = 'D249 MOVEL(P) T3B blank3 [' +
     C                             %CHAR(T3B) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D249 MOVEL(P) T3B blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D249 MOVEL(P) T3B blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D249 MOVEL(P) T3B blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      T3U = 555
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL(P)  C3            T3U
     C                   EVAL      MSG = 'D250 MOVEL(P) T3U blank3 [' +
     C                             %CHAR(T3U) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D250 MOVEL(P) T3U blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D250 MOVEL(P) T3U blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D250 MOVEL(P) T3U blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DS4.QZ = -555
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL(P)  C3            DS4.QZ
     C                   EVAL      MSG = 'D251 MOVEL(P) DS4.QZ blank3 [' +
     C                             %CHAR(DS4.QZ) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D251 MOVEL(P) DS4.QZ blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D251 MOVEL(P) DS4.QZ blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D251 MOVEL(P) DS4.QZ blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      E5(2) = -123
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL(P)  C3            E5(X)
     C                   EVAL      MSG = 'D252 MOVEL(P) E5(X) blank3 [' +
     C                             %CHAR(E5(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D252 MOVEL(P) E5(X) blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D252 MOVEL(P) E5(X) blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D252 MOVEL(P) E5(X) blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AZ(2) = -12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL(P)  C3            AZ(X)
     C                   EVAL      MSG = 'D253 MOVEL(P) AZ(X) blank3 [' +
     C                             %CHAR(AZ(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D253 MOVEL(P) AZ(X) blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D253 MOVEL(P) AZ(X) blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D253 MOVEL(P) AZ(X) blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AP(2) = -12345.67
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL(P)  C3            AP(X)
     C                   EVAL      MSG = 'D254 MOVEL(P) AP(X) blank3 [' +
     C                             %CHAR(AP(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D254 MOVEL(P) AP(X) blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D254 MOVEL(P) AP(X) blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D254 MOVEL(P) AP(X) blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      X = 2
     C                   EVAL      AI(2) = -12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL(P)  C3            AI(X)
     C                   EVAL      MSG = 'D255 MOVEL(P) AI(X) blank3 [' +
     C                             %CHAR(AI(2)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D255 MOVEL(P) AI(X) blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D255 MOVEL(P) AI(X) blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D255 MOVEL(P) AI(X) blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AZ(3) = 12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL(P)  C3            AZ
     C                   EVAL      MSG = 'D256 MOVEL(P) AZ blank3 [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D256 MOVEL(P) AZ blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D256 MOVEL(P) AZ blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D256 MOVEL(P) AZ blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AP(3) = 12345.67
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL(P)  C3            AP
     C                   EVAL      MSG = 'D257 MOVEL(P) AP blank3 [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D257 MOVEL(P) AP blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D257 MOVEL(P) AP blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D257 MOVEL(P) AP blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AI(3) = 12345
     C                   EVAL      C3 = *BLANKS
     C                   MOVEL(P)  C3            AI
     C                   EVAL      MSG = 'D258 MOVEL(P) AI blank3 [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D258 MOVEL(P) AI blank3 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D258 MOVEL(P) AI blank3 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D258 MOVEL(P) AI blank3 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AC(1) = ' 7J'
     C                   EVAL      AC(2) = *BLANKS
     C                   EVAL      AC(3) = 'AB'
     C                   MOVEL(P)  AC            AZ
     C                   EVAL      MSG = 'D259 MOVEL(P) AZ AC [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(2)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D259 MOVEL(P) AZ AC E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D259 MOVEL(P) AZ AC E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D259 MOVEL(P) AZ AC ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AS(1) = '12L'
     C                   EVAL      AS(2) = 'XYZ'
     C                   MOVEL(P)  AS            AZ
     C                   EVAL      MSG = 'D260 MOVEL(P) AZ AS [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(2)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D260 MOVEL(P) AZ AS E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D260 MOVEL(P) AZ AS E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D260 MOVEL(P) AZ AS ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AC(1) = ' 7J'
     C                   EVAL      AC(2) = *BLANKS
     C                   EVAL      AC(3) = 'AB'
     C                   MOVEL(P)  AC            AP
     C                   EVAL      MSG = 'D261 MOVEL(P) AP AC [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(2)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D261 MOVEL(P) AP AC E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D261 MOVEL(P) AP AC E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D261 MOVEL(P) AP AC ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AS(1) = '12L'
     C                   EVAL      AS(2) = 'XYZ'
     C                   MOVEL(P)  AS            AP
     C                   EVAL      MSG = 'D262 MOVEL(P) AP AS [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(2)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D262 MOVEL(P) AP AS E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D262 MOVEL(P) AP AS E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D262 MOVEL(P) AP AS ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AC(1) = ' 7J'
     C                   EVAL      AC(2) = *BLANKS
     C                   EVAL      AC(3) = 'AB'
     C                   MOVEL(P)  AC            AI
     C                   EVAL      MSG = 'D263 MOVEL(P) AI AC [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(2)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D263 MOVEL(P) AI AC E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D263 MOVEL(P) AI AC E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D263 MOVEL(P) AI AC ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AS(1) = '12L'
     C                   EVAL      AS(2) = 'XYZ'
     C                   MOVEL(P)  AS            AI
     C                   EVAL      MSG = 'D264 MOVEL(P) AI AS [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(2)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'D264 MOVEL(P) AI AS E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'D264 MOVEL(P) AI AS E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'D264 MOVEL(P) AI AS ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
