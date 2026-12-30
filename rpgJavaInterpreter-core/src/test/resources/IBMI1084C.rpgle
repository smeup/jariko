      * jariko #1084: digit and sign given by each character, first at the
      * jariko #1084: right (MOVE into -555), then at the left (MOVEL into 555).
     DC1               S              1
     DC3               S              3
     DC5               S              5
     DC10              S             10
     DV10              S             10    VARYING
     DZ30              S              3S 0
     DP50              S              5P 0
     DI5               S              5I 0
     DMSG              S             52
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '0'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C001 MOVE Z30 0 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C001 MOVE Z30 0 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C001 MOVE Z30 0 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C001 MOVE Z30 0 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '0'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C002 MOVEL Z30 0 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C002 MOVEL Z30 0 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C002 MOVEL Z30 0 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C002 MOVEL Z30 0 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '9'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C003 MOVE Z30 9 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C003 MOVE Z30 9 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C003 MOVE Z30 9 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C003 MOVE Z30 9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '9'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C004 MOVEL Z30 9 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C004 MOVEL Z30 9 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C004 MOVEL Z30 9 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C004 MOVEL Z30 9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = 'A'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C005 MOVE Z30 A [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C005 MOVE Z30 A E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C005 MOVE Z30 A E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C005 MOVE Z30 A ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = 'A'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C006 MOVEL Z30 A [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C006 MOVEL Z30 A E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C006 MOVEL Z30 A E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C006 MOVEL Z30 A ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = 'I'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C007 MOVE Z30 I [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C007 MOVE Z30 I E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C007 MOVE Z30 I E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C007 MOVE Z30 I ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = 'I'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C008 MOVEL Z30 I [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C008 MOVEL Z30 I E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C008 MOVEL Z30 I E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C008 MOVEL Z30 I ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = 'J'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C009 MOVE Z30 J [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C009 MOVE Z30 J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C009 MOVE Z30 J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C009 MOVE Z30 J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = 'J'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C010 MOVEL Z30 J [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C010 MOVEL Z30 J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C010 MOVEL Z30 J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C010 MOVEL Z30 J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = 'R'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C011 MOVE Z30 R [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C011 MOVE Z30 R E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C011 MOVE Z30 R E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C011 MOVE Z30 R ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = 'R'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C012 MOVEL Z30 R [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C012 MOVEL Z30 R E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C012 MOVEL Z30 R E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C012 MOVEL Z30 R ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = 'S'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C013 MOVE Z30 S [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C013 MOVE Z30 S E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C013 MOVE Z30 S E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C013 MOVE Z30 S ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = 'S'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C014 MOVEL Z30 S [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C014 MOVEL Z30 S E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C014 MOVEL Z30 S E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C014 MOVEL Z30 S ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = 'Z'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C015 MOVE Z30 Z [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C015 MOVE Z30 Z E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C015 MOVE Z30 Z E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C015 MOVE Z30 Z ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = 'Z'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C016 MOVEL Z30 Z [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C016 MOVEL Z30 Z E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C016 MOVEL Z30 Z E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C016 MOVEL Z30 Z ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = 'a'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C017 MOVE Z30 a [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C017 MOVE Z30 a E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C017 MOVE Z30 a E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C017 MOVE Z30 a ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = 'a'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C018 MOVEL Z30 a [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C018 MOVEL Z30 a E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C018 MOVEL Z30 a E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C018 MOVEL Z30 a ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = 'i'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C019 MOVE Z30 i [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C019 MOVE Z30 i E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C019 MOVE Z30 i E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C019 MOVE Z30 i ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = 'i'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C020 MOVEL Z30 i [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C020 MOVEL Z30 i E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C020 MOVEL Z30 i E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C020 MOVEL Z30 i ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = 'j'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C021 MOVE Z30 j [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C021 MOVE Z30 j E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C021 MOVE Z30 j E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C021 MOVE Z30 j ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = 'j'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C022 MOVEL Z30 j [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C022 MOVEL Z30 j E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C022 MOVEL Z30 j E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C022 MOVEL Z30 j ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = 'r'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C023 MOVE Z30 r [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C023 MOVE Z30 r E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C023 MOVE Z30 r E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C023 MOVE Z30 r ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = 'r'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C024 MOVEL Z30 r [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C024 MOVEL Z30 r E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C024 MOVEL Z30 r E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C024 MOVEL Z30 r ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = 's'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C025 MOVE Z30 s [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C025 MOVE Z30 s E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C025 MOVE Z30 s E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C025 MOVE Z30 s ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = 's'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C026 MOVEL Z30 s [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C026 MOVEL Z30 s E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C026 MOVEL Z30 s E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C026 MOVEL Z30 s ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = 'z'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C027 MOVE Z30 z [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C027 MOVE Z30 z E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C027 MOVE Z30 z E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C027 MOVE Z30 z ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = 'z'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C028 MOVEL Z30 z [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C028 MOVEL Z30 z E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C028 MOVEL Z30 z E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C028 MOVEL Z30 z ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = ' '
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C029 MOVE Z30 blank [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C029 MOVE Z30 blank E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C029 MOVE Z30 blank E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C029 MOVE Z30 blank ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = ' '
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C030 MOVEL Z30 blank [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C030 MOVEL Z30 blank E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C030 MOVEL Z30 blank E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C030 MOVEL Z30 blank ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '-'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C031 MOVE Z30 minus [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C031 MOVE Z30 minus E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C031 MOVE Z30 minus E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C031 MOVE Z30 minus ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '-'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C032 MOVEL Z30 minus [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C032 MOVEL Z30 minus E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C032 MOVEL Z30 minus E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C032 MOVEL Z30 minus ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '.'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C033 MOVE Z30 point [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C033 MOVE Z30 point E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C033 MOVE Z30 point E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C033 MOVE Z30 point ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '.'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C034 MOVEL Z30 point [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C034 MOVEL Z30 point E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C034 MOVEL Z30 point E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C034 MOVEL Z30 point ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = ','
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C035 MOVE Z30 comma [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C035 MOVE Z30 comma E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C035 MOVE Z30 comma E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C035 MOVE Z30 comma ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = ','
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C036 MOVEL Z30 comma [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C036 MOVEL Z30 comma E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C036 MOVEL Z30 comma E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C036 MOVEL Z30 comma ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '/'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C037 MOVE Z30 slash [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C037 MOVE Z30 slash E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C037 MOVE Z30 slash E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C037 MOVE Z30 slash ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '/'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C038 MOVEL Z30 slash [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C038 MOVEL Z30 slash E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C038 MOVEL Z30 slash E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C038 MOVEL Z30 slash ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '+'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C039 MOVE Z30 plus [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C039 MOVE Z30 plus E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C039 MOVE Z30 plus E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C039 MOVE Z30 plus ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '+'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C040 MOVEL Z30 plus [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C040 MOVEL Z30 plus E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C040 MOVEL Z30 plus E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C040 MOVEL Z30 plus ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '*'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C041 MOVE Z30 star [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C041 MOVE Z30 star E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C041 MOVE Z30 star E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C041 MOVE Z30 star ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '*'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C042 MOVEL Z30 star [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C042 MOVEL Z30 star E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C042 MOVEL Z30 star E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C042 MOVEL Z30 star ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '&'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C043 MOVE Z30 amp [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C043 MOVE Z30 amp E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C043 MOVE Z30 amp E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C043 MOVE Z30 amp ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '&'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C044 MOVEL Z30 amp [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C044 MOVEL Z30 amp E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C044 MOVEL Z30 amp E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C044 MOVEL Z30 amp ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '('
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C045 MOVE Z30 lpar [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C045 MOVE Z30 lpar E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C045 MOVE Z30 lpar E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C045 MOVE Z30 lpar ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '('
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C046 MOVEL Z30 lpar [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C046 MOVEL Z30 lpar E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C046 MOVEL Z30 lpar E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C046 MOVEL Z30 lpar ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = ')'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C047 MOVE Z30 rpar [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C047 MOVE Z30 rpar E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C047 MOVE Z30 rpar E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C047 MOVE Z30 rpar ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = ')'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C048 MOVEL Z30 rpar [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C048 MOVEL Z30 rpar E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C048 MOVEL Z30 rpar E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C048 MOVEL Z30 rpar ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '%'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C049 MOVE Z30 pct [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C049 MOVE Z30 pct E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C049 MOVE Z30 pct E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C049 MOVE Z30 pct ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '%'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C050 MOVEL Z30 pct [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C050 MOVEL Z30 pct E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C050 MOVEL Z30 pct E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C050 MOVEL Z30 pct ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '_'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C051 MOVE Z30 under [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C051 MOVE Z30 under E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C051 MOVE Z30 under E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C051 MOVE Z30 under ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '_'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C052 MOVEL Z30 under [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C052 MOVEL Z30 under E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C052 MOVEL Z30 under E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C052 MOVEL Z30 under ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '?'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C053 MOVE Z30 quest [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C053 MOVE Z30 quest E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C053 MOVE Z30 quest E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C053 MOVE Z30 quest ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '?'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C054 MOVEL Z30 quest [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C054 MOVEL Z30 quest E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C054 MOVEL Z30 quest E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C054 MOVEL Z30 quest ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = ':'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C055 MOVE Z30 colon [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C055 MOVE Z30 colon E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C055 MOVE Z30 colon E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C055 MOVE Z30 colon ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = ':'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C056 MOVEL Z30 colon [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C056 MOVEL Z30 colon E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C056 MOVEL Z30 colon E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C056 MOVEL Z30 colon ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = ';'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C057 MOVE Z30 semic [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C057 MOVE Z30 semic E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C057 MOVE Z30 semic E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C057 MOVE Z30 semic ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = ';'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C058 MOVEL Z30 semic [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C058 MOVEL Z30 semic E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C058 MOVEL Z30 semic E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C058 MOVEL Z30 semic ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '<'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C059 MOVE Z30 lt [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C059 MOVE Z30 lt E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C059 MOVE Z30 lt E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C059 MOVE Z30 lt ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '<'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C060 MOVEL Z30 lt [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C060 MOVEL Z30 lt E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C060 MOVEL Z30 lt E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C060 MOVEL Z30 lt ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '='
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C061 MOVE Z30 equal [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C061 MOVE Z30 equal E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C061 MOVE Z30 equal E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C061 MOVE Z30 equal ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '='
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C062 MOVEL Z30 equal [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C062 MOVEL Z30 equal E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C062 MOVEL Z30 equal E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C062 MOVEL Z30 equal ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = '>'
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C063 MOVE Z30 gt [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C063 MOVE Z30 gt E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C063 MOVE Z30 gt E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C063 MOVE Z30 gt ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = '>'
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C064 MOVEL Z30 gt [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C064 MOVEL Z30 gt E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C064 MOVEL Z30 gt E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C064 MOVEL Z30 gt ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = *LOVAL
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C065 MOVE Z30 loval [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C065 MOVE Z30 loval E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C065 MOVE Z30 loval E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C065 MOVE Z30 loval ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = *LOVAL
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C066 MOVEL Z30 loval [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C066 MOVEL Z30 loval E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C066 MOVEL Z30 loval E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C066 MOVEL Z30 loval ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C1 = *HIVAL
     C                   MOVE      C1            Z30
     C                   EVAL      MSG = 'C067 MOVE Z30 hival [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C067 MOVE Z30 hival E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C067 MOVE Z30 hival E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C067 MOVE Z30 hival ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = 555
     C                   EVAL      C1 = *HIVAL
     C                   MOVEL     C1            Z30
     C                   EVAL      MSG = 'C068 MOVEL Z30 hival [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C068 MOVEL Z30 hival E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C068 MOVEL Z30 hival E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C068 MOVEL Z30 hival ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   EVAL      C1 = 'I'
     C                   MOVE      C1            P50
     C                   EVAL      MSG = 'C069 MOVE P50 I [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C069 MOVE P50 I E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C069 MOVE P50 I E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C069 MOVE P50 I ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 12345
     C                   EVAL      C1 = 'I'
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C070 MOVEL P50 I [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C070 MOVEL P50 I E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C070 MOVEL P50 I E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C070 MOVEL P50 I ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C1 = 'I'
     C                   MOVE      C1            I5
     C                   EVAL      MSG = 'C071 MOVE I5 I [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C071 MOVE I5 I E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C071 MOVE I5 I E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C071 MOVE I5 I ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C1 = 'I'
     C                   MOVEL     C1            I5
     C                   EVAL      MSG = 'C072 MOVEL I5 I [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C072 MOVEL I5 I E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C072 MOVEL I5 I E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C072 MOVEL I5 I ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   EVAL      C1 = 'J'
     C                   MOVE      C1            P50
     C                   EVAL      MSG = 'C073 MOVE P50 J [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C073 MOVE P50 J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C073 MOVE P50 J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C073 MOVE P50 J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 12345
     C                   EVAL      C1 = 'J'
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C074 MOVEL P50 J [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C074 MOVEL P50 J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C074 MOVEL P50 J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C074 MOVEL P50 J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C1 = 'J'
     C                   MOVE      C1            I5
     C                   EVAL      MSG = 'C075 MOVE I5 J [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C075 MOVE I5 J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C075 MOVE I5 J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C075 MOVE I5 J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C1 = 'J'
     C                   MOVEL     C1            I5
     C                   EVAL      MSG = 'C076 MOVEL I5 J [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C076 MOVEL I5 J E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C076 MOVEL I5 J E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C076 MOVEL I5 J ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   EVAL      C1 = '-'
     C                   MOVE      C1            P50
     C                   EVAL      MSG = 'C077 MOVE P50 minus [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C077 MOVE P50 minus E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C077 MOVE P50 minus E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C077 MOVE P50 minus ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 12345
     C                   EVAL      C1 = '-'
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C078 MOVEL P50 minus [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C078 MOVEL P50 minus E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C078 MOVEL P50 minus E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C078 MOVEL P50 minus ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C1 = '-'
     C                   MOVE      C1            I5
     C                   EVAL      MSG = 'C079 MOVE I5 minus [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C079 MOVE I5 minus E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C079 MOVE I5 minus E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C079 MOVE I5 minus ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C1 = '-'
     C                   MOVEL     C1            I5
     C                   EVAL      MSG = 'C080 MOVEL I5 minus [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C080 MOVEL I5 minus E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C080 MOVEL I5 minus E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C080 MOVEL I5 minus ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   EVAL      C1 = '.'
     C                   MOVE      C1            P50
     C                   EVAL      MSG = 'C081 MOVE P50 point [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C081 MOVE P50 point E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C081 MOVE P50 point E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C081 MOVE P50 point ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 12345
     C                   EVAL      C1 = '.'
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C082 MOVEL P50 point [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C082 MOVEL P50 point E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C082 MOVEL P50 point E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C082 MOVEL P50 point ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C1 = '.'
     C                   MOVE      C1            I5
     C                   EVAL      MSG = 'C083 MOVE I5 point [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C083 MOVE I5 point E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C083 MOVE I5 point E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C083 MOVE I5 point ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C1 = '.'
     C                   MOVEL     C1            I5
     C                   EVAL      MSG = 'C084 MOVEL I5 point [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C084 MOVEL I5 point E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C084 MOVEL I5 point E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C084 MOVEL I5 point ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   EVAL      C1 = ','
     C                   MOVE      C1            P50
     C                   EVAL      MSG = 'C085 MOVE P50 comma [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C085 MOVE P50 comma E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C085 MOVE P50 comma E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C085 MOVE P50 comma ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 12345
     C                   EVAL      C1 = ','
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C086 MOVEL P50 comma [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C086 MOVEL P50 comma E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C086 MOVEL P50 comma E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C086 MOVEL P50 comma ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C1 = ','
     C                   MOVE      C1            I5
     C                   EVAL      MSG = 'C087 MOVE I5 comma [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C087 MOVE I5 comma E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C087 MOVE I5 comma E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C087 MOVE I5 comma ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C1 = ','
     C                   MOVEL     C1            I5
     C                   EVAL      MSG = 'C088 MOVEL I5 comma [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C088 MOVEL I5 comma E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C088 MOVEL I5 comma E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C088 MOVEL I5 comma ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   EVAL      C1 = '/'
     C                   MOVE      C1            P50
     C                   EVAL      MSG = 'C089 MOVE P50 slash [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C089 MOVE P50 slash E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C089 MOVE P50 slash E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C089 MOVE P50 slash ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 12345
     C                   EVAL      C1 = '/'
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C090 MOVEL P50 slash [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C090 MOVEL P50 slash E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C090 MOVEL P50 slash E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C090 MOVEL P50 slash ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C1 = '/'
     C                   MOVE      C1            I5
     C                   EVAL      MSG = 'C091 MOVE I5 slash [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C091 MOVE I5 slash E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C091 MOVE I5 slash E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C091 MOVE I5 slash ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C1 = '/'
     C                   MOVEL     C1            I5
     C                   EVAL      MSG = 'C092 MOVEL I5 slash [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C092 MOVEL I5 slash E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C092 MOVEL I5 slash E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C092 MOVEL I5 slash ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   EVAL      C1 = '+'
     C                   MOVE      C1            P50
     C                   EVAL      MSG = 'C093 MOVE P50 plus [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C093 MOVE P50 plus E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C093 MOVE P50 plus E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C093 MOVE P50 plus ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 12345
     C                   EVAL      C1 = '+'
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C094 MOVEL P50 plus [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C094 MOVEL P50 plus E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C094 MOVEL P50 plus E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C094 MOVEL P50 plus ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C1 = '+'
     C                   MOVE      C1            I5
     C                   EVAL      MSG = 'C095 MOVE I5 plus [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C095 MOVE I5 plus E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C095 MOVE I5 plus E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C095 MOVE I5 plus ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C1 = '+'
     C                   MOVEL     C1            I5
     C                   EVAL      MSG = 'C096 MOVEL I5 plus [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C096 MOVEL I5 plus E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C096 MOVEL I5 plus E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C096 MOVEL I5 plus ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   EVAL      C1 = '*'
     C                   MOVE      C1            P50
     C                   EVAL      MSG = 'C097 MOVE P50 star [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C097 MOVE P50 star E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C097 MOVE P50 star E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C097 MOVE P50 star ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 12345
     C                   EVAL      C1 = '*'
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C098 MOVEL P50 star [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C098 MOVEL P50 star E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C098 MOVEL P50 star E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C098 MOVEL P50 star ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C1 = '*'
     C                   MOVE      C1            I5
     C                   EVAL      MSG = 'C099 MOVE I5 star [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C099 MOVE I5 star E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C099 MOVE I5 star E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C099 MOVE I5 star ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C1 = '*'
     C                   MOVEL     C1            I5
     C                   EVAL      MSG = 'C100 MOVEL I5 star [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C100 MOVEL I5 star E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C100 MOVEL I5 star E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C100 MOVEL I5 star ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   EVAL      C1 = '&'
     C                   MOVE      C1            P50
     C                   EVAL      MSG = 'C101 MOVE P50 amp [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C101 MOVE P50 amp E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C101 MOVE P50 amp E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C101 MOVE P50 amp ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 12345
     C                   EVAL      C1 = '&'
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C102 MOVEL P50 amp [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C102 MOVEL P50 amp E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C102 MOVEL P50 amp E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C102 MOVEL P50 amp ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C1 = '&'
     C                   MOVE      C1            I5
     C                   EVAL      MSG = 'C103 MOVE I5 amp [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C103 MOVE I5 amp E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C103 MOVE I5 amp E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C103 MOVE I5 amp ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C1 = '&'
     C                   MOVEL     C1            I5
     C                   EVAL      MSG = 'C104 MOVEL I5 amp [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C104 MOVEL I5 amp E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C104 MOVEL I5 amp E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C104 MOVEL I5 amp ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   EVAL      C1 = *LOVAL
     C                   MOVE      C1            P50
     C                   EVAL      MSG = 'C105 MOVE P50 loval [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C105 MOVE P50 loval E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C105 MOVE P50 loval E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C105 MOVE P50 loval ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 12345
     C                   EVAL      C1 = *LOVAL
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C106 MOVEL P50 loval [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C106 MOVEL P50 loval E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C106 MOVEL P50 loval E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C106 MOVEL P50 loval ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C1 = *LOVAL
     C                   MOVE      C1            I5
     C                   EVAL      MSG = 'C107 MOVE I5 loval [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C107 MOVE I5 loval E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C107 MOVE I5 loval E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C107 MOVE I5 loval ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C1 = *LOVAL
     C                   MOVEL     C1            I5
     C                   EVAL      MSG = 'C108 MOVEL I5 loval [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C108 MOVEL I5 loval E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C108 MOVEL I5 loval E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C108 MOVEL I5 loval ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -12345
     C                   EVAL      C1 = *HIVAL
     C                   MOVE      C1            P50
     C                   EVAL      MSG = 'C109 MOVE P50 hival [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C109 MOVE P50 hival E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C109 MOVE P50 hival E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C109 MOVE P50 hival ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = 12345
     C                   EVAL      C1 = *HIVAL
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C110 MOVEL P50 hival [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C110 MOVEL P50 hival E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C110 MOVEL P50 hival E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C110 MOVEL P50 hival ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -12345
     C                   EVAL      C1 = *HIVAL
     C                   MOVE      C1            I5
     C                   EVAL      MSG = 'C111 MOVE I5 hival [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C111 MOVE I5 hival E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C111 MOVE I5 hival E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C111 MOVE I5 hival ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = 12345
     C                   EVAL      C1 = *HIVAL
     C                   MOVEL     C1            I5
     C                   EVAL      MSG = 'C112 MOVEL I5 hival [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C112 MOVEL I5 hival E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C112 MOVEL I5 hival E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C112 MOVEL I5 hival ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '12-'
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'C113 MOVE Z30 12- [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C113 MOVE Z30 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C113 MOVE Z30 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C113 MOVE Z30 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '12-'
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'C114 MOVEL Z30 12- [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C114 MOVEL Z30 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C114 MOVEL Z30 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C114 MOVEL Z30 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '12-'
     C                   MOVE      C3            P50
     C                   EVAL      MSG = 'C115 MOVE P50 12- [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C115 MOVE P50 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C115 MOVE P50 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C115 MOVE P50 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '12-'
     C                   MOVEL     C3            P50
     C                   EVAL      MSG = 'C116 MOVEL P50 12- [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C116 MOVEL P50 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C116 MOVEL P50 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C116 MOVEL P50 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '12-'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'C117 MOVE I5 12- [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C117 MOVE I5 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C117 MOVE I5 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C117 MOVE I5 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '12-'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'C118 MOVEL I5 12- [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C118 MOVEL I5 12- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C118 MOVEL I5 12- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C118 MOVEL I5 12- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '+12'
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'C119 MOVE Z30 +12 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C119 MOVE Z30 +12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C119 MOVE Z30 +12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C119 MOVE Z30 +12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '+12'
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'C120 MOVEL Z30 +12 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C120 MOVEL Z30 +12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C120 MOVEL Z30 +12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C120 MOVEL Z30 +12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '+12'
     C                   MOVE      C3            P50
     C                   EVAL      MSG = 'C121 MOVE P50 +12 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C121 MOVE P50 +12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C121 MOVE P50 +12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C121 MOVE P50 +12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '+12'
     C                   MOVEL     C3            P50
     C                   EVAL      MSG = 'C122 MOVEL P50 +12 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C122 MOVEL P50 +12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C122 MOVEL P50 +12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C122 MOVEL P50 +12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '+12'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'C123 MOVE I5 +12 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C123 MOVE I5 +12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C123 MOVE I5 +12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C123 MOVE I5 +12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '+12'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'C124 MOVEL I5 +12 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C124 MOVEL I5 +12 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C124 MOVEL I5 +12 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C124 MOVEL I5 +12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '1.2'
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'C125 MOVE Z30 1.2 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C125 MOVE Z30 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C125 MOVE Z30 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C125 MOVE Z30 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '1.2'
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'C126 MOVEL Z30 1.2 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C126 MOVEL Z30 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C126 MOVEL Z30 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C126 MOVEL Z30 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '1.2'
     C                   MOVE      C3            P50
     C                   EVAL      MSG = 'C127 MOVE P50 1.2 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C127 MOVE P50 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C127 MOVE P50 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C127 MOVE P50 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '1.2'
     C                   MOVEL     C3            P50
     C                   EVAL      MSG = 'C128 MOVEL P50 1.2 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C128 MOVEL P50 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C128 MOVEL P50 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C128 MOVEL P50 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '1.2'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'C129 MOVE I5 1.2 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C129 MOVE I5 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C129 MOVE I5 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C129 MOVE I5 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '1.2'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'C130 MOVEL I5 1.2 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C130 MOVEL I5 1.2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C130 MOVEL I5 1.2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C130 MOVEL I5 1.2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '1,2'
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'C131 MOVE Z30 1,2 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C131 MOVE Z30 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C131 MOVE Z30 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C131 MOVE Z30 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '1,2'
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'C132 MOVEL Z30 1,2 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C132 MOVEL Z30 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C132 MOVEL Z30 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C132 MOVEL Z30 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '1,2'
     C                   MOVE      C3            P50
     C                   EVAL      MSG = 'C133 MOVE P50 1,2 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C133 MOVE P50 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C133 MOVE P50 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C133 MOVE P50 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '1,2'
     C                   MOVEL     C3            P50
     C                   EVAL      MSG = 'C134 MOVEL P50 1,2 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C134 MOVEL P50 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C134 MOVEL P50 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C134 MOVEL P50 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '1,2'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'C135 MOVE I5 1,2 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C135 MOVE I5 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C135 MOVE I5 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C135 MOVE I5 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '1,2'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'C136 MOVEL I5 1,2 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C136 MOVEL I5 1,2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C136 MOVEL I5 1,2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C136 MOVEL I5 1,2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '12.'
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'C137 MOVE Z30 12. [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C137 MOVE Z30 12. E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C137 MOVE Z30 12. E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C137 MOVE Z30 12. ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '12.'
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'C138 MOVEL Z30 12. [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C138 MOVEL Z30 12. E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C138 MOVEL Z30 12. E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C138 MOVEL Z30 12. ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '12.'
     C                   MOVE      C3            P50
     C                   EVAL      MSG = 'C139 MOVE P50 12. [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C139 MOVE P50 12. E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C139 MOVE P50 12. E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C139 MOVE P50 12. ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '12.'
     C                   MOVEL     C3            P50
     C                   EVAL      MSG = 'C140 MOVEL P50 12. [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C140 MOVEL P50 12. E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C140 MOVEL P50 12. E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C140 MOVEL P50 12. ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '12.'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'C141 MOVE I5 12. [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C141 MOVE I5 12. E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C141 MOVE I5 12. E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C141 MOVE I5 12. ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '12.'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'C142 MOVEL I5 12. [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C142 MOVEL I5 12. E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C142 MOVEL I5 12. E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C142 MOVEL I5 12. ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '1/2'
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'C143 MOVE Z30 1/2 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C143 MOVE Z30 1/2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C143 MOVE Z30 1/2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C143 MOVE Z30 1/2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '1/2'
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'C144 MOVEL Z30 1/2 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C144 MOVEL Z30 1/2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C144 MOVEL Z30 1/2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C144 MOVEL Z30 1/2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '1/2'
     C                   MOVE      C3            P50
     C                   EVAL      MSG = 'C145 MOVE P50 1/2 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C145 MOVE P50 1/2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C145 MOVE P50 1/2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C145 MOVE P50 1/2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '1/2'
     C                   MOVEL     C3            P50
     C                   EVAL      MSG = 'C146 MOVEL P50 1/2 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C146 MOVEL P50 1/2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C146 MOVEL P50 1/2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C146 MOVEL P50 1/2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '1/2'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'C147 MOVE I5 1/2 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C147 MOVE I5 1/2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C147 MOVE I5 1/2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C147 MOVE I5 1/2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '1/2'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'C148 MOVEL I5 1/2 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C148 MOVEL I5 1/2 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C148 MOVEL I5 1/2 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C148 MOVEL I5 1/2 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '-1-'
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'C149 MOVE Z30 -1- [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C149 MOVE Z30 -1- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C149 MOVE Z30 -1- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C149 MOVE Z30 -1- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = '-1-'
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'C150 MOVEL Z30 -1- [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C150 MOVEL Z30 -1- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C150 MOVEL Z30 -1- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C150 MOVEL Z30 -1- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '-1-'
     C                   MOVE      C3            P50
     C                   EVAL      MSG = 'C151 MOVE P50 -1- [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C151 MOVE P50 -1- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C151 MOVE P50 -1- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C151 MOVE P50 -1- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = '-1-'
     C                   MOVEL     C3            P50
     C                   EVAL      MSG = 'C152 MOVEL P50 -1- [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C152 MOVEL P50 -1- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C152 MOVEL P50 -1- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C152 MOVEL P50 -1- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '-1-'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'C153 MOVE I5 -1- [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C153 MOVE I5 -1- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C153 MOVE I5 -1- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C153 MOVE I5 -1- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = '-1-'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'C154 MOVEL I5 -1- [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C154 MOVEL I5 -1- E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C154 MOVEL I5 -1- E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C154 MOVEL I5 -1- ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = 'AbJ'
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'C155 MOVE Z30 AbJ [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C155 MOVE Z30 AbJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C155 MOVE Z30 AbJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C155 MOVE Z30 AbJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = 'AbJ'
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'C156 MOVEL Z30 AbJ [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C156 MOVEL Z30 AbJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C156 MOVEL Z30 AbJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C156 MOVEL Z30 AbJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = 'AbJ'
     C                   MOVE      C3            P50
     C                   EVAL      MSG = 'C157 MOVE P50 AbJ [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C157 MOVE P50 AbJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C157 MOVE P50 AbJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C157 MOVE P50 AbJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = 'AbJ'
     C                   MOVEL     C3            P50
     C                   EVAL      MSG = 'C158 MOVEL P50 AbJ [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C158 MOVEL P50 AbJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C158 MOVEL P50 AbJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C158 MOVEL P50 AbJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = 'AbJ'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'C159 MOVE I5 AbJ [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C159 MOVE I5 AbJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C159 MOVE I5 AbJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C159 MOVE I5 AbJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = 'AbJ'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'C160 MOVEL I5 AbJ [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C160 MOVEL I5 AbJ E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C160 MOVEL I5 AbJ E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C160 MOVEL I5 AbJ ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = 'J23'
     C                   MOVE      C3            Z30
     C                   EVAL      MSG = 'C161 MOVE Z30 J23 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C161 MOVE Z30 J23 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C161 MOVE Z30 J23 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C161 MOVE Z30 J23 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   EVAL      C3 = 'J23'
     C                   MOVEL     C3            Z30
     C                   EVAL      MSG = 'C162 MOVEL Z30 J23 [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C162 MOVEL Z30 J23 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C162 MOVEL Z30 J23 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C162 MOVEL Z30 J23 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = 'J23'
     C                   MOVE      C3            P50
     C                   EVAL      MSG = 'C163 MOVE P50 J23 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C163 MOVE P50 J23 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C163 MOVE P50 J23 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C163 MOVE P50 J23 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   EVAL      C3 = 'J23'
     C                   MOVEL     C3            P50
     C                   EVAL      MSG = 'C164 MOVEL P50 J23 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C164 MOVEL P50 J23 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C164 MOVEL P50 J23 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C164 MOVEL P50 J23 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = 'J23'
     C                   MOVE      C3            I5
     C                   EVAL      MSG = 'C165 MOVE I5 J23 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C165 MOVE I5 J23 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C165 MOVE I5 J23 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C165 MOVE I5 J23 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   EVAL      C3 = 'J23'
     C                   MOVEL     C3            I5
     C                   EVAL      MSG = 'C166 MOVEL I5 J23 [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C166 MOVEL I5 J23 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C166 MOVEL I5 J23 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C166 MOVEL I5 J23 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -5
     C                   EVAL      V10 = '0'
     C                   MOVEL     V10           P50
     C                   EVAL      C1 = '1'
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C167 negzero 0 on -5 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C167 negzero 0 on -5 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C167 negzero 0 on -5 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C167 negzero 0 on -5 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -10000
     C                   EVAL      V10 = '0000'
     C                   MOVEL     V10           P50
     C                   EVAL      C1 = '1'
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C168 negzero 0000 on -10000 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C168 negzero 0000 on -10000 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C168 negzero 0000 on -10000 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C168 negzero 0000 on -10000 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -10000
     C                   EVAL      V10 = '0'
     C                   MOVEL     V10           P50
     C                   EVAL      C1 = '1'
     C                   MOVEL     C1            P50
     C                   EVAL      MSG = 'C169 negzero 0 on -10000 [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'C169 negzero 0 on -10000 E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'C169 negzero 0 on -10000 E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'C169 negzero 0 on -10000 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
