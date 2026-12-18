      * SCAN and %SCAN with an empty search string (jariko #929)
     DS                S             10    VARYING INZ('ABC')
     DE                S             10    VARYING
     DEV               S             10    VARYING
     DP                S              3  0
     DPA               S              3  0 DIM(3)
     DR                S             40    VARYING
     DB10              S             10
     DM                S             10
     C                   EVAL      R = 'S1'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C     E             SCAN      S             P                        21
     C                   EVAL      R = R + '-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'S2'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C     E             SCAN      S:2           P                        21
     C                   EVAL      R = R + '-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'S3'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C     E             SCAN      S             PA                       21
     C                   EVAL      R = R+'-'+%CHAR(PA(1))+','+%CHAR(PA(2))
     C                   EVAL      R = R + ',' + %CHAR(PA(3)) + '-' + *IN21
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'S4'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C     'A'           SCAN      EV            P                        21
     C                   EVAL      R = R + '-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'S5'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C     E             SCAN      EV            P                        21
     C                   EVAL      R = R + '-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'B1'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C                   EVAL      P = %SCAN(E:S)
     C                   EVAL      R = R + '-P' + %CHAR(P)
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'B2'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C                   EVAL      P = %SCAN(E:S:2)
     C                   EVAL      R = R + '-P' + %CHAR(P)
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'B3'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C                   EVAL      P = %SCAN('A':EV)
     C                   EVAL      R = R + '-P' + %CHAR(P)
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'B4'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C                   EVAL      P = %SCAN(E:EV)
     C                   EVAL      R = R + '-P' + %CHAR(P)
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'T1'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C                   EVAL      P = %SCAN(%TRIM(B10):S)
     C                   EVAL      R = R + '-P' + %CHAR(P)
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'T2'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C                   EVAL      M = *BLANKS
     C                   IF        M = *BLANKS OR %SCAN(E:S) > 0
     C                   EVAL      R = R + '-T'
     C                   ELSE
     C                   EVAL      R = R + '-F'
     C                   ENDIF
     C                   EVAL      R = R + '-OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'T3'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C                   EVAL      M = *BLANKS
     C                   IF        M <> *BLANKS AND %SCAN(E:S) > 0
     C                   EVAL      R = R + '-T'
     C                   ELSE
     C                   EVAL      R = R + '-F'
     C                   ENDIF
     C                   EVAL      R = R + '-OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'T4'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C                   EVAL      M = 'ADD'
     C                   IF        M = *BLANKS OR %SCAN(E:S) > 0
     C                   EVAL      R = R + '-T'
     C                   ELSE
     C                   EVAL      R = R + '-F'
     C                   ENDIF
     C                   EVAL      R = R + '-OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'T5'
     C                   EVAL      P = 9
     C                   EVAL      PA = 9
     C                   SETOFF                                       21
     C                   MONITOR
     C                   EVAL      M = *BLANKS
     C                   IF        %SCAN(E:S) > 0 OR M = *BLANKS
     C                   EVAL      R = R + '-T'
     C                   ELSE
     C                   EVAL      R = R + '-F'
     C                   ENDIF
     C                   EVAL      R = R + '-OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = R + '-E100-P' + %CHAR(P) + '-' + *IN21
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'S6'
     C                   EVAL      P = 9
     C                   SETOFF                                       2122
     C     E             SCAN      S             P                      2221
     C                   EVAL      R = R + '-P' + %CHAR(P) + '-' + *IN21 + *IN22
     C     R             DSPLY
     C                   SETON                                        LR
