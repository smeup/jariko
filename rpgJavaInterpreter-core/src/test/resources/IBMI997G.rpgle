      * jariko #997: a blank zoned or packed subfield is a decimal data error, and
      * %LEN takes the digits from the definition without reading the field. Run by
      * Ibmi997Test. MONITOR = try/catch; PF, ZF are never given a value.
     D MSG             S             52    VARYING
     D I               S              3  0 INZ(2)
     D A               DS
     D SF                             4S 1 DIM(2)
     D PF                             5P 0
     D ZF                             3S 0
     D B               DS
     D IF                            10I 0
     D UF                             5U 0
     D BF                             4B 0
     C                   MONITOR
     C                   EVAL      MSG = 'LEN SF(2) ' + %CHAR(%LEN(SF(2)))
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'LEN SF(2) error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      MSG = 'LEN SF(I) ' + %CHAR(%LEN(SF(I)))
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'LEN SF(I) error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      MSG = 'LEN PF ' + %CHAR(%LEN(PF))
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'LEN PF error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      MSG = 'LEN ZF ' + %CHAR(%LEN(ZF))
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'LEN ZF error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      MSG = 'ZF ' + %CHAR(ZF)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'ZF error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      MSG = 'PF ' + %CHAR(PF)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PF error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   EVAL      I = 9
     C                   EVAL      MSG = 'LEN SF(9) ' + %CHAR(%LEN(SF(I)))
     C     MSG           DSPLY
     C                   SETON                                        LR
