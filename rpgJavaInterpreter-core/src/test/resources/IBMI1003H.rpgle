      * jariko #1003: subfields: positions from/to, more than 18 digits, arrays
     D DS1             DS
     D  FU8                    1      8U 0
     D  FI8                    9     16I 0
     D  FU4                   17     20U 0
     D  FU2                   21     22U 0
     D  FU1                   23     23U 0
     D  FI1                   24     24I 0
     D SP30                          30P 0
     D SP19                          19P 0
     D SZ20                          20S 0
     D SP18                          18P 0
     D AP30                          30P 0 DIM(2)
     D AZ20                          20S 0 DIM(2)
     D MSG             S             50
     C                   MONITOR
     C                   EVAL      FU8 = 0
     C                   EVAL      FU8 = *HIVAL
     C                   EVAL      MSG = 'FU8 HIVAL ' +
     C                             %CHAR(FU8)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FU8 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FU8 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FU8 = 0
     C                   EVAL      FU8 = *ALL'9'
     C                   EVAL      MSG = 'FU8 ALL9 ' +
     C                             %CHAR(FU8)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FU8 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FU8 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FU8 = 0
     C                   EVAL      FU8 = *ALL'12'
     C                   EVAL      MSG = 'FU8 ALL12 ' +
     C                             %CHAR(FU8)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FU8 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FU8 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FI8 = 0
     C                   EVAL      FI8 = *HIVAL
     C                   EVAL      MSG = 'FI8 HIVAL ' +
     C                             %CHAR(FI8)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FI8 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FI8 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FI8 = 0
     C                   EVAL      FI8 = *ALL'9'
     C                   EVAL      MSG = 'FI8 ALL9 ' +
     C                             %CHAR(FI8)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FI8 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FI8 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FI8 = 0
     C                   EVAL      FI8 = *ALL'12'
     C                   EVAL      MSG = 'FI8 ALL12 ' +
     C                             %CHAR(FI8)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FI8 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FI8 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FU4 = 0
     C                   EVAL      FU4 = *HIVAL
     C                   EVAL      MSG = 'FU4 HIVAL ' +
     C                             %CHAR(FU4)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FU4 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FU4 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FU4 = 0
     C                   EVAL      FU4 = *ALL'9'
     C                   EVAL      MSG = 'FU4 ALL9 ' +
     C                             %CHAR(FU4)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FU4 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FU4 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FU4 = 0
     C                   EVAL      FU4 = *ALL'12'
     C                   EVAL      MSG = 'FU4 ALL12 ' +
     C                             %CHAR(FU4)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FU4 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FU4 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FU2 = 0
     C                   EVAL      FU2 = *HIVAL
     C                   EVAL      MSG = 'FU2 HIVAL ' +
     C                             %CHAR(FU2)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FU2 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FU2 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FU2 = 0
     C                   EVAL      FU2 = *ALL'9'
     C                   EVAL      MSG = 'FU2 ALL9 ' +
     C                             %CHAR(FU2)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FU2 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FU2 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FU2 = 0
     C                   EVAL      FU2 = *ALL'12'
     C                   EVAL      MSG = 'FU2 ALL12 ' +
     C                             %CHAR(FU2)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FU2 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FU2 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FU1 = 0
     C                   EVAL      FU1 = *HIVAL
     C                   EVAL      MSG = 'FU1 HIVAL ' +
     C                             %CHAR(FU1)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FU1 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FU1 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FU1 = 0
     C                   EVAL      FU1 = *ALL'9'
     C                   EVAL      MSG = 'FU1 ALL9 ' +
     C                             %CHAR(FU1)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FU1 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FU1 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FU1 = 0
     C                   EVAL      FU1 = *ALL'12'
     C                   EVAL      MSG = 'FU1 ALL12 ' +
     C                             %CHAR(FU1)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FU1 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FU1 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FI1 = 0
     C                   EVAL      FI1 = *HIVAL
     C                   EVAL      MSG = 'FI1 HIVAL ' +
     C                             %CHAR(FI1)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FI1 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FI1 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FI1 = 0
     C                   EVAL      FI1 = *ALL'9'
     C                   EVAL      MSG = 'FI1 ALL9 ' +
     C                             %CHAR(FI1)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FI1 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FI1 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      FI1 = 0
     C                   EVAL      FI1 = *ALL'12'
     C                   EVAL      MSG = 'FI1 ALL12 ' +
     C                             %CHAR(FI1)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'FI1 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'FI1 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP30 = 0
     C                   EVAL      SP30 = *HIVAL
     C                   EVAL      MSG = 'SP30 HIVAL ' +
     C                             %CHAR(SP30)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SP30 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SP30 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP30 = 0
     C                   EVAL      SP30 = *ALL'9'
     C                   EVAL      MSG = 'SP30 ALL9 ' +
     C                             %CHAR(SP30)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SP30 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SP30 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP30 = 0
     C                   EVAL      SP30 = *ALL'12'
     C                   EVAL      MSG = 'SP30 ALL12 ' +
     C                             %CHAR(SP30)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SP30 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SP30 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP19 = 0
     C                   EVAL      SP19 = *HIVAL
     C                   EVAL      MSG = 'SP19 HIVAL ' +
     C                             %CHAR(SP19)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SP19 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SP19 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP19 = 0
     C                   EVAL      SP19 = *ALL'9'
     C                   EVAL      MSG = 'SP19 ALL9 ' +
     C                             %CHAR(SP19)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SP19 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SP19 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP19 = 0
     C                   EVAL      SP19 = *ALL'12'
     C                   EVAL      MSG = 'SP19 ALL12 ' +
     C                             %CHAR(SP19)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SP19 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SP19 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SZ20 = 0
     C                   EVAL      SZ20 = *HIVAL
     C                   EVAL      MSG = 'SZ20 HIVAL ' +
     C                             %CHAR(SZ20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SZ20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SZ20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SZ20 = 0
     C                   EVAL      SZ20 = *ALL'9'
     C                   EVAL      MSG = 'SZ20 ALL9 ' +
     C                             %CHAR(SZ20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SZ20 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SZ20 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SZ20 = 0
     C                   EVAL      SZ20 = *ALL'12'
     C                   EVAL      MSG = 'SZ20 ALL12 ' +
     C                             %CHAR(SZ20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SZ20 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SZ20 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP18 = 0
     C                   EVAL      SP18 = *HIVAL
     C                   EVAL      MSG = 'SP18 HIVAL ' +
     C                             %CHAR(SP18)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SP18 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SP18 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP18 = 0
     C                   EVAL      SP18 = *ALL'9'
     C                   EVAL      MSG = 'SP18 ALL9 ' +
     C                             %CHAR(SP18)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SP18 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SP18 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP18 = 0
     C                   EVAL      SP18 = *ALL'12'
     C                   EVAL      MSG = 'SP18 ALL12 ' +
     C                             %CHAR(SP18)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SP18 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SP18 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP30(2) = 0
     C                   EVAL      AP30(2) = *HIVAL
     C                   EVAL      MSG = 'AP30 HIVAL ' +
     C                             %CHAR(AP30(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'AP30 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'AP30 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP30(2) = 0
     C                   EVAL      AP30(2) = *ALL'9'
     C                   EVAL      MSG = 'AP30 ALL9 ' +
     C                             %CHAR(AP30(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'AP30 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'AP30 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AP30(2) = 0
     C                   EVAL      AP30(2) = *ALL'12'
     C                   EVAL      MSG = 'AP30 ALL12 ' +
     C                             %CHAR(AP30(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'AP30 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'AP30 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ20(2) = 0
     C                   EVAL      AZ20(2) = *HIVAL
     C                   EVAL      MSG = 'AZ20 HIVAL ' +
     C                             %CHAR(AZ20(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'AZ20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'AZ20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ20(2) = 0
     C                   EVAL      AZ20(2) = *ALL'9'
     C                   EVAL      MSG = 'AZ20 ALL9 ' +
     C                             %CHAR(AZ20(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'AZ20 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'AZ20 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AZ20(2) = 0
     C                   EVAL      AZ20(2) = *ALL'12'
     C                   EVAL      MSG = 'AZ20 ALL12 ' +
     C                             %CHAR(AZ20(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'AZ20 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'AZ20 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP30 = *HIVAL
     C                   EVAL      SP30 = 1 - SP30
     C                   EVAL      MSG = 'SP30 EXPR ' +
     C                             %CHAR(SP30)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SP30 EXPR E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SP30 EXPR ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SZ20 = *HIVAL
     C                   EVAL      SZ20 = 1 - SZ20
     C                   EVAL      MSG = 'SZ20 EXPR ' +
     C                             %CHAR(SZ20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'SZ20 EXPR E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'SZ20 EXPR ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
