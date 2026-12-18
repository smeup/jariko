      * %LEN of an element of a numeric array (jariko #926)
     DNZ               S              5S 0 DIM(3)
     DNP               S              7P 2 DIM(3)
     DNI               S             10I 0 DIM(3)
     DNI3              S              3I 0 DIM(3)
     DNU               S              5U 0 DIM(3)
     DNB               S              9B 0 DIM(3)
     DCA               S              4    DIM(3)
     DDS1              DS
     DSF                              4S 1 DIM(2)
     DZ5               S              5S 0
     DI                S              3  0 INZ(2)
     DR                S             40    VARYING
     C                   EVAL      R = 'Z-' + %CHAR(%LEN(NZ(2))) + '-'
     C                   EVAL      R = R + %CHAR(%LEN(NZ(I)))
     C     R             DSPLY
     C                   EVAL      R = 'P-' + %CHAR(%LEN(NP(2))) + '-'
     C                   EVAL      R = R + %CHAR(%LEN(NP(I)))
     C     R             DSPLY
     C                   EVAL      R = 'I-' + %CHAR(%LEN(NI(2))) + '-'
     C                   EVAL      R = R + %CHAR(%LEN(NI(I)))
     C     R             DSPLY
     C                   EVAL      R = 'I3-' + %CHAR(%LEN(NI3(2))) + '-'
     C                   EVAL      R = R + %CHAR(%LEN(NI3(I)))
     C     R             DSPLY
     C                   EVAL      R = 'U-' + %CHAR(%LEN(NU(2))) + '-'
     C                   EVAL      R = R + %CHAR(%LEN(NU(I)))
     C     R             DSPLY
     C                   EVAL      R = 'B-' + %CHAR(%LEN(NB(2))) + '-'
     C                   EVAL      R = R + %CHAR(%LEN(NB(I)))
     C     R             DSPLY
     C                   EVAL      R = 'C-' + %CHAR(%LEN(CA(2))) + '-'
     C                   EVAL      R = R + %CHAR(%LEN(CA(I)))
     C     R             DSPLY
     C                   EVAL      R = 'S-' + %CHAR(%LEN(SF(2))) + '-'
     C                   EVAL      R = R + %CHAR(%LEN(SF(I)))
     C     R             DSPLY
     C                   EVAL      R = 'E1-' + %CHAR(%LEN(NZ(1) * 2))
     C     R             DSPLY
     C                   EVAL      R = 'E2-' + %CHAR(%LEN(NP(1) + NZ(2)))
     C     R             DSPLY
     C                   EVAL      R = 'E3-' + %CHAR(%LEN(NZ(I) + 1))
     C     R             DSPLY
     C                   EVAL      R = 'E4-' + %CHAR(%LEN(Z5 + 1))
     C     R             DSPLY
     C                   EVAL      R = 'E5-' + %CHAR(%LEN(Z5))
     C     R             DSPLY
     C                   SETON                                        LR
