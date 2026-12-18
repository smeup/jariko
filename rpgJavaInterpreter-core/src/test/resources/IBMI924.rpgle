      * LOOKUP from an index out of range (jariko #924)
      * Factor 1 must match the element (literal 20: RNF7021 sev 30);
      * HI/LO indicators need an ASCEND/DESCEND array (RNF5058 sev 20).
      * No LO from a valid index on ASCEND: separate issue
     DNAM              S              3  0 DIM(3)
     DNAS              S              3  0 DIM(3) ASCEND
     DI                S              3  0
     DK                S              3  0
     DR                S             40    VARYING
     C                   EVAL      NAM(1) = 10
     C                   EVAL      NAM(2) = 20
     C                   EVAL      NAM(3) = 30
     C                   EVAL      NAS(1) = 10
     C                   EVAL      NAS(2) = 20
     C                   EVAL      NAS(3) = 30
     C                   EVAL      R = 'MEQ1'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C     K             LOOKUP    NAM(I)                                 21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'MEQ0'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = 0
     C                   EVAL      K = 20
     C     K             LOOKUP    NAM(I)                                 21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'MEQ4'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = 4
     C                   EVAL      K = 20
     C     K             LOOKUP    NAM(I)                                 21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'MEQM'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = -1
     C                   EVAL      K = 20
     C     K             LOOKUP    NAM(I)                                 21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'SEQ1'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C     K             LOOKUP    NAS(I)                                 21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'SEQ0'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = 0
     C                   EVAL      K = 20
     C     K             LOOKUP    NAS(I)                                 21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'SEQ4'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = 4
     C                   EVAL      K = 20
     C     K             LOOKUP    NAS(I)                                 21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'SEQM'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = -1
     C                   EVAL      K = 20
     C     K             LOOKUP    NAS(I)                                 21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'SLO0'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = 0
     C                   EVAL      K = 25
     C     K             LOOKUP    NAS(I)                               21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'SLO4'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = 4
     C                   EVAL      K = 25
     C     K             LOOKUP    NAS(I)                               21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'SLOM'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = -1
     C                   EVAL      K = 25
     C     K             LOOKUP    NAS(I)                               21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'SHI1'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = 1
     C                   EVAL      K = 25
     C     K             LOOKUP    NAS(I)                             21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'SHI0'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = 0
     C                   EVAL      K = 25
     C     K             LOOKUP    NAS(I)                             21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'SHI4'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = 4
     C                   EVAL      K = 25
     C     K             LOOKUP    NAS(I)                             21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'SHIM'
     C                   MONITOR
     C                   SETOFF                                       21
     C                   EVAL      I = -1
     C                   EVAL      K = 25
     C     K             LOOKUP    NAS(I)                             21
     C                   EVAL      R = R + '-I' + %CHAR(I) + '-' + *IN21
     C                   ON-ERROR  00121
     C                   EVAL      R = R + '-E121-I' + %CHAR(I)
     C                   ON-ERROR
     C                   EVAL      R = R + '-EOTHER-I' + %CHAR(I)
     C                   ENDMON
     C     R             DSPLY
     C                   SETON                                        LR
