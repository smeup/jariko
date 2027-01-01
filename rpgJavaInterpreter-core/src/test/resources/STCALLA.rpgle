     H DFTACTGRP(*NO) ACTGRP(*CALLER)
      * Proof (jariko): STATIC variables of a procedure passed on a CALL get the value of the called program.
      * ARRAY is an element passed as parameter, COPY the factor 1 of PARM.
     D ELEM            PR             5  0
     D COPY            PR             5  0
     D PGM             S             20    INZ('STCALLB')
     D M               S             30
     D I               S              3  0
     C                   FOR       I=1 TO 2
     C                   EVAL      M='ARRAY '+%CHAR(ELEM())
     C     M             DSPLY
     C                   EVAL      M='COPY '+%CHAR(COPY())
     C     M             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
     PELEM             B
     D ELEM            PI             5  0
     D A               S              5  0 STATIC DIM(3)
     C                   CALL      PGM
     C                   PARM                    A(2)
     C                   RETURN    A(2)
     PELEM             E
     PCOPY             B
     D COPY            PI             5  0
     D F               S              5  0 STATIC
     D W               S              5  0
     C                   EVAL      W=F
     C                   CALL      PGM
     C     F             PARM                    W
     C                   RETURN    F
     PCOPY             E
