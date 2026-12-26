      * jariko #1003: fields of more than 18 digits
     D P18             S             18P 0
     D P19             S             19P 0
     D P30             S             30P 0
     D Z25             S             25S 0
     D P319            S             31P 9
     D MSG             S             50
     C                   MONITOR
     C                   EVAL      P18 = 0
     C                   EVAL      P18 = *HIVAL
     C                   EVAL      MSG = 'P18 HIVAL ' +
     C                             %CHAR(P18)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P18 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P18 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P18 = 0
     C                   EVAL      P18 = *ALL'9'
     C                   EVAL      MSG = 'P18 ALL9 ' +
     C                             %CHAR(P18)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P18 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P18 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P18 = 0
     C                   EVAL      P18 = *ALL'12'
     C                   EVAL      MSG = 'P18 ALL12 ' +
     C                             %CHAR(P18)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P18 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P18 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P19 = 0
     C                   EVAL      P19 = *HIVAL
     C                   EVAL      MSG = 'P19 HIVAL ' +
     C                             %CHAR(P19)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P19 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P19 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P19 = 0
     C                   EVAL      P19 = *ALL'9'
     C                   EVAL      MSG = 'P19 ALL9 ' +
     C                             %CHAR(P19)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P19 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P19 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P19 = 0
     C                   EVAL      P19 = *ALL'12'
     C                   EVAL      MSG = 'P19 ALL12 ' +
     C                             %CHAR(P19)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P19 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P19 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = 0
     C                   EVAL      P30 = *HIVAL
     C                   EVAL      MSG = 'P30 HIVAL ' +
     C                             %CHAR(P30)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P30 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P30 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = 0
     C                   EVAL      P30 = *ALL'9'
     C                   EVAL      MSG = 'P30 ALL9 ' +
     C                             %CHAR(P30)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P30 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P30 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P30 = 0
     C                   EVAL      P30 = *ALL'12'
     C                   EVAL      MSG = 'P30 ALL12 ' +
     C                             %CHAR(P30)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P30 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P30 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z25 = 0
     C                   EVAL      Z25 = *HIVAL
     C                   EVAL      MSG = 'Z25 HIVAL ' +
     C                             %CHAR(Z25)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z25 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z25 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z25 = 0
     C                   EVAL      Z25 = *ALL'9'
     C                   EVAL      MSG = 'Z25 ALL9 ' +
     C                             %CHAR(Z25)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z25 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z25 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      Z25 = 0
     C                   EVAL      Z25 = *ALL'12'
     C                   EVAL      MSG = 'Z25 ALL12 ' +
     C                             %CHAR(Z25)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'Z25 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'Z25 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P319 = 0
     C                   EVAL      P319 = *HIVAL
     C                   EVAL      MSG = 'P319 HIVAL ' +
     C                             %CHAR(P319)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P319 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P319 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P319 = 0
     C                   EVAL      P319 = *ALL'9'
     C                   EVAL      MSG = 'P319 ALL9 ' +
     C                             %CHAR(P319)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P319 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P319 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      P319 = 0
     C                   EVAL      P319 = *ALL'12'
     C                   EVAL      MSG = 'P319 ALL12 ' +
     C                             %CHAR(P319)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'P319 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'P319 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
