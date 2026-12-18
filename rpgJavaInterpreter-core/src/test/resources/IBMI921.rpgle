      * ITER inside DOW, DOU, DOWxx, DOUxx (jariko #921)
      * Each case displays its label and the trace R.
     DI                S              3  0
     DJ                S              3  0
     DK                S              3  0
     DR                S             30    VARYING
      * 1 DOW in DO
     C                   EVAL      R = 'C1-'
     C                   DO        2             J
     C                   EVAL      R = R + '/'
     C                   EVAL      I = 0
     C                   DOW       I < 3
     C                   EVAL      I = I + 1
     C                   IF        I = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(I)
     C                   ENDDO
     C                   ENDDO
     C     R             DSPLY
      * 2 DOU in DO
     C                   EVAL      R = 'C2-'
     C                   DO        2             J
     C                   EVAL      R = R + '/'
     C                   EVAL      I = 0
     C                   DOU       I >= 3
     C                   EVAL      I = I + 1
     C                   IF        I = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(I)
     C                   ENDDO
     C                   ENDDO
     C     R             DSPLY
      * 3 DOWLT in FOR
     C                   EVAL      R = 'C3-'
     C                   FOR       J = 1 TO 2
     C                   EVAL      R = R + '/'
     C                   EVAL      I = 0
     C     I             DOWLT     3
     C                   EVAL      I = I + 1
     C                   IF        I = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(I)
     C                   ENDDO
     C                   ENDFOR
     C     R             DSPLY
      * 4 DOUGE in DO
     C                   EVAL      R = 'C4-'
     C                   DO        2             J
     C                   EVAL      R = R + '/'
     C                   EVAL      I = 0
     C     I             DOUGE     3
     C                   EVAL      I = I + 1
     C                   IF        I = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(I)
     C                   ENDDO
     C                   ENDDO
     C     R             DSPLY
      * 5 DOW alone
     C                   EVAL      R = 'C5-'
     C                   EVAL      I = 0
     C                   DOW       I < 3
     C                   EVAL      I = I + 1
     C                   IF        I = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(I)
     C                   ENDDO
     C     R             DSPLY
      * 6 DOU alone
     C                   EVAL      R = 'C6-'
     C                   EVAL      I = 0
     C                   DOU       I >= 3
     C                   EVAL      I = I + 1
     C                   IF        I = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(I)
     C                   ENDDO
     C     R             DSPLY
      * 7 DOWLT alone
     C                   EVAL      R = 'C7-'
     C                   EVAL      I = 0
     C     I             DOWLT     3
     C                   EVAL      I = I + 1
     C                   IF        I = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(I)
     C                   ENDDO
     C     R             DSPLY
      * 8 DOUGE alone
     C                   EVAL      R = 'C8-'
     C                   EVAL      I = 0
     C     I             DOUGE     3
     C                   EVAL      I = I + 1
     C                   IF        I = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(I)
     C                   ENDDO
     C     R             DSPLY
      * 9 DOU whose condition is true at the ITER: ITER tests it, loop ends
     C                   EVAL      R = 'C9-'
     C                   EVAL      I = 0
     C                   DOU       I >= 2
     C                   EVAL      I = I + 1
     C                   IF        I = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(I)
     C                   ENDDO
     C     R             DSPLY
      * 10 ITER of an inner DO inside a DOW stays with the DO
     C                   EVAL      R = 'C10-'
     C                   EVAL      I = 0
     C                   DOW       I < 2
     C                   EVAL      I = I + 1
     C                   EVAL      R = R + '/'
     C                   DO        3             K
     C                   IF        K = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(K)
     C                   ENDDO
     C                   EVAL      R = R + 'E'
     C                   ENDDO
     C     R             DSPLY
      * 11 ITER of an inner DOW inside a DOU stays with the DOW
     C                   EVAL      R = 'C11-'
     C                   EVAL      J = 0
     C                   DOU       J >= 2
     C                   EVAL      J = J + 1
     C                   EVAL      R = R + '/'
     C                   EVAL      I = 0
     C                   DOW       I < 3
     C                   EVAL      I = I + 1
     C                   IF        I = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(I)
     C                   ENDDO
     C                   EVAL      R = R + 'E'
     C                   ENDDO
     C     R             DSPLY
     C                   SETON                                        LR
