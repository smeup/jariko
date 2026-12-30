      * jariko #1084: constructs the compiler may refuse: empty literal,
      * jariko #1084: hexadecimal literals, arrays with varying elements.
      * jariko #1084: Removed 9 cases, %TRIM(C5) in factor 2: refused by
      * jariko #1084: the IBM i compiler (RNF0372 and RNF7260).
      * The 63 cases of a hexadecimal literal are left out: jariko
      * reads X'D0' as the text D0.
     DC1               S              1
     DC3               S              3
     DC5               S              5
     DC10              S             10
     DV10              S             10    VARYING
     DZ30              S              3S 0
     DP50              S              5P 0
     DI5               S              5I 0
     DAZ               S              5S 0 DIM(3)
     DAP               S              7P 2 DIM(3)
     DAI               S              5I 0 DIM(3)
     DAV               S              5    DIM(3) VARYING
     DMSG              S             52
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVE      ''            Z30
     C                   EVAL      MSG = 'F001 MOVE Z30 litempty [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F001 MOVE Z30 litempty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F001 MOVE Z30 litempty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F001 MOVE Z30 litempty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   MOVE      ''            P50
     C                   EVAL      MSG = 'F009 MOVE P50 litempty [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F009 MOVE P50 litempty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F009 MOVE P50 litempty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F009 MOVE P50 litempty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   MOVE      ''            I5
     C                   EVAL      MSG = 'F017 MOVE I5 litempty [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F017 MOVE I5 litempty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F017 MOVE I5 litempty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F017 MOVE I5 litempty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL     ''            Z30
     C                   EVAL      MSG = 'F025 MOVEL Z30 litempty [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F025 MOVEL Z30 litempty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F025 MOVEL Z30 litempty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F025 MOVEL Z30 litempty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   MOVEL     ''            P50
     C                   EVAL      MSG = 'F033 MOVEL P50 litempty [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F033 MOVEL P50 litempty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F033 MOVEL P50 litempty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F033 MOVEL P50 litempty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   MOVEL     ''            I5
     C                   EVAL      MSG = 'F041 MOVEL I5 litempty [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F041 MOVEL I5 litempty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F041 MOVEL I5 litempty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F041 MOVEL I5 litempty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z30 = -555
     C                   MOVEL(P)  ''            Z30
     C                   EVAL      MSG = 'F049 MOVEL(P) Z30 litempty [' +
     C                             %CHAR(Z30) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F049 MOVEL(P) Z30 litempty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F049 MOVEL(P) Z30 litempty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F049 MOVEL(P) Z30 litempty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P50 = -555
     C                   MOVEL(P)  ''            P50
     C                   EVAL      MSG = 'F057 MOVEL(P) P50 litempty [' +
     C                             %CHAR(P50) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F057 MOVEL(P) P50 litempty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F057 MOVEL(P) P50 litempty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F057 MOVEL(P) P50 litempty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      I5 = -555
     C                   MOVEL(P)  ''            I5
     C                   EVAL      MSG = 'F065 MOVEL(P) I5 litempty [' +
     C                             %CHAR(I5) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F065 MOVEL(P) I5 litempty E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F065 MOVEL(P) I5 litempty E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F065 MOVEL(P) I5 litempty ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AV(1) = 'AB'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'ABCDN'
     C                   MOVE      AV            AZ
     C                   EVAL      MSG = 'F073 MOVE AZ AV [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(2)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F073 MOVE AZ AV E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F073 MOVE AZ AV E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F073 MOVE AZ AV ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AV(1) = 'AB'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'ABCDN'
     C                   MOVE      AV            AP
     C                   EVAL      MSG = 'F074 MOVE AP AV [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(2)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F074 MOVE AP AV E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F074 MOVE AP AV E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F074 MOVE AP AV ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AV(1) = 'AB'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'ABCDN'
     C                   MOVE      AV            AI
     C                   EVAL      MSG = 'F075 MOVE AI AV [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(2)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F075 MOVE AI AV E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F075 MOVE AI AV E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F075 MOVE AI AV ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AV(1) = 'AB'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'ABCDN'
     C                   MOVEL     AV            AZ
     C                   EVAL      MSG = 'F076 MOVEL AZ AV [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(2)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F076 MOVEL AZ AV E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F076 MOVEL AZ AV E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F076 MOVEL AZ AV ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AV(1) = 'AB'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'ABCDN'
     C                   MOVEL     AV            AP
     C                   EVAL      MSG = 'F077 MOVEL AP AV [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(2)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F077 MOVEL AP AV E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F077 MOVEL AP AV E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F077 MOVEL AP AV ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AV(1) = 'AB'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'ABCDN'
     C                   MOVEL     AV            AI
     C                   EVAL      MSG = 'F078 MOVEL AI AV [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(2)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F078 MOVEL AI AV E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F078 MOVEL AI AV E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F078 MOVEL AI AV ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ = -12345
     C                   EVAL      AV(1) = 'AB'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'ABCDN'
     C                   MOVEL(P)  AV            AZ
     C                   EVAL      MSG = 'F079 MOVEL(P) AZ AV [' +
     C                             %CHAR(AZ(1)) + '/' +
     C                             %CHAR(AZ(2)) + '/' +
     C                             %CHAR(AZ(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F079 MOVEL(P) AZ AV E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F079 MOVEL(P) AZ AV E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F079 MOVEL(P) AZ AV ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP = -12345.67
     C                   EVAL      AV(1) = 'AB'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'ABCDN'
     C                   MOVEL(P)  AV            AP
     C                   EVAL      MSG = 'F080 MOVEL(P) AP AV [' +
     C                             %CHAR(AP(1)) + '/' +
     C                             %CHAR(AP(2)) + '/' +
     C                             %CHAR(AP(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F080 MOVEL(P) AP AV E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F080 MOVEL(P) AP AV E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F080 MOVEL(P) AP AV ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AI = -12345
     C                   EVAL      AV(1) = 'AB'
     C                   EVAL      AV(2) = ''
     C                   EVAL      AV(3) = 'ABCDN'
     C                   MOVEL(P)  AV            AI
     C                   EVAL      MSG = 'F081 MOVEL(P) AI AV [' +
     C                             %CHAR(AI(1)) + '/' +
     C                             %CHAR(AI(2)) + '/' +
     C                             %CHAR(AI(3)) + ']'
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'F081 MOVEL(P) AI AV E103'
     C                   ON-ERROR  00907
     C                   EVAL      MSG = 'F081 MOVEL(P) AI AV E907'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'F081 MOVEL(P) AI AV ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
