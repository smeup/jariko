      * jariko #1003: INZ, array elements, whole arrays, DS subfields
     D HP50            S              5P 0 INZ(*HIVAL)
     D AP50            S              5P 0 INZ(*ALL'9')
     D TP50            S              5P 0 DIM(2)
     D HP72            S              7P 2 INZ(*HIVAL)
     D AP72            S              7P 2 INZ(*ALL'9')
     D TP72            S              7P 2 DIM(2)
     D HI3             S              3I 0 INZ(*HIVAL)
     D AI3             S              3I 0 INZ(*ALL'9')
     D TI3             S              3I 0 DIM(2)
     D HI10            S             10I 0 INZ(*HIVAL)
     D AI10            S             10I 0 INZ(*ALL'9')
     D TI10            S             10I 0 DIM(2)
     D HU20            S             20U 0 INZ(*HIVAL)
     D AU20            S             20U 0 INZ(*ALL'9')
     D TU20            S             20U 0 DIM(2)
     D HB40            S              4B 0 INZ(*HIVAL)
     D AB40            S              4B 0 INZ(*ALL'9')
     D TB40            S              4B 0 DIM(2)
     D DS1             DS
     D SP50                           5P 0
     D SP72                           7P 2
     D SI3                            3I 0
     D SI10                          10I 0
     D SU20                          20U 0
     D SB40                           4B 0
     D MSG             S             50
     C                   MONITOR
     C                   EVAL      MSG = 'INZ P50 HIVAL ' +
     C                             %CHAR(HP50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'INZ P50 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'INZ P50 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'INZ P50 ALL9 ' +
     C                             %CHAR(AP50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'INZ P50 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'INZ P50 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TP50 = 0
     C                   EVAL      TP50(2) = *ALL'9'
     C                   EVAL      MSG = 'ELEM P50 ALL9 ' +
     C                             %CHAR(TP50(1)) + '/' + %CHAR(TP50(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM P50 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM P50 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP50 = 0
     C                   EVAL      SP50 = *ALL'9'
     C                   EVAL      MSG = 'DSF P50 ALL9 ' +
     C                             %CHAR(SP50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF P50 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF P50 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TP50 = 0
     C                   EVAL      TP50(2) = *ALL'12'
     C                   EVAL      MSG = 'ELEM P50 ALL12 ' +
     C                             %CHAR(TP50(1)) + '/' + %CHAR(TP50(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM P50 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM P50 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP50 = 0
     C                   EVAL      SP50 = *ALL'12'
     C                   EVAL      MSG = 'DSF P50 ALL12 ' +
     C                             %CHAR(SP50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF P50 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF P50 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TP50 = 0
     C                   EVAL      TP50(2) = *HIVAL
     C                   EVAL      MSG = 'ELEM P50 HIVAL ' +
     C                             %CHAR(TP50(1)) + '/' + %CHAR(TP50(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM P50 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM P50 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TP50 = 0
     C                   EVAL      TP50 = *HIVAL
     C                   EVAL      MSG = 'ARR P50 HIVAL ' +
     C                             %CHAR(TP50(1)) + '/' + %CHAR(TP50(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ARR P50 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ARR P50 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP50 = 0
     C                   EVAL      SP50 = *HIVAL
     C                   EVAL      MSG = 'DSF P50 HIVAL ' +
     C                             %CHAR(SP50)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF P50 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF P50 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'INZ P72 HIVAL ' +
     C                             %CHAR(HP72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'INZ P72 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'INZ P72 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'INZ P72 ALL9 ' +
     C                             %CHAR(AP72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'INZ P72 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'INZ P72 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TP72 = 0
     C                   EVAL      TP72(2) = *ALL'9'
     C                   EVAL      MSG = 'ELEM P72 ALL9 ' +
     C                             %CHAR(TP72(1)) + '/' + %CHAR(TP72(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM P72 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM P72 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP72 = 0
     C                   EVAL      SP72 = *ALL'9'
     C                   EVAL      MSG = 'DSF P72 ALL9 ' +
     C                             %CHAR(SP72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF P72 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF P72 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TP72 = 0
     C                   EVAL      TP72(2) = *ALL'12'
     C                   EVAL      MSG = 'ELEM P72 ALL12 ' +
     C                             %CHAR(TP72(1)) + '/' + %CHAR(TP72(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM P72 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM P72 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP72 = 0
     C                   EVAL      SP72 = *ALL'12'
     C                   EVAL      MSG = 'DSF P72 ALL12 ' +
     C                             %CHAR(SP72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF P72 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF P72 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TP72 = 0
     C                   EVAL      TP72(2) = *HIVAL
     C                   EVAL      MSG = 'ELEM P72 HIVAL ' +
     C                             %CHAR(TP72(1)) + '/' + %CHAR(TP72(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM P72 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM P72 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TP72 = 0
     C                   EVAL      TP72 = *HIVAL
     C                   EVAL      MSG = 'ARR P72 HIVAL ' +
     C                             %CHAR(TP72(1)) + '/' + %CHAR(TP72(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ARR P72 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ARR P72 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SP72 = 0
     C                   EVAL      SP72 = *HIVAL
     C                   EVAL      MSG = 'DSF P72 HIVAL ' +
     C                             %CHAR(SP72)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF P72 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF P72 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'INZ I3 HIVAL ' +
     C                             %CHAR(HI3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'INZ I3 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'INZ I3 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'INZ I3 ALL9 ' +
     C                             %CHAR(AI3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'INZ I3 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'INZ I3 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TI3 = 0
     C                   EVAL      TI3(2) = *ALL'9'
     C                   EVAL      MSG = 'ELEM I3 ALL9 ' +
     C                             %CHAR(TI3(1)) + '/' + %CHAR(TI3(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM I3 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM I3 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SI3 = 0
     C                   EVAL      SI3 = *ALL'9'
     C                   EVAL      MSG = 'DSF I3 ALL9 ' +
     C                             %CHAR(SI3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF I3 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF I3 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TI3 = 0
     C                   EVAL      TI3(2) = *ALL'12'
     C                   EVAL      MSG = 'ELEM I3 ALL12 ' +
     C                             %CHAR(TI3(1)) + '/' + %CHAR(TI3(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM I3 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM I3 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SI3 = 0
     C                   EVAL      SI3 = *ALL'12'
     C                   EVAL      MSG = 'DSF I3 ALL12 ' +
     C                             %CHAR(SI3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF I3 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF I3 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TI3 = 0
     C                   EVAL      TI3(2) = *HIVAL
     C                   EVAL      MSG = 'ELEM I3 HIVAL ' +
     C                             %CHAR(TI3(1)) + '/' + %CHAR(TI3(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM I3 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM I3 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TI3 = 0
     C                   EVAL      TI3 = *HIVAL
     C                   EVAL      MSG = 'ARR I3 HIVAL ' +
     C                             %CHAR(TI3(1)) + '/' + %CHAR(TI3(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ARR I3 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ARR I3 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SI3 = 0
     C                   EVAL      SI3 = *HIVAL
     C                   EVAL      MSG = 'DSF I3 HIVAL ' +
     C                             %CHAR(SI3)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF I3 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF I3 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'INZ I10 HIVAL ' +
     C                             %CHAR(HI10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'INZ I10 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'INZ I10 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'INZ I10 ALL9 ' +
     C                             %CHAR(AI10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'INZ I10 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'INZ I10 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TI10 = 0
     C                   EVAL      TI10(2) = *ALL'9'
     C                   EVAL      MSG = 'ELEM I10 ALL9 ' +
     C                             %CHAR(TI10(1)) + '/' + %CHAR(TI10(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM I10 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM I10 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SI10 = 0
     C                   EVAL      SI10 = *ALL'9'
     C                   EVAL      MSG = 'DSF I10 ALL9 ' +
     C                             %CHAR(SI10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF I10 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF I10 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TI10 = 0
     C                   EVAL      TI10(2) = *ALL'12'
     C                   EVAL      MSG = 'ELEM I10 ALL12 ' +
     C                             %CHAR(TI10(1)) + '/' + %CHAR(TI10(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM I10 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM I10 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SI10 = 0
     C                   EVAL      SI10 = *ALL'12'
     C                   EVAL      MSG = 'DSF I10 ALL12 ' +
     C                             %CHAR(SI10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF I10 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF I10 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TI10 = 0
     C                   EVAL      TI10(2) = *HIVAL
     C                   EVAL      MSG = 'ELEM I10 HIVAL ' +
     C                             %CHAR(TI10(1)) + '/' + %CHAR(TI10(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM I10 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM I10 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TI10 = 0
     C                   EVAL      TI10 = *HIVAL
     C                   EVAL      MSG = 'ARR I10 HIVAL ' +
     C                             %CHAR(TI10(1)) + '/' + %CHAR(TI10(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ARR I10 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ARR I10 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SI10 = 0
     C                   EVAL      SI10 = *HIVAL
     C                   EVAL      MSG = 'DSF I10 HIVAL ' +
     C                             %CHAR(SI10)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF I10 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF I10 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'INZ U20 HIVAL ' +
     C                             %CHAR(HU20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'INZ U20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'INZ U20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'INZ U20 ALL9 ' +
     C                             %CHAR(AU20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'INZ U20 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'INZ U20 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TU20 = 0
     C                   EVAL      TU20(2) = *ALL'9'
     C                   EVAL      MSG = 'ELEM U20 ALL9 ' +
     C                             %CHAR(TU20(1)) + '/' + %CHAR(TU20(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM U20 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM U20 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SU20 = 0
     C                   EVAL      SU20 = *ALL'9'
     C                   EVAL      MSG = 'DSF U20 ALL9 ' +
     C                             %CHAR(SU20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF U20 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF U20 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TU20 = 0
     C                   EVAL      TU20(2) = *ALL'12'
     C                   EVAL      MSG = 'ELEM U20 ALL12 ' +
     C                             %CHAR(TU20(1)) + '/' + %CHAR(TU20(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM U20 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM U20 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SU20 = 0
     C                   EVAL      SU20 = *ALL'12'
     C                   EVAL      MSG = 'DSF U20 ALL12 ' +
     C                             %CHAR(SU20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF U20 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF U20 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TU20 = 0
     C                   EVAL      TU20(2) = *HIVAL
     C                   EVAL      MSG = 'ELEM U20 HIVAL ' +
     C                             %CHAR(TU20(1)) + '/' + %CHAR(TU20(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM U20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM U20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TU20 = 0
     C                   EVAL      TU20 = *HIVAL
     C                   EVAL      MSG = 'ARR U20 HIVAL ' +
     C                             %CHAR(TU20(1)) + '/' + %CHAR(TU20(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ARR U20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ARR U20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SU20 = 0
     C                   EVAL      SU20 = *HIVAL
     C                   EVAL      MSG = 'DSF U20 HIVAL ' +
     C                             %CHAR(SU20)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF U20 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF U20 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'INZ B40 HIVAL ' +
     C                             %CHAR(HB40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'INZ B40 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'INZ B40 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'INZ B40 ALL9 ' +
     C                             %CHAR(AB40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'INZ B40 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'INZ B40 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TB40 = 0
     C                   EVAL      TB40(2) = *ALL'9'
     C                   EVAL      MSG = 'ELEM B40 ALL9 ' +
     C                             %CHAR(TB40(1)) + '/' + %CHAR(TB40(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM B40 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM B40 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SB40 = 0
     C                   EVAL      SB40 = *ALL'9'
     C                   EVAL      MSG = 'DSF B40 ALL9 ' +
     C                             %CHAR(SB40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF B40 ALL9 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF B40 ALL9 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TB40 = 0
     C                   EVAL      TB40(2) = *ALL'12'
     C                   EVAL      MSG = 'ELEM B40 ALL12 ' +
     C                             %CHAR(TB40(1)) + '/' + %CHAR(TB40(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM B40 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM B40 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SB40 = 0
     C                   EVAL      SB40 = *ALL'12'
     C                   EVAL      MSG = 'DSF B40 ALL12 ' +
     C                             %CHAR(SB40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF B40 ALL12 E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF B40 ALL12 ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TB40 = 0
     C                   EVAL      TB40(2) = *HIVAL
     C                   EVAL      MSG = 'ELEM B40 HIVAL ' +
     C                             %CHAR(TB40(1)) + '/' + %CHAR(TB40(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ELEM B40 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ELEM B40 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      TB40 = 0
     C                   EVAL      TB40 = *HIVAL
     C                   EVAL      MSG = 'ARR B40 HIVAL ' +
     C                             %CHAR(TB40(1)) + '/' + %CHAR(TB40(2))
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'ARR B40 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'ARR B40 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      SB40 = 0
     C                   EVAL      SB40 = *HIVAL
     C                   EVAL      MSG = 'DSF B40 HIVAL ' +
     C                             %CHAR(SB40)
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'DSF B40 HIVAL E103'
     C                   ON-ERROR  *ALL
     C                   EVAL      MSG = 'DSF B40 HIVAL ERR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
