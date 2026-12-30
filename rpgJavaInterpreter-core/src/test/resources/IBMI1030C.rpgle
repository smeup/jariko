     D M               S             52
     D INZON           S              4    INZ(*ON)
     D INZV            S              4    INZ(*ON) VARYING
     D DS3             DS
     D  F1                            4    INZ(*ON)
     D  F2                            3    INZ(*OFF)
     D  F3                            2    DIM(2) INZ(*ON)
      * I01 subfield INZ
     C                   MONITOR
     C                   EVAL      F1 = F1
     C                   EVAL      M = 'I01 [' + F1 + '/' + F2 + '/' + F3(1)
     C                             + F3(2) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I01 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I02 RESET field
     C                   MONITOR
     C                   EVAL      INZON = 'ab'
     C                   RESET                   INZON
     C                   EVAL      M = 'I02 [' + INZON + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I02 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I03 RESET varying
     C                   MONITOR
     C                   EVAL      INZV = 'ab'
     C                   RESET                   INZV
     C                   EVAL      M = 'I03 [' + INZV + '/' + %CHAR(%LEN(INZV))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I03 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I04 RESET subfield
     C                   MONITOR
     C                   EVAL      F1 = 'ab'
     C                   EVAL      F2 = 'cd'
     C                   RESET                   F1
     C                   EVAL      M = 'I04 [' + F1 + '/' + F2 + '/' + F3(1)
     C                             + F3(2) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I04 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I05 RESET subfield off
     C                   MONITOR
     C                   EVAL      F2 = 'cd'
     C                   RESET                   F2
     C                   EVAL      M = 'I05 [' + F1 + '/' + F2 + '/' + F3(1)
     C                             + F3(2) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I05 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I06 RESET DS
     C                   MONITOR
     C                   EVAL      DS3 = 'zzzzzzzzzzz'
     C                   RESET                   DS3
     C                   EVAL      M = 'I06 [' + F1 + '/' + F2 + '/' + F3(1)
     C                             + F3(2) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I06 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
     C                   SETON                                        LR
